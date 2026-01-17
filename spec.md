
You're going to help me plan the implementation of a new SwiftUI based iOS application both the problem statement and requirements are as follows:

# Problem Statement

Build an iOS application where the player plays a puzzle game based on the N-Queens problem. The user’s goal is to place n queens on an nxn chessboard such that no two queens threaten each other (no same row, column, or diagonal).

While we don't mind you leverage modern code generation tools, we expect you to fully understand and own 100% of the code and disclose the extent of their use in your workflow.

# Requirements

## Gameplay

* Let the player select a board size (n ≥ 4, since below that there are no solutions).
* Render an interactive n×n chessboard.
* User can tap to place/remove queens.
* Provide real-time validation of queen placement and highlight conflicts.
* Display a win screen when the user successfully solves it.

## UI

* Dynamic chessboard that can be of different sizes.
* Queens should be visually clear (♛, image or icon).
* Conflicting placements should be clearly marked.
* Simple, extensible and clean design.

## Nice-to-haves

* Show a counter of queens left.
* Let user restart/reset the game.

## Testing & Architecture

* Focus on lean but strong architecture (your choice).
* Have a clear testing strategy and strong coverage.
* Maintain clear separation of UI and logic.

# Implementation Requirements

# Game Play

* If you need more information about the N-Queens/Eight Queens problem see - https://warwick.ac.uk/fac/sci/maths/general/outreach/urss/n-queens-urss-workbook_16.pdf

# UI

* Ensure the UI scales between iPhone and iPad, landscape is not supported
* Avoid custom UI, utilise only standard SwiftUI components
* For the queen icon use the asset named "queen" from the asset catalog
* For the chess board use light and medium blue shades for the squares
* Show conflictling placements by highlighting the squares between the conflicting queens in red (with some transparancy)