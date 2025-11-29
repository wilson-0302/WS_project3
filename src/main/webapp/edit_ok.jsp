<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.exmaple.dao.BoardDAO"%>
<%@ page import="com.exmaple.common.FileUpload" %>
<%@ page import="com.exmaple.bean.BoardVO" %>

<% request.setCharacterEncoding("utf-8"); %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    FileUpload file = new FileUpload();
    BoardVO board = file.uploadFile(request);
    BoardDAO dao = new BoardDAO();

    int result = dao.updateBoard(board, id);

    String msg = (result == 1 ? "데이터 업데이트 성공" : "[에러] 데이터 업데이트 실패");
%>

<script>
    alert('<%=msg%>');
    location.href='list.jsp';
</script>