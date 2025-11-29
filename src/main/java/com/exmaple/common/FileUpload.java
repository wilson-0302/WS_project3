package com.exmaple.common;

import com.exmaple.bean.BoardVO;
import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.DefaultFileRenamePolicy;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;

public class FileUpload {
    public BoardVO uploadFile(HttpServletRequest request) {
        int sizeLimit = 15 * 1024 * 1024;   // 15MB 제한
        String realPath = request.getServletContext().getRealPath("/upload");

        File dir = new File(realPath);
        System.out.println("realPath = " + realPath);
        if (!dir.exists()) dir.mkdirs();

        MultipartRequest multipartRequest = null;
        try {
            multipartRequest = new MultipartRequest(
                    request,
                    realPath,
                    sizeLimit,
                    "utf-8",
                    new DefaultFileRenamePolicy()
            );
        } catch (IOException e) {
            throw new RuntimeException(e);
            // System.out.println("업로드 오류!");
        }

        String filename = multipartRequest.getFilesystemName("photo");
        String title = multipartRequest.getParameter("title");
        String writer = multipartRequest.getParameter("writer");
        // boolean anonymous = multipartRequest.getParameter("anonymous");
        boolean anonymous = multipartRequest.getParameter("anonymous") != null;
        String content = multipartRequest.getParameter("content");

        BoardVO board = new BoardVO(title, writer, anonymous, content, filename);

        return board;
    }
}
