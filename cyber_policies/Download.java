/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package cyber_policies;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cyber_policies.SQLconnection;

/**
 *
 * @author IBN33
 */
@WebServlet("/Download")
public class Download extends HttpServlet {

    private static Connection getConnection() {
        throw new UnsupportedOperationException("Not yet implemented");
    }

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
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {

            String id = request.getParameter("id");
            System.out.println("Fileid==="+id);
            HttpSession user = request.getSession();
             String uid = user.getAttribute("uid").toString();
            String uname = user.getAttribute("uname").toString();
             String umail = user.getAttribute("umail").toString();



            Connection con = SQLconnection.getconnection();
            Statement st1 = con.createStatement();
            Statement st = con.createStatement();

            ResultSet rt = st.executeQuery("select * from files where id = '" +id + "' ");
            if (rt.next()) {
                String doid = rt.getString("doid");
                String filename = rt.getString("filename");
                String doname = rt.getString("doname");
                String fid = rt.getString("id");
                String file= rt.getString("conn");
                System.out.println("download uid uname fid== " + file + fid);
                String is = file;
               
                
                response.setHeader("Content-Disposition", "attachment;filename=\"" + filename +".txt"+ "\"");
                out.write(is.toString());
                out.close();
                int i = st1.executeUpdate("insert into download (uid, uname, filename, time , fid , doname ,doid)values('" + uid  + "','" + uname + "','" + filename + "',now(),'" + fid + "','" + doname + "','" + doid + "')");

                if (i != 0) {
                    // response.sendRedirect("download.jsp");
                } else {
                    System.out.println("error  while updating information...");
                }
            } else {
                System.out.println("file not found...");
            }
        } catch (Exception e) {
           e.printStackTrace();
        } finally {
            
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