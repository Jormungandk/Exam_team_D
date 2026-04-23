<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/header.jsp" %>

<div class="container mt-4">
    <h2>成績変更</h2>

    <c:if test="${not empty errors}">
        <div class="alert alert-danger">
            <c:forEach var="error" items="${errors}">
                ${error}<br>
            </c:forEach>
        </div>
    </c:if>

    <form action="TestUpdateExecute.action" method="post">
        <input type="hidden" name="student_no" value="${test.student.no}">
        <input type="hidden" name="subject_cd" value="${test.subject.cd}">
        <input type="hidden" name="no" value="${test.no}">

        <div class="mb-3">
            <label class="form-label">学生番号:</label>
            <input type="text" class="form-control" value="${test.student.no}" readonly>
        </div>
        
        <div class="mb-3">
            <label class="form-label">氏名:</label>
            <input type="text" class="form-control" value="${test.student.name}" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">科目:</label>
            <input type="text" class="form-control" value="${test.subject.name}" readonly>
        </div>

        <div class="mb-3">
            <label class="form-label">回数:</label>
            <input type="text" class="form-control" value="${test.no}" readonly>
        </div>

        <div class="mb-3">
            <label for="point" class="form-label">得点:</label>
            <input type="number" class="form-control" id="point" name="point" value="${test.point}" min="0" max="100" required>
        </div>

        <button type="submit" class="btn btn-primary">変更</button>
        <a href="TestList.action" class="btn btn-secondary">戻る</a>
    </form>
</div>

<%@ include file="../common/footer.jsp" %>