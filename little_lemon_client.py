import mysql.connector
from mysql.connector.pooling import MySQLConnectionPool
from mysql.connector import Error

def execute_procedures():
    print("================================")
    print(" LITTLE LEMON SALES REPORT CLIENT")
    print("================================\n")

    dbconfig = {
        "host": "localhost",
        "user": "root",
        "password": "password",
        "database": "little_lemon"
    }

    try:
        # Create Connection Pool
        print("Initializing connection pool...")
        pool = MySQLConnectionPool(
            pool_name="little_lemon_pool",
            pool_size=2,
            **dbconfig
        )
        print("Connection pool created successfully.\n")

        # Get connection
        connection = pool.get_connection()
        cursor = connection.cursor()

        # ----------------------------------------------------
        # 1. GetMaxQuantity()
        print("--- Testing GetMaxQuantity() ---")
        cursor.callproc("GetMaxQuantity")
        for result in cursor.stored_results():
            print(result.fetchall())
        print()

        # ----------------------------------------------------
        # 2. ManageBooking()
        print("--- Testing ManageBooking() ---")
        # Check an existing booking (e.g., 2022-10-10, Table 1)
        cursor.callproc("ManageBooking", ("2022-10-10", 1))
        for result in cursor.stored_results():
            print(result.fetchall())
        
        # Check an available booking (e.g., 2022-10-10, Table 5)
        cursor.callproc("ManageBooking", ("2022-10-10", 5))
        for result in cursor.stored_results():
            print(result.fetchall())
        print()

        # ----------------------------------------------------
        # 3. AddBooking()
        print("--- Testing AddBooking() ---")
        cursor.callproc("AddBooking", (99, 5, "John", "Doe", "2022-10-10", 1))
        for result in cursor.stored_results():
            print(result.fetchall())
        connection.commit()
        print("Booking added.\n")

        # ----------------------------------------------------
        # 4. UpdateBooking()
        print("--- Testing UpdateBooking() ---")
        cursor.callproc("UpdateBooking", (99, "2022-10-12"))
        for result in cursor.stored_results():
            print(result.fetchall())
        connection.commit()
        print("Booking updated.\n")

        # ----------------------------------------------------
        # 5. CancelBooking()
        print("--- Testing CancelBooking() ---")
        cursor.callproc("CancelBooking", (99,))
        for result in cursor.stored_results():
            print(result.fetchall())
        connection.commit()
        print("Booking cancelled.\n")

    except Error as e:
        print("Error executing procedure:", e)
    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed.")

if __name__ == "__main__":
    execute_procedures()
