package com.taobao.web;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

@WebServlet("/upload")
@MultipartConfig
public class UploadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Part filePart = req.getPart("file");
        if (filePart == null || filePart.getSize() == 0) {
            resp.getWriter().write("fail");
            return;
        }
        String uploadDir = getServletContext().getRealPath("/upload");
        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
        File target = new File(dir, fileName);
        Files.copy(filePart.getInputStream(), target.toPath());
        resp.setContentType("text/plain;charset=UTF-8");
        resp.getWriter().write(req.getContextPath() + "/upload/" + fileName);
    }
}



