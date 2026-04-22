package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import bean.ClassNum;
import bean.School;

public class ClassNumDao extends Dao {
	public ClassNum get(String class_num, School school) throws Exception {
	    // Инициализация экземпляра ClassNum
	    ClassNum classNum = new ClassNum();
	    // Соединение с БД
	    Connection connection = getConnection();
	    PreparedStatement statement = null;
	    
	    try {
	        // Подготовка SQL-запроса
	        statement = connection.prepareStatement(
	            "select * from class_num where class_num = ? and school_cd = ?");
	        statement.setString(1, class_num);
	        statement.setString(2, school.getCd());
	        
	        // Выполнение запроса
	        ResultSet rSet = statement.executeQuery();
	        
	        // Инициализация SchoolDao для получения данных о школе
	        SchoolDao sDao = new SchoolDao();
	        
	        if (rSet.next()) {
	            // Если результат найден — устанавливаем значения
	            classNum.setClass_num(rSet.getString("class_num"));
	            classNum.setSchool(sDao.get(rSet.getString("school_cd")));
	        } else {
	            // Если не найден — возвращаем null
	            classNum = null;
	        }
	    } catch (Exception e) {
	        throw e;
	    } finally {
	        // Закрытие ресурсов
	        if (statement != null) {
	            try {
	                statement.close();
	            } catch (SQLException sqle) {
	                throw sqle;
	            }
	        }
	        if (connection != null) {
	            try {
	                connection.close();
	            } catch (SQLException sqle) {
	                throw sqle;
	            }
	        }
	    }
	    return classNum;
	}

	public List<String> filter(School school) throws Exception {
	    // Инициализация списка
	    List<String> list = new ArrayList<>();
	    // Соединение с БД
	    Connection connection = getConnection();
	    PreparedStatement statement = null;
	    
	    try {
	        // SQL для получения номеров классов школы с сортировкой
	        statement = connection.prepareStatement(
	            "select class_num from class_num where school_cd=? order by class_num");
	        statement.setString(1, school.getCd());
	        
	        // Выполнение запроса
	        ResultSet rSet = statement.executeQuery();
	        
	        // Перебор всех результатов
	        while (rSet.next()) {
	            // Добавление номера класса в список
	            list.add(rSet.getString("class_num"));
	        }
	    } catch (Exception e) {
	        throw e;
	    } finally {
	        // Закрытие ресурсов
	        if (statement != null) {
	            try {
	                statement.close();
	            } catch (SQLException sqle) {
	                throw sqle;
	            }
	        }
	        if (connection != null) {
	            try {
	                connection.close();
	            } catch (SQLException sqle) {
	                throw sqle;
	            }
	        }
	    }
	    return list;
	}
}