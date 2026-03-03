<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Addition Quiz</title>
</head>
<body>
  <h3>Addition Quiz</h3>
  <form method="post" action="DisplayResult.jsp">
    <%
      final int questionCount = 10;
      java.util.Random random = new java.util.Random();

      for (int i = 0; i < questionCount; i++) {
        int number1 = random.nextInt(30) + 1; // 1..30
        int number2 = random.nextInt(10) + 1; // 1..10
    %>
      <div style="margin: 4px 0;">
        <%= number1 %> + <%= number2 %> =
        <input type="text" name="answer<%= i %>" size="4" />
        <input type="hidden" name="number1_<%= i %>" value="<%= number1 %>" />
        <input type="hidden" name="number2_<%= i %>" value="<%= number2 %>" />
      </div>
    <%
      }
    %>
    <br />
    <input type="submit" value="Submit" />
    <span>Click the browser's Refresh button to get a new quiz</span>
  </form>
</body>
</html>
