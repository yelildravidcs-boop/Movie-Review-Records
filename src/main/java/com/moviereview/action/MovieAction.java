package com.moviereview.action;

import com.moviereview.model.Movie;
import com.opensymphony.xwork2.ActionSupport;
import java.util.ArrayList;
import java.util.List;

/**
 * MovieAction class - Controller in MVC architecture
 * Handles all movie-related operations
 */
public class MovieAction extends ActionSupport {
    
    // Static list to store movies in memory (simulates database)
    private static List<Movie> movieList = new ArrayList<>();
    
    // Form fields - these will be populated from JSP form
    private String movieName;
    private String movieReview;
    private int movieRating;
    
    // Fields for display
    private List<Movie> movies;
    private int totalMovies;
    private int filterRating = -1; // -1 means no filter
    private List<Movie> filteredMovies;
    
    /**
     * Default action - shows the add movie form
     */
    public String execute() {
        return "input";
    }
    
    /**
     * Action to add a new movie
     */
    public String addMovie() {
        // Create new movie object
        Movie movie = new Movie(movieName, movieReview, movieRating);
        
        // Add to the static list
        movieList.add(movie);
        
        // Clear form fields after adding
        movieName = "";
        movieReview = "";
        movieRating = 0;
        
        // Set success message
        addActionMessage("Movie added successfully!");
        
        return "success";
    }
    
    /**
     * Action to display all movies
     */
    public String listMovies() {
        movies = new ArrayList<>(movieList);
        totalMovies = movieList.size();
        return "list";
    }
    
    /**
     * Action to filter movies by rating
     */
    public String filterMovies() {
        filteredMovies = new ArrayList<>();
        
        if (filterRating >= 0 && filterRating <= 5) {
            for (Movie movie : movieList) {
                if (movie.getMovieRating() == filterRating) {
                    filteredMovies.add(movie);
                }
            }
        } else {
            filteredMovies = new ArrayList<>(movieList);
        }
        
        totalMovies = movieList.size();
        return "filtered";
    }
    
    /**
     * Validation method - called automatically by Struts 2
     */
    public void validateAddMovie() {
        // Validate movie name
        if (movieName == null || movieName.trim().isEmpty()) {
            addFieldError("movieName", "Movie name is required");
        }
        
        // Validate rating
        if (movieRating < 0 || movieRating > 5) {
            addFieldError("movieRating", "Rating must be between 0 and 5");
        }
    }
    
    // Getter and Setter methods for all fields
    public String getMovieName() {
        return movieName;
    }
    
    public void setMovieName(String movieName) {
        this.movieName = movieName;
    }
    
    public String getMovieReview() {
        return movieReview;
    }
    
    public void setMovieReview(String movieReview) {
        this.movieReview = movieReview;
    }
    
    public int getMovieRating() {
        return movieRating;
    }
    
    public void setMovieRating(int movieRating) {
        this.movieRating = movieRating;
    }
    
    public List<Movie> getMovies() {
        return movies;
    }
    
    public void setMovies(List<Movie> movies) {
        this.movies = movies;
    }
    
    public int getTotalMovies() {
        return totalMovies;
    }
    
    public void setTotalMovies(int totalMovies) {
        this.totalMovies = totalMovies;
    }
    
    public int getFilterRating() {
        return filterRating;
    }
    
    public void setFilterRating(int filterRating) {
        this.filterRating = filterRating;
    }
    
    public List<Movie> getFilteredMovies() {
        return filteredMovies;
    }
    
    public void setFilteredMovies(List<Movie> filteredMovies) {
        this.filteredMovies = filteredMovies;
    }
}