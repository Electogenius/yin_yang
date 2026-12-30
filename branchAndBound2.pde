static void branchAndBound2(Game game) {
  int bestScore = Integer.MIN_VALUE;
  CellState[] bestState = null;

  BBMinHeap heap = new BBMinHeap();

  int remainingCoins = 0;
  int unsetCount = 0;
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      if (game.get(i, j) == CellState.UNSET) {
        remainingCoins += game.getCoins(i, j);
        unsetCount++;
      }
    }
  }

  int rootScore = game.score();
  int rootBound = computeUpperBound2(game, rootScore, remainingCoins, unsetCount);
  BBNode root = new BBNode(snapshot2(game), rootScore, remainingCoins, unsetCount, rootBound);

  if (root.upperBound > bestScore) {
    heap.push(root);
  }

  while (!heap.isEmpty()) {
    BBNode node = heap.pop();

    // since heap pops highest upperBound first, no remaining node can beat bestScore
    if (node.upperBound <= bestScore) {
      break;
    }

    applyState2(game, node.state);

    // base case
    if (node.unsetCount == 0) {
      if (verifyComplete(game)) {
        bestScore = node.currentScore;
        bestState = node.state;
        break;
      }
      continue;
    }

    int[] nextCell = pickLargestCoinUnsetCell2(game);
    int i = nextCell[0];
    int j = nextCell[1];
    int coins = game.getCoins(i, j);

    CellState[] candidates = { CellState.WHITE, CellState.BLACK };
    for (CellState colour : candidates) {
      game.set(i, j, colour);

      if (check2x2(game, i, j) && canConnect(game, true) && canConnect(game, false) && checkLockedCells(game)) {

        int childScore = node.currentScore + (colour == CellState.WHITE ? coins : 0);
        int childRemaining = node.remainingCoins - coins;
        int childUnset = node.unsetCount - 1;
        int childBound = computeUpperBound2(game, childScore, childRemaining, childUnset);

        if (childBound > bestScore) {
          heap.push(new BBNode(snapshot2(game), childScore, childRemaining, childUnset, childBound));
        }
      }

      undo(game, i, j);
    }
  }

  if (bestState != null) {
    applyState2(game, bestState); // just reflect whatever best so far is
    game.display("Solved! Score: " + bestScore);
  } else {
    game.display("No valid solution found!!!");
  }
}

static CellState[] snapshot2(Game game) { // just a shallow copy
  CellState[] snap = new CellState[game.w * game.h];
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      snap[i * game.h + j] = game.get(i, j);
    }
  }
  return snap;
}

static void applyState2(Game game, CellState[] state) { // apply state of game without unnecessary moves
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      CellState target = state[i * game.h + j];
      if (game.get(i, j) != target) {
        game.set(i, j, target);
      }
    }
  }
}

static int[] pickLargestCoinUnsetCell2(Game game) {
  int bestI = -1;
  int bestJ = -1;
  int bestVal = Integer.MIN_VALUE;
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      if (game.get(i, j) == CellState.UNSET) {
        int val = game.getCoins(i, j);
        if (val > bestVal) {
          bestVal = val;
          bestI = i;
          bestJ = j;
        }
      }
    }
  }
  return new int[] { bestI, bestJ };
}


static int computeUpperBound2(Game game, int currentScore, int remainingCoins, int unsetCount) {
  ArrayList<int[]> candidates = new ArrayList<>(); // arr of {x, y, minVal}

  for (int x = 0; x < game.w - 1; x++) {
    for (int y = 0; y < game.h - 1; y++) {
      boolean hasBlack = false;
      int unsetInBlock = 0;
      int minVal = Integer.MAX_VALUE;

      for (int dx = 0; dx <= 1; dx++) {
        for (int dy = 0; dy <= 1; dy++) {
          CellState s = game.get(x + dx, y + dy);
          if (s.isSet && !s.isWhite) {
            hasBlack = true;
          } else if (!s.isSet) {
            unsetInBlock++;
            int c = game.getCoins(x + dx, y + dy);
            if (c < minVal) {
              minVal = c;
            }
          }
        }
      }

      if (!hasBlack && unsetInBlock > 0) {
        candidates.add(new int[] { x, y, minVal });
      }
    }
  }

  // Insertion sort!
  for (int idx = 1; idx < candidates.size(); idx++) {
    int[] key = candidates.get(idx);
    int pos = idx - 1;
    while (pos >= 0 && candidates.get(pos)[2] < key[2]) {
      candidates.set(pos + 1, candidates.get(pos));
      pos--;
    }
    candidates.set(pos + 1, key);
  }

  boolean[][] used = new boolean[game.w][game.h];
  int forcedBlackCost = 0;

  for (int[] cand : candidates) {
    int x = cand[0];
    int y = cand[1];
    int minVal = cand[2];

    boolean overlaps = false;
    for (int dx = 0; dx <= 1; dx++) {
      for (int dy = 0; dy <= 1; dy++) {
        if (!game.get(x + dx, y + dy).isSet && used[x + dx][y + dy]) {
          overlaps = true;
        }
      }
    }

    if (!overlaps) {
      forcedBlackCost += minVal;
      for (int dx = 0; dx <= 1; dx++) {
        for (int dy = 0; dy <= 1; dy++) {
          if (!game.get(x + dx, y + dy).isSet) {
            used[x + dx][y + dy] = true;
          }
        }
      }
    }
  }

  // "Fallback" thing: if no black cell is placed yet and no block contributed cost,
  // at least the single smallest empty cell must become BLACK.
  if (forcedBlackCost == 0 && unsetCount > 0) {
    boolean hasAnyBlack = false;
    int minAllUnset = Integer.MAX_VALUE;
    for (int i = 0; i < game.w; i++) {
      for (int j = 0; j < game.h; j++) {
        CellState s = game.get(i, j);
        if (s.isSet && !s.isWhite) {
          hasAnyBlack = true;
          break;
        }
        if (!s.isSet) {
          int c = game.getCoins(i, j);
          if (c < minAllUnset) {
            minAllUnset = c;
          }
        }
      }
      if (hasAnyBlack) {
        break;
      }
    }
    if (!hasAnyBlack) {
      forcedBlackCost = minAllUnset;
    }
  }

  return currentScore + remainingCoins - forcedBlackCost;
}

