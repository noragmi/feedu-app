# FeedU – Student & Instructor Learning Platform

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-Mobile%20App-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Dart-Language-blue?logo=dart" />
  <img src="https://img.shields.io/badge/Supabase-Backend-green?logo=supabase" />
  <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-orange" />
</p>

## 📌 Project Overview

**FeedU** is a Flutter mobile application designed for both **students** and **instructors**.

The application helps instructors manage classrooms, create class entry codes, view students, track student levels, post assignments, grade submissions, and monitor classroom performance.

Students can create an account, log in, join a classroom using a class code, view assignments, submit tasks, track grades, and follow their learning progress.

---

## 📸 Screenshots

Put your screenshots inside this folder:

```text
assets/screenshots/
```

Example:

```md
![Login Screen](assets/screenshots/login.png)
![Student Home](assets/screenshots/student_home.png)
![Instructor Dashboard](assets/screenshots/instructor_dashboard.png)
![Classroom Details](assets/screenshots/classroom_details.png)
![Class Code](assets/screenshots/class_code.png)
![Assignments](assets/screenshots/assignments.png)
```

---

## 👥 User Roles

### 🎓 Student

Students can:

- Create an account
- Log in to their account
- Join a classroom using a class code
- View joined classrooms
- View assignments and deadlines
- Submit assignment links
- Track grades
- View personal progress
- Receive notifications

### 👩‍🏫 Instructor

Instructors can:

- Create an account
- Log in to their account
- Create classrooms
- Generate class entry codes
- Share class codes with students
- View students inside each classroom
- Track student levels and performance
- Post assignments
- Review submissions
- Grade students
- Send alerts and notifications
- View dashboard analytics

---

## ✨ Main Features

## 1. Authentication

The app supports authentication for both students and instructors.

Users can sign up, log in, and access screens based on their role.

---

## 2. Classroom Management

Instructors can create classrooms and generate a unique code for each class.

Students can use this code to join the correct classroom.

Main actions:

- Create classroom
- Generate class code
- Join classroom using code
- View classroom information
- View classroom students

---

## 3. Class Code / Join Class

The class code feature allows students to join a classroom easily.

Flow:

```text
Instructor creates classroom
        ↓
System generates class code
        ↓
Instructor shares code
        ↓
Student enters code
        ↓
Student joins classroom
```

---

## 4. Student Management

Instructors can view students inside each classroom.

The instructor can check:

- Student name
- Email
- Classroom name
- Submitted tasks
- Grades
- Student level
- Progress status

---

## 5. Assignment Management

Instructors can create and publish assignments.

Students can view assignments and submit their work.

Flow:

```text
Instructor posts assignment
        ↓
Student views assignment
        ↓
Student submits project/task link
        ↓
Instructor reviews submission
        ↓
Instructor adds grade and feedback
```

---

## 6. Grades and Performance

The system tracks student performance based on grades and submissions.

The instructor can view:

- Class average
- Pending grades
- Submitted assignments
- Missing submissions
- Top students
- Lowest-performing students
- Student performance percentage

---

## 7. Instructor Dashboard

The instructor dashboard gives a full overview of classroom performance.

It includes:

- Total students
- Total assignments
- Pending grading
- Class average
- Student performance chart
- Top students
- Lowest-performing students
- Weekly, monthly, and all-time filters

---

## 8. Student Dashboard

The student dashboard helps students follow their learning progress.

It includes:

- Joined classrooms
- Assigned tasks
- Submitted tasks
- Grades
- Progress percentage
- Notifications

---

## 9. Notifications and Alerts

Instructors can send alerts or announcements to students.

Examples:

- New assignment alert
- Deadline reminder
- Grade update
- General classroom announcement

---

## 🛠️ Tech Stack

- Flutter
- Dart
- Supabase
- PostgreSQL
- BLoC / Cubit
- Clean Architecture
- GoRouter
- GetIt
- Injectable
- Flutter Hooks
- fl_chart
- percent_indicator

---

## 🧱 Project Architecture

The project follows **Clean Architecture** to keep the code organized, scalable, and easy to maintain.

```text
lib/
├── core/
│   ├── services/
│   ├── errors/
│   ├── widgets/
│   ├── utils/
│   └── routes/
│
├── features/
│   ├── authentication/
│   ├── student_dashboard/
│   ├── instructor_dashboard/
│   ├── classroom/
│   ├── assignments/
│   ├── grades/
│   ├── notifications/
│   ├── request_messages/
│   └── settings/
│
└── main.dart
```

---

## 📁 Feature Structure

Each feature is organized using three layers:

```text
feature_name/
├── data/
│   ├── data_sources/
│   ├── models/
│   └── repositories/
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── use_cases/
│
└── presentation/
    ├── cubit/
    ├── pages/
    └── widgets/
```

---

## 🔄 Clean Architecture Flow

```text
UI
 ↓
Cubit / Bloc
 ↓
Use Case
 ↓
Repository
 ↓
Remote Data Source
 ↓
Supabase
```

---

## 🗄️ Database

The backend is built using Supabase and PostgreSQL.

Main tables:

```text
students
instructors
bootcamps
classrooms
classroom_members
assignments
submissions
grades
notifications
request_messages
qr_codes
```

Example relationships:

```text
Instructor → Classrooms
Classroom → Students
Classroom → Assignments
Student → Submissions
Submission → Grade
```

---

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/your-username/your-repository-name.git
```

### 2. Go to project folder

```bash
cd your-repository-name
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Create environment file

Create a `.env` file in the root folder.

```env
SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_supabase_anon_key
```

## 📦 Main Packages

```yaml
flutter_bloc:
flutter_hooks:
supabase_flutter:
go_router:
get_it:
injectable:
fl_chart:
percent_indicator:
easy_localization:
gap:
sizer:
```

---

## 🌟 Project Highlights

- Role-based system for students and instructors
- Student and instructor authentication
- Classroom creation and management
- Class code joining system
- Assignment posting and submission
- Student grading system
- Instructor dashboard analytics
- Student progress tracking
- Notifications
- Supabase backend integration
- Clean Architecture
- Reusable widgets
- Organized feature-based structure

---

## 🔮 Future Improvements

- Real-time chat between students and instructors
- Push notifications
- Attendance reports
- Export student reports as PDF
- Advanced dashboard filters
- AI-based student recommendations
- Dark mode improvements
- Admin dashboard

---

## 👩‍💻 Team Members

- Hanoof Bahafez Allah 
- Dana Abdullah Alanazi
- Nora Alidan

---

## 📄 License

This project is for educational purposes.

---

<p align="center">
  Made with Flutter & Supabase
</p>
