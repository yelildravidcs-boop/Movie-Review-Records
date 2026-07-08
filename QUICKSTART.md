# Quick Start Guide - MovieReviewRecords

## ⚡ Fast Setup (5 Minutes)

### Prerequisites Check
- [ ] Java JDK 8+ installed (`java -version`)
- [ ] Maven installed (`mvn -version`)
- [ ] Apache Tomcat 9+ downloaded

### Build & Deploy Steps

1. **Open Terminal in VS Code**
   ```bash
   cd c:\struts-java\MovieReviewRecords
   ```

2. **Build the Project**
   ```bash
   mvn clean package
   ```
   This creates `MovieReviewRecords.war` in the `target/` folder

3. **Deploy to Tomcat**
   - Copy `target/MovieReviewRecords.war` to `[TOMCAT_HOME]/webapps/`
   - Or use VS Code Tomcat extension

4. **Start Tomcat**
   - Windows: `[TOMCAT_HOME]\bin\startup.bat`
   - Linux/Mac: `[TOMCAT_HOME]/bin/startup.sh`

5. **Access Application**
   - Open browser: `http://localhost:8080/MovieReviewRecords/`

## 🎬 Testing the Application

### Test Case 1: Add a Movie
1. Fill in Movie Name: "The Shawshank Redemption"
2. Add Review: "An inspiring tale of hope and friendship"
3. Select Rating: 5 - Excellent
4. Click "Add Movie"
5. ✅ Success message should appear

### Test Case 2: View All Movies
1. Click "View All Movies"
2. ✅ Should see the movie you just added
3. ✅ Total count should show 1

### Test Case 3: Filter by Rating
1. Add more movies with different ratings
2. Use filter dropdown to select a rating
3. Click "Filter"
4. ✅ Only movies with selected rating should appear

### Test Case 4: Validation
1. Try to submit empty movie name
2. ✅ Error message should appear
3. Try rating outside 0-5 range (if manually entered)
4. ✅ Validation error should appear

## 📝 Project Files Explained

| File | Purpose |
|------|---------|
| `Movie.java` | Data model - represents a movie |
| `MovieAction.java` | Controller - handles all operations |
| `struts.xml` | Maps URLs to actions |
| `web.xml` | Configures Struts filter |
| `addMovie.jsp` | Form to add movies |
| `movieList.jsp` | Display and filter movies |
| `pom.xml` | Maven dependencies |

## 🔧 VS Code Setup (Detailed)

### Install Extensions
1. Open VS Code
2. Press `Ctrl+Shift+X`
3. Search and install:
   - "Extension Pack for Java"
   - "Tomcat for Java"
   - "Maven for Java"

### Configure Tomcat
1. Press `Ctrl+Shift+P`
2. Type "Tomcat: Add Tomcat Server"
3. Browse to your Tomcat installation folder
4. Select the folder

### Deploy from VS Code
1. Build: `mvn clean package`
2. Right-click `target/MovieReviewRecords.war`
3. Select "Run on Tomcat Server"
4. Browser opens automatically

## 🚨 Common Errors & Fixes

### Error: "Cannot find struts.xml"
**Fix**: Ensure `struts.xml` is in `src/main/java/` folder

### Error: "404 Not Found"
**Fix**: 
- Check Tomcat is running
- Verify WAR deployed to webapps
- Use correct URL: `http://localhost:8080/MovieReviewRecords/`

### Error: "ClassNotFoundException"
**Fix**: Run `mvn clean package` to rebuild with all dependencies

### Error: "Port 8080 in use"
**Fix**: 
- Stop other services on port 8080
- Or change Tomcat port in `server.xml`

## 📊 Application Flow

```
User Request → Struts Filter → Action Class → Business Logic → JSP View → Response
```

### Example Flow: Adding a Movie
1. User fills form in `addMovie.jsp`
2. Form submits to `addMovie.action`
3. Struts calls `MovieAction.addMovie()`
4. Validation runs automatically
5. If valid: Movie added to ArrayList
6. Returns to `addMovie.jsp` with success message

## 🎓 Learning Checklist

After completing this project, you should understand:
- [x] MVC architecture pattern
- [x] Struts 2 action classes
- [x] Struts configuration (struts.xml)
- [x] JSP with Struts tags
- [x] Form validation
- [x] Request/Response handling
- [x] In-memory data storage

## 📞 Need Help?

1. Check README.md for detailed documentation
2. Review code comments in Java files
3. Verify all files are in correct locations
4. Check Tomcat logs: `[TOMCAT_HOME]/logs/catalina.out`

---

**Ready to start? Run `mvn clean package` now! 🚀**