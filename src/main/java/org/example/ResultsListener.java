package org.example;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

import java.util.concurrent.CopyOnWriteArrayList;

public class ResultsListener implements ServletContextListener {
    public static final String RESULTS = "results";

    public static class ResultList extends CopyOnWriteArrayList<CheckResult> { }

    @Override
    public void contextInitialized(ServletContextEvent event) {
        event.getServletContext().setAttribute(RESULTS, new ResultList());
    }

    public static ResultList getResults(ServletContext context) {
        return (ResultList) context.getAttribute(RESULTS);
    }
}
