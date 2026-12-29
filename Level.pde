// Stores the starting configuration of a game board

class Level {
  int w, h;
  String difficulty;
  int[][] coins; // coins[i][j] where i = column (x), j = row (y)

  // rows[j][i] is written row-by-row as it looks on screen
  Level(String difficulty, int[][] rows) {
    this.difficulty = difficulty;
    h = rows.length;
    w = rows[0].length;
    coins = new int[w][h];
    for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) {
      coins[i][j] = rows[j][i];
    }
  }

  String name() {
    return w + "x" + h + " " + difficulty;
  }

  Grid toGrid() {
    Grid g = new Grid(w, h);
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      g.setCoins(i, j, coins[i][j]);
    }
    return g;
  }
}

// The levels in the level dropdown. Add, remove or edit them here.
// Each value is the coin count for that square (0-99). Boards must be square.
Level[] levels = {
  // 3x3
  new Level("Easy", new int[][] {
    { 1, 2, 3 },
    { 4, 5, 6 },
    { 7, 8, 9 },
  }),
  new Level("Medium", new int[][] {
    { 0, 14, 9 },
    { 11, 18, 6 },
    { 7, 13, 0 },
  }),
  new Level("Hard", new int[][] {
    { 0, 0, 48 },
    { 0, 52, 11 },
    { 41, 12, 0 },
  }),

  // 4x4
  new Level("Easy", new int[][] {
    { 0, 1, 2, 8 },
    { 2, 7, 9, 7 },
    { 1, 6, 8, 6 },
    { 3, 2, 7, 9 },
  }),
  new Level("Medium", new int[][] {
    { 12, 0, 18, 5 },
    { 15, 22, 9, 14 },
    { 0, 11, 20, 3 },
    { 17, 6, 13, 19 },
  }),
  new Level("Hard", new int[][] {
    { 0, 2, 68, 0 },
    { 1, 0, 74, 65 },
    { 71, 63, 4, 82 },
    { 0, 59, 89, 0 },
  }),

  // 5x5
  new Level("Easy", new int[][] {
    { 0, 2, 1, 7, 8 },
    { 3, 8, 6, 9, 7 },
    { 1, 9, 7, 8, 6 },
    { 2, 1, 3, 8, 9 },
    { 7, 6, 2, 1, 0 },
  }),
  new Level("Medium", new int[][] {
    { 14, 0, 19, 6, 25 },
    { 22, 27, 8, 17, 11 },
    { 3, 15, 28, 0, 21 },
    { 18, 10, 16, 24, 9 },
    { 26, 0, 12, 20, 4 },
  }),
  new Level("Hard", new int[][] {
    { 0, 0, 72, 18, 0 },
    { 0, 81, 64, 91, 14 },
    { 67, 15, 0, 2, 78 },
    { 59, 88, 3, 0, 84 },
    { 0, 76, 69, 95, 0 },
  }),

  // 6x6
  new Level("Easy", new int[][] {
    { 0, 1, 3, 2, 7, 9 },
    { 2, 8, 9, 7, 8, 6 },
    { 1, 7, 2, 1, 9, 8 },
    { 3, 8, 7, 2, 8, 7 },
    { 2, 9, 8, 1, 6, 9 },
    { 1, 2, 0, 3, 7, 8 },
  }),
  new Level("Medium", new int[][] {
    { 16, 0, 24, 11, 31, 7 },
    { 28, 33, 5, 22, 18, 29 },
    { 9, 19, 0, 14, 34, 2 },
    { 25, 13, 27, 30, 8, 21 },
    { 4, 35, 12, 26, 0, 17 },
    { 32, 6, 20, 15, 23, 10 },
  }),
  new Level("Hard", new int[][] {
    { 0, 1, 86, 74, 0, 92 },
    { 2, 0, 95, 68, 83, 1 },
    { 79, 88, 0, 3, 61, 77 },
    { 64, 91, 4, 0, 94, 69 },
    { 0, 72, 85, 66, 0, 2 },
    { 99, 13, 71, 89, 3, 0 },
  }),
};
