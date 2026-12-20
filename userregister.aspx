<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="userregister.aspx.cs" Inherits="ECommerce.user2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        /* ================================
           MAIN BACKGROUND
        ================================= */

        .register-page {
            min-height: 85vh;
            padding: 50px 20px;
            display: flex;
            justify-content: center;
            align-items: center;

            background:
                radial-gradient(circle at top left,
                    rgba(99, 102, 241, 0.18),
                    transparent 35%),
                radial-gradient(circle at bottom right,
                    rgba(139, 92, 246, 0.16),
                    transparent 35%),
                #f8fafc;
        }


        /* ================================
           CARD
        ================================= */

        .register-card {
            width: 100%;
            max-width: 850px;

            display: grid;
            grid-template-columns: 0.85fr 1.15fr;

            background: #ffffff;
            border-radius: 24px;

            overflow: hidden;

            box-shadow:
                0 25px 60px rgba(15, 23, 42, 0.12);
        }


        /* ================================
           LEFT SIDE
        ================================= */

        .register-info {
            padding: 50px 40px;

            display: flex;
            flex-direction: column;
            justify-content: center;

            color: white;

            background:
                linear-gradient(
                    145deg,
                    #4f46e5,
                    #6366f1 55%,
                    #7c3aed
                );
        }

        .brand-icon {
            width: 65px;
            height: 65px;

            display: flex;
            align-items: center;
            justify-content: center;

            margin-bottom: 25px;

            border-radius: 18px;

            background: rgba(255, 255, 255, 0.18);

            font-size: 30px;
        }

        .info-title {
            margin: 0 0 15px 0;

            font-size: 32px;
            line-height: 1.2;
            font-weight: 700;
        }

        .info-text {
            margin: 0 0 30px 0;

            color: rgba(255, 255, 255, 0.82);

            font-size: 15px;
            line-height: 1.7;
        }

        .benefit {
            display: flex;
            align-items: center;

            margin-bottom: 16px;

            font-size: 14px;
        }

        .benefit-icon {
            width: 30px;
            height: 30px;

            display: flex;
            align-items: center;
            justify-content: center;

            margin-right: 12px;

            border-radius: 50%;

            background: rgba(255, 255, 255, 0.18);

            font-size: 14px;
        }


        /* ================================
           FORM SIDE
        ================================= */

        .register-form {
            padding: 45px;
        }

        .form-title {
            margin: 0;

            color: #0f172a;

            font-size: 28px;
            font-weight: 700;
        }

        .form-subtitle {
            margin: 8px 0 30px 0;

            color: #64748b;

            font-size: 14px;
        }


        /* ================================
           FORM GROUP
        ================================= */

        .form-group {
            margin-bottom: 18px;
        }

        .form-label {
            display: block;

            margin-bottom: 7px;

            color: #334155;

            font-size: 13px;
            font-weight: 600;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;

            left: 14px;
            top: 50%;

            transform: translateY(-50%);

            color: #94a3b8;

            font-size: 15px;

            pointer-events: none;
        }

        .textarea-icon {
            top: 18px;
        }

        .form-input {
            width: 100%;

            box-sizing: border-box;

            padding: 12px 14px 12px 42px;

            border: 1px solid #dbe2ea;
            border-radius: 10px;

            background: #f8fafc;

            color: #1e293b;

            font-family: Arial, sans-serif;
            font-size: 14px;

            outline: none;

            transition: all 0.25s ease;
        }

        .form-input:focus {
            border-color: #6366f1;

            background: #ffffff;

            box-shadow:
                0 0 0 4px rgba(99, 102, 241, 0.10);
        }

        textarea.form-input {
            resize: vertical;
            min-height: 75px;
        }


        /* ================================
           BUTTON
        ================================= */

        .register-button {
            width: 100%;

            margin-top: 5px;

            padding: 14px;

            border: none;
            border-radius: 10px;

            background:
                linear-gradient(
                    135deg,
                    #6366f1,
                    #4f46e5
                );

            color: #ffffff;

            font-size: 15px;
            font-weight: 600;

            cursor: pointer;

            transition: all 0.25s ease;
        }

        .register-button:hover {
            transform: translateY(-2px);

            box-shadow:
                0 10px 25px rgba(79, 70, 229, 0.30);
        }

        .register-button:active {
            transform: translateY(0);
        }


        /* ================================
           MESSAGE
        ================================= */

        .message {
            display: block;

            margin-top: 15px;

            text-align: center;

            color: #16a34a;

            font-size: 13px;
            font-weight: 600;
        }


        /* ================================
           LOGIN
        ================================= */

        .login-text {
            margin-top: 20px;

            text-align: center;

            color: #64748b;

            font-size: 13px;
        }

        .login-link {
            color: #4f46e5;

            font-weight: 600;

            text-decoration: none;
        }

        .login-link:hover {
            text-decoration: underline;
        }


        /* ================================
           MOBILE
        ================================= */

        @media (max-width: 750px) {

            .register-page {
                padding: 25px 15px;
            }

            .register-card {
                grid-template-columns: 1fr;
            }

            .register-info {
                padding: 35px 30px;
            }

            .info-title {
                font-size: 27px;
            }

            .register-form {
                padding: 30px 25px;
            }

        }

    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="register-page">

        <div class="register-card">


            <!-- ==================================
                 LEFT INFORMATION PANEL
            =================================== -->

            <div class="register-info">

                <div class="brand-icon">
                    🛍️
                </div>

                <h1 class="info-title">
                    Welcome to Our Store
                </h1>

                <p class="info-text">
                    Create your account and enjoy a simple,
                    secure and personalized shopping experience.
                </p>


                <div class="benefit">

                    <div class="benefit-icon">
                        ✓
                    </div>

                    Easy and secure registration

                </div>


                <div class="benefit">

                    <div class="benefit-icon">
                        ✓
                    </div>

                    Manage your orders easily

                </div>


                <div class="benefit">

                    <div class="benefit-icon">
                        ✓
                    </div>

                    Faster checkout experience

                </div>


                <div class="benefit">

                    <div class="benefit-icon">
                        ✓
                    </div>

                    Personalized shopping

                </div>

            </div>


            <!-- ==================================
                 REGISTRATION FORM
            =================================== -->

            <div class="register-form">

                <h2 class="form-title">
                    Create Account
                </h2>

                <p class="form-subtitle">
                    Fill in your details to get started.
                </p>


                <!-- NAME -->

                <div class="form-group">

                    <asp:Label ID="Label1"
                        runat="server"
                        Text="Full Name"
                        CssClass="form-label">
                    </asp:Label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            👤
                        </span>

                        <asp:TextBox ID="TextBox1"
                            runat="server"
                            CssClass="form-input"
                            placeholder="Enter your full name">
                        </asp:TextBox>

                    </div>

                </div>


                <!-- EMAIL -->

                <div class="form-group">

                    <asp:Label ID="Label2"
                        runat="server"
                        Text="Email Address"
                        CssClass="form-label">
                    </asp:Label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            ✉
                        </span>

                        <asp:TextBox ID="TextBox2"
                            runat="server"
                            TextMode="Email"
                            CssClass="form-input"
                            placeholder="Enter your email">
                        </asp:TextBox>

                    </div>

                </div>


                <!-- ADDRESS -->

                <div class="form-group">

                    <asp:Label ID="Label3"
                        runat="server"
                        Text="Address"
                        CssClass="form-label">
                    </asp:Label>

                    <div class="input-wrapper">

                        <span class="input-icon textarea-icon">
                            📍
                        </span>

                        <asp:TextBox ID="TextBox3"
                            runat="server"
                            TextMode="MultiLine"
                            Rows="2"
                            CssClass="form-input"
                            placeholder="Enter your address">
                        </asp:TextBox>

                    </div>

                </div>


                <!-- PHONE -->

                <div class="form-group">

                    <asp:Label ID="Label4"
                        runat="server"
                        Text="Phone Number"
                        CssClass="form-label">
                    </asp:Label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            ☎
                        </span>

                        <asp:TextBox ID="TextBox4"
                            runat="server"
                            TextMode="Phone"
                            CssClass="form-input"
                            placeholder="Enter your phone number">
                        </asp:TextBox>

                    </div>

                </div>


                <!-- USERNAME -->

                <div class="form-group">

                    <asp:Label ID="Label5"
                        runat="server"
                        Text="Username"
                        CssClass="form-label">
                    </asp:Label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            @
                        </span>

                        <asp:TextBox ID="TextBox5"
                            runat="server"
                            CssClass="form-input"
                            placeholder="Choose a username">
                        </asp:TextBox>

                    </div>

                </div>


                <!-- PASSWORD -->

                <div class="form-group">

                    <asp:Label ID="Label6"
                        runat="server"
                        Text="Password"
                        CssClass="form-label">
                    </asp:Label>

                    <div class="input-wrapper">

                        <span class="input-icon">
                            🔒
                        </span>

                        <asp:TextBox ID="TextBox6"
                            runat="server"
                            TextMode="Password"
                            CssClass="form-input"
                            placeholder="Create a password">
                        </asp:TextBox>

                    </div>

                </div>


                <!-- REGISTER -->

                <asp:Button ID="Button1"
                    runat="server"
                    Text="Create Account"
                    OnClick="Button1_Click"
                    CssClass="register-button" />


                <!-- MESSAGE -->

                <asp:Label ID="Label7"
                    runat="server"
                    Text=""
                    CssClass="message">
                </asp:Label>


                <!-- LOGIN -->

                <div class="login-text">

                    Already have an account?

                    <a href="login.aspx"
                       class="login-link">
                        Login
                    </a>

                </div>

            </div>

        </div>

    </div>



    <%--<table class="auto-style1">--%>

                <%--<tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Name" CssClass="form-label"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-input"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:Label ID="Label2" runat="server" Text="Email" CssClass="form-label"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="form-input"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Address" CssClass="form-label"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server" CssClass="form-input"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="PhoneNo" CssClass="form-label"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox4" runat="server" CssClass="form-input"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Username" CssClass="form-label"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox5" runat="server" CssClass="form-input"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label6" runat="server" Text="Password" CssClass="form-label"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox6" runat="server" CssClass="form-input"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="register" />
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
                    </td>
                </tr>
            </table>--%>

</asp:Content>
