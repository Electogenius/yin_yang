/// utility functions for checking validity of grid

// returns true if there are no 2x2 squares of same color in grid
static boolean check2x2(Grid grid) {
  for (int i = 0; i < grid.w - 1; i++) {
    for (int j = 0; j < grid.h - 1; j++) {
      CellState a = grid.grid[i][j], b = grid.grid[i][j+1], c = grid.grid[i+1][j], d = grid.grid[i+1][j+1];
      if (a.isSet && b.isSet && c.isSet && d.isSet && a.isWhite == b.isWhite && b.isWhite == c.isWhite && c.isWhite == d.isWhite) {
        //for (int e = 0; e < 4; e++) grid.highlight(i + e/2, j + e%2);
        return false;
      }
    }
  }
  return true;
}

static <E> boolean contains(E[] array, E item) {for (E x : array) if (x == item) return true; return false;}

// return the number of components of any given color
static int countComponents(Grid grid, CellState states[]) {
  var visited = new boolean[grid.w][grid.h];
  int components = 0;
  for (int i = 0; i < grid.w; i++) for (int j = 0; j < grid.h; j++) {
    if (contains(states, grid.grid[i][j]) && !visited[i][j]) {
      dfsGrid(grid, states, i, j, visited);
      components++;
    }
  }
  return components;
}
 
// perform dfs from (i, j)
static void dfsGrid(Grid grid, CellState states[], int i, int j, boolean[][] visited) {
  visited[i][j] = true;
  for (int e = 0; e < 4; e++) { // all 4 neighbors
    int dx = e >= 2 ? 0 : -1 + 2 * e; // -1 1 0 0
    int dy = e < 2 ? 0 : -5 + 2 * e; // 0 0 -1 1
    if (grid.isInside(i + dx, j + dy) && contains(states, grid.grid[i + dx][j + dy]) && !visited[i + dx][j + dy]) {
      dfsGrid(grid, states, i + dx, j + dy, visited);
    }
  }
}

// count number of cells of any one of the given states
static int count(Grid grid, CellState[] states) {
  int count = 0;
  for (int i = 0; i < grid.w; i++) for (int j = 0; j < grid.h; j++) {
    if (contains(states, grid.grid[i][j])) {
      count++;
    }
  }
  return count;
}

// check if the grid is fully solved
static boolean isSolved(Grid grid) {
  return count(grid, new CellState[] { CellState.UNSET }) == 0 && check2x2(grid)
    && countComponents(grid, new CellState[] { CellState.WHITE, CellState.WHITEFIXED }) == 1
    && countComponents(grid, new CellState[] { CellState.BLACK, CellState.BLACKFIXED }) == 1;
}
