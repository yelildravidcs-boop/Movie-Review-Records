<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Review Records - Add Movie</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 30px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"], textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .btn {
            background-color: #007bff;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            margin-right: 10px;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .btn-secondary {
            background-color: #6c757d;
        }
        .btn-secondary:hover {
            background-color: #545b62;
        }
        .error {
            color: #dc3545;
            font-size: 14px;
            margin-top: 5px;
        }
        .success {
            color: #28a745;
            background-color: #d4edda;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .navigation {
            text-align: center;
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎬 Movie Review Records</h1>
        <h2>Add New Movie</h2>
        
        <!-- Display success messages -->
        <s:if test="hasActionMessages()">
            <div class="success">
                <s:actionmessage />
            </div>
        </s:if>
        
        <!-- Movie form -->
        <s:form action="addMovie" method="post">
            <div class="form-group">
                <s:textfield 
                    name="movieName" 
                    label="Movie Name" 
                    placeholder="Enter movie name"
                    cssClass="form-control" />
                <s:fielderror fieldName="movieName" cssClass="error" />
            </div>
            
            <div class="form-group">
                <s:textarea 
                    name="movieReview" 
                    label="Movie Review" 
                    placeholder="Write your review here..."
                    cssClass="form-control" />
            </div>
            
            <div class="form-group">
                <s:select 
                    name="movieRating" 
                    label="Movie Rating (0-5)"
                    list="#{0:'0 - Terrible', 1:'1 - Poor', 2:'2 - Fair', 3:'3 - Good', 4:'4 - Very Good', 5:'5 - Excellent'}"
                    cssClass="form-control" />
                <s:fielderror fieldName="movieRating" cssClass="error" />
            </div>
            
            <div class="form-group">
                <s:submit value="Add Movie" cssClass="btn" />
                <s:reset value="Clear Form" cssClass="btn btn-secondary" />
            </div>
        </s:form>
        
        <div class="navigation">
            <a href="listMovies.action" class="btn btn-secondary">View All Movies</a>
        </div>
    </div>
</body>
</html>