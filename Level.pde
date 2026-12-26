
// Stores the starting configuration of a game board

class Level {
  int w, h;
  ArrayList<Integer[]> fixeds; // each int[] is [i, j, isWhite]
  
  Level(int _w, int _h, ArrayList<Integer[]> f) {
    fixeds = f; w = _w; h = _h;
  }
  Level(int _w, int _h, Integer[][] f) {
    w = _w; h = _h;
    fixeds = new ArrayList<>();
    for (Integer[] a : f) fixeds.add(a);
  }
  
  Grid toGrid() {
    Grid g = new Grid(w, h);
    for (Integer[] arr : fixeds)
      g.grid[arr[0]][arr[1]] = arr[2] == 1 ? CellState.WHITEFIXED : CellState.BLACKFIXED;
    return g;
  }
}

//Level test = new Level(4, 4, new Integer[][]{{0, 0, 0}, {3, 3, 0}, {0, 3, 0}, {3, 0, 0}});
Level test = new Level(40, 40, new Integer[][]{});
