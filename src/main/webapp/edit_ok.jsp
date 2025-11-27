<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.exmaple.dao.BoardDAO"%>

<% request.setCharacterEncoding("utf-8"); %>
<jsp:useBean id="u" class="com.exmaple.bean.BoardVO" />
<jsp:setProperty property="*" name="u"/>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    BoardDAO dao = new BoardDAO();
    int result = dao.updateBoard(u, id);
    String msg = (result == 1 ? "데이터 업데이트 성공" : "[에러] 데이터 업데이트 실패");
%>

<script>
    alert('<%=msg%>');
    location.href='list.jsp';
</script>