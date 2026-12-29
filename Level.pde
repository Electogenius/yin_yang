// Stores the starting configuration of a game board

class Level {
  int w, h;
  String difficulty;
  ArrayList<Integer[]> fixeds; // each int[] is [i, j, isWhite]

  // each string is one row of the board, as it looks on screen
  Level(String difficulty, String... rows) {
    this.difficulty = difficulty;
    w = rows[0].length();
    h = rows.length;
    fixeds = new ArrayList<>();
    for (int j = 0; j < h; j++) for (int i = 0; i < w; i++) {
      char c = rows[j].charAt(i);
      if (c != '.') fixeds.add(new Integer[] {i, j, c == 'W' ? 1 : 0});
    }
  }

  String name() {
    return w + "x" + h + " " + difficulty;
  }

  Grid toGrid() {
    Grid g = new Grid(w, h);
    for (Integer[] arr : fixeds)
      g.grid[arr[0]][arr[1]] = arr[2] == 1 ? CellState.WHITEFIXED : CellState.BLACKFIXED;
    return g;
  }
}

// The levels in the level dropdown. Add, remove or edit them here.
// W: white, B: black, .: empty. Boards must be square.
Level[] levels = {
  new Level("Easy",
    "W..",
    "WW.",
    "W.B"),
  new Level("Medium",
    "W.W",
    ".W.",
    "B.."),
  new Level("Hard",
    "B..",
    ".B.",
    "B.."),

  new Level("Easy",
    "WB.B",
    ".B.B",
    "WB..",
    "...W"),
  new Level("Medium",
    "BBBW",
    "W.W.",
    "....",
    "...."),
  new Level("Hard",
    "B..W",
    "..W.",
    "W...",
    "...."),

  new Level("Easy",
    "...W.",
    "W..B.",
    ".W..W",
    "WB..W",
    "BBB.B"),
  new Level("Medium",
    "W....",
    ".BB..",
    "..BWW",
    "W...W",
    "B...."),
  new Level("Hard",
    "W.B..",
    "....B",
    ".W.B.",
    ".....",
    "...W."),

  new Level("Easy",
    "W...WW",
    "..B.B.",
    ".BWW..",
    "W.W.B.",
    ".WW.BW",
    "WB...B"),
  new Level("Medium",
    ".W....",
    "...BW.",
    ".WW.WB",
    "....W.",
    ".BW.WB",
    "...W.W"),
  new Level("Hard",
    "..W..B",
    "...WW.",
    "..BB..",
    "...B..",
    "..B..B",
    "...B.."),
};
