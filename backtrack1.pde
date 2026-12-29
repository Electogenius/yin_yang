static void backtrack1(Game game) {
  ArrayList<int[]> moves = new ArrayList<int[]>();
  boolean solved = check2x2(game.grid) && backtrack1At(game, moves);
  game.display(solved ? "Solution found!" : "No solution found!");
}
static boolean backtrack1At(Game game, ArrayList<int[]> moves) {
  int mark = moves.size();
  while (true) {
    boolean foundForced = false;
    for (int y = 0; y < game.h && !foundForced; y++) {
      for (int x = 0; x < game.w; x++) {
        if (game.get(x, y) != CellState.UNSET) continue;
        ArrayList<CellState> domain = possibleColors(game, x, y);
        if (domain.size() == 0) {
          undoTo(game, moves, mark);
          return false;
        }
        if (domain.size() == 1) {
          game.set(x, y, domain.get(0));
          moves.add(new int[] {x, y});
          foundForced = true;
          break;
        }
      }
    }
    if (!foundForced) break;
  }
  if (isBoardFilled(game)) {
    if (isSolved(game.grid)) return true;
    undoTo(game, moves, mark);
    return false;
  }
  int[] cell = selectNextCell(game);
  if (cell == null) {
    undoTo(game, moves, mark);
    return false;
  }
  int x = cell[0], y = cell[1];
  ArrayList<CellState> domain = possibleColors(game, x, y);
  for (CellState colour : domain) {
    int branchMark = moves.size();
    game.set(x, y, colour);
    moves.add(new int[] {x, y});
    if (backtrack1At(game, moves)) return true;
    undoTo(game, moves, branchMark);
  }
  undoTo(game, moves, mark);
  return false;
}
static ArrayList<CellState> possibleColors(Game game, int x, int y) {
  ArrayList<CellState> colors = new ArrayList<CellState>();
  for (CellState colour : new CellState[] {CellState.BLACK, CellState.WHITE}) {
    game.grid.setCell(x, y, colour);
    boolean valid = true;
    for (int bx = x - 1; bx <= x; bx++) {
      for (int by = y - 1; by <= y; by++) {
        if (bx >= 0 && by >= 0 && bx + 1 < game.w && by + 1 < game.h) {
          CellState a = game.get(bx, by), b = game.get(bx + 1, by), c = game.get(bx, by + 1), d = game.get(bx + 1, by + 1);
          if (a.isSet && b.isSet && c.isSet && d.isSet && a.isWhite == b.isWhite && b.isWhite == c.isWhite && c.isWhite == d.isWhite) valid = false;
        }
      }
    }
    if (valid) colors.add(colour);
    game.grid.setCell(x, y, CellState.UNSET);
  }
  return colors;
}
static int[] selectNextCell(Game game) {
  int[] best = null;
  int bestDomain = Integer.MAX_VALUE, bestFilled = -1;
  boolean bestInterior = false;
  for (int y = 0; y < game.h; y++) {
    for (int x = 0; x < game.w; x++) {
      if (game.get(x, y) != CellState.UNSET) continue;
      int domainSize = possibleColors(game, x, y).size();
      int filled = countFilledNeighbours(game, x, y);
      boolean interior = x > 0 && x < game.w - 1 && y > 0 && y < game.h - 1;
      if (best == null || domainSize < bestDomain || (domainSize == bestDomain && filled > bestFilled) || (domainSize == bestDomain && filled == bestFilled && interior && !bestInterior)) {
        best = new int[] {x, y};
        bestDomain = domainSize;
        bestFilled = filled;
        bestInterior = interior;
      }
    }
  }
  return best;
}
static int countFilledNeighbours(Game game, int x, int y) {
  int count = 0;
  for (int dy = -1; dy <= 1; dy++) {
    for (int dx = -1; dx <= 1; dx++) {
      if (dx == 0 && dy == 0) continue;
      int nx = x + dx, ny = y + dy;
      if (game.isInside(nx, ny) && game.get(nx, ny).isSet) count++;
    }
  }
  return count;
}
static boolean isBoardFilled(Game game) {
  for (int x = 0; x < game.w; x++) {
    for (int y = 0; y < game.h; y++) {
      if (!game.get(x, y).isSet) return false;
    }
  }
  return true;
}
static void undoTo(Game game, ArrayList<int[]> moves, int mark) {
  while (moves.size() > mark) {
    int[] cell = moves.remove(moves.size() - 1);
    game.set(cell[0], cell[1], CellState.UNSET);
  }
}