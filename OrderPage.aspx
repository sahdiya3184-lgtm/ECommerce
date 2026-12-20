

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderPage.aspx.cs" Inherits="ECommerce.OrderPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Order Summary | ShopEase</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
        rel="stylesheet" />

    <style type="text/css">

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Inter', 'Segoe UI', Arial, sans-serif;
            background: #f5f5fb;
            color: #29263e;
        }

        /* NAVBAR */

        .navbar {
            background: #fff;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 3px 18px rgba(40,30,90,0.06);
        }

        .brand {
            font-size: 28px;
            font-weight: 800;
            color: #6045df;
            letter-spacing: -1px;
        }

        .brand span {
            color: #29263e;
        }

        .nav-text {
            color: #858197;
            font-size: 13px;
            font-weight: 600;
        }

        /* MAIN CONTAINER */

        .page-container {
            max-width: 1100px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .breadcrumb {
            color: #9995a9;
            font-size: 13px;
            margin-bottom: 18px;
        }

        .breadcrumb strong {
            color: #6045df;
        }

        .page-title {
            font-size: 34px;
            font-weight: 800;
            letter-spacing: -1px;
            margin: 0 0 10px;
            color: #29263e;
        }

        .subtitle {
            color: #89859b;
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* CHECKOUT STEPS */

        .steps {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 30px;
            flex-wrap: wrap;
        }

        .step {
            padding: 10px 17px;
            background: #fff;
            border-radius: 25px;
            font-size: 12px;
            font-weight: 600;
            color: #9691a8;
            border: 1px solid #eeeaf8;
        }

        .step.active {
            background: #eeeaff;
            color: #6045df;
            border-color: #dcd4ff;
        }

        /* ORDER CARD */

        .order-card {
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(49,35,110,0.07);
            overflow-x: auto;
        }

        .card-heading {
            font-size: 20px;
            font-weight: 700;
            margin: 0 0 8px;
            color: #29263e;
        }

        .card-subtitle {
            color: #9995a8;
            font-size: 13px;
            margin-bottom: 25px;
        }

        /* GRIDVIEW */

        .order-grid {
            width: 100%;
            min-width: 550px;
            border-collapse: separate;
            border-spacing: 0;
        }

        .order-grid th {
            background: #f2efff;
            color: #6045df;
            text-align: left;
            padding: 18px 20px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: .6px;
            font-weight: 700;
            border: none;
        }

        .order-grid th:first-child {
            border-radius: 10px 0 0 10px;
        }

        .order-grid th:last-child {
            border-radius: 0 10px 10px 0;
        }

        .order-grid td {
            padding: 20px;
            font-size: 14px;
            color: #555166;
            border-bottom: 1px solid #f0eff5;
        }

        .order-grid tr:last-child td {
            border-bottom: none;
        }

        .order-grid tr:hover td {
            background: #fcfbff;
        }

        /* TOTAL SECTION */

        .summary-box {
            margin-top: 30px;
            padding: 25px;
            background: linear-gradient(120deg, #f2efff, #faf9ff);
            border: 1px solid #e8e2ff;
            border-radius: 14px;
        }

        .summary-heading {
            font-size: 17px;
            font-weight: 700;
            color: #37314e;
            margin-bottom: 20px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            color: #77728c;
            font-size: 14px;
        }

        .summary-row.total {
            border-top: 1px solid #ded7fa;
            margin-top: 12px;
            padding-top: 20px;
            font-size: 19px;
            font-weight: 800;
            color: #6045df;
        }

        /* TOTAL LABEL */

        .total-label {
            font-size: 19px;
            font-weight: 800;
            color: #6045df;
        }

        /* PLACE ORDER BUTTON */

        .place-order-btn {
            display: block;
            width: 100%;
            max-width: 350px;
            margin: 28px auto 0;
            padding: 16px 25px;
            background: linear-gradient(135deg, #7055e8, #4d32c5);
            color: #fff;
            border: none;
            border-radius: 11px;
            font-family: inherit;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 7px 20px rgba(96,69,223,.25);
            transition: .3s;
        }

        .place-order-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 11px 25px rgba(96,69,223,.35);
        }

        /* SECURE MESSAGE */

        .secure-note {
            text-align: center;
            margin-top: 22px;
            font-size: 12px;
            color: #9691a8;
            line-height: 1.8;
        }

        .secure-note strong {
            color: #6045df;
        }

        /* FOOTER */

        .footer {
            text-align: center;
            padding: 30px 15px;
            font-size: 12px;
            color: #9995a8;
        }

        /* RESPONSIVE */

        @media(max-width: 768px) {

            .navbar {
                padding: 17px 5%;
            }

            .brand {
                font-size: 23px;
            }

            .nav-text {
                font-size: 11px;
            }

            .page-container {
                margin-top: 28px;
                padding: 0 12px;
            }

            .page-title {
                font-size: 27px;
            }

            .order-card {
                padding: 17px;
                border-radius: 15px;
            }

            .order-grid {
                min-width: 550px;
            }

            .summary-box {
                padding: 18px;
            }

            .place-order-btn {
                max-width: 100%;
            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- NAVBAR -->

    <header class="navbar">

        <div class="brand">
            ShopEase<span>.</span>
        </div>

        <div class="nav-text">
            🔒 Secure Checkout
        </div>

    </header>

    <!-- MAIN CONTENT -->

    <main class="page-container">

        <div class="breadcrumb">
            Home / Shopping Cart / <strong>Order Summary</strong>
        </div>

        <h1 class="page-title">
            Order Summary 🛍️
        </h1>

        <p class="subtitle">
            Review your order details before placing your order.
        </p>

        <!-- CHECKOUT STEPS -->

        <div class="steps">

            <div class="step">
                ✓ Shopping Cart
            </div>

            <div class="step active">
                02. Order Summary
            </div>

            <div class="step">
                03. Order Confirmation
            </div>

        </div>

        <!-- ORDER CARD -->

        <section class="order-card">

            <h2 class="card-heading">
                Your Order Details
            </h2>

            <p class="card-subtitle">
                Please verify your selected products and quantities.
            </p>

            <!-- PRODUCT GRID -->

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="order-grid"
                GridLines="None"
                CellPadding="0">

                <Columns>

                    <asp:BoundField
                        DataField="pro_name"
                        HeaderText="Product Name" />

                    <asp:BoundField
                        DataField="quantity"
                        HeaderText="Quantity" />

                    <asp:BoundField
                        DataField="subtotal"
                        HeaderText="Subtotal (₹)" />

                </Columns>

            </asp:GridView>

            <!-- ORDER SUMMARY -->

            <div class="summary-box">

                <div class="summary-heading">
                    🧾 Payment Summary
                </div>

                <div class="summary-row">
                    <span>Order Amount</span>

                    <span>
                        <asp:Label ID="Label1"
                            runat="server"
                            CssClass="total-label"
                            Text="₹0">
                        </asp:Label>
                    </span>
                </div>

                <div class="summary-row">
                    <span>Delivery</span>
                    <span>As applicable</span>
                </div>

                

            </div>

            <!-- PLACE ORDER -->

            <asp:Button ID="Button1"
                runat="server"
                Text="✓  Place Order"
                CssClass="place-order-btn"
                OnClick="Button1_Click" />

            <!-- SECURITY MESSAGE -->

            <div class="secure-note">
                🔒 <strong>Safe & Secure Shopping</strong>
                <br />
                Thank you for choosing ShopEase. Happy Shopping! 💜
            </div>

        </section>

    </main>

    <!-- FOOTER -->

    <footer class="footer">
        © 2026 ShopEase. All rights reserved.
    </footer>

</form>

</body>
</html>


<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderPage.aspx.cs" Inherits="ECommerce.OrderPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <table class="auto-style1">
                <tr>
                    <td>
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                            <Columns>
                                <asp:BoundField DataField="pro_name" HeaderText="Product_Name" />
                                <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                                <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />
                            </Columns>
                        </asp:GridView>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:Button ID="Button1" runat="server" Text="Place Order" OnClick="Button1_Click" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2"></td>
                    <td class="auto-style2"></td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>

        </div>
    </form>
</body>
</html>--%>
