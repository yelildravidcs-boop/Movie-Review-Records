<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Review Records - Movie List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 1000px;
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
        .stats {
            background-color: #e9ecef;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            text-align: center;
        }
        .filter-section {
            background-color: #f8f9fa;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .movie-card {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 15px;
            background-color: #fff;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .movie-title {
            font-size: 20px;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }
        .movie-rating {
            display: inline-block;
            background-color: #007bff;
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .movie-review {
            color: #666;
            line-height: 1.5;
            margin-top: 10px;
        }
        .btn {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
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
        .no-movies {
            text-align: center;
            color: #666;
            font-style: italic;
            padding: 40px;
        }
        .navigation {
            text-align: center;
            margin-top: 30px;
        }
        select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-right: 10px;
        }
        .stars {
            color: #ffc107;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎬 Movie Review Records</h1>
        <h2>Movie Collection</h2>
        
        <!-- Statistics -->
        <div class="stats">
            <strong>Total Movies: <s:property value="totalMovies" /></strong>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <h3>Filter Movies by Rating</h3>
            <s:form action="filterMovies" method="post">
                <s:select 
                    name="filterRating" 
                    list="#{-1:'All Ratings', 0:'0 Stars', 1:'1 Star', 2:'2 Stars', 3:'3 Stars', 4:'4 Stars', 5:'5 Stars'}"
                    value="filterRating" />
                <s:submit value="Filter" cssClass="btn" />
            </s:form>
        </div>
        
        <!-- Movie List -->
        <div class="movie-list">
            <!-- Check if we're showing filtered results -->
            <s:if test="filteredMovies != null">
                <h3>Filtered Results (Rating: <s:property value="filterRating" /> 
                    <s:if test="filterRating == -1">- All Movies</s:if>)
                </h3>
                
                <s:if test="filteredMovies.size() > 0">
                    <s:iterator value="filteredMovies" var="movie">
                        <div class="movie-card">
                            <div class="movie-title">
                                🎬 <s:property value="#movie.movieName" />
                            </div>
                            <div class="movie-rating">
                                <span class="stars">
                                    <s:if test="#movie.movieRating == 0">☆☆☆☆☆</s:if>
                                    <s:elseif test="#movie.movieRating == 1">★☆☆☆☆</s:elseif>
                                    <s:elseif test="#movie.movieRating == 2">★★☆☆☆</s:elseif>
                                    <s:elseif test="#movie.movieRating == 3">★★★☆☆</s:elseif>
                                    <s:elseif test="#movie.movieRating == 4">★★★★☆</s:elseif>
                                    <s:elseif test="#movie.movieRating == 5">★★★★★</s:elseif>
                                </span>
                                (<s:property value="#movie.movieRating" />/5)
                            </div>
                            <div class="movie-review">
                                <strong>Review:</strong> <s:property value="#movie.movieReview" />
                            </div>
                        </div>
                    </s:iterator>
                </s:if>
                <s:else>
                    <div class="no-movies">
                        No movies found with rating <s:property value="filterRating" />
                    </div>
                </s:else>
            </s:if>
            
            <!-- Show all movies if not filtered -->
            <s:elseif test="movies != null && movies.size() > 0">
                <h3>All Movies</h3>
                <s:iterator value="movies" var="movie">
                    <div class="movie-card">
                        <div class="movie-title">
                            🎬 <s:property value="#movie.movieName" />
                        </div>
                        <div class="movie-rating">
                            <span class="stars">
                                <s:if test="#movie.movieRating == 0">☆☆☆☆☆</s:if>
                                <s:elseif test="#movie.movieRating == 1">★☆☆☆☆</s:elseif>
                                <s:elseif test="#movie.movieRating == 2">★★☆☆☆</s:elseif>
                                <s:elseif test="#movie.movieRating == 3">★★★☆☆</s:elseif>
                                <s:elseif test="#movie.movieRating == 4">★★★★☆</s:elseif>
                                <s:elseif test="#movie.movieRating == 5">★★★★★</s:elseif>
                            </span>
                            (<s:property value="#movie.movieRating" />/5)
                        </div>
                        <div class="movie-review">
                            <strong>Review:</strong> <s:property value="#movie.movieReview" />
                        </div>
                    </div>
                </s:iterator>
            </s:elseif>
            
            <!-- No movies message -->
            <s:else>
                <div class="no-movies">
                    No movies have been added yet. <a href="index.action">Add your first movie!</a>
                </div>
            </s:else>
        </div>
        
        <div class="navigation">
            <a href="index.action" class="btn">Add New Movie</a>
            <a href="listMovies.action" class="btn btn-secondary">Refresh List</a>
        </div>
    </div>
</body>
</html>