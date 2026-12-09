//  InfoPanel - WIll show the details of the reay under the mouse

class InfoPanel
{
  float panelWidth;
  float panelHeight;

  InfoPanel(float pWidth, float pHeight)
  {
    panelWidth = pWidth;
    panelHeight = pHeight;
  }

  void display(StudyRay ray)
  {
    // Keeps the panel next to the mouse, but min() prevents it going off the right or bottom edge
    float x = min(mouseX + 15, width - panelWidth - 10);
    float y = min(mouseY + 15, height - panelHeight - 10);

    // The box that is filled with the colour of the study task
    noStroke();
    fill(ray.rayColour);
    rect(x, y, panelWidth, panelHeight, 10);

    // Picked a text colour that is easy to read on the box.
    if (green(ray.rayColour) > 92)
    {
      fill(30);   // Dark text (Maths, Databases, System Arc.)
    }
    else
    {
      fill(255);   // White text (Java, CC)
    }

    // Details that are read from the ray object
    textAlign(LEFT, TOP);
    textSize(14);
    text(ray.day + " " + monthName(ray.month) + ", " + ray.time, x + 15, y + 12);
    text("Task:  " + ray.task, x + 15, y + 38);
    text("Focus:  " + ray.focus + " / 5", x + 15, y + 58);
    text("Energy:  " + ray.energy + " / 5", x + 15, y + 78);
  }
}
