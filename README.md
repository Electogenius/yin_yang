# Yin_Yang

A Processing implementation of the yin-yang puzzle game along with various algorithms for solving the game with multiple strategies

## Rules
- The grid must entirely be filled with black or white cells.
- All white cells must be connected together and all black cells must be connected together (connected means connected by horizontal/vertical movement, not diagonal)
- No 2x2 square of any color can be formed

# Algorithms implemented
1. Backtracking
	1. A simple backtracking that searches through the grid column-wise and prunes branches where the no-2x2 rule is violated. Connectedness is checked at leaf nodes of the state space tree.

