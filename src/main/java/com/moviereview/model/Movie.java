package com.moviereview.model;

/**
 * Movie model class to represent a movie with its details
 * This is the Model in MVC architecture
 */
public class Movie {
    private String movieName;
    private String movieReview;
    private int movieRating;
    
    // Default constructor
    public Movie() {
    }
    
    // Parameterized constructor
    public Movie(String movieName, String movieReview, int movieRating) {
        this.movieName = movieName;
        this.movieReview = movieReview;
        this.movieRating = movieRating;
    }
    
    // Getter and Setter methods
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
    
    @Override
    public String toString() {
        return "Movie{" +
                "movieName='" + movieName + '\'' +
                ", movieReview='" + movieReview + '\'' +
                ", movieRating=" + movieRating +
                '}';
    }
}