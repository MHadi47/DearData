// Legend - the colours that represent the study tasks

class Legend
{
  float x;
  float y;
  String[] tasks = {"Java", "CC", "Maths", "Databases", "System Arc."};   // Same names as the CSV

  Legend(float pX, float pY)
  {
    x = pX;
    y = pY;
  }

  void display()
  {
    textSize(13);

    // Key positioned middle-left; a coloured line along with the name for each task
    textAlign(LEFT, TOP);
    for (int i = 0; i < tasks.length; i++)
    {
      stroke(taskColour(tasks[i]));
      strokeWeight(6);
      line(x, y + i * 24 + 8, x + 28, y + i * 24 + 8);
      fill(70);
      text(tasks[i], x + 40, y + i * 24);
    }

    // Positioned middle-right alos, representing what each part of the ra ymeans
    fill(110);
    textAlign(RIGHT, TOP);
    text("Angle = time of day\nLength = focus (1-5)\nThickness = energy (1-5)\nColour = study task\nFurther out = later day", width - 25, y + 25);
  }
}
