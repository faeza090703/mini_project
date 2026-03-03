<%-- 
    Document   : index
    Created on : Oct 10, 2017, 4:50:37 PM
    Author     : java3
--%>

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
                        <nav class="navbar-default navbar-side" role="navigation">
                            <div class="sidebar-collapse">
                                <ul class="nav" id="main-menu">
                                    <li class="text-center">
                                        <img src="img/logo.png" class="user-image img-responsive"/>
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
                        <!-- /. NAV SIDE  -->
                        <div id="page-wrapper" style="background-color: #46b8da" >
                            <div id="page-inner"  >
                                <div class="row">
                                    <div class="col-md-10" style="">
                                         <form action="download1.jsp" method="get">
                                             <br>
                                             <br>
                                             <br>
                                             <br>
                                             <br>
                                             <br>
                                               <center><h1><strong>Enter The DECRYPTION key</strong></h1>
                                                   <br>
                                                   <br>
                                                   <div class="form-group input-group">
                                                    <input type="text" class="form-control" placeholder="decrypt key" name="decrypt_key" style="width: 400px">
                                                </div>
                                                <button  class="btn btn-success btn-lg">Verify</button></center>
                                            </form>

                                    </div>
                                </div> <!-- /. PAGE INNER  -->

                            </div>
                            <!-- /. PAGE WRAPPER  -->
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
                        <script src='https://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js'></script>
                        <script src='http://cdnjs.cloudflare.com/ajax/libs/jquery/2.2.2/jquery.min.js'></script>
                        <script src="js/search.js"></script>
                </body>
                </html>