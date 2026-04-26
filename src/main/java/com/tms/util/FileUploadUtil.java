package com.tms.util;

import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;

public class FileUploadUtil {

    // Maximum file size: 5MB
    private static final long MAX_FILE_SIZE = 5 * 1024 * 1024;

    // Allowed image types
    private static final String[] ALLOWED_IMAGE_TYPES = {
        "image/jpeg", "image/png", "image/jpg"
    };

    // Allowed document types
    private static final String[] ALLOWED_DOC_TYPES = {
        "application/pdf",
        "application/msword",
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
        "application/vnd.ms-powerpoint",
        "application/vnd.openxmlformats-officedocument.presentationml.presentation"
    };

    // Upload any file and return its saved path
    public static String uploadFile(Part filePart, String uploadDir)
            throws IOException {

        if (filePart == null || filePart.getSize() == 0) {
            throw new IOException("No file provided.");
        }

        // Check file size
        if (filePart.getSize() > MAX_FILE_SIZE) {
            throw new IOException(
                "File size exceeds 5MB limit. " +
                "File size: " + (filePart.getSize() / 1024 / 1024) + "MB");
        }

        // Create upload directory if it doesn't exist
        File uploadDirectory = new File(uploadDir);
        if (!uploadDirectory.exists()) {
            uploadDirectory.mkdirs();
        }

        // Generate unique file name to avoid conflicts
        String originalFileName = getFileName(filePart);
        String fileExtension = getFileExtension(originalFileName);
        String uniqueFileName = UUID.randomUUID().toString() +
            "_" + System.currentTimeMillis() + fileExtension;

        // Full path where file will be saved
        String filePath = uploadDir + File.separator + uniqueFileName;

        // Save file to disk
        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, Paths.get(filePath),
                StandardCopyOption.REPLACE_EXISTING);
        }

        System.out.println("✅ File uploaded: " + filePath);
        return filePath;
    }

    // Upload image only (validates image type)
    public static String uploadImage(Part filePart, String uploadDir)
            throws IOException {

        if (!isAllowedType(filePart.getContentType(), ALLOWED_IMAGE_TYPES)) {
            throw new IOException(
                "Invalid file type. Only JPG and PNG images are allowed.");
        }
        return uploadFile(filePart, uploadDir);
    }

    // Upload document only (validates document type)
    public static String uploadDocument(Part filePart, String uploadDir)
            throws IOException {

        if (!isAllowedType(filePart.getContentType(), ALLOWED_DOC_TYPES)) {
            throw new IOException(
                "Invalid file type. Only PDF and Word documents are allowed.");
        }
        return uploadFile(filePart, uploadDir);
    }

    // Delete a file from disk
    public static boolean deleteFile(String filePath) {
        if (filePath == null || filePath.isEmpty()) return false;
        File file = new File(filePath);
        if (file.exists()) {
            boolean deleted = file.delete();
            if (deleted) {
                System.out.println("✅ File deleted: " + filePath);
            }
            return deleted;
        }
        return false;
    }

    // Get original file name from Part
    public static String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        if (contentDisposition == null) return "unknown";
        for (String token : contentDisposition.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf('=') + 1)
                    .trim().replace("\"", "");
            }
        }
        return "unknown";
    }

    // Get file extension from file name
    public static String getFileExtension(String fileName) {
        if (fileName == null || fileName.isEmpty()) return "";
        int lastDot = fileName.lastIndexOf('.');
        if (lastDot == -1) return "";
        return fileName.substring(lastDot).toLowerCase();
    }

    // Check if file type is allowed
    private static boolean isAllowedType(String contentType,
                                          String[] allowedTypes) {
        if (contentType == null) return false;
        for (String type : allowedTypes) {
            if (type.equalsIgnoreCase(contentType)) return true;
        }
        return false;
    }

    // Get file size in human readable format
    public static String getFileSizeReadable(long sizeInBytes) {
        if (sizeInBytes < 1024) return sizeInBytes + " B";
        if (sizeInBytes < 1024 * 1024)
            return (sizeInBytes / 1024) + " KB";
        return (sizeInBytes / (1024 * 1024)) + " MB";
    }

    // Check if file exists on disk
    public static boolean fileExists(String filePath) {
        if (filePath == null || filePath.isEmpty()) return false;
        return new File(filePath).exists();
    }
}