package com.taobao.web;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

@WebServlet("/upload")
@MultipartConfig
public class UploadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/plain;charset=UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        try {
            Part filePart = req.getPart("file");
            if (filePart == null || filePart.getSize() == 0) {
                resp.getWriter().write("fail: 未选择文件");
                return;
            }
            
            // 检查文件大小（限制10MB）
            long fileSize = filePart.getSize();
            if (fileSize > 10 * 1024 * 1024) {
                resp.getWriter().write("fail: 文件大小超过10MB");
                return;
            }
            
            // 兼容Tomcat 7的方法获取文件名
            String fileName = getFileName(filePart);
            if (fileName == null || fileName.isEmpty()) {
                fileName = "upload_" + System.currentTimeMillis() + ".jpg";
            } else {
                // 提取文件名（去除路径）
                int lastIndex = fileName.lastIndexOf("\\");
                if (lastIndex >= 0) {
                    fileName = fileName.substring(lastIndex + 1);
                }
                lastIndex = fileName.lastIndexOf("/");
                if (lastIndex >= 0) {
                    fileName = fileName.substring(lastIndex + 1);
                }
                // 添加时间戳避免重名
                String extension = "";
                int dotIndex = fileName.lastIndexOf(".");
                if (dotIndex > 0) {
                    extension = fileName.substring(dotIndex);
                    fileName = fileName.substring(0, dotIndex);
                }
                fileName = System.currentTimeMillis() + "_" + fileName + extension;
            }
            
            // 获取上传目录
            String uploadDir = getServletContext().getRealPath("/upload");
            if (uploadDir == null) {
                // 如果getRealPath返回null，使用webapp下的upload目录
                String webappPath = getServletContext().getRealPath("/");
                if (webappPath != null) {
                    uploadDir = webappPath + "upload";
                } else {
                    uploadDir = System.getProperty("user.dir") + File.separator + "web" + File.separator + "upload";
                }
            }
            
            File dir = new File(uploadDir);
            if (!dir.exists()) {
                boolean created = dir.mkdirs();
                if (!created) {
                    resp.getWriter().write("fail: 无法创建上传目录");
                    return;
                }
            }
            
            File target = new File(dir, fileName);
            
            // 使用兼容的方式复制文件
            try (InputStream input = filePart.getInputStream();
                 FileOutputStream output = new FileOutputStream(target)) {
                byte[] buffer = new byte[8192];
                int bytesRead;
                while ((bytesRead = input.read(buffer)) != -1) {
                    output.write(buffer, 0, bytesRead);
                }
            }
            
            String fileUrl = req.getContextPath() + "/upload/" + fileName;
            resp.getWriter().write(fileUrl);
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("fail: " + e.getMessage());
        }
    }
    
    /**
     * 兼容Tomcat 7的方法获取文件名
     */
    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition != null) {
            String[] tokens = contentDisposition.split(";");
            for (String token : tokens) {
                if (token.trim().startsWith("filename")) {
                    String fileName = token.substring(token.indexOf("=") + 1).trim();
                    // 去除引号
                    if (fileName.startsWith("\"") && fileName.endsWith("\"")) {
                        fileName = fileName.substring(1, fileName.length() - 1);
                    }
                    return fileName;
                }
            }
        }
        // 尝试使用反射调用getSubmittedFileName（如果可用）
        try {
            java.lang.reflect.Method method = part.getClass().getMethod("getSubmittedFileName");
            return (String) method.invoke(part);
        } catch (Exception e) {
            // 方法不存在，返回null
            return null;
        }
    }
}



