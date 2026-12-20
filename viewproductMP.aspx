<%@ Page Title="Our Products" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="viewproductMP.aspx.cs" Inherits="ECommerce.viewproductMP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .products-section {
            max-width: 1250px;
            margin: 0 auto;
            padding: 40px 22px 60px;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .products-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .products-heading h2 {
            font-size: 32px;
            font-weight: 700;
            color: #222;
            margin: 0 0 10px;
        }

        .products-heading p {
            font-size: 15px;
            color: #777;
            margin: 0;
        }

        .heading-line {
            height: 4px;
            width: 65px;
            background: linear-gradient(90deg, #ff6b35, #ffb347);
            border-radius: 5px;
            margin: 15px auto 0;
        }

        .product-list {
            width: 100%;
            border-collapse: separate;
            border-spacing: 14px;
            table-layout: fixed;
        }

        .product-list td {
            vertical-align: top;
        }

        .product-card {
            background: #fff;
            border: 1px solid #eee;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.06);
            transition: transform 0.3s ease,
                        box-shadow 0.3s ease;
            height: 100%;
        }

        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 14px 30px rgba(0, 0, 0, 0.12);
        }

        .product-image-area {
            background: #f7f8fa;
            padding: 15px;
            text-align: center;
        }

        .product-image {
            width: 100%;
            height: 220px;
            object-fit: contain;
            display: block;
            transition: transform 0.35s ease;
        }

        .product-card:hover .product-image {
            transform: scale(1.05);
        }

        .product-info {
            padding: 20px;
        }

        .product-name {
            display: block;
            font-size: 20px;
            font-weight: 700;
            color: #252525;
            margin-bottom: 10px;
            overflow-wrap: anywhere;
        }

        .product-description {
            display: block;
            color: #777;
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 16px;
            overflow-wrap: anywhere;
        }

        .product-price {
            display: block;
            color: #ed6333;
            font-size: 25px;
            font-weight: 700;
            margin-bottom: 14px;
        }

        .stock-status {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 20px;
            background: #e8f8ee;
            color: #218348;
            font-size: 12px;
            font-weight: 600;
        }

        .product-label {
            display: block;
            color: #555;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            margin-bottom: 5px;
        }

        @media (max-width: 768px) {
            .products-section {
                padding: 28px 8px 40px;
            }

            .products-heading h2 {
                font-size: 26px;
            }

            .product-list {
                border-spacing: 8px;
            }

            .product-image {
                height: 160px;
            }

            .product-info {
                padding: 12px;
            }

            .product-name {
                font-size: 16px;
            }

            .product-price {
                font-size: 20px;
            }

            .product-description {
                font-size: 13px;
            }
        }

        @media (max-width: 480px) {
            .product-image {
                height: 115px;
            }

            .product-info {
                padding: 8px;
            }

            .product-name {
                font-size: 14px;
            }

            .product-price {
                font-size: 17px;
            }

            .stock-status {
                padding: 5px 8px;
                font-size: 10px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <section class="products-section">

        <div class="products-heading">
            <h2>Discover Our Products</h2>
            <p>Find the perfect products for your everyday needs.</p>
            <div class="heading-line"></div>
        </div>

        <asp:DataList
            ID="DataList1"
            runat="server"
            RepeatColumns="3"
            RepeatDirection="Horizontal"
            CssClass="product-list"
            CellPadding="0"
            CellSpacing="0"
            Width="100%">

            <ItemTemplate>

                <div class="product-card">

                    <div class="product-image-area">

                        <asp:ImageButton ID="ImageButton1" runat="server" Height="250px" ImageUrl='<%# Eval("pro_image") %>' Width="250px"  OnCommand="ImageButton1_Command" CommandArgument='<%# Eval("pro_id") %>' />

                    </div>

                    <div class="product-info">

                        <asp:Label
                            ID="Label1"
                            runat="server"
                            CssClass="product-name"
                            Text='<%# Eval("pro_name") %>'>
                        </asp:Label>

                        <span class="product-label">Product Description</span>

                        <asp:Label
                            ID="Label2"
                            runat="server"
                            CssClass="product-description"
                            Text='<%# Eval("pro_desc") %>'>
                        </asp:Label>

                        <span class="product-label">Price</span>

                        <asp:Label
                            ID="Label3"
                            runat="server"
                            CssClass="product-price"
                            Text='<%# Eval("pro_price", "{0:C}") %>'>
                        </asp:Label>

                        <span class="product-label">Availability</span>

                        <asp:Label
                            ID="Label4"
                            runat="server"
                            CssClass="stock-status"
                            Text='<%# Convert.ToInt32(Eval("stock")) > 0 ? "✓ In Stock (" + Eval("stock") + ")" : "Out of Stock" %>'>
                        </asp:Label>

                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>

    </section>

</asp:Content>



<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="viewproductMP.aspx.cs" Inherits="ECommerce.viewproductMP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            height: 156px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="w-100">
        <tr>
            <td class="auto-style1">
                <asp:DataList ID="DataList1" runat="server">
                    <ItemTemplate>
                        <table class="w-100">
                            <tr>
                                <td>
                                    <asp:Label ID="Label1" runat="server" Text="Product Name"></asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("pro_name") %>'></asp:Label>
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label3" runat="server" Text="Description"></asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("pro_desc") %>'></asp:Label>
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label5" runat="server" Text="Price"></asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("pro_price") %>'></asp:Label>
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label7" runat="server" Text="Stock"></asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="Label8" runat="server" Text='<%# Eval("stock") %>'></asp:Label>
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:Label ID="Label9" runat="server" Text="Photo"></asp:Label>
                                </td>
                                <td>
                                    <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("pro_image") %>' Height="150px" Width="200px" />
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
                    </ItemTemplate>
                </asp:DataList>
            </td>
            <td class="auto-style1"></td>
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
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>

</asp:Content>--%>
