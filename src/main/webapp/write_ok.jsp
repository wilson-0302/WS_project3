<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@page import="com.exmaple.dao.BoardDAO"%>
<%@ page import="com.exmaple.common.FileUpload" %>
<%@ page import="com.exmaple.bean.BoardVO" %>

<% request.setCharacterEncoding("utf-8"); %>
<%--<jsp:useBean id="u" class="com.exmaple.bean.BoardVO" />--%>
<%--<jsp:setProperty property="*" name="u"/>--%>

<%
    FileUpload file = new FileUpload();
    BoardVO board = file.uploadFile(request);
    BoardDAO dao = new BoardDAO();
    int result = dao.insertBoard(board);

//    BoardVO vo = fileUpload.uploadFile(request);
//    BoardDAO daozz = new BoardDAO();
//    int resultzz = dao.insertBoard(u);
    String msg = (result == 1 ? "데이터 추가 성공" : "[에러] 데이터 추가 실패");
%>

<script>
    alert('<%=msg%>');
    location.href='list.jsp';
</script>