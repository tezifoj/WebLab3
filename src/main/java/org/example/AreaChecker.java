package org.example;

import java.math.BigDecimal;

public class AreaChecker {
    private static final BigDecimal TWO = BigDecimal.valueOf(2);

    private AreaChecker() {}

    public static boolean isHit(BigDecimal x, BigDecimal y, BigDecimal r) {
        int xs = x.signum();
        int ys = y.signum();

        // I четверть: четверть круга x^2 + y^2 <= R^2
        if (xs >= 0 && ys >= 0) {
            return x.multiply(x).add(y.multiply(y)).compareTo(r.multiply(r)) <= 0;
        }
        // II четверть: прямоугольник -R <= x <= 0, 0 <= y <= R
        if (xs <= 0 && ys >= 0) {
            return x.compareTo(r.negate()) >= 0 && y.compareTo(r) <= 0;
        }
        // IV четверть: треугольник x - y <= R/2, то есть 2(x - y) <= R
        if (xs >= 0 && ys <= 0) {
            return x.subtract(y).multiply(TWO).compareTo(r) <= 0;
        }
        // III четверть -- области нет
        return false;
    }
}
