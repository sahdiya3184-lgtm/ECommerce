<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="UserAccountDetails.aspx.cs" Inherits="ECommerce.UserAccountDetails" %>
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
            <asp:Label ID="Label1" runat="server" Text="User Account Details"></asp:Label>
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
            <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style1">
            <asp:Label ID="Label3" runat="server" Text="Account Number"></asp:Label>
        </td>
        <td class="auto-style1">
            <asp:Label ID="Label6" runat="server" Text="Label"></asp:Label>
        </td>
        <td class="auto-style1"></td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label4" runat="server" Text="Total Amount"></asp:Label>
        </td>
        <td>
            <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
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
            <asp:Button ID="Button1" runat="server" Text="Proceed to Pay" OnClick="Button1_Click" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style1"></td>
        <td class="auto-style1"></td>
        <td class="auto-style1"></td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>--%>


<%@ Page Title="User Account Details" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="UserAccountDetails.aspx.cs" Inherits="ECommerce.UserAccountDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        * {
            box-sizing: border-box;
        }

        .account-page {
            background: #f5f5fb;
            min-height: 650px;
            padding: 45px 20px;
            font-family: 'Segoe UI', Arial, sans-serif;
            color: #29263e;
        }

        .account-container {
            max-width: 850px;
            margin: auto;
        }

        /* PAGE HEADING */

        .breadcrumb {
            color: #9995a8;
            font-size: 13px;
            margin-bottom: 18px;
        }

        .breadcrumb strong {
            color: #6045df;
        }

        .page-title {
            font-size: 32px;
            font-weight: 800;
            color: #29263e;
            margin: 0 0 10px;
            letter-spacing: -1px;
        }

        .page-subtitle {
            color: #89859b;
            font-size: 14px;
            margin-bottom: 30px;
        }

        /* ACCOUNT CARD */

        .account-card {
            background: #ffffff;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(49,35,110,0.08);
        }

        /* PROFILE HEADER */

        .profile-header {
            background: linear-gradient(135deg, #7055e8, #4d32c5);
            padding: 35px;
            display: flex;
            align-items: center;
            gap: 20px;
            color: white;
        }

        .profile-icon {
            width: 75px;
            height: 75px;
            border-radius: 50%;
            background: rgba(255,255,255,0.18);
            border: 2px solid rgba(255,255,255,0.35);
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 35px;
            flex-shrink: 0;
        }

        .profile-heading {
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 7px;
        }

        .profile-description {
            font-size: 13px;
            color: #e4ddff;
        }

        /* ACCOUNT BODY */

        .account-body {
            padding: 32px;
        }

        .section-title {
            font-size: 18px;
            font-weight: 700;
            color: #302c45;
            margin-bottom: 22px;
        }

        /* INFORMATION CARDS */

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .info-box {
            background: #faf9ff;
            border: 1px solid #eeebf8;
            border-radius: 13px;
            padding: 22px;
            transition: .25s;
        }

        .info-box:hover {
            border-color: #cfc4ff;
            transform: translateY(-3px);
        }

        .info-label {
            font-size: 12px;
            font-weight: 700;
            color: #9691a8;
            text-transform: uppercase;
            letter-spacing: .6px;
            margin-bottom: 12px;
        }

        .info-value {
            font-size: 17px;
            font-weight: 700;
            color: #403a59;
            overflow-wrap: anywhere;
        }

        .info-icon {
            font-size: 23px;
            margin-bottom: 12px;
        }

        /* AMOUNT CARD */

        .amount-box {
            margin-top: 25px;
            padding: 25px;
            background: linear-gradient(120deg, #f1edff, #faf9ff);
            border: 1px solid #e6dfff;
            border-radius: 14px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .amount-label {
            font-size: 14px;
            font-weight: 600;
            color: #77718c;
            margin-bottom: 8px;
        }

        .amount-description {
            font-size: 12px;
            color: #9993ae;
        }

        .amount-value {
            font-size: 29px;
            font-weight: 800;
            color: #6045df;
            overflow-wrap: anywhere;
        }

        /* PAYMENT BUTTON */

        .payment-btn {
            display: block;
            width: 100%;
            max-width: 350px;
            margin: 30px auto 0;
            padding: 16px 25px;
            background: linear-gradient(135deg, #7055e8, #4d32c5);
            border: none;
            border-radius: 11px;
            color: #fff;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: .3s;
            box-shadow: 0 7px 20px rgba(96,69,223,.25);
        }

        .payment-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 11px 25px rgba(96,69,223,.35);
        }

        /* MESSAGE */

        .message-area {
            margin-top: 25px;
            padding: 15px 18px;
            background: #f7f6ff;
            border-left: 4px solid #7055e8;
            border-radius: 9px;
            color: #655d81;
            font-size: 13px;
            line-height: 1.7;
            text-align: center;
        }

        /* SECURITY NOTE */

        .security-note {
            text-align: center;
            font-size: 12px;
            color: #9995a8;
            margin-top: 20px;
            line-height: 1.8;
        }

        .security-note strong {
            color: #6045df;
        }

        /* RESPONSIVE */

        @media(max-width: 600px) {

            .account-page {
                padding: 25px 12px;
            }

            .page-title {
                font-size: 26px;
            }

            .profile-header {
                padding: 25px 20px;
                gap: 14px;
            }

            .profile-icon {
                width: 60px;
                height: 60px;
                font-size: 28px;
            }

            .profile-heading {
                font-size: 19px;
            }

            .account-body {
                padding: 20px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .amount-box {
                padding: 20px;
            }

            .amount-value {
                font-size: 25px;
            }

            .payment-btn {
                max-width: 100%;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="account-page">

        <div class="account-container">

            <!-- BREADCRUMB -->

            <div class="breadcrumb">
                Home / My Account / <strong>Account Details</strong>
            </div>

            <!-- PAGE HEADING -->

            <h1 class="page-title">
                My Account 👤
            </h1>

            <p class="page-subtitle">
                Review your account information and proceed with your payment.
            </p>

            <!-- ACCOUNT CARD -->

            <div class="account-card">

                <!-- PROFILE HEADER -->

                <div class="profile-header">

                    <div class="profile-icon">
                        👤
                    </div>

                    <div>

                        <div class="profile-heading">
                            User Account Details
                        </div>

                        <div class="profile-description">
                            Welcome to ShopEase! Your account information.
                        </div>

                    </div>

                </div>

                <!-- ACCOUNT BODY -->

                <div class="account-body">

                    <div class="section-title">
                        📋 Account Information
                    </div>

                    <!-- CUSTOMER DETAILS -->

                    <div class="info-grid">

                        <div class="info-box">

                            <div class="info-icon">
                                👨‍💼
                            </div>

                            <div class="info-label">
                                Customer Name
                            </div>

                            <div class="info-value">

                                <asp:Label ID="Label5"
                                    runat="server"
                                    Text="Customer Name">
                                </asp:Label>

                            </div>

                        </div>

                        <div class="info-box">

                            <div class="info-icon">
                                🪪
                            </div>

                            <div class="info-label">
                                Account Number
                            </div>

                            <div class="info-value">

                                <asp:Label ID="Label6"
                                    runat="server"
                                    Text="Account Number">
                                </asp:Label>

                            </div>

                        </div>

                    </div>

                    <!-- TOTAL AMOUNT -->

                    <div class="amount-box">

                        <div>

                            <div class="amount-label">
                                💰 Total Amount Payable
                            </div>

                            <div class="amount-description">
                                Please verify the amount before payment.
                            </div>

                        </div>

                        <div class="amount-value">

                            ₹
                            <asp:Label ID="Label7"
                                runat="server"
                                Text="0">
                            </asp:Label>

                        </div>

                    </div>

                    <!-- PAYMENT BUTTON -->

                    <asp:Button ID="Button1"
                        runat="server"
                        Text="🔒  Proceed to Pay"
                        CssClass="payment-btn"
                        OnClick="Button1_Click" />

                    <!-- STATUS MESSAGE -->

                    <div class="message-area">

                        <asp:Label ID="Label8"
                            runat="server"
                            Text="">
                        </asp:Label>

                    </div>

                    <!-- SECURITY -->

                    <div class="security-note">

                        🔒 <strong>Safe & Secure Shopping</strong>

                        <br />

                        Thank you for choosing ShopEase. Happy Shopping! 💜

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>

