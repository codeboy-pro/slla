<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Prime Number</title>

    <style>
        body {
            font-family: Arial;
            background: #ecfdf5;
            margin: 60px 15px;
        }
        h2 {
            text-align: center;
            color: #047857;
        }
        .box {
            max-width: 360px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px #a7f3d0;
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
            background: #047857;
            color: white;
            border: none;
            border-radius: 7px;
            cursor: pointer;
        }
        input[type="submit"]:hover { background: #065f46; }
        p { color: #047857; font-weight: bold; }
    </style>
</head>

<body>

    <h2>Check Prime Number</h2>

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
                    boolean prime = true;

                    if (n <= 1) {
                        prime = false;
                    }

                    for (int i = 2; i <= n / i; i++) {
                        if (n % i == 0) {
                            prime = false;
                            break;
                        }
                    }

                    if (prime)
                        out.println("<p>" + n + " is a Prime Number</p>");
                    else
                        out.println("<p>" + n + " is not a Prime Number</p>");

                } catch (NumberFormatException e) {
                    out.println("<p>Invalid input!</p>");
                }
            }
        %>

    </div>

</body>
</html>