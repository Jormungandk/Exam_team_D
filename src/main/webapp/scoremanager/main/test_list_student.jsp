<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:import url="/common/base.jsp">
    <c:param name="title">得点管理システム</c:param>

    <c:param name="content">
        <section class="me-4">
            <h2 class="h3 mb-3 fw-norma bg-secondary bg-opacity-10 py-2 px-4">成績参照</h2>
            
            <div class="mb-4 mx-3">
                <p><strong>氏名:</strong> ${student.name} (${student.no})</p>
            </div>

            <table class="table table-hover">
                <thead>
                    <tr>
                        <th>科目名</th>
                        <th>科目コード</th>
                        <th>回数</th>
                        <th>点数</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="test" items="${tests}">
                        <tr>
                            <td>${test.subject.name}</td>
                            <td>${test.subject.cd}</td>
                            <td>${test.no}</td>
                            <td>${test.point}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty tests}">
                        <tr>
                            <td colspan="4" class="text-center">成績情報がありません</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>

            <div class="mt-4 mx-3">
                <a href="TestList.action" class="btn btn-secondary">戻る</a>
            </div>
        </section>
    </c:param>
</c:import>