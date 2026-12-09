//  SunChart - loads the data, stores the 100 StudyRay objects,
//  Will also keep track of the current view and draws the chart.

class SunChart
{
  StudyRay[] rays;   // All the StudyRay objects in an array

  String mode;   // The current view selected; "all", "item", "day", "week" or "month".
  int position;   // Which item / day / week / month is being viewed (will begin at 1).
  boolean showAverages;   // a boolean that is true when the averages show in the sun.

  // Worked out each frame while drawing, for the averages and the text associated
  int shownCount;
  float totalFocus;
  float totalEnergy;

  SunChart(String pFileName)
  {
    Table table = loadTable(pFileName, "header");
    rays = new StudyRay[table.getRowCount()];

    // Will iterate through an create one StudyRay object for each row of the table
    for (int i = 0; i < rays.length; i++)
    {
      TableRow row = table.getRow(i);
      rays[i] = new StudyRay(row.getInt("studyDay"), row.getInt("week"), row.getInt("month"), row.getInt("day"),
                             row.getString("time"), row.getInt("focus"), row.getString("task"), row.getInt("energy"));
    }
    println(rays.length + " observations loaded");

    mode = "all";
    position = 1;
    showAverages = false;
  }

  // Changing the view
  void setMode(String pMode)
  {
    mode = pMode;
    position = 1;
  }

  void next()
  {
    if (mode.equals("all"))
    {
      setMode("item");   //From "all", begins to start stepping through one observation at a time.
    }
    else if (position < lastPosition())
    {
      position = position + 1;
    }
  }

  void previous()
  {
    if (position > 1)
    {
      position = position - 1;
    }
  }

  // How far can be gone in each view. The last ray has the highest day, week and month
  int lastPosition()
  {
    StudyRay lastRay = rays[rays.length - 1];
    switch (mode)
    {
      case "item":  return rays.length;   // 100 observations
      case "day":   return lastRay.studyDay;   // 24 days
      case "week":  return lastRay.week;   // 6 weeks
      case "month": return lastRay.month - 9;   // 2 months
      default:      return 1;
    }
  }

  // Checks if ray number i is part of the current view
  boolean isShowing(int i)
  {
    switch (mode)
    {
      case "item":  return i < position;   // -- every observation up to this one
      case "day":   return rays[i].studyDay == position;   // only this day
      case "week":  return rays[i].week == position;   // only selects from this week
      case "month": return rays[i].month == position + 9;   // 1 = October 10th, 2 = November 11th
      default:      return true;   // returns back to all
    }
  }

  // Finds which ray the mouse is currently over
  StudyRay findHovered()
  {
    StudyRay found = null;
    for (int i = 0; i < rays.length; i++)
    {
      if (isShowing(i) && rays[i].isHovered())
      {
        found = rays[i];
      }
    }
    return found;
  }


  void display(StudyRay hovered)
  {
    drawHourLines();

    shownCount = 0;
    totalFocus = 0;
    totalEnergy = 0;

    for (int i = 0; i < rays.length; i++)
    {
      if (isShowing(i))
      {
        // Add this ray to the totals for the average
        shownCount = shownCount + 1;
        totalFocus = totalFocus + rays[i].focus;
        totalEnergy = totalEnergy + rays[i].energy;

        if (hovered == null)
        {
          rays[i].display(220);   // Nearly solid.
        }
        else
        {
          rays[i].display(60);   // Faded, because another ray is being looked at.
        }
      }
      else
      {
        rays[i].display(18);   // Not in the view; a very faint shadow.
      }
    }

    // Draw the hovered ray again on top, fully solid:
    if (hovered != null)
    {
      hovered.display(255);
    }

    drawSun();
    drawText();
  }

  void drawHourLines()
  {
    textAlign(CENTER, CENTER);
    textSize(13);
    strokeWeight(1);

    for (int hour = 9; hour < 19; hour++)
    {
      float a = map(hour * 60, 9 * 60, 19 * 60, -HALF_PI, TWO_PI - HALF_PI);   // Same as the rays
      stroke(0, 25);
      line(centreX + cos(a) * 55, centreY + sin(a) * 55, centreX + cos(a) * 395, centreY + sin(a) * 395);
      fill(120);
      text(nf(hour, 2) + ":00", centreX + cos(a) * 415, centreY + sin(a) * 415);
    }
  }

  void drawSun()
  {
    noStroke();
    fill(255, 200, 40);
    circle(centreX, centreY, 110);

    fill(90, 65, 15);
    textAlign(CENTER, CENTER);
    textSize(13);
    if (showAverages)
    {
      // Average = total / how many.  nf(number, 0, 1) to 1 decimal place.
      text("AVERAGE\nFocus " + nf(totalFocus / shownCount, 0, 1) + "\nEnergy " + nf(totalEnergy / shownCount, 0, 1), centreX, centreY);
    }
    else
    {
      text("click for\naverages", centreX, centreY);
    }
  }

  void drawText()
  {
    // What is being viewed
    String view = "";
    switch (mode)
    {
      case "all":   view = "All observations";                       break;
      case "item":  view = "Observation " + position + " of " + lastPosition(); break;
      case "day":   view = "Day " + position + " of " + lastPosition();          break;
      case "week":  view = "Week " + position + " of " + lastPosition();        break;
      case "month": view = monthName(position + 9);                  break;
    }

    // Title and view in the top left
    fill(50);
    textAlign(LEFT, TOP);
    textSize(20);
    text(view + "  -  " + shownCount + " shown", 25, 42);
  }
}
