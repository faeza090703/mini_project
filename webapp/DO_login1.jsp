<%-- 
    Document   : DO_login1
    Created on : Oct 11, 2017, 6:00:08 PM
    Author     : java3
--%>

<%@page import="cyber_policies.Mail"%>
<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.security.SecureRandom"%>
<%@page import="java.util.Random"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String mail = request.getParameter("email");
    String pass = request.getParameter("password");
    String status = null;
    System.out.println("Check User name And Password : " + mail + pass);
    Connection con = SQLconnection.getconnection();
    Statement st = con.createStatement();
     Statement sto = con.createStatement();
    try {
        ResultSet rs = st.executeQuery("SELECT * FROM reg where email='" + mail + "' AND pass='" + pass + "'");
        if (rs.next()) {
            session.setAttribute("doname", rs.getString("name"));
            session.setAttribute("mail", rs.getString("email"));
            session.setAttribute("uid", rs.getString("id"));
            
            Random RANDOM = new SecureRandom();
        int PASSWORD_LENGTH = 5;
        String letters = "0123456789";
        String otp = "";
        for (int i = 0; i < PASSWORD_LENGTH; i++) {
            int index = (int) (RANDOM.nextDouble() * letters.length());
            otp += letters.substring(index, index + 1);
        }
        String filekey = "" + otp;
         int i = sto.executeUpdate("update reg set otp="+otp+" where email='" +mail+"' " );
            String msggg = "Your 5 digit OTP : " +otp ;
            Mail ma = new Mail();
            //ma.secretMail(msggg, "Downloadkey", mail);
            String msg = "File Download Key:" + msggg;
            response.sendRedirect("DO_home.jsp?Msg=login Sucessfull");
        } else {
            response.sendRedirect("DO_login.jsp?Msg=Authentication_Failed");
        }

    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>