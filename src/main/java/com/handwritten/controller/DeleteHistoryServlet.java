package com.handwritten.controller;

import java.io.IOException;

import com.handwritten.dao.RecognitionDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteHistory")
public class DeleteHistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        RecognitionDAO dao = new RecognitionDAO();

        dao.deleteHistory(id);

        response.sendRedirect("history.jsp");
    }
}