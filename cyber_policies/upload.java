/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package cyber_policies;

import com.oreilly.servlet.MultipartRequest;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.Statement;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Random;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author java3
 */
@WebServlet("/upload")
public class upload extends HttpServlet {

    /**
     * Processes requests for both HTTP
     * <code>GET</code> and
     * <code>POST</code> methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    File file;
    final String filepath = "D:/";

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            MultipartRequest m = new MultipartRequest(request, filepath);
            String fname = m.getParameter("fname");
            String Des = m.getParameter("keyword1");
            String Des1=null;
            String Des2=null;
            if(Des.equalsIgnoreCase("Network")) {
            	Des1="malicious";
            	Des2="intrusion";
            }else if(Des.equalsIgnoreCase("Airline")) {
            	Des1="aviation";
            	Des2="filghts";
            }else if(Des.equalsIgnoreCase("Social")) {
            	Des1="cyber";
            	Des2="fraud";
            }
            
            String hash2 = Des.toLowerCase();
             
            
            String hash3 = Des1.toLowerCase(); 
            
            
            String hash4 = Des2.toLowerCase(); 
            File file = m.getFile("data");
            String filename = file.getName().toLowerCase();

            Connection con = SQLconnection.getconnection();

            BufferedReader br = new BufferedReader(new FileReader(filepath + filename));
            StringBuffer sb = new StringBuffer();
            String temp = null;

            while ((temp = br.readLine()) != null) {
                sb.append(temp);
            }

            KeyGenerator Attrib_key = KeyGenerator.getInstance("AES");
            Attrib_key.init(128);
            SecretKey secretKey = Attrib_key.generateKey();
            System.out.println("++++++++ key:"   + secretKey);
            Encryption e = new Encryption();
            String encryptedtext = e.encrypt(sb.toString(), secretKey);
            //storing encrypted file
            FileWriter fw = new FileWriter(file);
            fw.write(encryptedtext);
            int hash1 =encryptedtext.hashCode();
            fw.close();
            byte[] b = secretKey.getEncoded();
            String Dkey = java.util.Base64.getEncoder().encode(b).toString();
             TDES tdes = new TDES();
            String hash21 = tdes.encrypt(hash2);
            TDES tdes1 = new TDES();
            String hash31 = tdes1.encrypt(hash3);
           TDES tdes2 = new TDES();
            String hash41 = tdes2.encrypt(hash4);
            
            int key_hash=hash21.hashCode();
            int key_hash1=hash31.hashCode();
            int key_hash2=hash41.hashCode();
            System.out.println("converted secretkey to string:" + Dkey);
            System.out.println("key hash" + key_hash);
            System.out.println("key hash" + fname);
            System.out.println("key hash" + Des);
            System.out.println("key hash" + key_hash);
            System.out.println("key hash" + key_hash1);
            System.out.println("key hash" + key_hash2);

            HttpSession user = request.getSession(true);
            String doname = user.getAttribute("doname").toString();
            String doid = user.getAttribute("uid").toString();

            DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
            Date date = new Date();
            String time = dateFormat.format(date);
            System.out.println("current Date " + time);

            //boolean status = new FTPcon().upload(file);
            boolean status = true;

            if (status) {

                Statement st = con.createStatement();
                int i = st.executeUpdate("insert into files(doname, doid, filename, keyword, enc_con, enc_hash, key_hash, time, conn, dkey, getfname,keyword2,keyword3,key_hash2,key_hash3)values('" + doname + "','" + doid + "','" + fname + "','" + Des + "','" + encryptedtext + "','" + hash1+ "','" + key_hash + "','" + time + "','" +sb.toString()+ "','" + Dkey + "','" + filename + "','" +  
                        Des1+ "','" + Des2 + "','" + key_hash1 + "','" + key_hash2 + "') ");
                if (i != 0) {
                    response.sendRedirect("upload.jsp?msg=File uploded Successfully");

                } else {
                    System.out.println("Error in SQL Syntex");
                }
            } 
        } catch (Exception e) {
            out.println(e);
        } finally {
            out.close();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP
     * <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP
     * <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
}
