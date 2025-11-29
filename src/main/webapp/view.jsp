<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.exmaple.dao.BoardDAO" %>
<%@ page import="com.exmaple.bean.BoardVO" %>

<%
    request.setCharacterEncoding("utf-8");

    int id = Integer.parseInt(request.getParameter("id"));

    BoardDAO dao = new BoardDAO();
    BoardVO vo = dao.viewBoard(id);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= vo.getTitle() %></title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- FontAwesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        @font-face {
            font-family: 'Hitech';
            src: url('https://cdn.jsdelivr.net/gh/projectnoonnu/noonfonts_2310-1@1.1/Hitech.woff2') format('woff2');
            font-weight: normal;
            font-style: normal;
        }

        body {
            font-family: 'Hitech', sans-serif !important;
            background: #f8fbfc;
            padding: 40px;
        }
        .card {
            border-radius: 16px;
        }
        .btn-custom {
            border: 1px solid #8ad7dd;
            color: #28a7af;
        }
        .btn-custom:hover {
            background: #28a7af;
            color: white;
        }
        a {
            text-decoration: none;
        }
        .heart {
            font-size : 20px;
            padding-right: 10px;
        }
        .content {
            white-space: pre;
            font-family: 'Hitech';
            font-size: 16px;
        }
    </style>

</head>
<body>

<jsp:include page="top.jsp" />

<div class="container">
    <h2 class="mb-4">상세보기</h2>

    <div class="card shadow-sm p-4">
        <h3 class="mb-3"><%= vo.getTitle() %></h3>
        <p class="text-muted mb-1">
            <b>작성자 :</b>
            <% if (vo.isAnonymous()) { %>
            익명
            <% } else { %>
            <%= vo.getWriter() %>
            <% } %>
        </p>
        <p class="text-muted mb-1"><b>작성일 :</b> <%= vo.getRegdate() %></p>
        <p class="text-muted mb-1"><b>좋아요 :</b> <%= vo.getLike() %></p>
        <p class="text-muted mb-3"><b>조회수 :</b> <%= vo.getCnt() %></p>

        <% if (vo.getFilename() != null) { %>
        <img src="<%= request.getContextPath() %>/upload/<%= vo.getFilename() %>"
             style="max-width: 400px; border-radius: 10px; margin-top: 20px;">
        <% } %>

        <hr>
        <div>
            <pre class="content"><%= vo.getContent() %></pre>
        </div>

        <hr>

        <div class="d-flex justify-content-between mt-4">
            <a href="list.jsp" class="btn btn-secondary">목록으로</a>
            <div>
                <a href="like_ok.jsp?id=<%= vo.getId() %>" class="heart">❤️</a>
                <a href="edit.jsp?id=<%= vo.getId() %>" class="btn btn-custom me-2">수정</a>
                <a href="delete_ok.jsp?id=<%= vo.getId() %>" class="btn btn-danger">삭제</a>
            </div>
        </div>

    </div>

</div>

<jsp:include page="bottom.jsp" />

</body>
</html>
