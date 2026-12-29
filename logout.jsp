<%
    session.invalidate(); // Isse user ka session khatam ho jayega
    response.sendRedirect("login.jsp"); // Wapas login page par bhej dega
%>