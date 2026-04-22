<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:import url="/common/base.jsp">
    <c:param name="title">得点管理システム</c:param>

    <c:param name="content">
        <section class="me-4">
            <h2 class="h3 mb-3 fw-norma bg-secondary bg-opacity-10 py-2 px-4">学生情報登録</h2>
            
            <form action="StudentCreateExecute.action" method="post">
                <div class="mx-3">
                    <div class="mb-3">
                        <label class="form-label" for="ent_year">入学年度</label>
                        <select class="form-select" id="ent_year" name="ent_year" required>
                            <option value="">--------</option>
                            <c:forEach var="year" items="${ent_year_set}">
                                <option value="${year}">${year}</option>
                            </c:forEach>
                        </select>
                    </div>

                     <div class="mb-3">
                        <label class="form-label" for="no">学生番号</label>
                        <input class="form-control" type="text" id="no" name="no" 
                               placeholder="学生番号を入力してください" maxlength="10" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label" for="name">氏名</label>
                        <input class="form-control" type="text" id="name" name="name" 
                               placeholder="氏名を入力してください" maxlength="30" required>
                    </div>

                           <div class="mb-3">
                        <label class="form-label" for="class_num">クラス</label>
                        <select class="form-select" id="class_num" name="class_num" required>
                            <c:forEach var="num" items="${class_num_set}">
                                <option value="${num}">${num}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mt-4">
                        <button class="btn btn-secondary" type="submit">登録して終了</button>
                    </div>
                </div>
            </form>

            <div class="mt-3 mx-3">
                <a href="StudentList.action">戻る</a>
            </div>
        </section>
    </c:param>
</c:import>