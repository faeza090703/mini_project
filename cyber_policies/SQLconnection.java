/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package cyber_policies;

/**
 *
 * @author java3
 */
import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author java3
 */
public class SQLconnection {
    
static Connection con;

    
    /**
     *
     * @return
     */
    public static Connection getconnection() {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/cyber_insurance", "root", "");
        } catch (Exception e) {
        }
        return con;
    }
}

