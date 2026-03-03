<%-- 
    Document   : search
    Created on : Oct 14, 2017, 11:07:03 AM
    Author     : java3
--%>
<%@page import="cyber_policies.SQLconnection"%>
<%@page import="cyber_policies.TDES"%>
<%@page import="cyber_policies.Encryption"%>
<%@page import="javax.crypto.SecretKey"%>
<%@page import="javax.crypto.KeyGenerator"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String kword = request.getParameter("keyword");
    String keyword1 = kword.toLowerCase();
    TDES tdes2 = new TDES();
    String encryptedtext = tdes2.encrypt(keyword1);
    int hashkey = encryptedtext.hashCode();

    System.out.println("+++++++++++++++++++++++++++" + kword);
    System.out.println("+++++++++++++++++++++++++++" + keyword1);
    System.out.println("+++++++++++++++++++++++++++" + hashkey);
    Connection con = SQLconnection.getconnection();
    Statement st = con.createStatement();
    try {
        ResultSet rs = st.executeQuery("select * from files where key_hash  LIKE '%" + hashkey + "%' OR key_hash2  LIKE '%" + hashkey + "%' OR key_hash3  LIKE '%" + hashkey + "%' ");
        if (rs.next()) {
            response.sendRedirect("searched_files.jsp?" + hashkey);
        } else {
            response.sendRedirect("DU_search.jsp?msg=Please Try different keyword");
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>