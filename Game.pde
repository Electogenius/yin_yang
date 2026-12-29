// The class that manages a given game of yin-yang

// provides an abstraction layer for algorithms to play the game
class Game {
  Grid grid;
  int moveCount;
  final int w, h;
  String message = ""; // latest message from an algorithm or the game, shown in the status line

  ArrayList<Integer[]> moves; // each move is [i, j, colour], colour: 1 white, 0 black, -1 unset

  Game(Level level) {
    this.grid = level.toGrid();
    this.w = level.w;
    this.h = level.h;
    moves = new ArrayList<>();
  }

  void set(int i, int j, CellState state) {
    this.grid.grid[i][j] = state;
    moveCount++;
    moves.add(new Integer[] {i, j, !state.isSet ? -1 : state.isWhite ? 1 : 0});
  }

  CellState get(int i, int j) {
    return this.grid.grid[i][j];
  }

  int getCoins(int i, int j) {
    return this.grid.getCoins(i, j);
  }

  int score() {
    return this.grid.score();
  }

  int totalCoins() {
    return this.grid.totalCoins();
  }

  boolean isInside(int i, int j) {
    return grid.isInside(i, j);
  }

  void display(String msg) {
    message = msg;
  }

  // a click by the user: left and right cycle the cell in opposite directions
  void onClick(int x, int y, boolean right) {
    int[] coords = grid.coordsToGrid(x, y);
    if (isInside(coords[0], coords[1])) {
      grid.cycleCell(coords[0], coords[1], right);
      if (isSolved(grid)) {
        display("Solved! Score: " + score());
      } else if (count(grid, new CellState[] { CellState.UNSET }) == 0) {
        display("Invalid board (violates rules)");
      } else {
        display("");
      }
    }
  }
}
