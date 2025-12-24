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

// 注意：此servlet的映射在web.xml中配置，以支持多个URL模式
@MultipartConfig
public class UploadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 处理图片访问请求
        String pathInfo = req.getPathInfo();
        String fileName;
        
        if (pathInfo != null && !pathInfo.equals("/")) {
            // 如果pathInfo存在（匹配/upload/*模式），移除开头的斜杠
            fileName = pathInfo.substring(1);
        } else {
            // 如果pathInfo为null（匹配/upload模式），从请求URI中提取文件名
            String requestURI = req.getRequestURI();
            String contextPath = req.getContextPath();
            String servletPath = req.getServletPath();
            
            // 从完整URI中提取文件名
            // 例如：/taobao-simple/upload/文件名.jpg
            if (requestURI.startsWith(contextPath + servletPath + "/")) {
                fileName = requestURI.substring((contextPath + servletPath + "/").length());
            } else {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
        }
        
        if (fileName == null || fileName.isEmpty()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        
        // URL解码文件名（处理中文等特殊字符）
        try {
            fileName = java.net.URLDecoder.decode(fileName, "UTF-8");
        } catch (Exception e) {
            // 如果解码失败，使用原始文件名
        }
        
        // 安全检查：防止路径遍历攻击
        if (fileName.contains("..") || fileName.contains("/") || fileName.contains("\\")) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        
        // 获取上传目录
        String uploadDir = getServletContext().getRealPath("/upload");
        if (uploadDir == null) {
            String webappPath = getServletContext().getRealPath("/");
            if (webappPath != null) {
                uploadDir = webappPath + "upload";
            } else {
                uploadDir = System.getProperty("user.dir") + File.separator + "web" + File.separator + "upload";
            }
        }
        
        File file = new File(uploadDir, fileName);
        if (!file.exists() || !file.isFile()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }
        
        // 设置Content-Type
        String contentType = getServletContext().getMimeType(fileName);
        if (contentType == null) {
            contentType = "application/octet-stream";
        }
        resp.setContentType(contentType);
        
        // 设置Content-Length
        resp.setContentLengthLong(file.length());
        
        // 输出文件内容
        try (java.io.FileInputStream fis = new java.io.FileInputStream(file);
             java.io.OutputStream out = resp.getOutputStream()) {
            byte[] buffer = new byte[8192];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                out.write(buffer, 0, bytesRead);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // POST请求只处理/upload路径，不处理/upload/*路径
        // 如果pathInfo不为null且不是"/"，说明是/upload/*路径，返回405
        String pathInfo = req.getPathInfo();
        if (pathInfo != null && !pathInfo.equals("/")) {
            resp.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
            return;
        }
        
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



