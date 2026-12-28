import psycopg2

def connect(connection_parameters):
    return pymysql.connect(**connection_parameters)

def build_incremental_query(table, column_insert, column_update, dtini, dtfim):
    if column_update:
        return f"""
            SELECT *, COALESCE(STR_TO_DATE({column_update}, '%Y-%m-%d %H:%i:%s'),
                               STR_TO_DATE({column_insert}, '%Y-%m-%d %H:%i:%s')) AS reference_date
            FROM {table}
            WHERE 
              ({column_insert} > '{dtini}' AND {column_insert} <= '{dtfim}')
           OR 
              ({column_update} > '{dtini}' AND {column_update} <= '{dtfim}')
            ORDER BY reference_date DESC
        """
    return f"""
        SELECT *, {column_insert} AS reference_date
        FROM {table}
        WHERE {column_insert} > '{dtini}' AND {column_insert} <= '{dtfim}'
        ORDER BY reference_date DESC
    """

def build_full_query(table):
    return f"SELECT * FROM {table}"
