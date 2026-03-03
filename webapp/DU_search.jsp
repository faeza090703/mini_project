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
                <link href='https://fonts.googleapis.com/css?family=Roboto:400,500' rel='stylesheet' type='text/css'>
                    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/meyer-reset/2.0/reset.min.css">

                        <link rel='stylesheet prefetch' href='https://fonts.googleapis.com/css?family=Palanquin:400,100,200,300' >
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
                                                    <a  href="DU_search.jsp"><i class="fa fa-user fa-1x"></i>File Search</a>
                                                </li>
                                                <li>
                                                    <a  href="requested_file.jsp"><i class="fa fa-files-o fa-1x"></i>File Request</a>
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
                                                    <head>
                                                        <style>
                                                            body {
                                                                font-family: monospace;
                                                                color: #fff;
                                                                background-color: #004080;
                                                                background-image: linear-gradient(to bottom, #165696, #004080);
                                                                background-repeat: no-repeat;
                                                                margin: 0;
                                                            }

                                                            a {
                                                                color: inherit;
                                                                text-decoration: none;
                                                            }

                                                            .random {
                                                                margin: 2.5em;
                                                                display: flex;
                                                                color: #aaa;
                                                            }

                                                            .random a {
                                                                margin: auto;
                                                            }

                                                            .random a:hover {
                                                                color: #fff;
                                                            }

                                                            .inputWrap {
                                                                display: flex;
                                                                justify-content: center;
                                                                margin: 6em auto 2em;
                                                                max-width: 90%;
                                                            }

                                                            input {
                                                                margin-left: 2em;
                                                                font-family: monospace;
                                                                font-size: 2em;
                                                                color: #000;
                                                                background-color: #bce8f1;
                                                                padding: 0.5em;
                                                                border: none;
                                                                border-left: 3px solid #aaa;
                                                                max-width: 100%;
                                                            }

                                                            input:focus {
                                                                border-left: 3px solid #2d0877;
                                                                outline: none;
                                                            }

                                                            #search {
                                                                min-height: 51px;
                                                                width: 51px;
                                                                max-width: 95%;
                                                                margin: auto;
                                                                border-radius: 5em;
                                                                border: 4px solid salmon;
                                                            }

                                                            .expand {
                                                                animation: expand 1.5s infinite alternate;
                                                            }

                                                            #check {
                                                                display: flex;
                                                                position: relative;
                                                                margin-top: 7px;
                                                                margin-left: 7px;
                                                                height:31px;
                                                                width: 31px;
                                                                border: 0;
                                                                border-radius: 100%;
                                                                background-color: #ddd;
                                                            }

                                                            #mark1 {
                                                                height: 19px;
                                                                width: 3px;
                                                                background-color: #2eb82e;
                                                                margin: auto;
                                                                position: relative;
                                                                right: -3px;
                                                                transform: rotate(220deg);
                                                            }

                                                            #mark2{
                                                                height: 3px;
                                                                width: 11px;
                                                                background-color: #2eb82e;
                                                                position: absolute;
                                                            }

                                                            .spin1 {
                                                                animation: spin1 0.7s infinite alternate;
                                                            }

                                                            .spin2 {  
                                                                animation: spin2 0.7s infinite alternate;
                                                            }

                                                            @keyframes expand {
                                                                0%{
                                                                border-radius: 100%;
                                                            }
                                                            20% {
                                                                border-radius: 1em;
                                                                width: 51px;
                                                            }
                                                            50% {
                                                                border-radius: 1em;
                                                                width: 900px;
                                                                min-height: 51px;
                                                            }
                                                            100% {
                                                                border-radius: 1em;
                                                                width: 900px;
                                                                min-height: 1500px;
                                                            }
                                                            }

                                                            @keyframes spin1 {
                                                                100% {
                                                                height: 21px;
                                                                width: 3px;
                                                                background-color: #cc3300;
                                                                right: 0px;
                                                                transform: rotate(-45deg);
                                                            }
                                                            }

                                                            @keyframes spin2 {  
                                                                100% {
                                                                content: "";
                                                                height: 3px;
                                                                width: 21px;
                                                                background-color: #cc3300;
                                                                position: absolute;
                                                                margin-top: 9px;
                                                                margin-left: -9px;
                                                            }
                                                            }

                                                            .results {
                                                                display: none;
                                                            }

                                                            .resultBox h2 {
                                                                padding-left: 0.5em;
                                                            }

                                                            .resultBox p {
                                                                padding-left: 0.5em;
                                                            }

                                                            .resultBox {
                                                                padding: 0.25em 0;
                                                                margin-top: 2.5em;
                                                                margin-left: auto;
                                                                margin-right: auto;
                                                                width: 80%;
                                                                display: block;
                                                                border-left: 3px solid #aaa;
                                                            }

                                                            .resultBox:hover,
                                                            a:focus .resultBox{
                                                                border-left-color: #fff;
                                                                animation: colorFade 0.25s forwards;
                                                            }

                                                            @keyframes colorFade {
                                                                100% {
                                                                background-color: rgba(0,0,100,0.5);
                                                            }
                                                            }


                                                            @media(max-width: 480px) and (min-width: 1px){
                                                                body{font-size: small}
                                                            }
                                                        </style>
                                                    </head>
                                                    <body>
                                                        <form action="search.jsp" method="get">
                                                            <div class="inputWrap" >
                                                                <input autofocus placeholder="enter search query" name="keyword" required="">
                                                            </div>
                                                            <center> <button class="fa fa-search"  type="submit" style="background-color: #39b3d7; height: 30px; width: 60px">
                                                                </button></center>
                                                        </form>
                                                    </body>

                                                </div>
                                            </div> <!-- /. PAGE INNER  -->
                                            <h1><strong>Insurer  Home</strong></h1>

                                        </div>
                                        <!-- /. PAGE WRAPPER  -->
                                    </div>
                                    <script>
                                        $(document).ready(function(){
                                            var openFrame = false;
                                            $("#search").css("animation-play-state","paused");

                                            //event listeners to control css animations
                                            document.addEventListener("animationiteration",animEvent);
                                            function animEvent(event){
                                                if (event.target.id === "search"){
                                                    $("#search").css("animation-play-state","paused");
                                                    if (openFrame){
                                                        $(".results").css("display","initial");
                                                    }
                                                } else if (event.target.id === "mark1"){
                                                    $("#mark1, #mark2").css("animation-play-state","paused");
                                                }
                                            };

                                            //clicking the checkmark/x and pressing enter on the input do the same thing
                                            $("#check").click(function(){
                                                displayResults();
                                            });

                                            $("input").keydown(function(event){    
                                                if(event.which == 13){
                                                    displayResults();
                                                }
                                            });
                                    </script>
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
