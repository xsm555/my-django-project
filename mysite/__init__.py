import pymysql
pymysql.install_as_MySQLdb()
# 这行代码告诉 Django：“虽然我没装 mysqlclient，但我用 pymysql 来代替它，请把我当成 MySQL 驱动看待”。