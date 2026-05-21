<%-- 
    Document   : viewSubjects
    Created on : 20 May 2026, 12:33:58 pm
    Author:Muhammad Aiman Bin Zamri
    Matric No:S74699
    LAB 7: exercise (viewsubject.jsp)
    Course:CSM3023
    Date:21/5/2026
 */
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="com.lab.dao.SubjectDAO"%>
<%@page import="java.util.List"%>
<%
    // Kekalkan kekangan sekuriti sesi
    StudentBean loggedUser = (StudentBean) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("../login.html");
        return;
    }
    
    SubjectDAO dao = new SubjectDAO();
    List<SubjectBean> subjectList = dao.getSubjectsByMatric(loggedUser.getMatricNo());
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registered Subjects</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>My Registered Subjects</h2>
            <div>
                <a href="../dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
                <a href="registerSubject.jsp" class="btn btn-success">Register New Subject</a>
            </div>
        </div>
        
        <div class="card shadow-sm">
            <div class="card-body">
                <p>Logged in as: <strong><%= loggedUser.getFullname() %> (<%= loggedUser.getMatricNo() %>)</strong></p>
                
                <table class="table table-striped table-hover mt-3">
                    <thead class="table-dark">
                        <tr>
                            <th>#</th>
                            <th>Subject Code</th>
                            <th>Subject Name</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            if(subjectList.isEmpty()) { 
                        %>
                        <tr>
                            <td colspan="4" class="text-center text-muted">No subjects registered yet.</td>
                        </tr>
                        <% 
                            } else {
                                int count = 1;
                                for(SubjectBean sb : subjectList) { 
                        %>
                        <tr>
                            <td><%= count++ %></td>
                            <td><%= sb.getSubjectCode() %></td>
                            <td><%= sb.getSubjectName() %></td>
                            <td>
                                <a href="updateSubject.jsp?id=<%= sb.getId() %>" class="btn btn-sm btn-warning">Edit</a>
                                <a href="../SubjectServlet?action=delete&id=<%= sb.getId() %>" 
                                   class="btn btn-sm btn-danger" 
                                   onclick="return confirm('Are you sure you want to drop this subject?');">Drop</a>
                            </td>
                        </tr>
                        <% 
                                }
                            } 
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>