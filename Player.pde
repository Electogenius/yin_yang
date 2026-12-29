// Plays back a finished list of moves on its own grid.
// Algorithms do not know about it: they only fill Game.moves.
class Player {
  final Level level;
  final ArrayList<Integer[]> moves;
  Grid grid;
  int step = 0; // number of moves shown so far
  boolean playing = false;
  float pending = 0; // fraction of the next move that is already due
  int lastTime;

  Player(Level level, ArrayList<Integer[]> moves) {
    this.level = level;
    this.moves = moves;
    grid = level.toGrid();
  }

  boolean atEnd() {
    return step == moves.size();
  }

  void play() {
    if (atEnd()) goTo(0); // play again from the start
    playing = !moves.isEmpty();
    pending = 0;
    lastTime = millis();
  }

  void pause() {
    playing = false;
  }

  void goTo(int target) {
    target = constrain(target, 0, moves.size());
    if (target < step) {
      // going back: rebuild from the level's starting board
      grid = level.toGrid();
      step = 0;
    }
    while (step < target) {
      Integer[] m = moves.get(step++);
      grid.setCell(m[0], m[1], m[2] == -1 ? CellState.UNSET : m[2] == 1 ? CellState.WHITE : CellState.BLACK);
    }
  }

  // called every frame, speed is in moves per second
  void update(int speed) {
    if (!playing) return;
    int now = millis();
    pending += (now - lastTime) * speed / 1000.0;
    lastTime = now;
    int due = floor(pending);
    pending -= due;
    goTo(step + due);
    if (atEnd()) pause();
  }

  void draw() {
    grid.drawGrid();
    if (step > 0) {
      Integer[] last = moves.get(step - 1);
      grid.highlight(last[0], last[1]);
    }
  }
}
