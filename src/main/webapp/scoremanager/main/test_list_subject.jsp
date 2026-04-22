<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:import url="/common/base.jsp">
    <c:param name="title">得点管理システム</c:param>

    <c:param name="content">
        <section class="me-4">
            <h2 class="h3 mb-3 fw-norma bg-secondary bg-opacity-10 py-2 px-4">成績参照</h2>
            
            <div class="mb-4 mx-3">
                <p><strong>科目:</strong> ${subject.name}</p>
            </div>

            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>入学年度</th>
                        <th>クラス</th>
                        <th>学生番号</th>
                        <th>氏名</th>
                        <th class="text-center">1回目</th>
                        <th class="text-center">2回目</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="entry" items="${student_map}">
                        <c:set var="sNo" value="${entry.key}" />
                        <c:set var="student" value="${entry.value}" />
                        <tr>
                            <td>${student.entYear}</td>
                            <td>${student.classNum}</td>
                            <td>${sNo}</td>
                            <td>${student.name}</td>
                            <td class="text-center">
					            <c:out value="${score_map[sNo]['1'] != null ? score_map[sNo]['1'] : '-'}" />
					        </td>
					        <td class="text-center">
					            <c:out value="${score_map[sNo]['2'] != null ? score_map[sNo]['2'] : '-'}" />
					        </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="mt-4 mx-3">
                <a href="TestList.action" class="btn btn-secondary">戻る</a>
            </div>
        </section>
    </c:param>
</c:import>