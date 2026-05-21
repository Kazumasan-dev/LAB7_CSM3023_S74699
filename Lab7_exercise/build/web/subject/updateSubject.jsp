<%-- 
    Document   : updateSubject
    Created on : 20 May 2026, 12:33:35 pm
    Matric No:S74699
    LAB 7: exercise (updatesubject.jsp)
    Course:CSM3023
    Date:21/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.lab.bean.StudentBean"%>
<%@page import="com.lab.bean.SubjectBean"%>
<%@page import="com.lab.dao.SubjectDAO"%>
<%
    StudentBean loggedUser = (StudentBean) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect("../login.html");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    SubjectDAO dao = new SubjectDAO();
    SubjectBean subject = dao.getSubjectById(id);
    
    // Kawalan Keselamatan: Menghalang cubaan akses subjek milik pelajar lain melalui penukaran ID di URL
    if (subject == null || !subject.getMatricNo().equals(loggedUser.getMatricNo())) {
        response.sendRedirect("viewSubjects.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Subject</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5" style="max-width: 500px;">
        <div class="card shadow-lg">
            <div class="card-header bg-warning text-dark">
                <h4 class="mb-0">Update Subject Details</h4>
            </div>
            <div class="card-body">
                <form action="../SubjectServlet" method="POST">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= subject.getId() %>">
                    
                    <div class="mb-3">
                        <label class="form-label">Subject Code</label>
                        <input type="text" name="subjectCode" class="form-control" value="<%= subject.getSubjectCode() %>" required>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label">Subject Name</label>
                        <input type="text" name="subjectName" class="form-control" value="<%= subject.getSubjectName() %>" required>
                    </div>
                    
                    <div class="d-flex justify-content-between">
                        <a href="viewSubjects.jsp" class="btn btn-secondary">Cancel</a>
                        <button type="submit" class="btn btn-warning">Save Changes</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>