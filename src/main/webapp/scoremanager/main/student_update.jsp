<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:import url="/common/base.jsp">
    <c:param name="title">得点管理システム</c:param>

    <c:param name="content">
        <section class="me-4">
            <h2 class="h3 mb-3 fw-norma bg-secondary bg-opacity-10 py-2 px-4">学生情報変更</h2>
            
            <form action="StudentUpdateExecute.action" method="post">
                <div class="mx-3">
                    <div class="mb-3">
                        <label class="form-label">入学年度</label>
                        <input class="form-control" type="text" name="ent_year" value="${student.entYear}" readonly>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">学生番号</label>
                        <input class="form-control" type="text" name="no" value="${student.no}" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">氏名</label>
                        <input class="form-control" type="text" name="name" 
                               value="${student.name}" maxlength="30" required>
                    </div>

                        <div class="mb-3">
                        <label class="form-label">クラス</label>
                        <select class="form-select" name="class_num" required>
                            <c:forEach var="num" items="${class_num_set}">
                                <option value="${num}" <c:if test="${num == student.classNum}">selected</c:if>>${num}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-3 form-check">
                        <input type="checkbox" class="form-check-input" id="is_attend" name="is_attend" <c:if test="${student.isAttend()}">checked</c:if>>
                        <label class="form-check-label" for="is_attend">在学中</label>
                    </div>

                    <div class="mt-4">
                        <button class="btn btn-secondary" type="submit">変更して終了</button>
                    </div>
                </div>
            </form>

            <div class="mt-3 mx-3">
                <a href="StudentList.action">戻る</a>
            </div>
        </section>
    </c:param>
</c:import>