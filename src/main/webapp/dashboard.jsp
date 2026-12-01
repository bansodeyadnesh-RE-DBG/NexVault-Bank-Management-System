<%@ page import="java.sql.*" %>
<%@ page import="bank.management.system.Conn" %>

<%

    if (session.getAttribute("userId") == null) {

        response.sendRedirect("login.jsp");

        return;
    }


    int userId =
            (Integer) session.getAttribute("userId");

    String fullName =
            (String) session.getAttribute("fullName");


    double balance = 0;

    String accountNumber = "Not created";


    try {

        Connection con =
                Conn.getConnection();


        String sql =
                "SELECT account_number, balance " +
                "FROM accounts WHERE user_id = ?";


        PreparedStatement pst =
                con.prepareStatement(sql);

        pst.setInt(1, userId);

        ResultSet rs =
                pst.executeQuery();


        if (rs.next()) {

            accountNumber =
                    rs.getString("account_number");

            balance =
                    rs.getDouble("balance");
        }


        rs.close();
        pst.close();
        con.close();


    } catch (Exception e) {

        e.printStackTrace();
    }

%>


<!DOCTYPE html>

<html>

<head>

    <title>Dashboard - NexVault</title>

    <link rel="stylesheet"
          href="css/style.css">

</head>


<body>


<nav class="navbar">

    <div class="logo">
        NexVault
    </div>

    <div>

        <a href="dashboard.jsp">
            Dashboard
        </a>

        <a href="deposit.jsp">
            Deposit
        </a>

        <a href="withdraw.jsp">
            Withdraw
        </a>

        <a href="transfer.jsp">
            Transfer
        </a>

        <a href="transactions.jsp">
            Transactions
        </a>

        <a href="logout">
            Logout
        </a>

    </div>

</nav>


<div class="container">

    <h1>
        Welcome, <%= fullName %>!
    </h1>


    <div class="dashboard-grid">


        <div class="card">

            <h3>
                Account Number
            </h3>

            <p>
                <%= accountNumber %>
            </p>

        </div>


        <div class="card">

            <h3>
                Current Balance
            </h3>

            <p class="balance">
    &#8377; <%= String.format("%.2f", balance) %>
</p>

        </div>


        <div class="card">

            <h3>
                Account Type
            </h3>

            <p>
                Savings Account
            </p>

        </div>


    </div>


    <div class="dashboard-grid">


        <div class="card">

            <h3>
                Deposit Money
            </h3>

            <p>
                Add money to your account.
            </p>

            <br>

            <a href="deposit.jsp"
               class="btn">

                Deposit

            </a>

        </div>


        <div class="card">

            <h3>
                Withdraw Money
            </h3>

            <p>
                Withdraw money from your account.
            </p>

            <br>

            <a href="withdraw.jsp"
               class="btn">

                Withdraw

            </a>

        </div>


        <div class="card">

            <h3>
                Transfer Money
            </h3>

            <p>
                Send money to another account.
            </p>

            <br>

            <a href="transfer.jsp"
               class="btn">

                Transfer

            </a>

        </div>


    </div>

</div>


</body>

</html>