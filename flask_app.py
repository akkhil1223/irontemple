# flask_app.py
import os
from flask import Flask, render_template, send_from_directory, redirect, url_for, request, flash
import pandas as pd
import matplotlib
matplotlib.use("Agg")  # <-- fix for macOS headless plotting
import matplotlib.pyplot as plt
from sqlalchemy import create_engine
from urllib.parse import quote_plus
from db_config import DB_CONFIG
from sqlalchemy import text

# --- App setup ---
# --- App setup ---
app = Flask(__name__, static_folder='static', template_folder='templates')

# Set a secret key for session management (required for flash)
app.secret_key = "your_super_secret_key_here"  # replace with a strong random key

# ensure static subfolders exist
os.makedirs("static/outputs", exist_ok=True)
os.makedirs("static/plots", exist_ok=True)

# --- Database engine (SQLAlchemy) ---
user = DB_CONFIG["user"]
pwd = quote_plus(DB_CONFIG["password"])
host = DB_CONFIG["host"]
port = DB_CONFIG.get("port", 3306)
database = DB_CONFIG["database"]

engine_uri = f"mysql+mysqlconnector://{user}:{pwd}@{host}:{port}/{database}"
engine = create_engine(engine_uri, echo=False, future=True)

# --- Utilities to save csv and plot ---
def save_csv(df, filename):
    if df is None or df.empty:
        return None
    path = os.path.join("static", "outputs", filename)
    df.to_csv(path, index=False)
    return path

def plot_bar(df, x_col, y_col, title, fname):
    if df is None or df.empty:
        return None
    plt.figure(figsize=(10,6))
    plt.bar(df[x_col].astype(str), df[y_col])
    plt.title(title)
    plt.xlabel(x_col)
    plt.ylabel(y_col)
    plt.xticks(rotation=45, ha='right')
    plt.tight_layout()
    outpath = os.path.join("static", "plots", fname)
    plt.savefig(outpath)
    plt.close()
    return outpath

# --- Queries ---
def query_membership_by_type():
    query = """
    SELECT membershipType, COUNT(*) AS member_count
    FROM Membership
    GROUP BY membershipType
    ORDER BY member_count DESC;
    """
    df = pd.read_sql(query, engine)
    return df

def query_monthly_revenue(year=None):
    query = """
    SELECT year_month, total_amount
    FROM (
        SELECT DATE_FORMAT(dateOfPayment, '%Y-%m') AS year_month,
               SUM(amount) AS total_amount
        FROM Payment
        WHERE dateOfPayment IS NOT NULL
        GROUP BY DATE_FORMAT(dateOfPayment, '%Y-%m')
    ) AS t
    ORDER BY t.year_month;
    """
    df = pd.read_sql(query, engine)
    if year:
        df = df[df['year_month'].str.startswith(str(year))]
    return df

def query_plan_engagement():
    query = """
    SELECT wp.planID, COALESCE(wp.planName, CONCAT('Plan ', wp.planID)) AS planName,
           COUNT(wpm.memberID) AS member_count
    FROM WorkoutPlan wp
    LEFT JOIN WorkoutPlanMember wpm ON wp.planID = wpm.planID
    GROUP BY wp.planID, wp.planName
    ORDER BY member_count DESC;
    """
    df = pd.read_sql(query, engine)
    return df

def plot_pie(df, labels_col, values_col, title, fname):
    """
    Create a pie chart from df[labels_col] and df[values_col].
    """
    if df is None or df.empty:
        return None
    plt.figure(figsize=(8,8))
    plt.pie(df[values_col], labels=df[labels_col], autopct='%1.1f%%', startangle=140, colors=plt.cm.tab20.colors)
    plt.title(title)
    plt.tight_layout()
    outpath = os.path.join("static", "plots", fname)
    plt.savefig(outpath)
    plt.close()
    return outpath

def plot_histogram(df, values_col, bins=10, title="", fname="histogram.png"):
    if df is None or df.empty:
        return None
    plt.figure(figsize=(10,6))
    plt.hist(df[values_col], bins=bins, color='skyblue', edgecolor='black')
    plt.title(title)
    plt.xlabel(values_col)
    plt.ylabel("Frequency")
    plt.tight_layout()
    outpath = os.path.join("static", "plots", fname)
    plt.savefig(outpath)
    plt.close()
    return outpath



