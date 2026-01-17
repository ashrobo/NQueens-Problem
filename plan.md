# N-Queens Puzzle Game - Implementation Plan

## Overview
Build an iOS SwiftUI app where players solve the N-Queens puzzle by placing n queens on an n×n chessboard with no conflicts. **Single-screen design** with all controls on the same screen as the chessboard.

## Architecture: MVVM
- **Model**: Game logic (board state, conflict detection, win condition)
- **ViewModel**: State management with `@Observable` (iOS 17+)
- **View**: SwiftUI components for UI

---

## File Structure

```
NQueensProblem/
├── Models/
│   ├── Position.swift           # Row/column coordinate struct
│   └── GameBoard.swift          # Board state, conflict detection, win logic
├── ViewModels/
│   └── GameViewModel.swift      # @Observable game state management
├── Views/
│   ├── ChessboardView.swift     # n×n grid using LazyVGrid
│   ├── SquareView.swift         # Individual square with queen/highlight
│   └── WinView.swift            # Victory overlay
├── Extensions/
│   └── Color+ChessBoard.swift   # Light/medium blue colors
├── ContentView.swift            # Single-screen UI (modify existing)
└── NQueensProblemApp.swift      # Entry point (existing)

NQueensProblemTests/
├── GameBoardTests.swift         # Conflict detection, win condition tests
└── GameViewModelTests.swift     # State management tests
```

---

## Single-Screen Layout

```
┌─────────────────────────────────┐
│         N-Queens Puzzle         │  <- Title
├─────────────────────────────────┤
│  Board Size: [4] [5] [6]...     │  <- Picker/Segmented Control
├─────────────────────────────────┤
│  Queens: 3/8    Remaining: 5    │  <- Status bar
├─────────────────────────────────┤
│                                 │
│        ┌───┬───┬───┬───┐        │
│        │   │ ♛ │   │   │        │
│        ├───┼───┼───┼───┤        │
│        │   │   │   │ ♛ │        │  <- Chessboard
│        ├───┼───┼───┼───┤        │
│        │ ♛ │   │   │   │        │
│        ├───┼───┼───┼───┤        │
│        │   │   │ ♛ │   │        │
│        └───┴───┴───┴───┘        │
│                                 │
├─────────────────────────────────┤
│           [ Reset ]             │  <- Controls
└─────────────────────────────────┘
        ↓ Win overlay when solved ↓
```

**Controls on same screen:**
- **Board Size Picker**: Changes board size (4-12), starts new game
- **Status**: "Queens: X/N" and "Remaining: Y"
- **Reset Button**: Clears current board, keeps same size

---

## Key Implementation Details

### 1. Position Model
```swift
struct Position: Hashable, Equatable {
    let row: Int
    let column: Int
}
```

### 2. GameBoard Model
- Store queens as `Set<Position>`
- **Conflict detection**: Check same row, column, or diagonal (`abs(rowDiff) == abs(colDiff)`)
- **Win condition**: `queenPositions.count == size && noConflicts`
- **Key method**: `squaresBetween(_:_:)` returns squares on attack path (excluding the queens themselves)

### 3. Conflict Highlighting Logic
Highlight **only** the squares between conflicting queens (not the queens themselves).

### 4. ChessboardView
- Use `LazyVGrid` with fixed-size `GridItem`s
- Colors: Light blue `#ADD9F2`, Medium blue `#66A6CC`
- Conflict overlay: `Color.red.opacity(0.4)`

### 5. Queen Display
- Use asset: `Image("queen")` from asset catalog
- Scale to fit within square with 10% padding

---

## Implementation Order

### Phase 1: Core Models
1. Create `Models/Position.swift`
2. Create `Models/GameBoard.swift` with full conflict detection
3. Create `NQueensProblemTests/GameBoardTests.swift`

### Phase 2: ViewModel
4. Create `ViewModels/GameViewModel.swift` using `@Observable`
5. Create `NQueensProblemTests/GameViewModelTests.swift`

### Phase 3: UI Components
6. Create `Extensions/Color+ChessBoard.swift`
7. Create `Views/SquareView.swift`
8. Create `Views/ChessboardView.swift`
9. Create `Views/WinView.swift`

### Phase 4: Main Screen
10. Update `ContentView.swift` with single-screen layout

### Phase 5: Final Polish
11. Run tests and verify build

---

## Configuration Notes

- **iOS Target**: 17.0+ (use `@Observable`)
- **Board Sizes**: 4 to 12
- **Orientation**: Portrait only
- **Queen Asset**: Already exists at `Assets.xcassets/queen.imageset`
