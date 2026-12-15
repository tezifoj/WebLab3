package org.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

public class AreaCheckServlet extends HttpServlet {
    private static final DateTimeFormatter TIME_FORMAT = DateTimeFormatter.ofPattern("dd.MM.yyyy HH:mm:ss");
    private static final ZoneId ZONE = ZoneId.of("Europe/Moscow");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        long start = System.nanoTime();

        Validator.Validated data;
        try {
            data = Validator.validate(req.getParameter("x"), req.getParameter("y"),
                    req.getParameterValues("r"));
        } catch (Validator.ValidationException e) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/jsp/result.jsp").forward(req, resp);
            return;
        }

        boolean hit = AreaChecker.isHit(data.x(), data.y(), data.r());
        String now = ZonedDateTime.now(ZONE).format(TIME_FORMAT);
        long execNanos = System.nanoTime() - start;

        CheckResult result = new CheckResult(data.x(), data.y(), data.r(), hit, now, execNanos);
        ResultsListener.getResults(getServletContext()).add(0, result);

        req.setAttribute("result", result);
        req.getRequestDispatcher("/WEB-INF/jsp/result.jsp").forward(req, resp);
    }
}