<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String name = request.getParameter("email");
    String pass = request.getParameter("password");
    System.out.println("Check User name And Password : " + name + pass);
    Connection con = SQLconnection.getconnection();
    Statement st = con.createStatement();
    try {
        ResultSet rs = st.executeQuery("SELECT * FROM du_details where email='" + name + "' AND pass='" + pass+ "'" );
        if (rs.next()) {
          session.setAttribute("uid", rs.getString("id"));
          session.setAttribute("umail", rs.getString("email"));
          session.setAttribute("uname", rs.getString("name"));
                response.sendRedirect("DU_home.jsp?success");
            }else{
                response.sendRedirect("DU_login.jsp?authentication_Failed");
            }
        
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>