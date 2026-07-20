# Firebase Setup Guide for Elite11

## Prerequisites
- Google Account
- Firebase Account (free tier available)

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **Create a new project**
3. Enter project name: `elite11`
4. Accept terms and click **Create project**
5. Wait for project creation to complete

## Step 2: Enable Authentication

1. In Firebase Console, navigate to **Authentication**
2. Click **Get started**
3. Click **Email/Password**
4. Enable **Email/Password** and **Google Sign-in**
5. Save changes

## Step 3: Create Firestore Database

1. Navigate to **Firestore Database**
2. Click **Create database**
3. Select **Start in production mode**
4. Choose region (closest to your location)
5. Click **Enable**

## Step 4: Set up Storage

1. Navigate to **Storage**
2. Click **Get started**
3. Accept security rules
4. Choose region (same as Firestore)
5. Click **Done**

## Step 5: Add Android App

1. In Project Settings, click **Add app**
2. Select **Android**
3. Enter package name: `com.elite11.app`
4. Download `google-services.json`
5. Place in `android/app/` directory

## Step 6: Add iOS App

1. In Project Settings, click **Add app**
2. Select **iOS**
3. Enter bundle ID: `com.elite11.app`
4. Download `GoogleService-Info.plist`
5. Add to Xcode project

## Step 7: Configure Security Rules

### Firestore Rules

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /drills/{document=**} {
      allow read: if request.auth != null;
    }
    match /workouts/{document=**} {
      allow read: if request.auth != null;
    }
    match /progress/{document=**} {
      allow read, write: if request.auth.uid == resource.data.userId;
    }
  }
}
```

### Storage Rules

```
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /videos/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if request.auth.token.admin == true;
    }
  }
}
```

## Step 8: Get Firebase Config

1. Go to Project Settings
2. Copy Web SDK config
3. Update `lib/firebase_options.dart` with your credentials

## Next Steps

- Seed initial drill data
- Create sample workouts
- Test authentication flow
