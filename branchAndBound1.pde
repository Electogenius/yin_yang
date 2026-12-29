static void branchAndBound1(Game game) {
  boolean solved = branchAndBound1At(game, 0);
  if (solved) {
    game.display("Solved in " + game.moveCount + " moves");
  } else {
    game.display("No solution");
  }
}

static boolean branchAndBound1At(Game game, int index) {
  int total = game.w * game.h;

  // skip fixed or already-assigned cells
  while (index < total) {
    int i = index / game.w;
    int j = index % game.w;
    if (game.get(i, j) == CellState.UNSET) {
      break;
    }
    index++;
  }

  // base case: all cells are filled
  if (index == total) {
    return isSolved(game.grid);
  }

  int i = index / game.w;
  int j = index % game.w;
  CellState[] candidates = { CellState.WHITE, CellState.BLACK };

  for (CellState candidate : candidates) {
    game.set(i, j, candidate);

    // safe partial pruning: no 2x2 same-color blocks allowed
    if (check2x2(game.grid)) {
      if (branchAndBound1At(game, index + 1)) {
        return true;
      }
    }

    // undo move on backtrack
    game.set(i, j, CellState.UNSET);
  }

  return false;
}
