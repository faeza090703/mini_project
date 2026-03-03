<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String fid = request.getParameter("id");
    Connection con = SQLconnection.getconnection();
    Statement st = con.createStatement();
try {
  int i= st.executeUpdate(" DELETE from files where id='"+fid+"' ");
    if(i!=0) {
        response.sendRedirect("myfiles.jsp?msg=File Deleted Successfully");
        
    }
       else{
       response.sendRedirect("myfiles.jsp?msg=Failed");
       }
  
} catch(Exception ex) {
    ex.printStackTrace();
}
%>