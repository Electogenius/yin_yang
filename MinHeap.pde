// Custom binary Min-Heap for Best-First Branch & Bound (Processing-safe, no imports needed)

static class BBNode {
  final CellState[] state; // flattened w * h board state, indexed i * h + j
  final int currentScore;
  final int remainingCoins;
  final int unsetCount;
  final int upperBound;

  BBNode(CellState[] state, int currentScore, int remainingCoins, int unsetCount, int upperBound) {
    this.state = state;
    this.currentScore = currentScore;
    this.remainingCoins = remainingCoins;
    this.unsetCount = unsetCount;
    this.upperBound = upperBound;
  }
}

// Ordered by (-upperBound, unsetCount, -currentScore) so the highest upperBound
// is popped first; ties prefer deeper nodes (fewer unset cells), then higher score.
static class BBMinHeap {
  final ArrayList<BBNode> data = new ArrayList<>();

  boolean isEmpty() {
    return data.isEmpty();
  }

  int size() {
    return data.size();
  }

  void push(BBNode node) {
    data.add(node);
    siftUp(data.size() - 1);
  }

  BBNode pop() {
    int last = data.size() - 1;
    BBNode top = data.get(0);
    BBNode tail = data.remove(last);
    if (!data.isEmpty()) {
      data.set(0, tail);
      siftDown(0);
    }
    return top;
  }

  // Returns < 0 if a should be popped before b (smaller min-heap key)
  int compare(BBNode a, BBNode b) {
    if (a.upperBound != b.upperBound) {
      return Integer.compare(-a.upperBound, -b.upperBound);
    }
    if (a.unsetCount != b.unsetCount) {
      return Integer.compare(a.unsetCount, b.unsetCount);
    }
    return Integer.compare(-a.currentScore, -b.currentScore);
  }

  void siftUp(int idx) {
    while (idx > 0) {
      int parent = (idx - 1) / 2;
      if (compare(data.get(idx), data.get(parent)) < 0) {
        swap(idx, parent);
        idx = parent;
      } else {
        break;
      }
    }
  }

  void siftDown(int idx) {
    int n = data.size();
    while (true) {
      int left = 2 * idx + 1;
      int right = 2 * idx + 2;
      int best = idx;
      if (left < n && compare(data.get(left), data.get(best)) < 0) {
        best = left;
      }
      if (right < n && compare(data.get(right), data.get(best)) < 0) {
        best = right;
      }
      if (best != idx) {
        swap(idx, best);
        idx = best;
      } else {
        break;
      }
    }
  }

  void swap(int i, int j) {
    BBNode tmp = data.get(i);
    data.set(i, data.get(j));
    data.set(j, tmp);
  }
}
