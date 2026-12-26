/// utility functions for checking validity

// returns true if there are no 2x2 squares of same color in grid
static boolean check2x2(Grid grid) {
  for (int i = 0; i < grid.w - 1; i++) {
    for (int j = 0; j < grid.h - 1; j++) {
      CellState a = grid.grid[i][j], b = grid.grid[i][j+1], c = grid.grid[i+1][j], d = grid.grid[i+1][j+1];
      if (a.isSet && b.isSet && c.isSet && d.isSet && a == b && b == c && c == d) {
        for (int e = 0; e < 4; e++) grid.highlight(i + e/2, j + e%2);
        return false;
      }
    }
  }
  return true;
}
