<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Fibonacci Series</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2ff;
            margin: 60px 15px;
        }
        h2 {
            text-align: center;
            color: #4338ca;
        }
        .box {
            max-width: 360px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px #c7d2fe;
            text-align: center;
        }
        input[type="text"] {
            padding: 10px;
            width: 140px;
            margin: 14px 4px;
            border: 1px solid #ccc;
            border-radius: 7px;
        }
        input[type="submit"] {
            padding: 10px 18px;
            background: #4f46e5;
            color: white;
            border: none;
            border-radius: 7px;
            cursor: pointer;
        }
        input[type="submit"]:hover { background: #3730a3; }
        p { color: #4338ca; font-weight: bold; }
    </style>
</head>

<body>

    <h2>Fibonacci Series</h2>

    <div class="box">

        <form method="post">
            Enter number of terms:<br>
            <input type="text" name="terms" required>
            <input type="submit" value="Generate">
        </form>

        <%
            String input = request.getParameter("terms");

            if (input != null) {
                try {
                    int n = Integer.parseInt(input.trim());

                    if (n <= 0 || n > 93) {
                        out.println("<p>Enter a number from 1 to 93</p>");
                    } else {
                        long a = 0, b = 1;

                        out.println("<p>Fibonacci Series:<br>");

                        for (int i = 0; i < n; i++) {
                            out.print(a + " ");

                            long c = a + b;
                            a = b;
                            b = c;
                        }

                        out.println("</p>");
                    }
                } catch (NumberFormatException e) {
                    out.println("<p>Invalid input!</p>");
                }
            }
        %>

    </div>

</body>
</html>