//  StudyRay - One observation and the sketch makes 100 of these objects.

class StudyRay
{
  // The data required from one row of the CSV:
  int studyDay;   // 1 = first day of study, 2 = second day etc.
  int week;   // 1 = first week of study, 2 = second week and et.c
  int month;
  int day;
  String time;
  int focus;
  String task;
  int energy;

  // How the ray will look
  float angle;   // from the time
  float rayLength;   // from the focus
  float thickness;   // from the energy
  color rayColour;   // from the task
  float distance;   // from the study day

  StudyRay(int pStudyDay, int pWeek, int pMonth, int pDay, String pTime, int pFocus, String pTask, int pEnergy)
  {
    studyDay = pStudyDay;
    week = pWeek;
    month = pMonth;
    day = pDay;
    time = pTime;
    focus = pFocus;
    task = pTask;
    energy = pEnergy;

    // Time converted to an angle. E.g. "16:30" is split into 16 and 30, which is 990 minutes after midnight:
    String[] parts = split(time, ':');
    int minutes = int(parts[0]) * 60 + int(parts[1]);
    angle = map(minutes, 9 * 60, 19 * 60, -HALF_PI, TWO_PI - HALF_PI);

    // Will turn each day by 0, 2, 4 or 6 degrees so rays at the same time don't overlap
    angle = angle + radians((studyDay % 4) * 2);

    rayLength = map(focus, 1, 5, 20, 110);
    thickness = map(energy, 1, 5, 1.5, 9);
    rayColour = taskColour(task);
    distance = 60 + studyDay * 9;
  }

  // Draws the ray opacity (0 = invisible, 255 = solid)
  void display(int opacity)
  {
    stroke(rayColour, opacity);
    strokeWeight(thickness);
    line(centreX + cos(angle) * distance, centreY + sin(angle) * distance,
         centreX + cos(angle) * (distance + rayLength), centreY + sin(angle) * (distance + rayLength));
  }

  // Checks if the mouse is over an array  
  // Will walk along the ray 5 pixels at a time and check if the mouse is close to any of those points.
  boolean isHovered()
  {
    for (float d = distance; d <= distance + rayLength; d = d + 5)
    {
      float x = centreX + cos(angle) * d;
      float y = centreY + sin(angle) * d;

      if (dist(mouseX, mouseY, x, y) < thickness / 2 + 3)
      {
        return true;
      }
    }
    return false;
  }
}
