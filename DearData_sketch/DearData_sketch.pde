SunChart chart;
InfoPanel info;
Legend legend;


float centreX;
float centreY;

void setup()
{
  fullScreen();
  textFont(createFont("Arial", 14));
  centreX = width / 2;
  centreY = height / 2 +20;
  
  chart = new SunChart("data.csv");
  info = new InfoPanel(200, 110);
  legend = new Legend(25, centreY - 60);
}

void draw()
{
  background(250, 246, 238);

  // Will find which ray the mouse is hovering over
  StudyRay hovered = chart.findHovered();

  chart.display(hovered);
  legend.display();

  if (hovered != null)
  {
    info.display(hovered);
  }
}

void keyPressed()
{
  // The arrow keys
  switch (keyCode)
  {
    case RIGHT:
      chart.next();
      break;
    case LEFT:
      chart.previous();
      break;
  }

  // The letter keys
  switch (key)
  {
    case 'a':
      chart.setMode("all");
      break;
    case 'd':
      chart.setMode("day");
      break;
    case 'w':
      chart.setMode("week");
      break;
    case 'm':
      chart.setMode("month");
      break;
  }
}

void mousePressed()
{
  // Clicking inside the sun will show or hide the averages:
  if (dist(mouseX, mouseY, centreX, centreY) < 55)
  {
    chart.showAverages = !chart.showAverages;
  }
}

// The colour for each study task
color taskColour(String task)
{
  switch (task)
  {
    case "Java":        return color(40, 90, 200);   // Blue
    case "CC":          return color(140, 70, 190);   // Purple
    case "Maths":       return color(225, 165, 20);   // Gold
    case "Databases":   return color(45, 155, 95);   // Green
    case "System Arc.": return color(230, 95, 75);   // Coral
    default:            return color(120);   // Grey if not recognised
  }
}

// Turns a month's number into its name
String monthName(int month)
{
  switch (month)
  {
    case 10: return "October";
    case 11: return "November";
    default: return "Month " + month;
  }
}