# --- New Queries ---
def query_active_members_by_branch():
    query = """
    SELECT 
        gb.branchName,
        COUNT(m.membershipID) AS active_members
    FROM Membership m
    JOIN GymBranch gb ON m.branchID = gb.branchID
    WHERE m.status = 'Active'
    GROUP BY gb.branchID, gb.branchName
    ORDER BY active_members DESC;
    """
    df = pd.read_sql(query, engine)
    return df


def query_members_expiring_soon():
    query = """
    SELECT mem.name AS memberName, gb.branchName, m.endDate
    FROM Membership m
    JOIN Member mem ON m.memberID = mem.memberID
    JOIN GymBranch gb ON m.branchID = gb.branchID
    WHERE m.endDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
    ORDER BY m.endDate ASC;
    """
    df = pd.read_sql(query, engine)
    return df

def query_payment_methods_breakdown():
    query = """
    SELECT paymentMethod, COUNT(*) AS num_payments, SUM(amount) AS total_amount
    FROM Payment
    GROUP BY paymentMethod;
    """
    df = pd.read_sql(query, engine)
    return df

# --- Flask routes ---
@app.route("/")
def index():
    return render_template("index.html")

@app.route("/branches")
def branches():
    df = pd.read_sql("SELECT * FROM GymBranch", engine)
    csv_path = save_csv(df, "branches.csv")
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)
    return render_template("report.html",
                           title="Gym Branches",
                           table_html=html_table,
                           csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
                           img_link=None)

@app.route("/membership")
def membership():
    df = query_membership_by_type()
    csv_path = save_csv(df, "membership_by_type.csv")
    plot_path = plot_bar(df, 'membershipType', 'member_count', 'Members by Type', 'membership_by_type.png')
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)
    return render_template("report.html",
                           title="Membership by Type",
                           table_html=html_table,
                           csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
                           img_link=os.path.relpath(plot_path, start="static") if plot_path else None)

@app.route("/add_member", methods=["GET", "POST"])
@app.route("/add_member", methods=["GET", "POST"])
def add_member():
    # Fetch branches for a dropdown
    branch_df = pd.read_sql("SELECT branchID, branchName FROM GymBranch", engine)

    if request.method == "POST":
        name = request.form["name"].strip()
        phone = request.form["phone"].strip()
        branch_id = request.form["branchID"].strip()
        app_user_id = request.form.get("appUserID", "").strip()  # optional

        # Convert empty strings to None for nullable integer fields
        if app_user_id == "":
            app_user_id = None

        # Ensure branch_id is an integer
        branch_id = int(branch_id)

        query = text("""
            INSERT INTO Member (branchID, name, phone, appUserID)
            VALUES (:branch_id, :name, :phone, :app_user_id)
        """)
        params = {
            "branch_id": branch_id,
            "name": name,
            "phone": phone,
            "app_user_id": app_user_id
        }

        with engine.begin() as conn:
            conn.execute(query, params)

        flash(f"Member '{name}' added successfully!", "success")
        return redirect(url_for("add_member"))

    return render_template("add_member.html", branch_df=branch_df, title="Add New Member")


@app.route("/update_membership", methods=["GET", "POST"])
def update_membership():
    membership_df = pd.read_sql("""
        SELECT m.membershipID, mem.name AS memberName, m.membershipType AS currentType,
               m.startDate, m.endDate
        FROM Membership m
        JOIN Member mem ON m.memberID = mem.memberID
    """, engine)
    membership_type_df = pd.read_sql("SELECT membershipType FROM MembershipType", engine)

    if request.method == "POST":
        membership_id = request.form["membershipID"]
        new_type = request.form["newType"]
        query = "UPDATE Membership SET membershipType = %s WHERE membershipID = %s"
        params = (new_type, membership_id)
        with engine.begin() as conn:
            conn.execute(query, params)
        flash("Membership updated successfully!", "success")
        return redirect(url_for("update_membership"))

    return render_template("update_membership.html",
                           membership_df=membership_df,
                           membership_type_df=membership_type_df)

