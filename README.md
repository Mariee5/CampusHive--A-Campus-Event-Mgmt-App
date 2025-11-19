# Campus Hive Final 🎓

A comprehensive cross-platform campus event management application built with Flutter, designed to streamline event organization and participation for students and faculty.

## 📱 About The Project

Campus Hive Final is a feature-rich mobile application that serves as a central hub for campus events and activities. The app provides an intuitive interface for viewing upcoming events, browsing different event categories, and managing event participation across Android, iOS, and web platforms.

### Key Features

- **Event Calendar Integration**: View and manage campus events with an interactive calendar interface
- **Category-Based Navigation**: Browse events by categories including Dance, Music, Sports, Theatre, Literature, Educational activities, and more
- **Image Upload & Processing**: Advanced image upload functionality with text extraction capabilities
- **Real-time Updates**: Stay informed about the latest campus activities and announcements
- **User Authentication**: Secure login system for personalized event management
- **Cross-Platform Support**: Available on Android, iOS, and Web platforms

## 🛠️ Technical Stack

### Frontend
- **Framework**: Flutter (Dart)
- **State Management**: Provider/StatefulWidget
- **UI Components**: Material Design
- **Key Packages**:
  - `table_calendar: ^3.0.0` - Calendar functionality
  - `image_picker: ^1.0.7` - Image selection
  - `file_picker: ^6.1.1` - File management
  - `permission_handler: ^11.0.0` - App permissions
  - `http: ^1.3.0` - Network requests

### Backend
- **Language**: Python
- **Database**: PostgreSQL
- **API Architecture**: RESTful APIs
- **Key Libraries**:
  - Flask/FastAPI - API development
  - psycopg2/SQLAlchemy - Database connectivity
  - JWT - Authentication and authorization

### Features Implementation

- **Database Management**: PostgreSQL with optimized queries for event data storage and retrieval
- **API Services**: Python-based RESTful APIs for seamless data exchange between frontend and backend
- **Image Processing**: Advanced image upload service with text extraction capabilities
- **Event Scheduling**: Calendar integration with notification system
- **Data Security**: Implemented authentication, authorization, and input validation

## 📸 Screenshots

### Login Screen
<img src="screenshots/login.jpg" width="300" alt="Login Screen">

The secure authentication interface allowing users to access their personalized campus event dashboard.

### Home Screen
<img src="screenshots/home.jpg" width="300" alt="Home Screen">

Main dashboard displaying various event categories including Dance, Music, Sports, Theatre, Literature, and Educational activities.

### Event Display
<img src="screenshots/shown.jpg" width="300" alt="Event Display">

Detailed view of campus events with comprehensive information and registration options.

### Image Upload
<img src="screenshots/imgupload.jpg" width="300" alt="Image Upload">

Advanced image upload interface for event posters and promotional materials.

### Text Extraction
<img src="screenshots/text extrcated.jpg" width="300" alt="Text Extraction">

Intelligent text extraction from uploaded images for automated event information processing.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (^3.5.4)
- Dart SDK
- Android Studio / Xcode (for mobile development)
- Python 3.8+ (for backend)
- PostgreSQL database

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/campus_hive_final.git
   cd campus_hive_final
   ```

2. **Install Flutter dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up the backend**
   ```bash
   # Install Python dependencies
   pip install -r requirements.txt
   
   # Configure PostgreSQL connection
   # Update database credentials in your config file
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

### Configuration

1. Update the API endpoint in your Flutter app to point to your backend server
2. Configure PostgreSQL database credentials
3. Set up proper permissions for image and file access

## 📁 Project Structure

```
campus_hive_final/
├── android/              # Android-specific files
├── ios/                  # iOS-specific files
├── lib/                  # Main Dart source code
│   ├── main.dart         # App entry point
│   ├── home.dart         # Home screen
│   ├── splash.dart       # Splash screen
│   ├── calenderevents.dart    # Calendar functionality
│   ├── DepartmentScreen.dart  # Department/category view
│   ├── upload_image_screen.dart   # Image upload UI
│   └── upload_service.dart        # Upload service logic
├── assets/               # Images and static resources
├── screenshots/          # App screenshots
├── web/                  # Web-specific files
└── pubspec.yaml          # Flutter dependencies
```

## 🔧 Backend Architecture

The Python backend provides:
- RESTful API endpoints for event management
- PostgreSQL database integration with proper ORM
- User authentication and session management
- Image processing and text extraction services
- Real-time data synchronization

### API Endpoints (Example)

- `POST /api/auth/login` - User authentication
- `GET /api/events` - Fetch all events
- `GET /api/events/:id` - Get specific event details
- `POST /api/events` - Create new event
- `PUT /api/events/:id` - Update event
- `DELETE /api/events/:id` - Delete event
- `POST /api/upload` - Upload event images

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Authors

- Your Name - Initial work

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Campus community for feedback and testing
- All contributors who helped shape this project

## 📞 Contact

For questions or support, please reach out to [your-email@example.com]

---

Built with ❤️ for the campus community
