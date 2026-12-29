
static int bestScore1;
static CellState[] bestStates1;


// Main function
static void branchAndBound1(Game game) {

    bestScore1 = -1;
    bestStates1 = null;

    int remainingCoins = 0;

    // Calculate the coins in all unset cells
    for (int i = 0; i < game.w; i++) {
        for (int j = 0; j < game.h; j++) {

            if (game.get(i, j) == CellState.UNSET) {
                remainingCoins += game.getCoins(i, j);
            }
        }
    }

    search1(game, 0, game.score(), remainingCoins);

    // Restore the best solution found
    if (bestStates1 != null) {

        int k = 0;

        for (int i = 0; i < game.w; i++) {
            for (int j = 0; j < game.h; j++) {

                if (game.get(i, j) != bestStates1[k]) {
                    game.set(i, j, bestStates1[k]);
                }

                k++;
            }
        }

        game.display("Solved! Score: " + bestScore1);

    } else {
        game.display("No valid solution found");
    }
}


// Recursive Branch and Bound
static void search1(Game game, int position,
                    int currentScore, int remainingCoins) {

    int totalCells = game.w * game.h;

    // All cells have been assigned
    if (position == totalCells) {

        if (isValidBoard1(game)) {

            if (currentScore > bestScore1) {

                bestScore1 = currentScore;

                // Remember the best solution
                bestStates1 = new CellState[totalCells];

                int k = 0;

                for (int i = 0; i < game.w; i++) {
                    for (int j = 0; j < game.h; j++) {
                        bestStates1[k++] = game.get(i, j);
                    }
                }
            }
        }

        return;
    }

    int row = position / game.h;
    int col = position % game.h;

    // Skip cells that are already assigned
    if (game.get(row, col) != CellState.UNSET) {

        search1(game, position + 1,
                currentScore, remainingCoins);

        return;
    }

    // Calculate the upper bound
    int upperBound = currentScore + remainingCoins;

    // Prune the branch
    if (upperBound <= bestScore1) {
        return;
    }

    int coins = game.getCoins(row, col);

    // Try White
    game.set(row, col, CellState.WHITE);

    if (check2x2Game1(game)) {

        search1(game, position + 1,
                currentScore + coins,
                remainingCoins - coins);
    }

    // Backtrack: restore the cell
    game.set(row, col, CellState.UNSET);


    // Try Black
    game.set(row, col, CellState.BLACK);

    if (check2x2Game1(game)) {

        search1(game, position + 1,
                currentScore,
                remainingCoins - coins);
    }

    // Backtrack: restore the cell
    game.set(row, col, CellState.UNSET);
}


// Check the 2x2 constraint using the Game methods
static boolean check2x2Game1(Game game) {

    for (int i = 0; i < game.w - 1; i++) {
        for (int j = 0; j < game.h - 1; j++) {

            CellState a = game.get(i, j);
            CellState b = game.get(i, j + 1);
            CellState c = game.get(i + 1, j);
            CellState d = game.get(i + 1, j + 1);

            if (a != CellState.UNSET &&
                a == b && b == c && c == d) {

                return false;
            }
        }
    }

    return true;
}


// Check the complete board
static boolean isValidBoard1(Game game) {

    return check2x2Game1(game)
        && countComponentsGame1(game, CellState.WHITE) == 1
        && countComponentsGame1(game, CellState.BLACK) == 1;
}


// Count connected components of one colour
static int countComponentsGame1(Game game, CellState target) {

    boolean[][] visited = new boolean[game.w][game.h];

    int components = 0;

    for (int i = 0; i < game.w; i++) {
        for (int j = 0; j < game.h; j++) {

            if (game.get(i, j) == target && !visited[i][j]) {

                dfsGame1(game, target, i, j, visited);
                components++;
            }
        }
    }

    return components;
}


// DFS using Game methods
static void dfsGame1(Game game, CellState target,
                     int i, int j, boolean[][] visited) {

    visited[i][j] = true;

    int[] dx = {-1, 1, 0, 0};
    int[] dy = {0, 0, -1, 1};

    for (int k = 0; k < 4; k++) {

        int ni = i + dx[k];
        int nj = j + dy[k];

        if (game.isInside(ni, nj)
            && game.get(ni, nj) == target
            && !visited[ni][nj]) {

            dfsGame1(game, target, ni, nj, visited);
        }
    }
}
