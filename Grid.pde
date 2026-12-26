// Stores the state of a grid cell
enum CellState {
  UNSET(false, false, false),
    WHITEFIXED(true, true, true),
    BLACKFIXED(false, true, true),
    WHITE(true, false, true),
    BLACK(false, false, true);

  final boolean isWhite;
  final boolean isFixed;
  final boolean isSet;

  CellState(boolean isWhite, boolean isFixed, boolean isSet) {
    this.isWhite = isWhite;
    this.isFixed = isFixed;
    this.isSet = isSet;
  }
}
 
// stores state of a full grid and takes care of rendering
class Grid {
  CellState[][] grid;
  int w;
  int h;
  int cw, ch; // cell width and cell height
  int r; // radius
  Grid (int w, int h) {
    this.w = w;
    this.h = h;
    this.cw = (width / (w + 3));
    this.ch = (height / (h + 3));
    this.r = min(cw, ch);
    grid = new CellState[w][h];
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      grid[i][j] = CellState.UNSET;
    }
  }

  int[] gridToCoords(int i, int j) {
    return new int[] {cw * (i + 2), ch * (j + 2)};
  }

  int[] coordsToGrid(int x, int y) {
    return new int[] {round((float) x / cw) - 2, round((float) y / ch) - 2};
  }
  
  void drawCell(int i, int j) {
    int[] coords = gridToCoords(i, j);
    fill(cellColor(grid[i][j]));
    circle(coords[0], coords[1], r - 10);
    if (grid[i][j].isFixed) {
      push();
      noStroke();
      fill(0xff888888);
      circle(coords[0], coords[1], 20);
      pop();
    }
  }

  void drawGrid() {
    push();
    //noStroke();
    strokeWeight(5);

    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      drawCell(i, j);
    }
    pop();
  }

  int cellColor(CellState s) {
    return s == CellState.UNSET ? 0xff55aa55 : !s.isWhite ? 0 : 0xffffffff;
  }

  void setCell(int i, int j, CellState next) {
    grid[i][j] = next;
  }

  void cycleCell(int i, int j, boolean right) {
    var cur = grid[i][j];
    if (cur.isFixed) return;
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
    //drawCell(i, j);
    int[] coords = gridToCoords(i, j);
    push();
    noFill();
    stroke(0xffff0000); strokeWeight(5);
    circle(coords[0], coords[1], r - 10);
    pop();
  }
  
  void wipe() {
    for (int i = 0; i < w; i++) for (int j = 0; j < h; j++) {
      if (!grid[i][j].isFixed) grid[i][j] = CellState.UNSET;
    }
    drawGrid();
  }
}
