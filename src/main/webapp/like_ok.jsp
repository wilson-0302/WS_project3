<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.exmaple.dao.BoardDAO" %>

<%
    request.setCharacterEncoding("utf-8");

    int id = Integer.parseInt(request.getParameter("id"));

    BoardDAO dao = new BoardDAO();
    dao.updateLike(id);
%>

<script>
    location.href = "view.jsp?id=<%= id %>";
</script>
