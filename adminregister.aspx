<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="adminregister.aspx.cs" Inherits="ECommerce.admin2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        * {
            box-sizing: border-box;
        }

        .register-container {
            min-height: 80vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 50px 20px;
            background:
                radial-gradient(circle at top left, #ddd6fe 0%, transparent 35%),
                radial-gradient(circle at bottom right, #bfdbfe 0%, transparent 35%),
                linear-gradient(135deg, #f8fafc, #eef2ff);
        }

        .register-card {
            width: 100%;
            max-width: 520px;
            padding: 42px;
            background: rgba(255, 255, 255, 0.95);
            border: 1px solid rgba(255, 255, 255, 0.8);
            border-radius: 24px;
            box-shadow: 0 25px 60px rgba(30, 41, 59, 0.15);
            backdrop-filter: blur(12px);
        }

        .register-icon {
            width: 70px;
            height: 70px;
            margin: 0 auto 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            color: white;
            font-size: 30px;
            box-shadow: 0 10px 25px rgba(79, 70, 229, 0.3);
        }

        .register-title {
            text-align: center;
            margin: 0;
            color: #1e293b;
            font-size: 30px;
            font-weight: 750;
            letter-spacing: -0.5px;
        }

        .register-subtitle {
            text-align: center;
            color: #64748b;
            margin: 8px 0 30px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 19px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 14px;
            font-weight: 650;
        }

        .form-input {
            width: 100%;
            height: 48px;
            padding: 12px 15px;
            border: 1px solid #dbe2ea;
            border-radius: 11px;
            font-size: 15px;
            color: #1e293b;
            background: #f8fafc;
            outline: none;
            transition: all 0.25s ease;
        }

        .form-input:hover {
            border-color: #a5b4fc;
        }

        .form-input:focus {
            border-color: #6366f1;
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.12);
        }

        .password-input {
            font-family: Arial, sans-serif;
        }

        .register-button {
            width: 100%;
            height: 50px;
            margin-top: 8px;
            border: none;
            border-radius: 11px;
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            color: white;
            font-size: 16px;
            font-weight: 650;
            cursor: pointer;
            transition: all 0.25s ease;
            box-shadow: 0 8px 18px rgba(79, 70, 229, 0.22);
        }

        .register-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 25px rgba(79, 70, 229, 0.32);
        }

        .register-button:active {
            transform: translateY(0);
        }

        .message {
            display: block;
            text-align: center;
            margin-top: 18px;
            padding: 10px;
            border-radius: 8px;
            font-size: 14px;
            color: #15803d;
            background: #f0fdf4;
            font-weight: 600;
        }

        .login-text {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #e2e8f0;
            color: #64748b;
            font-size: 14px;
        }

        .login-link {
            color: #4f46e5;
            font-weight: 650;
            text-decoration: none;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        @media (max-width: 600px) {
            .register-container {
                padding: 25px 15px;
            }

            .register-card {
                padding: 30px 22px;
                border-radius: 18px;
            }

            .register-title {
                font-size: 26px;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="register-container">

        <div class="register-card">

            <div class="register-icon">
                👤
            </div>

            <h1 class="register-title">Create Account</h1>

            <p class="register-subtitle">
                Register a new administrator account
            </p>


            <div class="form-group">

                <asp:Label ID="Label1"
                    runat="server"
                    Text="Full Name"
                    CssClass="form-label">
                </asp:Label>

                <asp:TextBox ID="TextBox1"
                    runat="server"
                    CssClass="form-input"
                    placeholder="Enter your full name">
                </asp:TextBox>

            </div>


            <div class="form-group">

                <asp:Label ID="Label2"
                    runat="server"
                    Text="Email Address"
                    CssClass="form-label">
                </asp:Label>

                <asp:TextBox ID="TextBox2"
                    runat="server"
                    CssClass="form-input"
                    TextMode="Email"
                    placeholder="Enter your email">
                </asp:TextBox>

            </div>


            <div class="form-group">

                <asp:Label ID="Label3"
                    runat="server"
                    Text="Username"
                    CssClass="form-label">
                </asp:Label>

                <asp:TextBox ID="TextBox3"
                    runat="server"
                    CssClass="form-input"
                    placeholder="Choose a username">
                </asp:TextBox>

            </div>


            <div class="form-group">

                <asp:Label ID="Label4"
                    runat="server"
                    Text="Password"
                    CssClass="form-label">
                </asp:Label>

                <asp:TextBox ID="TextBox4"
                    runat="server"
                    CssClass="form-input password-input"
                    TextMode="Password"
                    placeholder="Create a password">
                </asp:TextBox>

            </div>


            <asp:Button ID="Button1"
                runat="server"
                Text="Create Account"
                CssClass="register-button" OnClick="Button1_Click" />


            <asp:Label ID="Label5"
                runat="server"
                CssClass="message" Visible="False"></asp:Label>


            <div class="login-text">
                Already have an account?
                <a href="login.aspx" class="login-link">Login here</a>
            </div>

        </div>

    </div>

</asp:Content>



<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="admin2.aspx.cs" Inherits="ECommerce.admin2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    
                    <style>

        .register-container {
            min-height: 75vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
            background: linear-gradient(135deg, #eef2ff, #f8fafc);
        }

        .register-card {
            width: 100%;
            max-width: 500px;
            background: #ffffff;
            padding: 40px;
            border-radius: 18px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.10);
        }

        .register-title {
            text-align: center;
            margin-bottom: 8px;
            color: #1e293b;
            font-size: 30px;
            font-weight: 700;
        }

        .register-subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 7px;
            color: #334155;
            font-size: 14px;
            font-weight: 600;
        }

        .form-input {
            width: 100%;
            box-sizing: border-box;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 9px;
            font-size: 15px;
            color: #1e293b;
            background: #f8fafc;
            outline: none;
            transition: all 0.25s ease;
        }

        .form-input:focus {
            border-color: #6366f1;
            background: #ffffff;
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.12);
        }

        .register-button {
            width: 100%;
            padding: 13px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.25s ease;
        }

        .register-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(79, 70, 229, 0.30);
        }

        .message {
            display: block;
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #16a34a;
            font-weight: 600;
        }

        .login-text {
            text-align: center;
            margin-top: 25px;
            color: #64748b;
            font-size: 14px;
        }

        .login-link {
            color: #4f46e5;
            font-weight: 600;
            text-decoration: none;
        }

        .login-link:hover {
            text-decoration: underline;
        }

    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Name" CssClass="form-label"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-input"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label2" runat="server" Text="Email" CssClass="form-label"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-input"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Username" CssClass="form-label"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-input"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label4" runat="server" Text="Password" CssClass="form-label"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-input"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" Text="register" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="Label5" runat="server" Text="Label" CssClass="form-label"></asp:Label>
            </td>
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
