<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Addition Quiz Answer</title>
</head>
<body>
  <h3>Addition Quiz Answer</h3>
  <%
    int correctCount = 0;
    final int questionCount = 10;

    for (int i = 0; i < questionCount; i++) {
      String number1Text = request.getParameter("number1_" + i);
      String number2Text = request.getParameter("number2_" + i);
      String answerText = request.getParameter("answer" + i);

      if (number1Text == null || number2Text == null) {
        continue;
      }

      int number1 = Integer.parseInt(number1Text);
      int number2 = Integer.parseInt(number2Text);
      int expected = number1 + number2;
      int answer;

      try {
        answer = Integer.parseInt(answerText == null ? "" : answerText.trim());
      } catch (NumberFormatException ex) {
        answer = Integer.MIN_VALUE; // marks non-numeric/blank answers as wrong
      }

      boolean isCorrect = answer == expected;
      if (isCorrect) {
        correctCount++;
      }
  %>
    <div style="margin: 4px 0;">
      <%= number1 %> + <%= number2 %> = <%= answer == Integer.MIN_VALUE ? "" : answer %>
      <%= isCorrect ? "Correct" : "Wrong" %>
    </div>
  <%
    }
  %>
  <br />
  <div>The total correct count is <%= correctCount %></div>
</body>
</html>
