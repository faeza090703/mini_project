<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.DateFormat"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%
    String fid = request.getParameter("fid");
    String uid = (String)session.getAttribute("uid");
    String uname = (String)session.getAttribute("uname");
    String mail = (String)session.getAttribute("umail");
    System.out.println(" \n id :" + fid + "\n uid:" +uid);
    Connection con = SQLconnection.getconnection();
    Statement st = con.createStatement();
    Statement st1 = con.createStatement();
    try {
        ResultSet rs = st.executeQuery("Select * from files where id ='" + fid + "' ");
        if (rs.next()) {
            String fname = rs.getString("filename");
            String doid = rs.getString("doid");
            
            DateFormat dateFormat = new SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
            Date date = new Date();
            String time = dateFormat.format(date);
            System.out.println("Date and Time : " + time);
            int i = st1.executeUpdate("INSERT into request(filename, time, uid, uname, status, fid, doid, umail) values('" + fname + "','" + time + "','" + uid + "','" + uname + "','waiting','" + fid + "', '" + doid+ "','" + mail+ "')");
            if (i != 0) {
                response.sendRedirect("searched_files.jsp?msg=requestsent");
            }
        } else {
            response.sendRedirect("searched_files.jsp?requestfailed");
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>