
static int bestScore1;
static CellState[][] bestBoard1;


// Main Branch and Bound function
static void branchAndBound1(Game game) {

    CellState[][] board = new CellState[game.w][game.h];

    int currentScore = 0;
    int remainingCoins = 0;

    // Copy the current board and calculate the scores
    for (int i = 0; i < game.w; i++) {
        for (int j = 0; j < game.h; j++) {
            board[i][j] = game.get(i, j);

            if (board[i][j] == CellState.WHITE) {
                currentScore += game.getCoins(i, j);
            }

            if (board[i][j] == CellState.UNSET) {
                remainingCoins += game.getCoins(i, j);
            }
        }
    }

    bestScore1 = -1;
    bestBoard1 = null;

    // Start searching from the first cell
    search1(game, board, 0, currentScore, remainingCoins);

    // Apply the best solution to the actual game
    if (bestBoard1 != null) {
        for (int i = 0; i < game.w; i++) {
            for (int j = 0; j < game.h; j++) {
                if (game.get(i, j) != bestBoard1[i][j]) {
                    game.set(i, j, bestBoard1[i][j]);
                }
            }
        }

        game.display("Solved! Score: " + bestScore1);
    } else {
        game.display("No valid solution found");
    }
}


// Recursive Branch and Bound search
static void search1(Game game, CellState[][] board, int position, int currentScore, int remainingCoins) {

    int totalCells = game.w * game.h;

    // All cells have been considered
    if (position == totalCells) {
        if (isValidBoard1(game, board)) {
            if (currentScore > bestScore1) {
                bestScore1 = currentScore;
                bestBoard1 = new CellState[game.w][game.h];
                for (int i = 0; i < game.w; i++) {
                    for (int j = 0; j < game.h; j++) {
                        bestBoard1[i][j] = board[i][j];
                    }
                }
            }
        }

        return;
    }

    int row = position / game.h;
    int col = position % game.h;

    // Skip cells that are already assigned
    if (board[row][col] != CellState.UNSET) {
        search1(game, board, position + 1, currentScore, remainingCoins);
        return;
    }

    // Calculate the upper bound
    int upperBound = currentScore + remainingCoins;

    // Prune branches that cannot improve the best score
    if (upperBound <= bestScore1) {
        return;
    }

    int coins = game.getCoins(row, col);

    // Try White
    board[row][col] = CellState.WHITE;

    if (check2x2Board1(game, board)) {

        search1(game, board, position + 1, currentScore + coins, remainingCoins - coins);
    }

    // Undo the White assignment
    board[row][col] = CellState.UNSET;


    // Try Black
    board[row][col] = CellState.BLACK;

    if (check2x2Board1(game, board)) {

        search1(game, board, position + 1, currentScore, remainingCoins - coins);
    }

    // Undo the Black assignment
    board[row][col] = CellState.UNSET;
}


// Check the 2x2 constraint
static boolean check2x2Board1(Game game, CellState[][] board) {

    for (int i = 0; i < game.w - 1; i++) {
        for (int j = 0; j < game.h - 1; j++) {

            CellState a = board[i][j];
            CellState b = board[i][j + 1];
            CellState c = board[i + 1][j];
            CellState d = board[i + 1][j + 1];

            if (a != CellState.UNSET && a == b && b == c && c == d) {

                return false;
            }
        }
    }

    return true;
}


// Check all winning conditions
static boolean isValidBoard1(Game game, CellState[][] board) {

    if (!check2x2Board1(game, board)) {
        return false;
    }

    // Both colours must be connected
    return countComponentsBoard1(game, board, CellState.WHITE) == 1
        && countComponentsBoard1(game, board, CellState.BLACK) == 1;
}


// Count connected groups of a particular colour
static int countComponentsBoard1(Game game, CellState[][] board, CellState target) {

    boolean[][] visited = new boolean[game.w][game.h];
    int components = 0;

    for (int i = 0; i < game.w; i++) {
        for (int j = 0; j < game.h; j++) {

            if (board[i][j] == target && !visited[i][j]) {

                dfsBoard1(game, board, target, i, j, visited);
                components++;
            }
        }
    }

    return components;
}


// DFS to visit connected cells
static void dfsBoard1(Game game, CellState[][] board, CellState target, int i, int j, boolean[][] visited) {

    visited[i][j] = true;

    int[] dx = {-1, 1, 0, 0};
    int[] dy = {0, 0, -1, 1};

    for (int k = 0; k < 4; k++) {

        int ni = i + dx[k];
        int nj = j + dy[k];

        if (game.isInside(ni, nj) && board[ni][nj] == target && !visited[ni][nj]) {

            dfsBoard1(game, board, target, ni, nj, visited);
        }
    }
}
