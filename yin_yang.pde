// Yin-Yang puzzle game implemented in Processing
// implemented to be playable by a user or a computer

final int[] SPEEDS = {1, 10, 200}; // moves per second

boolean userMode = true; // true: user plays, false: computer plays
Level level;
Game game; // the user's game, or the game an algorithm has just played
Player player; // playback of the algorithm's moves, null until one is chosen
int speed = SPEEDS[1];

Button userButton, computerButton;
Button previousButton, playButton, nextButton, resetButton;
Button[] speedButtons = new Button[SPEEDS.length];
Dropdown levelDropdown, algorithmDropdown;
Dropdown openDropdown = null; // the dropdown whose menu is open, if any

void setup() {
  size(1000, 1000);
  frameRate(60);
  textFont(createFont("SansSerif", 20));

  userButton = new Button("User plays", 160, 20, 160, 40);
  computerButton = new Button("Computer plays", 330, 20, 180, 40);

  String[] levelNames = new String[levels.length];
  for (int k = 0; k < levels.length; k++) levelNames[k] = levels[k].name();
  String[] algorithmNames = new String[algorithms.length];
  for (int k = 0; k < algorithms.length; k++) algorithmNames[k] = algorithms[k].name;
  levelDropdown = new Dropdown("Select level", levelNames, 160, 70, 220, 40);
  algorithmDropdown = new Dropdown("Select algorithm", algorithmNames, 400, 70, 260, 40);

  previousButton = new Button("Previous", 160, 900, 105, 44);
  playButton = new Button("Play", 275, 900, 90, 44);
  nextButton = new Button("Next", 375, 900, 80, 44);
  resetButton = new Button("Reset", 465, 900, 85, 44);
  for (int k = 0; k < SPEEDS.length; k++)
    speedButtons[k] = new Button(SPEEDS[k] + "/s", 615 + k * 77, 900, 71, 44);

  selectLevel(0);
}

void draw() {
  if (player != null) player.update(speed);
  updateControls();

  background(0xff468c48);
  Grid activeGrid = player != null ? player.grid : game.grid;
  if (player != null) player.draw();
  else game.grid.drawGrid();

  textSize(24);
  textAlign(RIGHT, CENTER);
  fill(0xffffffff);
  text("Score: " + activeGrid.score() + " / " + activeGrid.totalCoins(), GRID_X + GRID_SIZE, 40);

  textSize(24);
  textAlign(LEFT, CENTER);
  fill(0xffffffff);
  text(statusText(), 160, 860);

  userButton.draw();
  computerButton.draw();
  previousButton.draw();
  playButton.draw();
  nextButton.draw();
  resetButton.draw();
  for (Button b : speedButtons) b.draw();
  levelDropdown.draw();
  algorithmDropdown.draw();
  if (openDropdown != null) openDropdown.drawMenu(); // last, so it is on top of everything
}

String statusText() {
  if (userMode) return game.message.isEmpty() ? "Click the cells to fill the grid" : game.message;
  if (player == null) return "Select an algorithm to run it";
  if (player.moves.isEmpty()) return "No moves recorded";
  String s = "Move " + player.step + " / " + player.moves.size();
  return player.atEnd() ? s + "   " + game.message : s;
}

// set which controls can be used and how they look
void updateControls() {
  boolean hasMoves = player != null && !player.moves.isEmpty();
  userButton.active = userMode;
  computerButton.active = !userMode;
  algorithmDropdown.enabled = !userMode;
  previousButton.enabled = hasMoves && player.step > 0;
  playButton.enabled = hasMoves;
  playButton.label = hasMoves && player.playing ? "Pause" : "Play";
  nextButton.enabled = hasMoves && !player.atEnd();
  resetButton.enabled = userMode || hasMoves;
  for (int k = 0; k < SPEEDS.length; k++) {
    speedButtons[k].enabled = !userMode;
    speedButtons[k].active = !userMode && speed == SPEEDS[k];
  }
}

void mousePressed() {
  // an open menu takes every click, so nothing below it can be hit
  if (openDropdown != null) {
    Dropdown d = openDropdown;
    openDropdown = null;
    int option = d.optionAt(mouseX, mouseY);
    if (option >= 0) {
      if (d == levelDropdown) selectLevel(option);
      else selectAlgorithm(option);
    }
    return;
  }

  updateControls();
  if (levelDropdown.clicked(mouseX, mouseY)) openDropdown = levelDropdown;
  else if (algorithmDropdown.clicked(mouseX, mouseY)) openDropdown = algorithmDropdown;
  else if (userButton.clicked(mouseX, mouseY)) setMode(true);
  else if (computerButton.clicked(mouseX, mouseY)) setMode(false);
  else if (previousButton.clicked(mouseX, mouseY)) {
    player.pause();
    player.goTo(player.step - 1);
  } else if (playButton.clicked(mouseX, mouseY)) {
    if (player.playing) player.pause();
    else player.play();
  } else if (nextButton.clicked(mouseX, mouseY)) {
    player.pause();
    player.goTo(player.step + 1);
  } else if (resetButton.clicked(mouseX, mouseY)) {
    if (userMode) restart();
    else {
      player.pause();
      player.goTo(0);
    }
  } else {
    for (int k = 0; k < SPEEDS.length; k++)
      if (speedButtons[k].clicked(mouseX, mouseY)) speed = SPEEDS[k];
    if (userMode) game.onClick(mouseX, mouseY, mouseButton == RIGHT);
  }
}

// back to the level's starting board, with no algorithm chosen
void restart() {
  game = new Game(level);
  player = null;
  algorithmDropdown.select(-1);
}

void setMode(boolean user) {
  if (userMode == user) return;
  userMode = user;
  restart();
}

void selectLevel(int index) {
  level = levels[index];
  levelDropdown.select(index);
  restart();
}

// run the algorithm to the end on a new game, then play back the moves it made
void selectAlgorithm(int index) {
  algorithmDropdown.select(index);
  game = new Game(level);
  algorithms[index].solver.solve(game);
  player = new Player(level, game.moves);
  player.play();
}
