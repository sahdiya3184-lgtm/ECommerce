<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="ECommerce.OrderSuccess" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            height: 34px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Payment Successfull!"></asp:Label>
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
                <asp:Label ID="Label2" runat="server" Text="Customer Name"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Order ID"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label9" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label4" runat="server" Text="Bill ID"></asp:Label>
            </td>
            <td class="auto-style1">
                <asp:Label ID="Label10" runat="server" Text="Label"></asp:Label>
            </td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label5" runat="server" Text="Total Amount"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label11" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label6" runat="server" Text="Payment Status"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label12" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label7" runat="server" Text="Thank You for shopping with us!"></asp:Label>
            </td>
            <td>
                <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="My Orders" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Continue Shopping" />
            </td>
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


<%@ Page Title="Order Success" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="ECommerce.OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .success-page {
            min-height: 650px;
            padding: 60px 15px;
            background: #f4f7fb;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .success-card {
            max-width: 650px;
            margin: auto;
            background: #fff;
            border-radius: 18px;
            padding: 40px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
            text-align: center;
        }

        .success-icon {
            width: 85px;
            height: 85px;
            line-height: 85px;
            margin: 0 auto 20px;
            border-radius: 50%;
            background: #e5f8ed;
            color: #20a464;
            font-size: 48px;
            font-weight: bold;
        }

        .success-title {
            color: #20a464;
            font-size: 30px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .success-subtitle {
            color: #777;
            font-size: 15px;
            margin-bottom: 30px;
        }

        .order-details {
            background: #f8fafc;
            border: 1px solid #e8edf3;
            border-radius: 12px;
            padding: 20px 25px;
            text-align: left;
            margin-bottom: 25px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 0;
            border-bottom: 1px solid #e5eaf0;
            gap: 15px;
        }

        .detail-row:last-child {
            border-bottom: none;
        }

        .detail-label {
            color: #737d8c;
            font-size: 15px;
            font-weight: 500;
        }

        .detail-value {
            color: #263445;
            font-size: 15px;
            font-weight: 600;
            text-align: right;
            overflow-wrap: anywhere;
        }

        .payment-status {
            color: #159957;
            background: #e3f8ed;
            padding: 5px 13px;
            border-radius: 20px;
            font-size: 13px;
        }

        .thank-you {
            color: #344054;
            font-size: 17px;
            font-weight: 600;
            margin: 25px 0;
        }

        .button-group {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn-orders, .btn-shopping {
            border: none;
            padding: 13px 25px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-orders {
            background: #20a464;
            color: white;
        }

        .btn-orders:hover {
            background: #16834e;
            transform: translateY(-2px);
        }

        .btn-shopping {
            background: #263b80;
            color: white;
        }

        .btn-shopping:hover {
            background: #1b2c63;
            transform: translateY(-2px);
        }

        @media(max-width: 576px) {
            .success-card {
                padding: 25px 18px;
            }

            .success-title {
                font-size: 24px;
            }

            .detail-row {
                align-items: flex-start;
            }

            .button-group {
                flex-direction: column;
            }

            .button-group input {
                width: 100%;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="success-page">

        <div class="success-card">

            <div class="success-icon">
                &#10003;
            </div>

            <h2 class="success-title">
                Payment Successful!
            </h2>

            <p class="success-subtitle">
                Your order has been placed successfully.
                Thank you for shopping with us!
            </p>

            <div class="order-details">

                <div class="detail-row">
                    <span class="detail-label">Customer Name</span>
                    <asp:Label ID="Label8" runat="server"
                        CssClass="detail-value" Text="Label">
                    </asp:Label>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Order ID</span>
                    <asp:Label ID="Label9" runat="server"
                        CssClass="detail-value" Text="Label">
                    </asp:Label>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Bill ID</span>
                    <asp:Label ID="Label10" runat="server"
                        CssClass="detail-value" Text="Label">
                    </asp:Label>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Total Amount</span>
                    <asp:Label ID="Label11" runat="server"
                        CssClass="detail-value" Text="Label">
                    </asp:Label>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Payment Status</span>
                    <asp:Label ID="Label12" runat="server"
                        CssClass="payment-status" Text="Label">
                    </asp:Label>
                </div>

            </div>

            <p class="thank-you">
                Thank You for Shopping With Us!
            </p>

            <div class="button-group">

                <asp:Button ID="Button2" runat="server"
                    Text="My Orders"
                    CssClass="btn-orders"
                    OnClick="Button2_Click" />

                <asp:Button ID="Button1" runat="server"
                    Text="Continue Shopping"
                    CssClass="btn-shopping"
                    OnClick="Button1_Click" />

            </div>

        </div>

    </div>

</asp:Content>

