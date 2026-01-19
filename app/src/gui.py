import streamlit as st
import pandas as pd
import os
from database import OracleConnection
from datetime import datetime, timedelta

st.set_page_config(
    page_title="🦁 ZooManager",
    page_icon="🦁",
    layout="wide",
    initial_sidebar_state="expanded"
)

st.markdown("""
    <style>
    /* Header styling */
    .stApp header {
        background-color: #FF8C42;
    }
    
    /* Sidebar styling */
    [data-testid="stSidebar"] {
        background-color: #FFE4CC;
    }
    
    /* Metric cards with orange accent */
    [data-testid="stMetricValue"] {
        color: #FF6B35;
    }
    
    /* Buttons */
    .stButton>button {
        background-color: #FF8C42;
        color: white;
        border-radius: 8px;
        border: none;
        padding: 0.5rem 1rem;
        font-weight: 600;
    }
    
    .stButton>button:hover {
        background-color: #FF6B35;
        box-shadow: 0 4px 8px rgba(255, 140, 66, 0.3);
    }
    
    /* DataFrame styling */
    .dataframe {
        border: 2px solid #FFE4CC !important;
    }
    
    /* Success messages */
    .stSuccess {
        background-color: #FFE4CC;
        color: #2D2D2D;
    }
    
    /* Headers */
    h1, h2, h3 {
        color: #FF6B35;
    }
    
    /* Form inputs */
    .stSelectbox label, .stNumberInput label, .stDateInput label, .stSlider label {
        color: #FF6B35;
        font-weight: 600;
    }
    </style>
""", unsafe_allow_html=True)

DB_CONFIG = {
    "host": os.getenv('DB_HOST', 'localhost'),
    "port": 1521,
    "service_name": 'XEPDB1',
    "username": 'system',
    "password": 'password'
}

@st.cache_resource
def get_db_connection() -> OracleConnection:
    """Establishes and caches the database connection."""
    db = OracleConnection(
        DB_CONFIG["host"], 
        DB_CONFIG["port"], 
        DB_CONFIG["service_name"], 
        DB_CONFIG["username"], 
        DB_CONFIG["password"]
    )
    db.openConnection()
    return db

def render_animal_health_monitoring(db: OracleConnection):
    st.markdown("""
        <div style='background: linear-gradient(135deg, #FF8C42 0%, #FF6B35 100%); 
                    padding: 2rem; border-radius: 10px; margin-bottom: 2rem;'>
            <h1 style='color: white; margin: 0;'>🏥 Animal Health Monitoring</h1>
            <p style='color: white; margin: 0.5rem 0 0 0;'>Track animal health records and veterinary visits</p>
        </div>
    """, unsafe_allow_html=True)
    
    with st.form("health_monitoring_form"):
        col1, col2 = st.columns(2)
        with col1:
            species_id = st.number_input("Species ID (optional)", min_value=0, value=0, 
                                        help="Leave as 0 to see all species")
            health_status = st.selectbox("Health Status", 
                                        ["All", "HEALTHY", "UNDER_TREATMENT", "QUARANTINE", "CRITICAL"])
        with col2:
            start_date = st.date_input("Start Date", value=datetime.now() - timedelta(days=90))
            end_date = st.date_input("End Date", value=datetime.now())
        
        submitted = st.form_submit_button("Generate Report")

    if submitted:
        with st.spinner("Fetching animal health data..."):
            species_param = None if species_id == 0 else species_id
            status_param = None if health_status == "All" else health_status
            data = db.report_animal_health_monitoring(species_param, status_param, start_date, end_date)
        
        if data:
            columns = [
                "Animal ID", "Animal Name", "Species", "Scientific Name", "Sex", 
                "Age (Years)", "Weight (kg)", "Health Status", "Habitat", 
                "Last Visit", "Visit Type", "Diagnosis", "Treatment", 
                "Veterinarian", "Follow-up Date", "Total Visits", "Care Priority"
            ]
            df = pd.DataFrame(data, columns=columns)
            
            m1, m2, m3, m4 = st.columns(4)
            m1.metric("Total Animals", len(df))
            m2.metric("Critical Cases", len(df[df['Health Status'] == 'CRITICAL']))
            m3.metric("Under Treatment", len(df[df['Health Status'] == 'UNDER_TREATMENT']))
            m4.metric("In Quarantine", len(df[df['Health Status'] == 'QUARANTINE']))
            
            st.dataframe(df, use_container_width=True)
            
            st.subheader("Health Status Distribution")
            if not df.empty:
                status_counts = df['Health Status'].value_counts()
                st.bar_chart(status_counts)
        else:
            st.warning("No data found for these criteria.")

