<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.exmaple.dao.BoardDAO" %>
<%@ page import="com.exmaple.bean.BoardVO" %>

<jsp:useBean id="u" class="com.exmaple.bean.BoardVO" />
<jsp:setProperty property="*" name="u"/>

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
    </style>

</head>
<body>

<jsp:include page="top.jsp" />

<div class="container">

    <h2 class="mb-4">게시글 수정</h2>
    <div class="card shadow-sm p-4">
        <form method="post" action="edit_ok.jsp?id=<%= vo.getId() %>" enctype="multipart/form-data">
            <input type="hidden" name="id" value="<%= vo.getId() %>"/>
            제목 : <input type="text" name="title" value="<%= vo.getTitle() %>" /><br><br>
            작성자 : <input type="text" name="writer" value="<%= vo.getWriter() %>" /><br><br>
            익명 :
            <input type="checkbox" name="anonymous" value="true"
                    <%= vo.isAnonymous() ? "checked" : "" %> /><br><br>

            <div class="mb-3">
                <label class="form-label">이미지</label>
                <input type="file" name="photo" class="form-control"/>
            </div>

            내용 : <br>
            <textarea name="content" rows="5" cols="50"><%= vo.getContent() %></textarea>
            <br><br>

            <button type="submit" class="btn btn-custom me-2">수정</button>
            <a href="view.jsp?id=<%= vo.getId() %>" class="btn btn-danger">취소</a>
        </form>
    </div>
</div>

<jsp:include page="bottom.jsp" />

</body>
</html>
