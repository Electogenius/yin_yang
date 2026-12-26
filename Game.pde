// The class that manages a given game of yin-yang

// provides an abstraction layer for algorithms to play the game
class Game {
  Grid grid;
  int moveCount;
  final int w, h;
  
  ArrayList<Integer[]> moves;
  
  Game(int w, int h) {
    this.grid = new Grid(w, h);
    this.w = w; this.h = h;
    moves = new ArrayList<>();
  }
  
  void set(int i, int j, CellState state) {
    if (!state.isFixed && !this.grid.grid[i][j].isFixed) {
      this.grid.grid[i][j] = state;
      moveCount++;
      moves.add(new Integer[] {i, j, state.isWhite?1:0});
    }
  }
  
  CellState get(int i, int j) {
    return this.grid.grid[i][j];
  }
  
  boolean isInside(int i, int j) {
    return i >= 0 && j >= 0 && i < grid.w && j < grid.h;
  }
  
  void display(String msg) {
    push();
    noStroke();
    textSize(40);
    fill(0xff55aa55);
    rect(0, height - 100, width, 55);
    fill(0xffffffff);
    text(msg, 10, height - 50);
    pop();
  }
  
  void onClick() {
    int[] coords = grid.coordsToGrid(mouseX, mouseY);
    if (isInside(coords[0], coords[1])) {
      // valid grid coord
      grid.cycleCell(coords[0], coords[1], mouseButton == RIGHT);
      grid.drawGrid();
      check2x2(grid);
      if (isSolved(grid)) {
        display("Solved!");
      }
    }
  }
}
