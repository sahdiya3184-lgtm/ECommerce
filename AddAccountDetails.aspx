<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="AddAccountDetails.aspx.cs" Inherits="ECommerce.AddAccountDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td>
            <asp:Label ID="Label1" runat="server" Text="Add Your Account Details"></asp:Label>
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
            <asp:Label ID="Label2" runat="server" Text="Account Number"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label3" runat="server" Text="IFSC Code"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label4" runat="server" Text="Account Balance"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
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
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Add" />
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
            <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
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
            <asp:Button ID="Button2" runat="server" Text="Proceed to Pay" OnClick="Button2_Click" />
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


<%@ Page Title="Add Account Details" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="AddAccountDetails.aspx.cs" Inherits="ECommerce.AddAccountDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
    .account-page {
        min-height: 85vh;
        padding: 55px 15px;
        background: linear-gradient(135deg, #e0eafc, #cfdef3);
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'Segoe UI', sans-serif;
    }

    .account-card {
        width: 100%;
        max-width: 550px;
        background: #ffffff;
        padding: 40px;
        border-radius: 18px;
        box-shadow: 0 12px 35px rgba(0,0,0,0.12);
    }

    .account-title {
        text-align: center;
        font-size: 27px;
        font-weight: 700;
        color: #243b55;
        margin-bottom: 8px;
    }

    .account-subtitle {
        text-align: center;
        color: #7b8794;
        font-size: 14px;
        margin-bottom: 30px;
    }

    .form-group {
        margin-bottom: 22px;
    }

    .form-group label {
        display: block;
        font-weight: 600;
        color: #34495e;
        margin-bottom: 8px;
        font-size: 14px;
    }

    .account-input {
        width: 100%;
        height: 48px;
        padding: 12px 15px;
        border: 1px solid #dce3eb;
        border-radius: 9px;
        outline: none;
        font-size: 15px;
        transition: 0.3s;
        box-sizing: border-box;
        background: #f9fbfd;
    }

    .account-input:focus {
        border-color: #3498db;
        background: #fff;
        box-shadow: 0 0 0 3px rgba(52,152,219,0.12);
    }

    .btn-add {
        width: 100%;
        height: 48px;
        border: none;
        border-radius: 9px;
        background: linear-gradient(135deg, #3498db, #2463a6);
        color: white;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 5px;
    }

    .btn-add:hover {
        background: linear-gradient(135deg, #2874a6, #174a7e);
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(36,99,166,0.25);
    }

    .message-label {
        display: block;
        text-align: center;
        margin: 18px 0;
        font-size: 14px;
        font-weight: 600;
        color: #27ae60;
    }

    .btn-pay {
        width: 100%;
        height: 50px;
        border: none;
        border-radius: 9px;
        background: linear-gradient(135deg, #20bf6b, #11998e);
        color: white;
        font-size: 16px;
        font-weight: 700;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-pay:hover {
        background: linear-gradient(135deg, #11998e, #087f70);
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(17,153,142,0.25);
    }

    .secure-note {
        text-align: center;
        color: #8996a3;
        font-size: 12px;
        margin-top: 22px;
    }

    @media(max-width: 576px) {
        .account-card {
            padding: 25px 20px;
        }

        .account-title {
            font-size: 23px;
        }
    }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="account-page">

    <div class="account-card">

        <div class="account-title">
            💳 Add Account Details
        </div>

        <div class="account-subtitle">
            Enter your bank details to continue with payment
        </div>

        <div class="form-group">
            <label>Account Number</label>
            <asp:TextBox ID="TextBox1" runat="server"
                CssClass="account-input"
                placeholder="Enter your account number"
                MaxLength="18"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>IFSC Code</label>
            <asp:TextBox ID="TextBox2" runat="server"
                CssClass="account-input"
                placeholder="Enter your IFSC code"
                MaxLength="11"></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Account Balance</label>
            <asp:TextBox ID="TextBox3" runat="server"
                CssClass="account-input"
                placeholder="Enter account balance"
                TextMode="Number"></asp:TextBox>
        </div>

        <asp:Button ID="Button1" runat="server"
            Text="➕ Add Account"
            CssClass="btn-add"
            OnClick="Button1_Click" />

        <asp:Label ID="Label5" runat="server"
            CssClass="message-label"
            Text=""></asp:Label>

        <asp:Button ID="Button2" runat="server"
            Text="Proceed to Pay →"
            CssClass="btn-pay"
            OnClick="Button2_Click" />

        <div class="secure-note">
            🔒 Your account information should be handled securely.
        </div>

    </div>

</div>

</asp:Content>