@app.route("/revenue")
def revenue():
    df = query_monthly_revenue()
    csv_path = save_csv(df, "monthly_revenue.csv")
    plot_path = plot_bar(df, 'year_month', 'total_amount', 'Monthly Revenue', 'monthly_revenue.png')
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)
    return render_template("report.html",
                           title="Monthly Revenue",
                           table_html=html_table,
                           csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
                           img_link=os.path.relpath(plot_path, start="static") if plot_path else None)

@app.route("/plans")
def plans():
    df = query_plan_engagement()
    csv_path = save_csv(df, "plan_engagement.csv")
    plot_path = plot_bar(df, 'planName', 'member_count', 'Plan Engagement', 'plan_engagement.png')
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)
    return render_template("report.html",
                           title="Plan Engagement",
                           table_html=html_table,
                           csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
                           img_link=os.path.relpath(plot_path, start="static") if plot_path else None)

# --- New report routes ---
@app.route("/active_members")
def active_members():
    df = query_active_members_by_branch()
    csv_path = save_csv(df, "active_members_by_branch.csv")
    
    # Use a histogram instead of bar chart
    plot_path = plot_histogram(
        df,
        values_col='active_members',
        bins=5,  # adjust bins as needed
        title='Distribution of Active Members Across Branches',
        fname='active_members_hist.png'
    )
    
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)
    return render_template(
        "report.html",
        title="Active Members by Branch",
        table_html=html_table,
        csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
        img_link=os.path.relpath(plot_path, start="static") if plot_path else None
    )


@app.route("/expiring_members")
def expiring_members():
    df = query_members_expiring_soon()
    csv_path = save_csv(df, "members_expiring_soon.csv")
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)
    return render_template("report.html",
                           title="Members Expiring Soon",
                           table_html=html_table,
                           csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
                           img_link=None)

@app.route("/payment_methods")
def payment_methods():
    # Query: count of payments by method
    query = """
    SELECT paymentMethod, COUNT(*) AS count
    FROM Payment
    GROUP BY paymentMethod
    """
    df = pd.read_sql(query, engine)

    # Save CSV
    csv_path = save_csv(df, "payment_methods.csv")

    # Plot as pie chart
    plot_path = plot_pie(df, 'paymentMethod', 'count', 'Payment Methods Distribution', 'payment_methods.png')

    # Convert df to HTML table
    html_table = df.to_html(classes="table table-striped", index=False, escape=False)

    return render_template("report.html",
                           title="Payment Methods Breakdown",
                           table_html=html_table,
                           csv_link=os.path.relpath(csv_path, start="static") if csv_path else None,
                           img_link=os.path.relpath(plot_path, start="static") if plot_path else None)


# --- Static file senders ---
@app.route("/static/outputs/<path:filename>")
def serve_csv(filename):
    return send_from_directory("static/outputs", filename, as_attachment=True)

@app.route("/static/plots/<path:filename>")
def serve_plot(filename):
    return send_from_directory("static/plots", filename)

# --- Regenerate all reports ---
@app.route("/regenerate")
def regenerate_all():
    _ = query_membership_by_type(); save_csv(_, "membership_by_type.csv"); plot_bar(_, 'membershipType', 'member_count', 'Members by Type', 'membership_by_type.png')
    _ = query_monthly_revenue(); save_csv(_, "monthly_revenue.csv"); plot_bar(_, 'year_month', 'total_amount', 'Monthly Revenue', 'monthly_revenue.png')
    _ = query_plan_engagement(); save_csv(_, "plan_engagement.csv"); plot_bar(_, 'planName', 'member_count', 'Plan Engagement', 'plan_engagement.png')
    _ = query_active_members_by_branch(); save_csv(_, "active_members_by_branch.csv"); plot_bar(_, 'branchName', 'active_members', 'Active Members by Branch', 'active_members_by_branch.png')
    _ = query_members_expiring_soon(); save_csv(_, "members_expiring_soon.csv")
    _ = query_payment_methods_breakdown(); save_csv(_, "payment_methods.csv"); plot_bar(_, 'paymentMethod', 'total_amount', 'Payment Methods Breakdown', 'payment_methods.png')
    return redirect(url_for('index'))

if __name__ == "__main__":
    app.run(debug=True, host="127.0.0.1", port=5000)
