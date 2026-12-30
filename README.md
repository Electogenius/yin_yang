# Yin_Yang Branch-and-Bound

A Processing implementation of the yin-yang puzzle game along with various algorithms for solving the game with multiple strategies

## Rules
- Every cell stores a number of coins (0–99).
- The grid must be entirely filled with black or white cells (there are no fixed/clue cells).
- All white cells must be connected together and all black cells must be connected together (connected means connected by horizontal/vertical movement, not diagonal).
- No 2x2 square of any color can be formed.
- **Score** is the total number of coins in white cells. The goal is to find a valid coloring that **maximizes** the score.

# Algorithms implemented
1. Branch & Bound 1 (`branchAndBound1.pde`)
	1. Depth-first Branch & Bound with a naive upper bound (`currentScore + remainingCoins`) and same-color 2x2 pruning.
2. Branch & Bound 2 (`branchAndBound2.pde` + `MinHeap.pde`)
	1. Best-first Branch & Bound using a custom binary Min-Heap (ordered by highest upper bound first), largest-coin-first branching, a tighter greedy vertex-disjoint 2x2 upper bound, checkerboard & same-color 2x2 pruning, BFS reachability (`canConnect`), and 1-step locked-cell lookahead (`checkLockedCells`).

## Controls
- **User plays:** left click cycles a cell through black, white and empty. Right click cycles the other way.
- **Computer plays:** choosing an algorithm runs it on the selected level and plays back its moves. Undone moves count as steps.
- **Previous / Next:** pause and move one step.
- **Play / Pause:** play the moves at 1, 10 or 200 moves per second.
- **Reset:** clears your cells, or returns the playback to move 0.

## Adding an algorithm
1. Write a function that takes a `Game`, in a new tab. Read cells with `game.get`, read coins with `game.getCoins` / `game.score` / `game.totalCoins`, and change cells with `game.set`, which records every move.
2. Add a line for it to `algorithms` in `Algorithms.pde`.

## Adding a level
Add it to `levels` in `Level.pde` using a square `int[][]` matrix literal where each inner array is one row of coin counts (0–99).
