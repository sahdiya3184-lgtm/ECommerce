

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="productdetails.aspx.cs" Inherits="ECommerce.productdetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Product Details | ShopEase</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style type="text/css">
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f5f6fa;
            color: #222;
        }

        .navbar {
            background: #ffffff;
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
            letter-spacing: 0.5px;
        }

        .nav-text {
            color: #666;
            font-size: 14px;
        }

        .breadcrumb {
            max-width: 1200px;
            margin: 28px auto 18px;
            padding: 0 20px;
            color: #777;
            font-size: 14px;
        }

        .breadcrumb span {
            color: #5b45d6;
            font-weight: 600;
        }

        .product-container {
            max-width: 1200px;
            margin: 0 auto 45px;
            padding: 32px;
            background: #fff;
            border-radius: 18px;
            box-shadow: 0 8px 35px rgba(0,0,0,0.06);
            display: grid;
            grid-template-columns: 1.05fr 1fr;
            gap: 48px;
        }

        .image-section {
            background: #f5f3fb;
            border-radius: 14px;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 450px;
        }

        .product-image {
            width: 100%;
            max-width: 460px;
            height: 480px;
            object-fit: contain;
            border-radius: 10px;
        }

        .details-section {
            padding: 10px 0;
        }

        .tag {
            display: inline-block;
            background: #eeeaff;
            color: #5b45d6;
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            margin-bottom: 15px;
        }

        .product-title {
            font-size: 31px;
            font-weight: 750;
            line-height: 1.3;
            margin: 0 0 18px;
            color: #20202a;
        }

        .description {
            color: #777;
            line-height: 1.8;
            font-size: 15px;
            margin: 15px 0 25px;
        }

        .detail-row {
            display: flex;
            align-items: center;
            gap: 14px;
            margin: 18px 0;
            flex-wrap: wrap;
        }

        .detail-label {
            width: 85px;
            font-size: 14px;
            font-weight: 700;
            color: #333;
        }

        .detail-value {
            font-size: 15px;
            color: #555;
        }

        .divider {
            border: none;
            border-top: 1px solid #eeeeee;
            margin: 24px 0;
        }

        .option-select {
            min-width: 150px;
            padding: 11px 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            background: white;
            color: #333;
            font-size: 14px;
            outline: none;
            cursor: pointer;
        }

        .option-select:focus {
            border-color: #6c55df;
        }

        .quantity-select {
            min-width: 90px;
        }

        .cart-button {
            width: 100%;
            margin-top: 25px;
            padding: 16px;
            border: none;
            border-radius: 10px;
            background: #5b45d6;
            color: white;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.25s, transform 0.25s;
        }

        .cart-button:hover {
            background: #4632b5;
            transform: translateY(-2px);
        }

        .benefits {
            display: flex;
            gap: 18px;
            margin-top: 24px;
            flex-wrap: wrap;
        }

        .benefit {
            color: #666;
            font-size: 12px;
            line-height: 1.7;
        }

        .benefit strong {
            color: #333;
            display: block;
            font-size: 13px;
        }

        .footer {
            text-align: center;
            padding: 22px;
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

            .product-container {
                grid-template-columns: 1fr;
                gap: 25px;
                margin: 0 14px 30px;
                padding: 18px;
            }

            .image-section {
                min-height: 300px;
            }

            .product-image {
                height: 320px;
            }

            .product-title {
                font-size: 26px;
            }

            .breadcrumb {
                margin-top: 22px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="navbar">
            <div class="brand">ShopEase.</div>
            <div class="nav-text">Discover your style ✨</div>
        </header>

        <div class="breadcrumb">
            Home / Products / <span>Product Details</span>
        </div>

        <div class="product-container">

            <div class="image-section">
                <asp:Image ID="Image1" runat="server"
                    CssClass="product-image"
                    AlternateText="Product Image" />
            </div>

            <div class="details-section">

                <span class="tag">Featured Product</span>

                <h1 class="product-title">
                    <asp:Label ID="Label1" runat="server"
                        Text="Product Name"></asp:Label>
                </h1>

                <hr class="divider" />

                <div class="detail-row">
                    <span class="detail-label">Price</span>
                    <span class="detail-value">
                        <asp:Label ID="Label2" runat="server"
                            Text="₹0"></asp:Label>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Category</span>
                    <span class="detail-value">
                        <asp:Label ID="Label3" runat="server"
                            Text="Category"></asp:Label>
                    </span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Details</span>
                    <span class="detail-value">
                        <asp:Label ID="Label4" runat="server"
                            Text="Available"></asp:Label>
                    </span>
                </div>

                <p class="description">
                    Choose your preferred size, colour and quantity
                    before adding this product to your shopping cart.
                </p>

                <hr class="divider" />

                <div class="detail-row">
                    <span class="detail-label">Size</span>
                    <asp:DropDownList ID="DropDownList1" runat="server"
                        CssClass="option-select">
                        <asp:ListItem>S</asp:ListItem>
                        <asp:ListItem>M</asp:ListItem>
                        <asp:ListItem>L</asp:ListItem>
                        <asp:ListItem>XL</asp:ListItem>
                        <asp:ListItem>XXL</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Colour</span>
                    <asp:DropDownList ID="DropDownList2" runat="server"
                        CssClass="option-select">
                        <asp:ListItem>Black</asp:ListItem>
                        <asp:ListItem>White</asp:ListItem>
                        <asp:ListItem>Red</asp:ListItem>
                        <asp:ListItem>Blue</asp:ListItem>
                        <asp:ListItem>Pink</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Quantity</span>
                    <asp:DropDownList ID="DropDownList3" runat="server"
                        CssClass="option-select quantity-select">
                        <asp:ListItem>1</asp:ListItem>
                        <asp:ListItem>2</asp:ListItem>
                        <asp:ListItem>3</asp:ListItem>
                        <asp:ListItem>4</asp:ListItem>
                        <asp:ListItem>5</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <asp:Button ID="Button1" runat="server"
                    CssClass="cart-button"
                    OnClick="Button1_Click"
                    Text="Add to Cart  →" />

                <div class="benefits">
                    <div class="benefit">
                        <strong>✓ Easy Shopping</strong>
                        Simple checkout
                    </div>
                    <div class="benefit">
                        <strong>✓ Secure Orders</strong>
                        Shop with confidence
                    </div>
                </div>

            </div>
        </div>

        <footer class="footer">
            © 2026 ShopEase. All rights reserved.
        </footer>

    </form>
</body>
</html>



<%--<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="productdetails.aspx.cs" Inherits="ECommerce.productdetails" %>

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
        .auto-style3 {
            height: 32px;
        }
        .auto-style4 {
            height: 33px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <table class="auto-style1">
                <tr>
                    <td>
                        <asp:Image ID="Image1" runat="server" Height="632px" Width="831px" />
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
                    <td class="auto-style2">
                        <asp:Label ID="Label2" runat="server" Text="Label"></asp:Label>
                    </td>
                    <td class="auto-style2"></td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
                    </td>
                    <td class="auto-style2"></td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:DropDownList ID="DropDownList1" runat="server">
                            <asp:ListItem>S</asp:ListItem>
                            <asp:ListItem>M</asp:ListItem>
                            <asp:ListItem>L</asp:ListItem>
                            <asp:ListItem>XL</asp:ListItem>
                            <asp:ListItem>XXL</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style3"></td>
                </tr>
                <tr>
                    <td>
                        <asp:DropDownList ID="DropDownList2" runat="server">
                            <asp:ListItem>Black</asp:ListItem>
                            <asp:ListItem>White</asp:ListItem>
                            <asp:ListItem>Red</asp:ListItem>
                            <asp:ListItem>Blue</asp:ListItem>
                            <asp:ListItem>Pink</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>Quantity</td>
                    <td>
                        <asp:DropDownList ID="DropDownList3" runat="server">
                            <asp:ListItem>1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add to Cart" />
                    </td>
                    <td class="auto-style4"></td>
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
