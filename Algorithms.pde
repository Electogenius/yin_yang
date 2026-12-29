// The algorithms in the algorithm dropdown

interface Solver {
  void solve(Game game);
}

class Algorithm {
  final String name;
  final Solver solver;

  Algorithm(String name, Solver solver) {
    this.name = name;
    this.solver = solver;
  }
}

// To add an algorithm, write its function in a new tab and add a line here.
Algorithm[] algorithms = {
  new Algorithm("Backtracking", game -> backtrack1(game)),
  new Algorithm("Backtracking 2", game -> backtrack2(game)),
};
