
# ANZCodingTask App

## Overview

This is a simple iOS app that demonstrates fetching and displaying a list of users. It follows the **MVVM-C** (Model-View-ViewModel-Coordinator) architecture to ensure clear separation of concerns and testability.

The app shows a list of users fetched from an API. When a user taps on a list item, it navigates to a detail screen displaying more information about the selected user.


## Technologies Used

- SwiftUI for building the user interface.

- MVVM-C (Model-View-ViewModel-Coordinator) architecture for clear code structure and navigation.

- Combine (@Published) for reactive state updates.

- Async/Await for asynchronous API calls.

- Networking is done with URLSession.

- Dependency Injection for testability

- Nuke (via Swift Package Manager) for image loading and caching.

- Unit testing with XCTest.


## Assumptions

- API responses are consistent and follow the expected user data model

- Errors such as network failures and decoding issues are handled gracefully

- User photos are optional and loaded asynchronously


## Improvements / Future Work

- Add pagination support for large user lists

- Add unit and UI tests for views.

- Enhance error handling and provide retry mechanisms

- Write unit tests for SwiftUI views to increase test coverage

- Improve image caching strategies for performance

- Add localization support for multiple languages




This is a simple demo project and does not represent a full production app.
