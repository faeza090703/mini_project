<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String fid = request.getParameter("fid");
    Connection con = SQLconnection.getconnection();
    Statement st = con.createStatement();
try {
  int i= st.executeUpdate(" Update request set status='Rejected' where id='"+fid+"' ");
    if(i!=0) {
        response.sendRedirect("Approval.jsp?msg=File Deleted Successfully");
        
    }
       else{
       response.sendRedirect("Approval.jsp?msg=Failed");
       }
  
} catch(Exception ex) {
    ex.printStackTrace();
}
%>