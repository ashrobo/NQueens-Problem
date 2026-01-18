# N-Queens Puzzle Game

An iOS puzzle game where players place N queens on an N×N chessboard such that no two queens threaten each other.

## Requirements

- Xcode 15.0+
- iOS 17.0+
- Swift 5.9+

## Build & Run

1. Open `NQueensProblem.xcodeproj` in Xcode
2. Select a simulator or device (iPhone or iPad)
3. Press `Cmd + R` to build and run

## Testing

### Run All Tests
```
Cmd + U
```

Or via command line:
```bash
xcodebuild test -scheme NQueensProblem -destination 'platform=iOS Simulator,name=iPhone 16'
```

### Test Coverage

The project includes comprehensive unit tests for:
- **GameBoardTests** - Core game logic, conflict detection, win conditions
- **GameViewModelTests** - State management, user interactions

## Architecture

### MVVM Pattern

The app follows the **Model-View-ViewModel** architecture pattern:

```
┌─────────────────────────────────────────────────────────┐
│                        Views                            │
│  ContentView, ChessboardView, SquareView, WinView       │
└─────────────────────────┬───────────────────────────────┘
                          │ @Observable
┌─────────────────────────▼───────────────────────────────┐
│                    ViewModel                            │
│                   GameViewModel                         │
│         (state management, user actions)                │
└─────────────────────────┬───────────────────────────────┘
                          │
┌─────────────────────────▼───────────────────────────────┐
│                      Models                             │
│              GameBoard, Position                        │
│     (game logic, conflict detection, win condition)     │
└─────────────────────────────────────────────────────────┘
```

### Key Design Decisions

#### 1. Value Types for Game State

`GameBoard` and `Position` are structs (value types) rather than classes. This provides:
- Predictable state mutations
- Thread safety
- Easy equality comparisons

#### 2. @Observable (iOS 17+)

Using the modern `@Observable` macro instead of `ObservableObject` for:
- Cleaner syntax without `@Published` wrappers
- Automatic fine-grained observation
- Better performance with selective view updates

#### 3. Conflict Detection Algorithm

The conflict detection uses an O(n²) pairwise comparison algorithm:
- For each pair of queens, check if they share a row, column, or diagonal
- Diagonal conflict: `abs(row1 - row2) == abs(col1 - col2)`
- Computes squares between conflicting queens for visual highlighting

#### 4. Single-Screen UI

All game controls are on one screen for simplicity:
- Board size selector (flow layout with capsules)
- Queens counter showing placed/remaining
- Interactive chessboard
- Reset button
- Win overlay with confetti animation

#### 5. Separation of Concerns

- **Models**: Pure game logic with no UI dependencies
- **ViewModel**: Bridges models and views, handles user actions
- **Views**: Purely presentational, no business logic

## Project Structure

```
NQueensProblem/
├── Models/
│   ├── Position.swift         # Board coordinate
│   └── GameBoard.swift        # Game state & logic
├── ViewModels/
│   └── GameViewModel.swift    # State management
├── Views/
│   ├── ChessboardView.swift   # N×N grid
│   ├── SquareView.swift       # Individual square
│   ├── WinView.swift          # Victory modal
│   └── ConfettiView.swift     # Celebration animation
├── Extensions/
│   └── Color+ChessBoard.swift # Board colors
├── ContentView.swift          # Main game screen
└── NQueensProblemApp.swift    # App entry point

NQueensProblemTests/
├── GameBoardTests.swift       # Model tests
└── GameViewModelTests.swift   # ViewModel tests
```

## Game Rules

1. Select a board size (4×4 to 12×12)
2. Tap squares to place or remove queens
3. Queens cannot share the same row, column, or diagonal
4. Conflicting positions are highlighted in red
5. Place exactly N queens with no conflicts to win

## Features

- Dynamic board sizes (4-12)
- Real-time conflict visualization
- Queens remaining counter
- Victory celebration with confetti animation
- Reset functionality
- Responsive layout for iPhone and iPad (portrait)