static void undo(Game game, int i, int j) {
  game.set(i, j, CellState.UNSET);
}

static boolean check2x2(Game game, int i, int j) {
  for (int x = i - 1; x <= i; x++) {
    for (int y = j - 1; y <= j; y++) {
      if (x < 0 || y < 0 || x + 1 >= game.w || y + 1 >= game.h) {
        continue;
      }
      CellState a = game.get(x, y);
      CellState b = game.get(x + 1, y);
      CellState c = game.get(x, y + 1);
      CellState d = game.get(x + 1, y + 1);
      if (!a.isSet || !b.isSet || !c.isSet || !d.isSet) {
        continue;
      }
      if (a.isWhite == b.isWhite && b.isWhite == c.isWhite && c.isWhite == d.isWhite) {
        return false;
      }
      if (a.isWhite == d.isWhite && b.isWhite == c.isWhite && a.isWhite != b.isWhite) {
        return false;
      }
    }
  }
  return true;
}

static boolean canConnect(Game game, boolean white) {
  boolean[][] visited = new boolean[game.w][game.h];
  int[][] queue = new int[game.w * game.h][2];
  int startI = -1;
  int startJ = -1;
  int total = 0;
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      CellState cell = game.get(i, j);
      if (cell.isSet && cell.isWhite == white) {
        total++;
        if (startI == -1) {
          startI = i;
          startJ = j;
        }
      }
    }
  }
  if (total == 0) {
    return true;
  }
  int front = 0;
  int rear = 0;
  queue[rear][0] = startI;
  queue[rear][1] = startJ;
  rear++;
  visited[startI][startJ] = true;
  int[] dx = {1, -1, 0, 0};
  int[] dy = {0, 0, 1, -1};
  while (front < rear) {
    int x = queue[front][0];
    int y = queue[front][1];
    front++;
    for (int k = 0; k < 4; k++) {
      int nx = x + dx[k];
      int ny = y + dy[k];
      if (!game.isInside(nx, ny)) {
        continue;
      }
      if (visited[nx][ny]) {
        continue;
      }
      CellState next = game.get(nx, ny);
      if (!next.isSet || next.isWhite == white) {
        visited[nx][ny] = true;
        queue[rear][0] = nx;
        queue[rear][1] = ny;
        rear++;
      }
    }
  }
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      CellState cell = game.get(i, j);
      if (cell.isSet && cell.isWhite == white && !visited[i][j]) {
        return false;
      }
    }
  }
  return true;
}

static boolean checkLockedCells(Game game) {
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      if (game.get(i, j).isSet) {
        continue;
      }
      game.grid.grid[i][j] = CellState.WHITE;
      boolean whitePossible = check2x2(game, i, j) && canConnect(game, true) && canConnect(game, false);
      game.grid.grid[i][j] = CellState.BLACK;
      boolean blackPossible = check2x2(game, i, j) && canConnect(game, true) && canConnect(game, false);
      game.grid.grid[i][j] = CellState.UNSET;
      if (!whitePossible && !blackPossible) {
        return false;
      }
    }
  }
  return true;
}

static boolean verifyComplete(Game game) {
  boolean hasWhite = false;
  boolean hasBlack = false;
  for (int i = 0; i < game.w; i++) {
    for (int j = 0; j < game.h; j++) {
      CellState cell = game.get(i, j);
      if (!cell.isSet) return false;
      if (cell.isWhite) hasWhite = true;
      else hasBlack = true;
    }
  }
  if (!hasWhite || !hasBlack) {
    return false;
  }
  for (int i = 0; i < game.w - 1; i++) {
    for (int j = 0; j < game.h - 1; j++) {
      CellState a = game.get(i, j);
      CellState b = game.get(i + 1, j);
      CellState c = game.get(i, j + 1);
      CellState d = game.get(i + 1, j + 1);
      if (a.isWhite == b.isWhite && b.isWhite == c.isWhite && c.isWhite == d.isWhite) {
        return false;
      }
      if (a.isWhite == d.isWhite && b.isWhite == c.isWhite && a.isWhite != b.isWhite) {
        return false;
      }
    }
  }
  if (!canConnect(game, true)) {
    return false;
  }
  if (!canConnect(game, false)) {
    return false;
  }
  return true;
}