def render_habitat_capacity_analysis(db: OracleConnection):
    st.markdown("""
        <div style='background: linear-gradient(135deg, #FF8C42 0%, #FF6B35 100%); 
                    padding: 2rem; border-radius: 10px; margin-bottom: 2rem;'>
            <h1 style='color: white; margin: 0;'>🏠 Habitat Capacity Analysis</h1>
            <p style='color: white; margin: 0.5rem 0 0 0;'>Monitor habitat occupancy and species compatibility</p>
        </div>
    """, unsafe_allow_html=True)
    
    with st.form("habitat_capacity_form"):
        col1, col2 = st.columns(2)
        with col1:
            habitat_id = st.number_input("Habitat ID (optional)", min_value=0, value=0,
                                        help="Leave as 0 to see all habitats")
        with col2:
            min_occupancy = st.slider("Min Occupancy %", 0, 100, 0)
        
        submitted = st.form_submit_button("Analyze Habitats")
        
    if submitted:
        with st.spinner("Analyzing habitat capacity..."):
            habitat_param = None if habitat_id == 0 else habitat_id
            data = db.report_habitat_capacity_analysis(habitat_param, min_occupancy)
        
        if data:
            columns = [
                "Habitat ID", "Habitat Name", "Type", "Current", "Max Capacity",
                "Available Slots", "Occupancy %", "Area (sqm)", "Area per Animal",
                "Species Diversity", "Compatible Species", "Incompatible Species",
                "Safety Status", "Capacity Status", "Recommendation"
            ]
            df = pd.DataFrame(data, columns=columns)
            
            st.success(f"Analyzed {len(df)} habitats!")
            
            m1, m2, m3 = st.columns(3)
            m1.metric("Avg Occupancy", f"{df['Occupancy %'].mean():.1f}%")
            m2.metric("Total Capacity", int(df['Max Capacity'].sum()))
            m3.metric("Animals Housed", int(df['Current'].sum()))
            
            st.dataframe(df, use_container_width=True)
            
            st.subheader("Occupancy by Habitat")
            if not df.empty:
                chart_data = df.set_index("Habitat Name")[["Current", "Max Capacity"]]
                st.bar_chart(chart_data)
        else:
            st.info("No habitats found matching criteria.")

def render_food_nutrition_management(db: OracleConnection):
    st.markdown("""
        <div style='background: linear-gradient(135deg, #FF8C42 0%, #FF6B35 100%); 
                    padding: 2rem; border-radius: 10px; margin-bottom: 2rem;'>
            <h1 style='color: white; margin: 0;'>🍖 Food & Nutrition Management</h1>
            <p style='color: white; margin: 0.5rem 0 0 0;'>Monitor food inventory and calculate nutritional requirements</p>
        </div>
    """, unsafe_allow_html=True)
    
    with st.form("food_nutrition_form"):
        col1, col2 = st.columns(2)
        with col1:
            diet_type = st.selectbox("Diet Type", 
                                    ["All", "CARNIVORE", "HERBIVORE", "OMNIVORE"])
        with col2:
            days_ahead = st.number_input("Forecast Days", min_value=1, max_value=30, value=7)
        
        submitted = st.form_submit_button("Generate Report")
            
    if submitted:
        with st.spinner("Calculating food requirements..."):
            diet_param = None if diet_type == "All" else diet_type
            data = db.report_food_nutrition_management(diet_param, days_ahead)
        
        if data:
            columns = [
                "Food ID", "Food Name", "Category", "Current Stock (kg)",
                "Forecast Consumption (kg)", "Stock Balance (kg)", "Stock Status",
                "Order Quantity (kg)", "Est. Order Cost", "Days to Expiry",
                "Expiration Status", "Storage Location", "Supplier",
                "Unit Cost", "Category Critical Items", "Action Priority"
            ]
            df = pd.DataFrame(data, columns=columns)
            
            st.success(f"Analyzed {len(df)} food items!")
            
            critical_items = len(df[df['Stock Status'] == 'INSUFFICIENT - Order needed'])
            expired_items = len(df[df['Expiration Status'] == 'EXPIRED - DISPOSE'])
            low_stock = len(df[df['Stock Status'] == 'LOW - Monitor closely'])
            
            m1, m2, m3, m4 = st.columns(4)
            m1.metric("⚠️ Need to Order", critical_items)
            m2.metric("🗑️ Expired", expired_items)
            m3.metric("📉 Low Stock", low_stock)
            m4.metric("💰 Total Order Cost", f"${df['Est. Order Cost'].sum():.2f}")
            
            st.dataframe(df, use_container_width=True)
            
            col_chart1, col_chart2 = st.columns(2)
            
            with col_chart1:
                st.subheader("Stock Status Distribution")
                if not df.empty:
                    status_counts = df['Stock Status'].value_counts()
                    st.bar_chart(status_counts)
            
            with col_chart2:
                st.subheader("Expiration Status")
                if not df.empty:
                    exp_counts = df['Expiration Status'].value_counts()
                    st.bar_chart(exp_counts)
        else:
            st.info("No food inventory data available.")

