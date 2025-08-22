# AI-Powered Spending Tracker - CloudWalk Tech Test

A Flutter app that allows users to manage their spendings using **natural language commands**. Users can **add, edit, and remove spendings** simply by typing commands, which are interpreted by an AI agent.

**You can see here the video of me implementing, debugging and testing during development:**
[Link to the video in the Drive.](https://drive.google.com/file/d/1w-M2MGqUraLOjAjlVef46YAo3zqU7Ek0/view?usp=sharing)

---

## 📱 Features

- **Single-Screen App**: Simple and clean UI.
- **Natural Language Input**: Users can type commands like:
  - "Add a coffee expense of 4.50 dollars"
  - "Change the coffee expense to 5 dollars"
  - "Remove the coffee expense"
- **Spending List Management**:
  - Add, update, and remove spendings.
  - Each spending includes:
    - `id` (unique identifier)
    - `name`
    - `description`
    - `date`
    - `amount`
- **Beautiful UI**:
  - Spending cards with rounded corners, shadows, and placeholders.
  - Text input expands up to 5 lines.
  - Send button next to the input field.
  - Loading indicator while processing API requests.
- **Reactive State Management**:
  - Uses **Provider** for UI updates.
  - Store injected via **GetIt** for easy access across the app.
- **Async AI Integration**:
  - Commands are processed asynchronously.
  - Placeholder API function can be mocked for testing.

---

## 🏗 App-development details

### 1. **State Management**
- **SpendingsViewModel** (`ChangeNotifier`):
  - Stores spendings in a **`LinkedHashMap<String, Spending>`** for O(1) add/remove/update.
  - Notifies listeners on state changes.
- **GetIt**:
  - Provides a singleton store instance accessible from anywhere.

### 2. **UI Layer**
- **SpendingsScreen**:
  - Displays the list of spendings using `ListView.builder`.
  - Each spending rendered with `SpendingCard` widget.
  - Bottom `TextFormField` + send button for commands.
  - Shows a **loading spinner** when processing commands.

- **SpendingCard**:
  - Receives a `Spending` model.
  - Displays `name`, `id`, `description`, `date`, and `amount`.
  - Uses **placeholders** if fields are missing.
  - Rounded card with shadow for modern look.

### 3. **AI Agent Integration**
- User input is sent to the AI agent as an **async call**.
- AI returns a **structured JSON response**:
```json
{
  "action": "create|update|delete",
  "data": { DTO of the spending for the AI Agent* }
}
```

### 4. **Data Layer**
- Layer where all the external data is managed.
- Here we can find the DTOs, Repository and Services.

### 4. **Domain  Layer**
- Layer where all the internal data and Business logic is managed.
- Here we can find the Domain models, entities and usecases.

---

## 🛠 Packages Used

- provider – Reactive state management
- get_it – Dependency injection

## 🚀 Setup and Test

### 1 - Clone the repository:

- git clone https://github.com/yourusername/spending-ai-app.git


### 2 - Install dependencies:

- flutter pub get


### 3 - Run the app:

- flutter run


### 4 - Testing:

3 cenarios are spected, adding spending, updating and removing. For testing these cenarios you can just use the correct prompt already pre-setted for testing for each of them.

***Observation***: Just copy the prompt bellow and paste in the TextField and hit the send button to see the magic.

- **Prompt for adding**: 'Add a coffee expense of 4.50 dollars for today.'

- **Prompt for editing**: 'Change the coffee expense to 5 dollars instead of 4.50. Great coffee by the way.'

- **Prompt for deleting**: 'Remove the coffee expense from the list.'