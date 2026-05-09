<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="jakarta.servlet.http.Cookie" %>

<html>
<head>
    <title>Session Management using Cookies</title>
</head>

<body>

<h2>Session Management using Cookies</h2>

<%
    String username = request.getParameter("usernm");

    Cookie[] cookies = request.getCookies();

    int visitCount = 0;

    if(cookies != null){

        for(Cookie cookie : cookies){

            if(cookie.getName().equals("visitCount")){

                visitCount =
                Integer.parseInt(cookie.getValue());
            }
        }
    }

    visitCount++;

    Cookie visitCookie =
    new Cookie("visitCount",
    String.valueOf(visitCount));

    visitCookie.setMaxAge(60*60*24);

    response.addCookie(visitCookie);
%>

<p>
Hello <%= username %>

You visited this page
<%= visitCount %> time(s)
</p>

<a href="CookiesDemo.jsp?usernm=<%= username %>">
Visit Again
</a>

</body>
</html>