package scoremanager.main;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import bean.Student;
import bean.Subject;
import bean.Teacher;
import bean.Test;
import dao.ClassNumDao;
import dao.StudentDao;
import dao.SubjectDao;
import dao.TestDao;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import tool.Action;

public class TestListAction extends Action {

    @Override
    public void execute(HttpServletRequest req, HttpServletResponse res) throws Exception {
        HttpSession session = req.getSession();
        Teacher teacher = (Teacher) session.getAttribute("user");

        String f = req.getParameter("f"); 
        
        // Подготовка фильтров для поиска
        LocalDate todaysDate = LocalDate.now();
        int year = todaysDate.getYear();
        List<Integer> entYearSet = new ArrayList<>();
        for (int i = year - 10; i <= year + 10; i++) entYearSet.add(i);

        ClassNumDao cNumDao = new ClassNumDao();
        List<String> classNumSet = cNumDao.filter(teacher.getSchool());
        SubjectDao sDao = new SubjectDao();
        List<Subject> subjectSet = sDao.filter(teacher.getSchool());

        req.setAttribute("ent_year_set", entYearSet);
        req.setAttribute("class_num_set", classNumSet);
        req.setAttribute("subject_set", subjectSet);

        if (f != null) {
            TestDao tDao = new TestDao();
            if (f.equals("sj")) {
                // --- ПОИСК ПО ПРЕДМЕТУ (GRMR002) ---
                int entYear = Integer.parseInt(req.getParameter("f1"));
                String classNum = req.getParameter("f2");
                String subjectCd = req.getParameter("f3");
                Subject subject = sDao.get(subjectCd, teacher.getSchool());

                // 1. Получаем список всех оценок (1-я и 2-я попытки)
                List<Test> tests = tDao.filter(entYear, classNum, subject, 0, teacher.getSchool());
                
                // 2. Группируем данные для вывода: один студент = одна строка
                // Используем LinkedHashMap для сохранения сортировки по номеру студента
                Map<String, Student> studentMap = new LinkedHashMap<>();
                // ВАЖНО: Внутренняя карта использует String как ключ ("1" или "2")
                Map<String, Map<String, Integer>> scoreMap = new HashMap<>();

                for (Test t : tests) {
                    String sNo = t.getStudent().getNo();
                    studentMap.put(sNo, t.getStudent());
                    
                    scoreMap.putIfAbsent(sNo, new HashMap<>());
                    
                    // Если оценка существует (не -1), сохраняем её под строковым ключом
                    if (t.getPoint() != -1) {
                        String testNumStr = String.valueOf(t.getNo()); // Превращаем 1 в "1"
                        scoreMap.get(sNo).put(testNumStr, t.getPoint());
                    }
                }

                req.setAttribute("student_map", studentMap);
                req.setAttribute("score_map", scoreMap);
                req.setAttribute("subject", subject);
                req.getRequestDispatcher("test_list_subject.jsp").forward(req, res);
                return;

            } else if (f.equals("st")) {
                // --- ПОИСК ПО СТУДЕНТУ (GRMR003) ---
                String studentNo = req.getParameter("f4");
                StudentDao stuDao = new StudentDao();
                Student student = stuDao.get(studentNo);
                
                if (student != null) {
                    List<Test> tests = tDao.filter(student);
                    req.setAttribute("tests", tests);
                    req.setAttribute("student", student);
                }
                req.getRequestDispatcher("test_list_student.jsp").forward(req, res);
                return;
            }
        }
        // Если поиск не выполнялся, показываем страницу фильтров (GRMR001)
        req.getRequestDispatcher("test_list.jsp").forward(req, res);
    }
}