def render_database_viewer(db: OracleConnection):
    st.markdown("""
        <div style='background: linear-gradient(135deg, #FF8C42 0%, #FF6B35 100%); 
                    padding: 2rem; border-radius: 10px; margin-bottom: 2rem;'>
            <h1 style='color: white; margin: 0;'>🗄️ Database Viewer</h1>
            <p style='color: white; margin: 0.5rem 0 0 0;'>Explore the raw data in database tables</p>
        </div>
    """, unsafe_allow_html=True)
    
    tables = db.get_all_tables()
    
    if tables:
        selected_table = st.selectbox("Select Table", tables)
        
        if selected_table:
            st.subheader(f"Table: {selected_table}")
            with st.spinner(f"Loading data from {selected_table}..."):
                data, columns = db.view_table_data(selected_table)
            
            if data:
                df = pd.DataFrame(data, columns=columns)
                st.dataframe(df, use_container_width=True)
                st.caption(f"Showing first {len(df)} rows.")
            else:
                st.info("Table is empty.")
    else:
        st.error("Could not retrieve table list. Check database connection.")

def main():
    with st.sidebar:
        st.markdown("""
            <div style='text-align: center; padding: 1rem; background-color: #FF8C42; border-radius: 10px; margin-bottom: 1rem;'>
                <h1 style='color: white; margin: 0;'>🦁 ZooManager</h1>
                <p style='color: white; margin: 0; font-style: italic;'>Zoo Ecosystem Management</p>
            </div>
        """, unsafe_allow_html=True)
        
        st.markdown("---")
        
        st.header("📍 Navigation")
        view_mode = st.radio("Select Mode", ["Reports", "Database Viewer"], index=0)
        
        st.markdown("---")

        report_type = None
        if view_mode == "Reports":
            st.subheader("📊 Reports")
            report_type = st.selectbox(
                "Choose Analysis",
                ["Animal Health Monitoring", "Habitat Capacity", "Food & Nutrition"]
            )
        elif view_mode == "Database Viewer":
            st.subheader("🗄️ Data Explorer")
            st.info("Direct access to raw database tables.")

        st.markdown("---")
        st.markdown("### 🔌 System Status")
        status_placeholder = st.empty()
        
        st.markdown("---")
        st.caption("© 2026 ZooManager Project")
    
    if view_mode == "Reports" and report_type == "Animal Health Monitoring":
        pass
    
    try:
        db = get_db_connection()
        status_placeholder.success("✅ Oracle DB Connected")
    except Exception as e:
        status_placeholder.error("❌ DB Connection Failed")
        st.error(f"Failed to connect to database: {e}")
        return

    if view_mode == "Reports":
        if report_type == "Animal Health Monitoring":
            render_animal_health_monitoring(db)
        elif report_type == "Habitat Capacity":
            render_habitat_capacity_analysis(db)
        elif report_type == "Food & Nutrition":
            render_food_nutrition_management(db)
            
    elif view_mode == "Database Viewer":
        render_database_viewer(db)

if __name__ == "__main__":
    main()
