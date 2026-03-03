<%-- 
    Document   : index
    Created on : Oct 10, 2017, 4:50:37 PM
    Author     : java3
--%>

<%@page import="cyber_policies.SQLconnection"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
﻿<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Fast Phrase Search for Encrypted Cloud</title>
        <!-- BOOTSTRAP STYLES-->
        <link href="assets/css/bootstrap.css" rel="stylesheet" />
        <!-- FONTAWESOME STYLES-->
        <link href="assets/css/font-awesome.css" rel="stylesheet" />
        <!-- CUSTOM STYLES-->
        <link href="assets/css/custom.css" rel="stylesheet" />
        <link href="css/style.css" rel="stylesheet" />
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/meyer-reset/2.0/reset.min.css">
            <link rel='stylesheet prefetch' href='https://code.ionicframework.com/ionicons/2.0.1/css/ionicons.min.css'>
                <!-- GOOGLE FONTS-->
                <link href='http://fonts.googleapis.com/css?family=Open+Sans' rel='stylesheet' type='text/css' />
                <link href="assets/js/dataTables/dataTables.bootstrap.css" rel="stylesheet" />
                </head>
                <body>
                    <div id="wrapper">
                        <nav class="navbar navbar-default navbar-cls-top " role="navigation" style="margin-bottom: 0">
                            <div class="navbar-header">
                                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target=".sidebar-collapse">
                                    <span class="sr-only">Toggle navigation</span>
                                    <span class="icon-bar"></span>
                                    <span class="icon-bar"></span>
                                    <span class="icon-bar"></span>
                                </button>
                                <a class="navbar-brand" href="DO_home.jsp">Fast Phrase Search</a> 
                            </div>
                        </nav>   
                        <!-- /. NAV TOP  -->
                        <%
                            String uid = (String)session.getAttribute("uid");
                            String doname = (String)session.getAttribute("uname");
                        %>
                        <!-- /. NAV TOP  -->
                        <nav class="navbar-default navbar-side" role="navigation">
                            <div class="sidebar-collapse">
                                <ul class="nav" id="main-menu">
                                    <li class="text-center">
                                        <img src="pic1.jsp?uid=<%=uid%>" class="user-image img-responsive"/>
                                        <h1 style="color: white; font-size: 20px;"><%=doname%></h1>
                                    </li>		
                                    <li>
                                        <a  href="DU_home.jsp"><i class="fa fa-home fa-1x"></i>Insurance Agents</a>
                                    </li>
                                    <li>
                                        <a  href="DU_search.jsp"><i class="fa fa-user fa-1x"></i>Search</a>
                                    </li>
                                    <li>
                                        <a  href="requested_file.jsp"><i class="fa fa-files-o fa-1x"></i>Requested Files</a>
                                    </li>
                                    <li  >
                                        <a  href="index.jsp"><i class="fa fa-sign-out fa-1x"></i>Logout</a>
                                    </li>		
                                </ul>
                            </div>    
                        </nav>  
                         <%
                         
                    String dkey = request.getParameter("decrypt_key");
                    System.out.println("-----------------------------> dkey :" + dkey + uid);

                    Connection con = SQLconnection.getconnection();
                    Statement st = con.createStatement();
                    Connection con1 = SQLconnection.getconnection();
                    Connection con2 = SQLconnection.getconnection();
                    Statement st1 = con1.createStatement();
                    Statement st2 = con2.createStatement();

                    try {
                        ResultSet rs = st.executeQuery("SELECT * FROM files where dkey='" + dkey + "'");
                        if (rs.next()) {
                            String iid= rs.getString("id");
                           
                            session.setAttribute("filename", rs.getString("filename"));
                %>
                        <!-- /. NAV SIDE  -->
                        <div id="page-wrapper" style="background-color: #46b8da" >
                            <div id="page-inner">
                                <div class="row">
                                    <div class="col-md-12">

                                    </div>
                                </div> <!-- /. PAGE INNER  -->
                                <h1 style="font-size: 20px"><strong>Download Page</strong></h1><br>
                                    <div class="form-group has-success">
                                            <label class="control-label" for="inputSuccess">Input with success</label>
                                            <input type="text" class="form-control" id="inputSuccess" value="<%=rs.getString("filename")%>">
                                        </div>
                                        <div class="form-group has-success">
                                            <label>Decrypted Content</label>
                                            <textarea class="form-control" rows="11"><%=rs.getString("conn")%></textarea>
                                        </div>
                                            <center> <button><a href="Download?id=<%=iid%>" class="btn bg-color-green">Download</a></button></center>
                            </div>   <!-- /. PAGE WRAPPER  -->
                        </div>
                        <%
                    } else {
                                response.sendRedirect("Download.jsp?msgg=failed");
                            }


                } catch (Exception ex) {
                    ex.printStackTrace();
                }

            %>          
                        <!-- /. WRAPPER  -->
                        <!-- SCRIPTS -AT THE BOTOM TO REDUCE THE LOAD TIME-->
                        <!-- JQUERY SCRIPTS -->
                        <script src="assets/js/jquery-1.10.2.js"></script>
                        <!-- BOOTSTRAP SCRIPTS -->
                        <script src="assets/js/bootstrap.min.js"></script>
                        <!-- METISMENU SCRIPTS -->
                        <script src="assets/js/jquery.metisMenu.js"></script>

                        <script src="assets/js/dataTables/jquery.dataTables.js"></script>
                        <script src="assets/js/dataTables/dataTables.bootstrap.js"></script>
                        <!-- CUSTOM SCRIPTS -->
                        <script src="assets/js/custom.js"></script>
                        <script src="assets/js/slider.js"></script>
                </body>
                </html>
