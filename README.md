# CarSelectorApp

**CarSelectorApp** is a simple iOS app built using **SwiftUI**. The app allows users to:
- Select a car manufacturer.
- View and choose car models for the selected manufacturer.
- See a summary of the selected car manufacturer and model.

The app uses an external API for fetching the car manufacturers and models, with pagination support for large datasets. The app is built using the **MVVM architecture**, and async/await is used for handling network calls.

## Features
- **Two main views**: 
  1. Manufacturer selection.
  2. Model selection.
- **Pagination**: The app loads 15 manufacturers or models at a time, with a "load more" mechanism as the user scrolls.
- **SwiftUI**: The UI is fully built using SwiftUI, making it modern, declarative, and responsive.
- **MVVM architecture**: The app follows the MVVM pattern to separate business logic from the view.
- **Async/Await for Networking**: Uses Swift's `async/await` for networking, providing a clean and modern way to handle asynchronous tasks.
- **Alerts**: Shows a SwiftUI alert when a model is selected, displaying the chosen manufacturer and model.

## Architecture
The app is structured using the **MVVM** (Model-View-ViewModel) pattern:
- **Views**: SwiftUI views for displaying the list of manufacturers and models (`ManufacturerListView`, `ModelListView`).
- **ViewModels**: Responsible for data fetching and providing the views with the necessary information (`ManufacturerViewModel`, `ModelViewModel`).
- **Network Layer**: Handles API requests and pagination (`NetworkService`, `APIEndpoints`).

## API Usage
The app interacts with the following APIs to fetch car data:
1. **Manufacturers API**: Fetches car manufacturers with pagination.
2. **Models API**: Fetches car models based on the selected manufacturer.

The base URL for the API is:  
`http://api-aws-eu-qa-1.auto1-test.com`  
API Key: `coding-puzzle-client-449cc9d`

### Example API Endpoints:
- **Manufacturers**:  
  `http://api-aws-eu-qa-1.auto1-test.com/v1/car-types/manufacturer?page=0&pageSize=15&wa_key=coding-puzzle-client-449cc9d`
  
- **Models**:  
  `http://api-aws-eu-qa-1.auto1-test.com/v1/car-types/main-types?manufacturer=107&page=0&pageSize=15&wa_key=coding-puzzle-client-449cc9d`

## How to Build and Run the Project
### Prerequisites:
- **Xcode 15+**.
- **iOS 17+** (deployment target).

### Steps to Build and Run:
1. Clone this repository.
   ```bash
   git clone <repository-url>
