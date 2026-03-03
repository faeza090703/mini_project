<%@page import="cyber_policies.Mail"%>
<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%
String fid=request.getParameter("fid");
String time=request.getParameter("time");
String mail=request.getParameter("mail");

Connection con = null;
    Statement st = null;
    Statement st1 = null;
    Connection conn = SQLconnection.getconnection();
    Statement sto = conn.createStatement();
    st = conn.createStatement();
    
    try {                       
            int i = sto.executeUpdate("update request set status='Approved' where fid='" + fid + "' AND time='"+time+"'" );
           System.out.println("test print==" +fid);
            if (i != 0) {
                ResultSet rs = st.executeQuery(" SELECT * from files where id = '"+fid+"' ");
               if(rs.next()){
                    String dkey = rs.getString("dkey");
                    String msggg="Decryption->>: "+dkey;                   
                 Mail ma= new Mail();
            ma.secretMail(msggg,"Downloadkey",mail);          
            String msg= "File Download Key:"+msggg;                         
                System.out.println("success");
                System.out.println("success");
                response.sendRedirect("Approval.jsp?msg=RequestGranted");
            } else {
               
                System.out.println("failed");
                response.sendRedirect("Approval.jsp?msg=Failed");
                 }
                       }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>