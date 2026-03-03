<%-- 
    Document   : index
    Created on : Oct 10, 2017, 4:50:37 PM
    Author     : java3
--%>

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
                <a class="navbar-brand" href="index.jsp">Fast Phrase Search</a> 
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
                        <a  href="index.jsp"><i class="fa fa-home fa-1x"></i>Home</a>
                    </li>
                      <li>
                        <a  href="DO_login.jsp"><i class="fa fa-desktop fa-1x"></i>Insurer </a>
                    </li>
                    <li>
                        <a  href="DU_login.jsp"><i class="fa fa-user fa-1x"></i>Insurance Agents</a>
                    </li>
						   <li  >
                        <a  href="cloud.jsp"><i class="fa fa-cloud fa-1x"></i>Admin</a>
                    </li>		
                </ul>
               
            </div>
            
        </nav>  
        <!-- /. NAV SIDE  -->
        <div id="page-wrapper" style="background-color: #46b8da" >
            <div id="page-inner">
                
                <h1><b>Insurance Agents Login</b></h1>
                <center><form action="Du_login1.jsp" method="get">
                    <div class="form-group">
                        <label>Enter Your Email</label>
                        <input class="form-control" type="email" placeholder="Enter Email" name="email" style="width: 400px" />
                    </div>
                    <div class="form-group">
                        <label>Enter Your Password</label>
                        <input class="form-control" type="password" placeholder="Enter Password" name="password" style="width: 400px" />
                    </div>
                        <button type="submit" class="btn btn-primary">Login</button>
                </form>
                    <div class="panel panel-default">
                        <div class="panel-heading">
                        </div>
                        <div class="panel-body">
                            <button class="btn btn-success btn-lg" data-toggle="modal" data-target="#myModal">
                              Click  here for NEW USER
                            </button>
                            <div class="modal fade" id="myModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel" aria-hidden="true">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <form action="reg1" method="post" enctype="multipart/form-data">
                                        <div class="modal-header">
                                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                                            <h4 class="modal-title" id="myModalLabel">Insurance Agents Registration</h4>
                                        </div>
                                        <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Username</span>
                                                <input type="text" class="form-control" placeholder="Username" name="name" />
                                            </div>
                                        </div>
                                            <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Upload DP</span>
                                                <input type="file" class="form-control" placeholder="Upload DP" name="dpic" />
                                            </div>
                                        </div>
                                            
                                        <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Email</span>
                                                <input type="email" class="form-control" placeholder="Email" name="email" />
                                            </div>
                                        </div>
                                        <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Password</span>
                                                <input type="password" class="form-control" placeholder="Password" name="password" />
                                            </div>
                                        </div>
                                        <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Date Of Birth</span>
                                                <input type="date" class="form-control" placeholder="Date Of Birth" name="dob"/>
                                            </div>
                                        </div>
                                        <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Address</span>
                                                <textarea class="form-control" placeholder="Address" name="address" ></textarea>
                                            </div>
                                        </div>
                                        <div class="modal-body">
                                            <div class="form-group input-group">
                                                <span class="input-group-addon">Phone Number</span>
                                                <input type="text" class="form-control" placeholder="Phone Number" name="phone"  />
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                                            <button type="submit" class="btn btn-primary">Sign Up</button>
                                        </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
</center>
                <div class="row">
                    <div class="col-md-12">
                        
</div>
</div>
             <!-- /. PAGE INNER  -->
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
    
   
</body>
</html>
