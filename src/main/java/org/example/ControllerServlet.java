package org.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

// Точка входа
public class ControllerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (req.getParameter("clear") != null) {
            ResultsListener.getResults(getServletContext()).clear();
            resp.sendRedirect(req.getContextPath() + "/controller");
            return;
        }

        boolean hasPoint = req.getParameter("x") != null
                || req.getParameter("y") != null
                || req.getParameter("r") != null;

        if (hasPoint) {
            // есть данные точки -- на проверку
            getServletContext().getNamedDispatcher("AreaCheckServlet").forward(req, resp);
        } else {
            // данных нет -- показать форму
            req.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(req, resp);
        }
    }
}