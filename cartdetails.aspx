

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="cartdetails.aspx.cs" Inherits="ECommerce.cartdetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Shopping Cart | ShopEase</title>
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
            color: #27243b;
        }

        /* NAVBAR */

        .navbar {
            background: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 3px 18px rgba(40, 30, 90, 0.06);
        }

        .brand {
            font-size: 28px;
            font-weight: 800;
            color: #6045df;
            letter-spacing: -1px;
        }

        .brand span {
            color: #27243b;
        }

        .nav-label {
            font-size: 13px;
            font-weight: 600;
            color: #77738b;
        }

        /* MAIN */

        .page-container {
            max-width: 1180px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .breadcrumb {
            color: #9692a8;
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
            color: #252238;
        }

        .subtitle {
            color: #89859b;
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* CART CARD */

        .cart-card {
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 40px rgba(49, 35, 110, 0.07);
            overflow-x: auto;
        }

        .cart-heading {
            font-size: 20px;
            font-weight: 700;
            margin: 0 0 25px;
            color: #29253e;
        }

        /* GRIDVIEW */

        .cart-grid {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            min-width: 720px;
        }

        .cart-grid th {
            background: #f2efff;
            color: #6148d5;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .7px;
            padding: 18px 15px;
            text-align: left;
            border: none;
        }

        .cart-grid th:first-child {
            border-radius: 10px 0 0 10px;
        }

        .cart-grid th:last-child {
            border-radius: 0 10px 10px 0;
        }

        .cart-grid td {
            padding: 18px 15px;
            border-bottom: 1px solid #f0eff5;
            vertical-align: middle;
            color: #555166;
            font-size: 13px;
        }

        .cart-grid tr:last-child td {
            border-bottom: none;
        }

        .cart-grid tr:hover td {
            background: #fcfbff;
        }

        /* PRODUCT IMAGE */

        .product-photo {
            width: 95px;
            height: 95px;
            object-fit: contain;
            background: #f8f7fc;
            border-radius: 12px;
            padding: 7px;
            display: block;
        }

        /* EDIT QUANTITY */

        .cart-grid input[type="text"] {
            width: 65px;
            padding: 10px;
            border: 1px solid #ded9f4;
            border-radius: 8px;
            outline: none;
            font-family: inherit;
            font-size: 13px;
            color: #39344f;
            background: #fff;
        }

        .cart-grid input[type="text"]:focus {
            border-color: #684de0;
            box-shadow: 0 0 0 3px rgba(104, 77, 224, .10);
        }

        /* GRIDVIEW BUTTONS */

        .cart-grid a {
            text-decoration: none;
            display: inline-block;
            padding: 9px 14px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            margin: 3px;
            transition: .25s;
        }

        .cart-grid a[href*="Delete"] {
            background: #fff0f1;
            color: #e04455;
        }

        .cart-grid a[href*="Edit"],
        .cart-grid a[href*="Update"] {
            background: #eeeaff;
            color: #6045df;
        }

        .cart-grid a:hover {
            transform: translateY(-2px);
            opacity: .85;
        }

        /* TOTAL */

        .total-section {
            margin-top: 25px;
            padding: 22px 25px;
            background: linear-gradient(120deg, #f2efff, #faf9ff);
            border: 1px solid #e9e3ff;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 15px;
        }

        .total-label {
            font-size: 15px;
            font-weight: 600;
            color: #625c79;
        }

        .grand-total {
            color: #6045df;
            font-size: 24px;
            font-weight: 800;
        }

        /* CONFIRM BUTTON */

        .confirm-btn {
            background: linear-gradient(135deg, #684de0, #4e32c7);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 15px 30px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            font-family: inherit;
            box-shadow: 0 7px 18px rgba(96, 69, 223, .25);
            transition: .3s;
            margin-top: 22px;
        }

        .confirm-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 24px rgba(96, 69, 223, .35);
        }

        /* SHOPPING TIP */

        .cart-note {
            margin-top: 25px;
            padding: 17px 20px;
            background: #f7f6ff;
            border-left: 4px solid #765ee5;
            border-radius: 9px;
            color: #77718e;
            font-size: 13px;
            line-height: 1.8;
        }

        .cart-note strong {
            color: #6045df;
        }

        /* FOOTER */

        .footer {
            text-align: center;
            padding: 30px 15px;
            color: #9995a8;
            font-size: 12px;
        }

        /* RESPONSIVE */

        @media(max-width: 768px) {

            .navbar {
                padding: 17px 5%;
            }

            .brand {
                font-size: 23px;
            }

            .nav-label {
                font-size: 11px;
            }

            .page-container {
                margin-top: 28px;
                padding: 0 12px;
            }

            .page-title {
                font-size: 27px;
            }

            .cart-card {
                padding: 17px;
                border-radius: 15px;
            }

            .cart-grid {
                min-width: 720px;
            }

            .total-section {
                padding: 18px;
            }

            .grand-total {
                font-size: 21px;
            }

            .confirm-btn {
                width: 100%;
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

        <div class="nav-label">
            ✨ Your shopping, your style
        </div>

    </header>

    <!-- MAIN CONTENT -->

    <main class="page-container">

        <div class="breadcrumb">
            Home / <strong>My Shopping Cart</strong>
        </div>

        <h1 class="page-title">
            My Shopping Cart 🛒
        </h1>

        <p class="subtitle">
            Review your selected products and manage your order.
        </p>

        <!-- CART -->

        <section class="cart-card">

            <h2 class="cart-heading">
                Your Cart Items
            </h2>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="cart-grid"
                GridLines="None"
                CellPadding="0"
                DataKeyNames="cart_id,pro_image"
                OnRowDeleting="GridView1_RowDeleting"
                OnRowCancelingEdit="GridView1_RowCancelingEdit"
                OnRowEditing="GridView1_RowEditing"
                OnRowUpdating="GridView1_RowUpdating">

                <Columns>

                    <asp:BoundField
                        DataField="pro_name"
                        HeaderText="Product Name"
                        ReadOnly="True" />

                    <asp:BoundField
                        DataField="quantity"
                        HeaderText="Quantity" />

                    <asp:BoundField
                        DataField="subtotal"
                        HeaderText="Subtotal (₹)"
                        ReadOnly="True" />

                    <asp:TemplateField HeaderText="Product Photo">
                        <ItemTemplate>

                            <asp:Image ID="Image1"
                                runat="server"
                                CssClass="product-photo"
                                AlternateText="Product image"
                                ImageUrl='<%# Eval("pro_image") %>' />

                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:CommandField
                        HeaderText="Remove"
                        ShowDeleteButton="True"
                        DeleteText="Delete" />

                    <asp:CommandField
                        HeaderText="Manage"
                        ShowEditButton="True"
                        EditText="Edit"
                        UpdateText="Save"
                        CancelText="Cancel" />

                </Columns>

            </asp:GridView>

            <!-- GRAND TOTAL -->

            <div class="total-section">

                <div class="total-label">
                    🧾 Total Amount
                </div>

                <div class="grand-total">

                    <asp:Label ID="LabelTotal"
                        runat="server"
                        Text="₹0">
                    </asp:Label>

                </div>

            </div>

            <!-- CONFIRM ORDER -->

            <asp:Button ID="ButtonConfirm"
                runat="server"
                Text="✓  Confirm Order"
                CssClass="confirm-btn"
                OnClick="ButtonConfirm_Click" />

            <!-- SHOPPING TIP -->

            <div class="cart-note">

                <strong>💡 Shopping Tip:</strong>
                Please check the quantity and subtotal of each product
                carefully before confirming your order.

            </div>

        </section>

    </main>

    <!-- FOOTER -->

    <footer class="footer">
        © 2026 ShopEase. All rights reserved. | Happy Shopping! 💜
    </footer>

</form>

</body>
</html>



<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="cartdetails.aspx.cs" Inherits="ECommerce.cartdetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Shopping Cart | ShopEase</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f5f6fa;
            color: #292638;
        }

        .navbar {
            background: #fff;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
        }

        .brand {
            font-size: 27px;
            font-weight: 800;
            color: #5b45d6;
        }

        .nav-label {
            color: #777;
            font-size: 14px;
        }

        .page-container {
            max-width: 1200px;
            margin: 35px auto;
            padding: 0 20px;
        }

        .breadcrumb {
            color: #888;
            font-size: 14px;
            margin-bottom: 15px;
        }

        .page-title {
            font-size: 32px;
            margin: 0 0 8px;
            color: #252238;
        }

        .subtitle {
            color: #888;
            margin: 0 0 28px;
            font-size: 15px;
        }

        .cart-card {
            background: #fff;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 8px 30px rgba(30,20,70,0.06);
            overflow-x: auto;
        }

        .cart-heading {
            font-size: 19px;
            font-weight: 700;
            margin: 0 0 22px;
        }

        .cart-grid {
            width: 100%;
            border-collapse: collapse;
            border: none;
        }

        .cart-grid th {
            background: #f1efff;
            color: #5542c3;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            padding: 17px 14px;
            text-align: left;
            border: none;
        }

        .cart-grid td {
            padding: 18px 14px;
            border-bottom: 1px solid #eeeef4;
            vertical-align: middle;
            color: #4c495b;
            font-size: 14px;
        }

        .cart-grid tr:last-child td {
            border-bottom: none;
        }

        .product-photo {
            width: 105px;
            height: 105px;
            object-fit: contain;
            background: #f7f6fb;
            border-radius: 10px;
            padding: 5px;
            display: block;
        }

        .cart-grid input[type="text"] {
            width: 65px;
            padding: 8px;
            border: 1px solid #ddd9f4;
            border-radius: 7px;
            outline: none;
        }

        .cart-grid input[type="text"]:focus {
            border-color: #5b45d6;
        }

        .cart-grid a {
            text-decoration: none;
            display: inline-block;
            padding: 9px 13px;
            border-radius: 7px;
            font-size: 13px;
            font-weight: 600;
            margin: 3px;
        }

        .cart-grid a[href*="Delete"] {
            background: #fff0f0;
            color: #d43e4b;
        }

        .cart-grid a[href*="Edit"],
        .cart-grid a[href*="Update"] {
            background: #eeeaff;
            color: #5b45d6;
        }

        .cart-grid a:hover {
            opacity: 0.8;
        }

        .cart-grid input[type="submit"],
        .cart-grid input[type="button"] {
            cursor: pointer;
        }

        .cart-note {
            margin-top: 22px;
            background: #f1efff;
            color: #5542c3;
            padding: 16px 20px;
            border-radius: 10px;
            font-size: 14px;
            line-height: 1.6;
        }

        .footer {
            text-align: center;
            padding: 25px 15px;
            color: #888;
            font-size: 13px;
        }

        @media (max-width: 768px) {
            .navbar {
                padding: 18px 5%;
            }

            .brand {
                font-size: 23px;
            }

            .page-title {
                font-size: 27px;
            }

            .page-container {
                margin-top: 25px;
                padding: 0 12px;
            }

            .cart-card {
                padding: 14px;
            }

            .cart-grid {
                min-width: 680px;
            }

            .nav-label {
                font-size: 12px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="navbar">
            <div class="brand">ShopEase.</div>
            <div class="nav-label">Your shopping, your style ✨</div>
        </header>

        <main class="page-container">

            <div class="breadcrumb">
                Home / <strong>My Shopping Cart</strong>
            </div>

            <h1 class="page-title">My Shopping Cart 🛒</h1>

            <p class="subtitle">
                Review your selected products and manage your order.
            </p>

            <section class="cart-card">

                <h2 class="cart-heading">Your Cart Items</h2>

                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="cart-grid"
                    GridLines="None"
                    CellPadding="0"
                    DataKeyNames="cart_id,pro_image"
                    OnRowDeleting="GridView1_RowDeleting"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit"
                    OnRowEditing="GridView1_RowEditing"
                    OnRowUpdating="GridView1_RowUpdating">

                    <Columns>

                        <asp:BoundField DataField="pro_name"
                            HeaderText="Product Name"
                            ReadOnly="True" />

                        <asp:BoundField DataField="quantity"
                            HeaderText="Quantity" />

                        <asp:BoundField DataField="subtotal"
                            HeaderText="Subtotal (₹)"
                            ReadOnly="True" />

                        <asp:TemplateField HeaderText="Product Photo">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server"
                                    CssClass="product-photo"
                                    AlternateText="Product image"
                                    ImageUrl='<%# Eval("pro_image") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:CommandField HeaderText="Remove"
                            ShowDeleteButton="True"
                            DeleteText="Delete" />

                        <asp:CommandField HeaderText="Manage"
                            ShowEditButton="True"
                            EditText="Edit"
                            UpdateText="Save"
                            CancelText="Cancel" />

                    </Columns>

                </asp:GridView>

                <div class="grand-total">
                    <asp:Label ID="LabelTotal" runat="server"
                        Text="Grand Total: ₹0"
                        Font-Bold="True"
                        Font-Size="Large">
                    </asp:Label>
                </div>

               

<asp:Button ID="ButtonConfirm" runat="server"
    Text="Confirm Order"
    OnClick="ButtonConfirm_Click" />

                <div class="cart-note">
                    <strong>Shopping tip:</strong>
                    Check the quantity and subtotal of each product before
                    proceeding with your order.
                </div>

            </section>

        </main>

        <footer class="footer">
            © 2026 ShopEase. All rights reserved.
        </footer>

    </form>
</body>
</html>
--%>




<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="cartdetails.aspx.cs" Inherits="ECommerce.cartdetails" %>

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
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowDeleting="GridView1_RowDeleting" DataKeyNames="cart_id,pro_image" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating"  >
                            <Columns>
                                <asp:BoundField DataField="pro_name" HeaderText="ProductName" />
                                <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                                <asp:BoundField DataField="subtotal" HeaderText="Total" />
                                <asp:TemplateField HeaderText="Photo">
                                    <ItemTemplate>
                                        <asp:Image ID="Image1" runat="server" Height="200px" ImageUrl='<%# Eval("pro_image") %>' Width="250px" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
                                <asp:CommandField HeaderText="Edit" ShowEditButton="True" />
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
                    <td class="auto-style2">
                        <asp:Button ID="Button1" runat="server" Text="Confirm Order" />
                    </td>
                    <td class="auto-style2"></td>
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
