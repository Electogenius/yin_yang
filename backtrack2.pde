// Backtracking 2: to be written.
// Read cells with game.get(i, j) and change them with game.set(i, j, state).

static void backtrack2(Game game) {
  solve(game, 0);
}
static boolean solve(Game game, int index) {
  if (index == game.w * game.h) {
    return verifyComplete(game);
  }
  int i = index / game.h;
  int j = index % game.h;
  if (game.get(i, j).isSet) {
    return solve(game, index + 1);
  }
  game.set(i, j, CellState.WHITE);
  if (check2x2(game, i, j)) {
    if (canConnect(game, true) && canConnect(game, false)) {
      if (checkLockedCells(game)) {
        if (solve(game, index + 1)) {
          return true;
        }
      }
    }
  }
  undo(game, i, j);
  game.set(i, j, CellState.BLACK);
  if (check2x2(game, i, j)) {
    if (canConnect(game, true) && canConnect(game, false)) {
      if (checkLockedCells(game)) {
        if (solve(game, index + 1)) {
          return true;
        }
      }
    }
  }
  undo(game, i, j);
  return false;
}
static void undo(Game game, int i, int j) {
  game.grid.grid[i][j] = CellState.UNSET;
  
}
static boolean check2x2(Game game, int i, int j) {
  for (int x = i - 1; x <= i; x++) {
    for (int y = j - 1; y <= j; y++) {
      if (x < 0 || y < 0 || x + 1 >= game.w || y + 1 >= game.h) {
        continue;
      }
      CellState a = game.get(x, y);
      CellState b = game.get(x + 1, y);
      CellState c = game.get(x, y + 1);
      CellState d = game.get(x + 1, y + 1);
      if (!a.isSet || !b.isSet || !c.isSet || !d.isSet) {
        continue;
      }
      if (a.isWhite == b.isWhite &&
          b.isWhite == c.isWhite &&
          c.isWhite == d.isWhite) {
        return false;
      }
      if (a.isWhite == d.isWhite &&
          b.isWhite == c.isWhite &&
          a.isWhite != b.isWhite) {
        return false;
      }
    }
  }
  return true;
}
static boolean canConnect(Game game, boolean white) {
  boolean[][] visited = new boolean[game.w][game.h];
  int[][] queue = new int[game.w * game.h][2];
  int startI = -1;
  int startJ = -1;
  int total = 0;
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      CellState cell = game.get(i, j);
      if (cell.isSet && cell.isWhite == white) {
        total++;
        if (startI == -1) {
          startI = i;
          startJ = j;
        }
      }
    }
  }
  if (total == 0) {
    return true;
  }
  int front = 0;
  int rear = 0;
  queue[rear][0] = startI;
  queue[rear][1] = startJ;
  rear++;
  visited[startI][startJ] = true;
  int[] dx = {1, -1, 0, 0};
  int[] dy = {0, 0, 1, -1};
  while (front < rear) {
    int x = queue[front][0];
    int y = queue[front][1];
    front++;
    for (int k = 0; k < 4; k++) {
      int nx = x + dx[k];
      int ny = y + dy[k];
      if (!game.isInside(nx, ny)) {
        continue;
      }
      if (visited[nx][ny]) {
        continue;
      }
      CellState next = game.get(nx, ny);
      if (!next.isSet || next.isWhite == white) {
        visited[nx][ny] = true;
        queue[rear][0] = nx;
        queue[rear][1] = ny;
        rear++;
      }
    }
  }
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      CellState cell = game.get(i, j);
      if (cell.isSet && cell.isWhite == white && !visited[i][j]) {
        return false;
      }
    }
  }
  return true;
}
static boolean checkLockedCells(Game game) {
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      if (game.get(i, j).isSet) {
        continue;
      }
      game.set(i, j, CellState.WHITE);
      boolean whitePossible = check2x2(game, i, j) &&
                              canConnect(game, true) &&
                              canConnect(game, false);
      undo(game, i, j);
      game.set(i, j, CellState.BLACK);
      boolean blackPossible = check2x2(game, i, j) &&
                              canConnect(game, true) &&
                              canConnect(game, false);
      undo(game, i, j);
      if (!whitePossible && !blackPossible) {
        return false;
      }
    }
  }
  return true;
}
static boolean verifyComplete(Game game) {
  for (int i = 0; i < game.w - 1; i++) {
    for (int j = 0; j < game.h - 1; j++) {
      CellState a = game.get(i, j);
      CellState b = game.get(i + 1, j);
      CellState c = game.get(i, j + 1);
      CellState d = game.get(i + 1, j + 1);
      if (a.isWhite == b.isWhite &&
          b.isWhite == c.isWhite &&
          c.isWhite == d.isWhite) {
        return false;
      }
      if (a.isWhite == d.isWhite &&
          b.isWhite == c.isWhite &&
          a.isWhite != b.isWhite) {
        return false;
      }
    }
  }
  if (!canConnect(game, true)) {
    return false;
  }
  if (!canConnect(game, false)) {
    return false;
  }
  return true;
}
