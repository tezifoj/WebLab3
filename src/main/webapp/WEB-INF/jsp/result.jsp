<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!doctype html>
<html lang="ru">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width"/>
    <title>Результат проверки</title>
    <link rel="stylesheet" href="${ctx}/css/styles.css"/>
</head>
<body>
<header class="header">
    <h2>Рожкова Александра Владимировна</h2>
    <h2>Группа: P3214 | Вариант: 501880</h2>
</header>

<main class="results">
    <h1 class="results__title">Результат проверки</h1>

    <c:choose>
        <c:when test="${not empty error}">
            <div class="error-message error-message--big"><c:out value="${error}"/></div>
        </c:when>
        <c:otherwise>
            <table class="results__table">
                <thead>
                <tr>
                    <th>X</th>
                    <th>Y</th>
                    <th>R</th>
                    <th>Результат</th>
                    <th>Время</th>
                    <th>Время работы, мкс</th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td>${result.x}</td>
                    <td>${result.y}</td>
                    <td>${result.r}</td>
                    <td class="${result.hit ? 'hit' : 'miss'}">${result.hit ? 'Попадание' : 'Промах'}</td>
                    <td>${result.time}</td>
                    <td>${result.execMicros}</td>
                </tr>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

    <a class="back-link" href="${ctx}/controller">Вернуться к форме</a>
</main>
</body>
</html>