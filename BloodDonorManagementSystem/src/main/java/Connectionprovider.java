import java.sql.Connection;
import java.sql.DriverManager;
import javax.swing.JOptionPane;

public class Connectionprovider {
    public static Connection getCon() {
        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to your database
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bdms", // <-- change to your DB name
                "root",                                   // <-- your MySQL username
                "123456"                            // <-- your MySQL password
            );

            return con;
        } catch (Exception e) {
            JOptionPane.showMessageDialog(null, e);
        }
        return null;
    }

}