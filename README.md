
# tafeel_task


## Overview
This Flutter project, named tafeel_task Assignment, is a mobile application designed to list users  and user details .

## Features

- **Listing user**: View a list of user  with essential details about it like name and email.
- **user details**: show user with more details .



## Screenshots
<img width="1080" height="2400" alt="Screenshot_1760014276" src="https://github.com/user-attachments/assets/dcafa6ad-2598-4899-ac9a-b260444f21ea" />
<img width="1080" height="2400" alt="Screenshot_1760014289" src="https://github.com/user-attachments/assets/b491eb00-f0a1-4533-9fd3-8f185ee415f7" />




# tafeel_task

## Architecture

The tafeel_task Assignment project follows a clean and modular architecture, separating concerns to enhance maintainability and scalability. The architecture is inspired by the Flutter BLoC (Business Logic Component) pattern.

### Architecture Components

1. **Presentation Layer (UI):**
   - Widgets: Responsible for rendering the user interface.
   - Screens: Represent individual screens of the application.
   - controller(state management): Manage the presentation logic.

2. **Domian Layer (contract)**
   - Entitys: models of the data without serialization to the data.
   - BaseRepositories: it will be abstract class to be as contract between data and domain .
   - usecase: it only node which is connect to Presentation Layer.


3. **Data Layer:**
   - dataSource: Communicate with external APIs or databases.
   - Models: inherit from Entitys and make factory to serialized  the data return from API.
   - Repositories: implemantion to BaseRepositories to handle request from data source.

### Architecture Flow

![clean_Arch](https://github.com/user-attachments/assets/b9ce5d54-dc3a-4112-bbed-187362be3374)


*Clean Architecture With Flutter *


## Getting Started

Follow these steps to run the project locally:

1. Clone the repository:

   ```bash
   git clone https://github.com/MohamedAbdelbaky544/tafeel_task.git

2. Navigate to the Project Directory:
  
   ```bash
   cd tafeel_task

3. Install Dependencies:
  
   ```bash
   flutter pub get

4. Run the App:

   ```bash
   flutter run
