# Yin_Yang Backtracking

A Processing implementation of the yin-yang puzzle game along with various algorithms for solving the game with multiple strategies

## Rules
- The grid must entirely be filled with black or white cells.
- All white cells must be connected together and all black cells must be connected together (connected means connected by horizontal/vertical movement, not diagonal)
- No 2x2 square of any color can be formed

# Algorithms implemented
1. Backtracking
	1. A simple backtracking that searches through the grid column-wise and prunes branches where the no-2x2 rule is violated. Connectedness is checked at leaf nodes of the state space tree.
2. Backtracking 2
	1. An empty function in `backtrack2.pde`, ready to be written.

## Controls
- **User plays:** left click cycles a cell through black, white and empty. Right click cycles the other way.
- **Computer plays:** choosing an algorithm runs it on the selected level and plays back its moves. Undone moves count as steps.
- **Previous / Next:** pause and move one step.
- **Play / Pause:** play the moves at 1, 10 or 200 moves per second.
- **Reset:** clears your cells, or returns the playback to move 0.

## Adding an algorithm
1. Write a function that takes a `Game`, in a new tab. Read cells with `game.get` and change them with `game.set`, which records every move.
2. Add a line for it to `algorithms` in `Algorithms.pde`.

## Adding a level
Add it to `levels` in `Level.pde`. Each string is one row: `W` is white, `B` is black and `.` is empty. Boards must be square.
