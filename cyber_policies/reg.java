/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package cyber_policies;

import java.awt.Image;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Random;
import javax.imageio.ImageIO;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

/**
 *
 * @author java3
 */
@WebServlet("/reg")
@MultipartConfig(maxFileSize = 16177215)
public class reg extends HttpServlet {

   private String dbURL = "jdbc:mysql://localhost:3306/fast_phrase";
    private String dbUser = "root";
    private String dbPass = "";
    private SimpleDateFormat format;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(true);
        
        String name = request.getParameter("name");
        String mail = request.getParameter("email");
        String pass = request.getParameter("password");
        String dob = request.getParameter("dob");
        //String language = request.getParameter("language");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String otp = "waiting";

        System.out.println("name" + name + "password" + pass  +address + "mail" + mail + "dob" + dob + "cell" + phone);
        InputStream inputStream = null;
        Part filePart = request.getPart("dpic");
        if (filePart != null) {
            System.out.println(filePart.getName());
            System.out.println(filePart.getSize());
            System.out.println(filePart.getContentType());
            inputStream = filePart.getInputStream();
        }
        Connection conn = null;
        String message  = null;
        try {

            DriverManager.registerDriver(new com.mysql.jdbc.Driver());
            conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

            String sql = "insert into reg(name, email, pass, dob, address, phone, photo,otp) values (?, ?, ?, ?, ?, ?, ?,?)";
            PreparedStatement statement = conn.prepareStatement(sql);
            statement.setString(1, name);
            statement.setString(2, mail);
            statement.setString(3, pass);
            statement.setString(4, dob);
            statement.setString(5, address);
          // statement.setString(6, language);
            statement.setString(6, phone);


            if (inputStream != null) {
                statement.setBlob(7, inputStream);
            }
            statement.setString(8, otp);
            int row = statement.executeUpdate();
            if (row > 0) {

                response.sendRedirect("DO_login.jsp?msg=Registration Success");
            } else {
                response.sendRedirect("DO_login.jsp?msg=Registration Failed");
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }
}