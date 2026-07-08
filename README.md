# MovieReviewRecords - Struts 2 Web Application

A beginner-friendly Java web application built with Struts 2 framework for managing movie reviews.

## 📋 Project Overview

This application demonstrates the MVC (Model-View-Controller) architecture using:
- **Model**: Movie.java (data representation)
- **View**: JSP files (user interface)
- **Controller**: MovieAction.java (business logic)

## 🚀 Features

- Add new movies with name, review, and rating (0-5)
- View all movies in a formatted list
- Filter movies by rating
- Form validation
- Responsive web design
- In-memory storage (no database required)

## 📁 Project Structure

```
MovieReviewRecords/
├── pom.xml                                    # Maven configuration
├── src/
│   └── main/
│       ├── java/
│       │   ├── struts.xml                     # Struts configuration
│       │   └── com/moviereview/
│       │       ├── model/
│       │       │   └── Movie.java             # Movie model class
│       │       └── action/
│       │           └── MovieAction.java       # Controller class
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml                    # Web application descriptor
│           └── jsp/
│               ├── addMovie.jsp               # Add movie form
│               └── movieList.jsp              # Display movies
└── README.md                                  # This file
```

## 🛠️ Prerequisites

1. **Java Development Kit (JDK) 8 or higher**
2. **Apache Maven 3.6+**
3. **Apache Tomcat 9.0+**
4. **VS Code** with Java extensions

## 📦 Required Dependencies

The application uses these Struts 2 dependencies (defined in pom.xml):
- struts2-core (2.5.30)
- javax.servlet-api (3.1.0)
- jsp-api (2.2)
- jstl (1.2)

## 🔧 Setup Instructions for VS Code

### Step 1: Install Required VS Code Extensions
1. Open VS Code
2. Install these extensions:
   - Extension Pack for Java (Microsoft)
   - Tomcat for Java (Wei Shen)
   - Maven for Java (Microsoft)

### Step 2: Open the Project
1. Open VS Code
2. File → Open Folder
3. Select the `MovieReviewRecords` folder

### Step 3: Build the Project
1. Open VS Code terminal (Ctrl + `)
2. Navigate to project directory:
   ```bash
   cd MovieReviewRecords
   ```
3. Clean and compile the project:
   ```bash
   mvn clean compile
   ```
4. Package the application:
   ```bash
   mvn clean package
   ```

### Step 4: Configure Tomcat in VS Code
1. Press `Ctrl + Shift + P` to open command palette
2. Type "Java: Configure Runtime" and select it
3. Add your Tomcat installation path under "Tomcat Servers"

### Step 5: Deploy and Run
1. In VS Code Explorer, right-click on the generated `MovieReviewRecords.war` file in `target/` folder
2. Select "Run on Tomcat Server"
3. Or manually copy `target/MovieReviewRecords.war` to Tomcat's `webapps/` folder
4. Start Tomcat server

### Step 6: Access the Application
1. Open your web browser
2. Navigate to: `http://localhost:8080/MovieReviewRecords/`
3. You should see the "Add Movie" form

## 🎯 How to Use the Application

### Adding a Movie
1. Go to `http://localhost:8080/MovieReviewRecords/`
2. Fill in the movie details:
   - **Movie Name**: Required field
   - **Movie Review**: Optional description
   - **Movie Rating**: Select from 0-5 stars
3. Click "Add Movie"

### Viewing Movies
1. Click "View All Movies" button
2. See the total count of movies
3. Browse through all added movies

### Filtering Movies
1. On the movie list page
2. Use the "Filter by Rating" dropdown
3. Select desired rating (0-5 stars or "All Ratings")
4. Click "Filter" button

## 🔍 Key Learning Points

### MVC Architecture
- **Model (Movie.java)**: Represents data structure
- **View (JSP files)**: User interface presentation
- **Controller (MovieAction.java)**: Handles user requests and business logic

### Struts 2 Concepts Demonstrated
- Action classes extending ActionSupport
- Form validation using validate methods
- Result mapping in struts.xml
- Struts tags in JSP files
- Static data storage (ArrayList)

### Form Validation
- Server-side validation in MovieAction.java
- Field-level error messages
- Required field validation
- Range validation for ratings

## 🐛 Troubleshooting

### Common Issues and Solutions

1. **Port 8080 already in use**
   - Change Tomcat port in `server.xml`
   - Or stop other services using port 8080

2. **ClassNotFoundException**
   - Ensure all dependencies are in `WEB-INF/lib/`
   - Run `mvn clean package` to rebuild

3. **404 Error**
   - Check if WAR file is properly deployed
   - Verify Tomcat is running
   - Check application context path

4. **Validation not working**
   - Ensure method name follows pattern: `validate{ActionMethod}`
   - Check field names match between Action and JSP

## 📚 Next Steps for Learning

1. **Add Database Integration**: Replace ArrayList with JDBC/JPA
2. **Add More Validations**: Client-side JavaScript validation
3. **Enhance UI**: Add CSS frameworks like Bootstrap
4. **Add Security**: Implement authentication and authorization
5. **Add AJAX**: Dynamic form submissions without page refresh

## 🤝 Contributing

This is a learning project. Feel free to:
- Add new features
- Improve the UI
- Add more validation rules
- Enhance error handling

## 📄 License

This project is created for educational purposes and is free to use and modify.

---

**Happy Learning! 🎓**