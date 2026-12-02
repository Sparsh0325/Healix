package sparsh.javaee.healix;

import java.sql.Connection;
import java.sql.DriverManager;

public class MyLib {

    public Connection db_connect() {
        try {
            String url = System.getenv("HEALIX_DB_URL");
            String user = System.getenv("HEALIX_DB_USER");
            String password = System.getenv("HEALIX_DB_PASSWORD");

            if (url == null || user == null || password == null) {
                throw new IllegalStateException(
                        "Set HEALIX_DB_URL, HEALIX_DB_USER, and HEALIX_DB_PASSWORD first."
                );
            }

            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}