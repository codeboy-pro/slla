<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Palindrome Number</title>

    <style>
        body {
            font-family: Arial;
            background: #eff6ff;
            margin: 60px 15px;
        }
        h2 {
            text-align: center;
            color: #1e40af;
        }
        .box {
            max-width: 360px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px #bfdbfe;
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
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 7px;
            cursor: pointer;
        }
        input[type="submit"]:hover { background: #1e40af; }
        p { color: #1e40af; font-weight: bold; }
    </style>
</head>

<body>

    <h2>Check Palindrome Number</h2>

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
                    long rev = 0;

                    while (temp > 0) {

                        int digit = temp % 10;
                        rev = rev * 10 + digit;
                        temp = temp / 10;
                    }

                    if (n == rev)
                        out.println("<p>" + n + " is a Palindrome</p>");
                    else
                        out.println("<p>" + n + " is not a Palindrome</p>");

                } catch (NumberFormatException e) {
                    out.println("<p>Invalid input!</p>");
                }
            }
        %>

    </div>

</body>
</html>