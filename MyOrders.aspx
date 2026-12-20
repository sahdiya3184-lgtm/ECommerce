<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="ECommerce.MyOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="order_id" HeaderText="Order ID" />
                        <asp:TemplateField HeaderText="Product Image">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("pro_image") %>' />
                            </ItemTemplate>
                            <ControlStyle Height="100px" Width="100px" />
                        </asp:TemplateField>
                        <asp:BoundField DataField="pro_image" HeaderText="Product Name" />
                        <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />
                        <asp:BoundField DataField="order_status" HeaderText="OrderStatus" />
                    </Columns>
                </asp:GridView>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add Feedback" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>


<%@ Page Title="My Orders" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="ECommerce.MyOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .orders-page {
            background: #f4f7fb;
            min-height: 650px;
            padding: 45px 20px;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .orders-container {
            max-width: 1200px;
            margin: auto;
        }

        .orders-heading {
            margin-bottom: 30px;
        }

        .orders-heading h2 {
            font-size: 30px;
            font-weight: 700;
            color: #263445;
            margin-bottom: 8px;
        }

        .orders-heading p {
            color: #84909e;
            font-size: 15px;
        }

        .orders-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.06);
            overflow-x: auto;
        }

        .orders-grid {
            width: 100%;
            border-collapse: collapse;
            min-width: 700px;
        }

        .orders-grid th {
            background: #263b80;
            color: white;
            padding: 17px 14px;
            text-align: center;
            font-size: 14px;
            font-weight: 600;
            white-space: nowrap;
        }

        .orders-grid th:first-child {
            border-radius: 8px 0 0 0;
        }

        .orders-grid th:last-child {
            border-radius: 0 8px 0 0;
        }

        .orders-grid td {
            padding: 15px 12px;
            text-align: center;
            color: #475467;
            font-size: 14px;
            border-bottom: 1px solid #edf0f4;
            vertical-align: middle;
        }

        .orders-grid tr:nth-child(even) {
            background: #f8fafc;
        }

        .orders-grid tr:hover {
            background: #eef4ff;
        }

        .product-image {
            width: 85px;
            height: 85px;
            object-fit: cover;
            border-radius: 10px;
            border: 1px solid #e8edf3;
            padding: 3px;
            background: white;
        }

        .feedback-section {
            margin-top: 25px;
            display: flex;
            justify-content: flex-end;
        }

        .feedback-btn {
            background: #20a464;
            color: white;
            border: none;
            padding: 13px 28px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .feedback-btn:hover {
            background: #16834e;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(32,164,100,0.2);
        }

        @media(max-width: 600px) {
            .orders-page {
                padding: 25px 10px;
            }

            .orders-heading h2 {
                font-size: 24px;
            }

            .orders-card {
                padding: 12px;
            }

            .feedback-section {
                justify-content: center;
            }

            .feedback-btn {
                width: 100%;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="orders-page">

        <div class="orders-container">

            <!-- Page Heading -->
            <div class="orders-heading">
                <h2>My Orders</h2>
                <p>Track your purchases and manage your orders.</p>
            </div>

            <!-- Orders Table -->
            <div class="orders-card">

                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="orders-grid"
                    GridLines="None"
                    EmptyDataText="No orders found. Start shopping today!">

                    <Columns>

                        <asp:BoundField DataField="order_id"
                            HeaderText="Order ID" />

                        <asp:TemplateField HeaderText="Product Image">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server"
                                    ImageUrl='<%# Eval("pro_image") %>'
                                    CssClass="product-image"
                                    AlternateText="Product Image" />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="pro_image"
                            HeaderText="Product Name" />

                        <asp:BoundField DataField="quantity"
                            HeaderText="Quantity" />

                        <asp:BoundField DataField="subtotal"
                            HeaderText="Subtotal" />

                        <asp:BoundField DataField="order_status"
                            HeaderText="Order Status" />

                    </Columns>

                    <EmptyDataRowStyle
                        ForeColor="#84909e"
                        Font-Bold="True"
                        Height="80px" />

                </asp:GridView>

                <!-- Feedback Button -->
                <div class="feedback-section">

                    <asp:Button ID="Button1" runat="server"
                        Text="★  Add Feedback"
                        CssClass="feedback-btn"
                        OnClick="Button1_Click" />

                </div>

            </div>

        </div>

    </div>

</asp:Content>

