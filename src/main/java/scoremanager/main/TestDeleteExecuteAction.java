package scoremanager.main;

import java.util.ArrayList;
import java.util.List;

import bean.School;
import bean.Student;
import bean.Subject;
import bean.Teacher;
import bean.Test;
import dao.TestDao;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class TestDeleteExecuteAction extends Action {

    @Override
    public void execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("user");
        School school = teacher.getSchool();

        String studentNo = request.getParameter("student_no");
        String subjectCd = request.getParameter("subject_cd");
        int no = Integer.parseInt(request.getParameter("no"));

        Student student = new Student();
        student.setNo(studentNo);
        student.setSchool(school);

        Subject subject = new Subject();
        subject.setCd(subjectCd);

        Test test = new Test();
        test.setStudent(student);
        test.setSubject(subject);
        test.setSchool(school);
        test.setNo(no);

        TestDao dao = new TestDao();
        boolean isSuccess = dao.delete(test); 

        if (isSuccess) {
            request.getRequestDispatcher("test_delete_done.jsp").forward(request, response);
        } else {
            List<String> errors = new ArrayList<>();
            errors.add("成績の削除に失敗しました。");
            request.setAttribute("errors", errors);
            
            request.setAttribute("test", dao.get(student, subject, no));
            request.getRequestDispatcher("test_delete.jsp").forward(request, response);
        }
    }
}