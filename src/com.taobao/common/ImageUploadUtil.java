package com.taobao.common;

import javax.servlet.http.Part;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.UUID;

public class ImageUploadUtil {

    /**
     * 上传图片文件
     * @param part 文件部分
     * @param contextPath 应用上下文路径
     * @param uploadBaseDir 上传基础目录
     * @return 图片的访问URL
     * @throws Exception 上传失败时抛出异常
     */
    public static String uploadImage(Part part, String contextPath, String uploadBaseDir) throws Exception {
        if (part == null || part.getSize() == 0) {
            return null;
        }

        // 获取原始文件名
        String originalFileName = getFileName(part);

        // 验证是否为图片文件
        if (!isImageFile(originalFileName)) {
            throw new IllegalArgumentException("只允许上传图片文件");
        }

        // 生成唯一文件名
        String uniqueFileName = generateUniqueFileName(originalFileName);

        // 创建按日期分目录的路径
        String datePath = new SimpleDateFormat("yyyy/MM/dd").format(new Date());
        String savePath = uploadBaseDir + File.separator + datePath;

        // 确保目录存在
        File saveDir = new File(savePath);
        if (!saveDir.exists()) {
            saveDir.mkdirs();
        }

        // 保存文件
        File file = new File(saveDir, uniqueFileName);
        try (InputStream input = part.getInputStream();
             FileOutputStream output = new FileOutputStream(file)) {
            byte[] buffer = new byte[1024];
            int length;
            while ((length = input.read(buffer)) > 0) {
                output.write(buffer, 0, length);
            }
        }

        // 构建访问URL
        return contextPath + "/uploads/" + datePath + "/" + uniqueFileName;
    }

    private static String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition == null) {
            return "unknown";
        }

        String[] items = contentDisposition.split(";");
        for (String item : items) {
            if (item.trim().startsWith("filename")) {
                String fileName = item.substring(item.indexOf("=") + 2, item.length() - 1);
                // 处理包含路径的文件名
                int lastSeparator = fileName.lastIndexOf(File.separator);
                if (lastSeparator != -1) {
                    fileName = fileName.substring(lastSeparator + 1);
                }
                lastSeparator = fileName.lastIndexOf("/");
                if (lastSeparator != -1) {
                    fileName = fileName.substring(lastSeparator + 1);
                }
                lastSeparator = fileName.lastIndexOf("\\");
                if (lastSeparator != -1) {
                    fileName = fileName.substring(lastSeparator + 1);
                }
                return fileName;
            }
        }
        return "unknown";
    }

    private static boolean isImageFile(String fileName) {
        if (fileName == null) {
            return false;
        }

        String lowerCaseFileName = fileName.toLowerCase();
        return lowerCaseFileName.endsWith(".jpg") ||
                lowerCaseFileName.endsWith(".jpeg") ||
                lowerCaseFileName.endsWith(".png") ||
                lowerCaseFileName.endsWith(".gif") ||
                lowerCaseFileName.endsWith(".bmp") ||
                lowerCaseFileName.endsWith(".webp");
    }

    private static String generateUniqueFileName(String originalFileName) {
        // 获取文件扩展名
        String extension = "";
        int dotIndex = originalFileName.lastIndexOf('.');
        if (dotIndex > 0 && dotIndex < originalFileName.length() - 1) {
            extension = originalFileName.substring(dotIndex);
        }

        // 使用UUID生成唯一文件名
        return UUID.randomUUID().toString() + extension;
    }
}