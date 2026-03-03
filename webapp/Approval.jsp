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
                        <%
                            String uid = (String)session.getAttribute("uid");
                            String doname = (String)session.getAttribute("doname");
                        %>
                        <!-- /. NAV TOP  -->
                        <nav class="navbar-default navbar-side" role="navigation">
                            <div class="sidebar-collapse">
                                <ul class="nav" id="main-menu">
                                    <li class="text-center">
                                        <img src="pic.jsp?uid=<%=uid%>" class="user-image img-responsive"/>
                                        <h1 style="color: white; font-size: 20px;"><%=doname%></h1>
                                    </li>		
                                    <li>
                                        <a  href="DO_home.jsp"><i class="fa fa-home fa-1x"></i>insurer  Home</a>
                                    </li>
                                    <li>
                                        <a  href="upload.jsp"><i class="fa fa-user fa-1x"></i>Upload</a>
                                    </li>
                                    <li>
                                        <a  href="myfiles.jsp"><i class="fa fa-files-o fa-1x"></i>My Files</a>
                                    </li>
                                    <li>
                                        <a  href="Approval.jsp"><i class="fa fa-files-o fa-1x"></i>Risk Factor Request</a>
                                    </li>
                                    <li  >
                                        <a  href="index.jsp"><i class="fa fa-sign-out fa-1x"></i>Logout</a>
                                    </li>		
                                </ul>
                            </div>    
                        </nav>  
                        <!-- /. NAV SIDE  -->
                        <div id="page-wrapper" style="background-color: #46b8da" >
                            <div id="page-inner">
                                <div class="row">
                                    <div class="col-md-12">

                                    </div>
                                </div> <!-- /. PAGE INNER  -->
                                <h1><strong>Insurer  Home</strong></h1>
                                <div class="panel-body">
                                    <div class="table-responsive">
                                        <table class="table table-striped table-bordered table-hover" id="dataTables-example">
                                           <thead>
                                                <tr>
                                                    <th>File Name</th>
                                                    <th>User Name</th>
                                                    <th>User Mail</th>
                                                    <th>time</th>
                                                     <th>Status</th>
                                                    <th>Approve</th>
                                                    <th>Reject</th>
                                                </tr>
                                            </thead>
                                            <%
                                                String oid = (String)session.getAttribute("uid");
                                                Connection con = SQLconnection.getconnection();
                                                Statement st = con.createStatement();
                                                try {
                                                	String q="Select * from request where doid ='" +oid+ "'";
                                                	System.out.println(q);
                                                    ResultSet rs = st.executeQuery(q);
                                                    while (rs.next()) {
                                            %>
                                            <tbody>
                                                <tr class="odd gradeX">
                                                    <td><%=rs.getString("filename")%></td>
                                                    <td><%=rs.getString("uname")%></td>
                                                    <td><%=rs.getString("umail")%></td>
                                                    <td><%=rs.getString("time")%></td>
                                                    <td class="center"> <%=rs.getString("status")%> </td>
                                                    <td><i><a href="approve.jsp?fid=<%=rs.getString("fid")%>&time=<%=rs.getString("time")%>&mail=<%=rs.getString("umail")%>" class="btn btn-success btn-circle fa fa-check-circle fa-2x" style="color: white ; width: 40px; height: 40px"></a></i></td>
                                                    <td><i><a href="delete1.jsp?fid=<%=rs.getString("id")%>" class="btn btn-danger btn-circle fa fa-sign-out fa-2x " style="color: white; width: 40px; height: 40px"></a></i></td>
                                                </tr>
                                            </tbody>
                                            <%                                        }
                                                } catch (Exception ex) {
                                                    ex.printStackTrace();
                                                }

                                            %>
                                        </table>
                                    </div>
                                </div>
                            </div>   <!-- /. PAGE WRAPPER  -->
                        </div>
                        <!-- /. WRAPPER  -->
                        <!-- SCRIPTS -AT THE BOTOM TO REDUCE THE LOAD TIME-->
                        <!-- JQUERY SCRIPTS -->
                        <script src="assets/js/jquery-1.10.2.js"></script>
                        <!-- BOOTSTRAP SCRIPTS -->
                        <script src="assets/js/bootstrap.min.js"></script>
                        <!-- METISMENU SCRIPTS -->
                        <script src="assets/js/jquery.metisMenu.js"></script>
                        <!-- CUSTOM SCRIPTS -->
                        <script src="assets/js/custom.js"></script>
                        <script src="assets/js/slider.js"></script>
                        <script src="assets/js/dataTables/jquery.dataTables.js"></script>
                        <script src="assets/js/dataTables/dataTables.bootstrap.js"></script>
                        <script>
                            $(document).ready(function () {
                                $('#dataTables-example').dataTable();
                            });
                        </script>
                </body>
                </html>
