import cx_Oracle

class OracleConnection:
    def __init__(self, host, port, schema, username, password):
        self.host = host
        self.port = port
        self.schema = schema
        self.username = username
        self.password = password
        self.db = None
        self.cursor = None

    def openConnection(self):
        try:
            dsn_tns = cx_Oracle.makedsn(host=self.host, port=self.port, service_name=self.schema)
            self.db = cx_Oracle.connect(self.username, self.password, dsn_tns)
            self.cursor = self.db.cursor()
            print("Connection open!")
        except Exception as e:
            print("Connection not open!")
            print(e)

    def closeConnection(self):
        try:
            if self.cursor:
                self.cursor.close()
            if self.db:
                self.db.close()
            print("Connection close!")
        except Exception as e:
            print("Connection not closed!")
            print(e)

    def report_animal_health_monitoring(self, species_id=None, health_status=None, start_date=None, end_date=None):
        """
        Calls the stored procedure report_animal_health_monitoring
        Returns health records for animals with filters
        """
        try:
            out_cursor = self.cursor.var(cx_Oracle.CURSOR)
            
            self.cursor.callproc("report_animal_health_monitoring", 
                               [species_id, health_status, start_date, end_date, out_cursor])
            
            return out_cursor.getvalue()
                
        except Exception as e:
            print("Error executing report_animal_health_monitoring:")
            print(e)
            return []

    def report_habitat_capacity_analysis(self, habitat_id=None, min_occupancy_pct=0):
        """
        Calls the stored procedure report_habitat_capacity_analysis
        Analyzes habitat occupancy and species compatibility
        """
        try:
            out_cursor = self.cursor.var(cx_Oracle.CURSOR)
            
            self.cursor.callproc("report_habitat_capacity_analysis", 
                               [habitat_id, min_occupancy_pct, out_cursor])
            
            return out_cursor.getvalue()
                
        except Exception as e:
            print("Error executing report_habitat_capacity_analysis:")
            print(e)
            return []

    def report_food_nutrition_management(self, diet_type=None, days_ahead=7):
        """
        Calls the stored procedure report_food_nutrition_management
        Advanced food inventory analysis with nutrition calculation
        """
        try:
            out_cursor = self.cursor.var(cx_Oracle.CURSOR)
            
            self.cursor.callproc("report_food_nutrition_management", 
                               [diet_type, days_ahead, out_cursor])
            
            return out_cursor.getvalue()
        except Exception as e:
            print("Error executing report_food_nutrition_management:")
            print(e)
            return []

    def get_all_tables(self):
        """
        Calls the stored procedure get_all_tables
        """
        try:
            out_cursor = self.cursor.var(cx_Oracle.CURSOR)
            self.cursor.callproc("get_all_tables", [out_cursor])
            return [row[0] for row in out_cursor.getvalue()]
        except Exception as e:
            print("Error executing get_all_tables:")
            print(e)
            return []

    def view_table_data(self, table_name):
        """
        Calls the stored procedure view_table_data
        """
        try:
            out_cursor = self.cursor.var(cx_Oracle.CURSOR)
            self.cursor.callproc("view_table_data", [table_name, out_cursor])
            
            cursor_obj = out_cursor.getvalue()
            
            columns = [col[0] for col in cursor_obj.description]
            data = cursor_obj.fetchall()
            
            return data, columns
        except Exception as e:
            print(f"Error executing view_table_data for {table_name}:")
            print(e)
            return [], []
