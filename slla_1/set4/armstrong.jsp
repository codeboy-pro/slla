<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Armstrong Number</title>

    <style>
        body {
            font-family: Arial;
            background: #f5f3ff;
            margin: 60px 15px;
        }
        h2 {
            text-align: center;
            color: #6d28d9;
        }
        .box {
            max-width: 360px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px #ddd6fe;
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
            background: #7c3aed;
            color: white;
            border: none;
            border-radius: 7px;
            cursor: pointer;
        }
        input[type="submit"]:hover { background: #5b21b6; }
        p { color: #6d28d9; font-weight: bold; }
    </style>
</head>

<body>

    <h2>Check Armstrong Number</h2>

    <div class="box">

        <form method="post">
            Enter a number:<br>
            <input type="text" name="num" required>
            <input type="submit" value="Check">
        </form>

        <%
            String input = request.getParameter("num");

            if (input != null) {
                try {
                    int n = Integer.parseInt(input.trim());
                    int temp = n;
                    long sum = 0;

                    int digits = String.valueOf(n).length();

                    while (temp > 0) {

                        int digit = temp % 10;
                        sum += (long) Math.pow(digit, digits);
                        temp = temp / 10;
                    }

                    if (n == sum)
                        out.println("<p>" + n + " is an Armstrong Number</p>");
                    else
                        out.println("<p>" + n + " is not an Armstrong Number</p>");

                } catch (NumberFormatException e) {
                    out.println("<p>Invalid input!</p>");
                }
            }
        %>

    </div>

</body>
</html>