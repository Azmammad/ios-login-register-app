# 📘 Lesson-18.-Homework Onboarding – Login – Register

## 🎯 Goal
Implement a simple authentication flow using UIKit and SnapKit, applying local persistence concepts.

## 🎨 Design
[Figma Design Link](https://www.figma.com/design/hVpB04xwLF9kKaHcyJgsLV/Onboarding--Login---Register---App-Ui--Community-)

---

## 🔹 General
- UIKit with **programmatic UI**
- **SnapKit** for layout

---

## 📱 Screens
- Welcome  
- Login  
- Register  

---

## 🔹 Functional Requirements

### Navigation
- Welcome → Login  
- Welcome → Register  
- Login ↔ Register  

---

### UserDefaults
- Use a boolean flag `isOnboarded`
- Set `isOnboarded = true` **when the Welcome screen is shown for the first time**
- On app launch:
  - If `isOnboarded == true`, skip the Welcome screen
  - Open the **Login screen**

> `isOnboarded` is **not related** to login or registration.

---

### FileManager + JSON

#### Register
- When the user registers, create a `User` model:
  - `email`
  - `password`
- Save the user to a local JSON file using **FileManager**
- If the file already exists, append the new user to the existing list

#### Login
- When the user logs in, read users from the same JSON file
- Validate the entered email and password against saved users

---

### Singleton
- Create **one** manager (e.g. `AuthStorageManager`)
- Responsible for:
  - Saving users
  - Loading users
- ViewControllers must **not** access FileManager directly
---

### Input Validation
- All input fields must be non-empty
- Email must contain `@`
- Password must be at least **6 characters**
- Show an alert for invalid input
