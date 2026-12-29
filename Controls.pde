// Buttons and dropdowns, drawn with plain Processing

class Button {
  final int x, y, w, h;
  String label;
  boolean enabled = true;
  boolean active = false; // drawn as the current choice

  Button(String label, int x, int y, int w, int h) {
    this.label = label;
    this.x = x; this.y = y; this.w = w; this.h = h;
  }

  boolean contains(int mx, int my) {
    return mx >= x && mx < x + w && my >= y && my < y + h;
  }

  boolean clicked(int mx, int my) {
    return enabled && contains(mx, my);
  }

  void draw() {
    boolean hover = openDropdown == null && clicked(mouseX, mouseY);
    push();
    noStroke();
    fill(active ? 0xfff2f2ea : !enabled ? 0xff376b3a : hover ? 0xff2f6a35 : 0xff27592c);
    rect(x, y, w, h, 8);
    fill(active ? 0xff1f4a24 : !enabled ? 0xff7fa582 : 0xffffffff);
    textSize(20);
    textAlign(CENTER, CENTER);
    text(label, x + w / 2, y + h / 2 - 2);
    pop();
  }
}

class Dropdown extends Button {
  final String placeholder;
  final String[] options;
  int selected = -1;

  Dropdown(String placeholder, String[] options, int x, int y, int w, int h) {
    super(placeholder, x, y, w, h);
    this.placeholder = placeholder;
    this.options = options;
  }

  void select(int index) { // -1 for none
    selected = index;
    label = index < 0 ? placeholder : options[index];
  }

  // index of the option of the open menu at this point, or -1
  int optionAt(int mx, int my) {
    int top = y + h + 4;
    if (mx < x || mx >= x + w || my < top) return -1;
    int index = (my - top) / h;
    return index < options.length ? index : -1;
  }

  void draw() {
    super.draw();
    push();
    noStroke();
    fill(enabled ? 0xffffffff : 0xff7fa582);
    triangle(x + w - 26, y + h / 2 - 4, x + w - 12, y + h / 2 - 4, x + w - 19, y + h / 2 + 5);
    pop();
  }

  void drawMenu() {
    int top = y + h + 4;
    int hover = optionAt(mouseX, mouseY);
    push();
    noStroke();
    fill(0, 50);
    rect(x + 3, top + 5, w, h * options.length, 8);
    fill(0xfff2f2ea);
    rect(x, top, w, h * options.length, 8);
    textSize(20);
    textAlign(LEFT, CENTER);
    for (int k = 0; k < options.length; k++) {
      if (k == hover || k == selected) {
        fill(k == hover ? 0xffa9d3a9 : 0xffd9e6d5);
        rect(x, top + k * h, w, h, 8);
      }
      fill(0xff1f4a24);
      text(options[k], x + 16, top + k * h + h / 2 - 2);
    }
    pop();
  }
}
