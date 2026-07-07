# Rails Tutorial Project (Simple App Enhanced Edition)

This application is an extension of the Ruby on Rails Tutorial (7th Edition) curriculum. This project was developed to deepen understanding of the Ruby on Rails framework by implementing additional social media features beyond the standard tutorial scope.

## Key Features
The application includes the core fundamentals from the tutorial, complemented by custom-built features:
- **User Authentication** : A robust system for login, registration, email-based account activation, and password resets.
- **Profile Management** : Functionality for users to manage their profiles and follow/unfollow other users.
- **Microposts** : A system for users to publish short-form content.
- **Social Interactions (Custom Features)** :
    - **Comments** : Users can post comments on microposts.
    - **Likes** : A "like" reaction feature for microposts.

## Technologies Used
- **Ruby on Rails**: The core framework.
- **Hotwire/Turbo**: For dynamic page navigation and interactions.
- **Vite**: Sebagai bundler aset modern untuk CSS dan JavaScript.
- **SQLite/PostgreSQL**: Database management.
- **Active Storage**: Handling image uploads for microposts.

## Project Structure
```
├── app/
│   ├── controllers/    # Contains business logic (User, Microposts, Comments, Likes)
│   ├── models/         # Database relations (User, Micropost, Comment, Like, Relationship)
│   ├── views/          # Templates
│   └── frontend/       # Asset management (CSS/JS) using Vite
├── config/             # Application configurations.
└── db/                 # Database migrations and schema definitions.
```

## Reference
- Ruby on Rails Tutorial (7th Ed.) - Michael Hartl.
