package com.handwritten.controller;

import java.io.File;
import java.io.IOException;

import com.handwritten.dao.RecognitionDAO;
import com.handwritten.model.Recognition;
import com.handwritten.util.OCRUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/upload")
@MultipartConfig
public class UploadServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String userEmail = (String) session.getAttribute("userEmail");

        Part filePart = request.getPart("image");

        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        String imagePath = uploadPath + File.separator + fileName;

        filePart.write(imagePath);

        Recognition recognition = new Recognition(userEmail, fileName, "");

        RecognitionDAO dao = new RecognitionDAO();

        dao.saveRecognition(recognition);

        String extractedText = OCRUtil.extractText(imagePath);

        dao.updateExtractedText(fileName, extractedText);

        request.setAttribute("text", extractedText);

        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}