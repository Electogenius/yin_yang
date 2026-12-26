// Yin-Yang puzzle game implemented in Processing
// implemented to be playable by a user or a computer

int mode = 0; // 0: menu, 1: playing
Game game;
String command = "";

void setup() {
  size(1000, 1000);
  // game = new Game(6, 6);
  setMode(0);
  
  // immediately run start command
  command = "start";
  runCommand();
  
  frameRate(300);
}

boolean tracing = false; int ii = 0;
void draw() {
  if (mode == 1) {
    //game.grid.drawGrid();
    if (!tracing || ii >= game.moves.size()) return;
    Integer[] arr = game.moves.get(ii++);
    game.grid.grid[arr[0]][arr[1]] = arr[2] == 1 ? CellState.WHITE : CellState.BLACK;
    game.grid.drawGrid();
    game.display("Move "+ii);
  }
}
void mousePressed() {
  if (mode == 1) game.onClick();
}

void setMode(int m) {
  mode = m;
  if (mode == 0) {
    background(0xff000000);
    command = "";
  } else if (mode == 1) {
    background(0xff55aa55);
    game.grid.drawGrid();
  }
}

void keyPressed() {
  if (mode == 1) {
    // in-game keyboard commands
    if (key == 't') println(isSolved(game.grid));
    if (key == 'b') {backtrack1(game);game.grid.drawGrid();}
    if (key == 's') {game.grid.wipe();tracing = true;}
    return;
  }
  
  if (keyCode == BACKSPACE) {
    if (command.length()>0)
      command = command.substring(0, command.length()-1);
  } else if (keyCode == ENTER) {
    runCommand();
    command = "";
    return;
  } else {
    command = command + key;
  }
  background(0xff000000); textSize(40); text(command+"|", 30, 70);
}

void runCommand() {
  if (command.equals("start")) {
    if (game == null) {
      game = new Game(40, 40);
      game.grid = test.toGrid();
    }
    setMode(1);
  }
}
