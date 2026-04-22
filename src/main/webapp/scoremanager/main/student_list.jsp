<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:import url="/common/base.jsp">
    <c:param name="title">得点管理システム</c:param>

    <c:param name="content">
        <section class="me-4">
            <h2 class="h3 mb-3 fw-norma bg-secondary bg-opacity-10 py-2 px-4">学生管理</h2>
            
            <form action="StudentList.action" method="get">
                <div class="row border p-3 mx-1 mb-4 align-items-end">
                    <div class="col-3">
                        <label class="form-label">入学年度</label>
                        <select class="form-select" name="f1">
                            <option value="0">--------</option>
                            <c:forEach var="year" items="${ent_year_set}">
                                <option value="${year}" <c:if test="${year == f1}">selected</c:if>>${year}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-3">
                        <label class="form-label">クラス</label>
                        <select class="form-select" name="f2">
                            <option value="0">--------</option>
                            <c:forEach var="num" items="${class_num_set}">
                                <option value="${num}" <c:if test="${num == f2}">selected</c:if>>${num}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-3 form-check mb-2">
                        <input class="form-check-input" type="checkbox" name="f3" value="t" id="is_attend" <c:if test="${f3 != null}">checked</c:if>>
                        <label class="form-check-label" for="is_attend">在学中</label>
                    </div>
                    <div class="col-3">
                        <button class="btn btn-secondary w-100" type="submit">絞込み</button>
                    </div>
                </div>
            </form>

            <div class="mb-2">
                検索結果件数: ${students.size()}件
            </div>

            <div class="mb-3">
                <a href="StudentCreate.action">新規登録</a>
            </div>

            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>入学年度</th>
                        <th>学生番号</th>
                        <th>氏名</th>
                        <th>クラス</th>
                        <th class="text-center">在学中</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td>${student.entYear}</td>
                            <td>${student.no}</td>
                            <td>${student.name}</td>
                            <td>${student.classNum}</td>
                            <td class="text-center">
                                <c:choose>
                                    <c:when test="${student.isAttend()}">〇</c:when>
                                    <c:otherwise>×</c:otherwise>
                                </c:choose>
                            </td>
                            <td><a href="StudentUpdate.action?no=${student.no}">変更</a></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </section>
    </c:param>
</c:import>