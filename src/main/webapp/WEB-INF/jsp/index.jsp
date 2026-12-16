<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!doctype html>
<html lang="ru">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width"/>
    <title>Лабораторная работа по веб-программированию №3</title>
    <link rel="stylesheet" href="${ctx}/css/styles.css"/>
</head>
<body data-ctx="${ctx}">
<header class="header">
    <h2>Рожкова Александра Владимировна</h2>
    <h2>Группа: P3214 | Вариант: 501880</h2>
</header>

<main class="content">
    <canvas id="canvas" width="450" height="450"></canvas>

    <form id="point" class="form" action="${ctx}/controller" method="get" novalidate>
        <fieldset class="form__group">
            <legend>Выберите значение координаты X:</legend>
            <select id="x-select" name="x">
                <option value="-2">-2</option>
                <option value="-1.5">-1.5</option>
                <option value="-1">-1</option>
                <option value="-0.5">-0.5</option>
                <option value="0" selected>0</option>
                <option value="0.5">0.5</option>
                <option value="1">1</option>
                <option value="1.5">1.5</option>
                <option value="2">2</option>
            </select>
        </fieldset>

        <fieldset class="form__group">
            <legend>Введите значение координаты Y:</legend>
            <input id="y-input" name="y" type="text" inputmode="decimal"
                   autocomplete="off" maxlength="20" placeholder="(-3 ... 5)"/>
        </fieldset>

        <fieldset class="form__group">
            <legend>Выберите значение радиуса R:</legend>
            <div class="check-group">
                <label><input type="checkbox" name="r" value="1"/> 1</label>
                <label><input type="checkbox" name="r" value="2"/> 2</label>
                <label><input type="checkbox" name="r" value="3"/> 3</label>
                <label><input type="checkbox" name="r" value="4"/> 4</label>
                <label><input type="checkbox" name="r" value="5"/> 5</label>
            </div>
        </fieldset>

        <div id="error-message" class="error-message"></div>
        <div class="form__actions">
            <button type="submit" class="form__submit">Проверить</button>
            <a href="${ctx}/controller?clear=1" class="form__clear">Очистить таблицу</a>
        </div>
    </form>
</main>

<section class="results">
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
        <tbody id="results-body">
        <c:forEach var="row" items="${applicationScope.results}">
            <tr data-x="${row.x}" data-y="${row.y}" data-r="${row.r}" data-hit="${row.hit}">
                <td>${row.x}</td>
                <td>${row.y}</td>
                <td>${row.r}</td>
                <td class="${row.hit ? 'hit' : 'miss'}">${row.hit ? 'Попадание' : 'Промах'}</td>
                <td>${row.time}</td>
                <td>${row.execMicros}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</section>

<script src="${ctx}/js/script.js"></script>
</body>
</html>