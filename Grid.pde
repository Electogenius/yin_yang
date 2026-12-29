// Stores the state of a grid cell
enum CellState {
  UNSET(false, false),
    WHITE(true, true),
    BLACK(false, true);

  final boolean isWhite;
  final boolean isSet;

  CellState(boolean isWhite, boolean isSet) {
    this.isWhite = isWhite;
    this.isSet = isSet;
  }
}
 
// the square part of the window that the grid is drawn in
final int GRID_X = 160, GRID_Y = 130, GRID_SIZE = 680;

// stores state of a full grid and takes care of rendering
class Grid {
  CellState[][] grid;
  int[][] coins;
  int w;
  int h;
  float cs; // cell size
  float r; // cell diameter
  Grid (int w, int h) {
    this.w = w;
    this.h = h;
    this.cs = (float) GRID_SIZE / max(w, h);
    this.r = cs * 0.8;
    grid = new CellState[w][h];
    coins = new int[w][h];
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      grid[i][j] = CellState.UNSET;
      coins[i][j] = 0;
    }
  }

  int getCoins(int i, int j) {
    return coins[i][j];
  }

  void setCoins(int i, int j, int value) {
    coins[i][j] = value;
  }

  // sum of coins in white cells currently placed on the grid
  int score() {
    int total = 0;
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      if (grid[i][j].isSet && grid[i][j].isWhite) {
        total += coins[i][j];
      }
    }
    return total;
  }

  // sum of all coins on the grid
  int totalCoins() {
    int total = 0;
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      total += coins[i][j];
    }
    return total;
  }

  // centre of a cell on screen
  float[] gridToCoords(int i, int j) {
    return new float[] {GRID_X + cs * (i + 0.5), GRID_Y + cs * (j + 0.5)};
  }

  int[] coordsToGrid(int x, int y) {
    return new int[] {floor((x - GRID_X) / cs), floor((y - GRID_Y) / cs)};
  }

  void drawCell(int i, int j) {
    float[] c = gridToCoords(i, j);
    CellState s = grid[i][j];
    push();
    noStroke();
    if (s.isSet) {
      // soft shadow below the cell: faint circles stacked on each other
      fill(0, 14);
      for (int k = 0; k < 6; k++) circle(c[0] + r * 0.02, c[1] + r * 0.04, r * (1 + k * 0.02));
      // darker rim, then the face
      fill(s.isWhite ? 0xffd2d2cc : 0xff000000);
      circle(c[0], c[1], r);
      fill(cellColor(s));
      circle(c[0], c[1] - r * 0.012, r * 0.95);
    } else {
      // empty cells look slightly sunken
      fill(0xff3c803f);
      circle(c[0], c[1], r);
      fill(cellColor(s));
      circle(c[0], c[1] + r * 0.02, r * 0.96);
    }
    String label = str(coins[i][j]);
    float sizeFactor = label.length() >= 3 ? 0.30 : label.length() == 2 ? 0.38 : 0.44;
    textSize(r * sizeFactor);
    textAlign(CENTER, CENTER);
    if (!s.isSet) {
      fill(0xffffffff);
      text(label, c[0], c[1] + r * 0.01);
    } else if (s.isWhite) {
      fill(0xff1f1f24);
      text(label, c[0], c[1] - r * 0.02);
    } else {
      fill(0xffd8d8d0);
      text(label, c[0], c[1] - r * 0.02);
    }
    pop();
  }

  void drawGrid() {
    push();
    noStroke();
    fill(0xff55aa55);
    rect(GRID_X - 10, GRID_Y - 10, cs * w + 20, cs * h + 20, 18);
    pop();
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      drawCell(i, j);
    }
  }

  int cellColor(CellState s) {
    return s == CellState.UNSET ? 0xff4b984c : s.isWhite ? 0xfffafaf6 : 0xff26262a;
  }

  void setCell(int i, int j, CellState next) {
    grid[i][j] = next;
  }

  void cycleCell(int i, int j, boolean right) {
    var cur = grid[i][j];
    if (!right) {
      if (cur == CellState.UNSET) {
        grid[i][j] = CellState.BLACK;
      } else if (cur == CellState.WHITE) {
        grid[i][j] = CellState.UNSET;
      } else if (cur == CellState.BLACK) {
        grid[i][j] = CellState.WHITE;
      }
    } else {
      if (cur == CellState.UNSET) {
        grid[i][j] = CellState.WHITE;
      } else if (cur == CellState.WHITE) {
        grid[i][j] = CellState.BLACK;
      } else if (cur == CellState.BLACK) {
        grid[i][j] = CellState.UNSET;
      }
    }
  }
  
  boolean isInside(int i, int j) {
    return i >= 0 && j >= 0 && i < w && j < h;
  }
  
  void highlight(int i, int j) { // highlight a cell
    float[] c = gridToCoords(i, j);
    push();
    noFill();
    stroke(0xffffc83d);
    strokeWeight(5);
    circle(c[0], c[1], r * 1.08);
    pop();
  }
}
