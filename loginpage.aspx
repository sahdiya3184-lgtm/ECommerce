<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="loginpage.aspx.cs" Inherits="ECommerce.login2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        /* ========================================
           LOGIN PAGE
        ======================================== */

        .login-page {
            min-height: 85vh;

            display: flex;
            align-items: center;
            justify-content: center;

            padding: 40px 20px;

            background:
                radial-gradient(
                    circle at 10% 10%,
                    rgba(99, 102, 241, 0.18),
                    transparent 30%
                ),
                radial-gradient(
                    circle at 90% 90%,
                    rgba(124, 58, 237, 0.16),
                    transparent 30%
                ),
                #f8fafc;
        }


        /* ========================================
           LOGIN CARD
        ======================================== */

        .login-card {
            width: 100%;
            max-width: 430px;

            padding: 45px 40px;

            background: #ffffff;

            border-radius: 24px;

            box-shadow:
                0 20px 50px rgba(15, 23, 42, 0.12);

            border: 1px solid #eef2f7;

            animation: slideUp 0.5s ease;
        }


        /* ========================================
           ANIMATION
        ======================================== */

        @keyframes slideUp {

            from {
                opacity: 0;
                transform: translateY(25px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }

        }


        /* ========================================
           LOGIN ICON
        ======================================== */

        .login-icon {
            width: 72px;
            height: 72px;

            margin: 0 auto 20px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 20px;

            background:
                linear-gradient(
                    135deg,
                    #6366f1,
                    #7c3aed
                );

            color: white;

            font-size: 30px;

            box-shadow:
                0 10px 25px rgba(99, 102, 241, 0.28);
        }


        /* ========================================
           TITLE
        ======================================== */

        .login-title {
            margin: 0;

            text-align: center;

            color: #0f172a;

            font-size: 30px;

            font-weight: 700;
        }

        .login-subtitle {
            margin: 8px 0 30px;

            text-align: center;

            color: #64748b;

            font-size: 14px;

            line-height: 1.6;
        }


        /* ========================================
           FORM
        ======================================== */

        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;

            margin-bottom: 8px;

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

        .form-input {
            width: 100%;

            box-sizing: border-box;

            padding: 13px 14px 13px 42px;

            border: 1px solid #dbe2ea;

            border-radius: 10px;

            background: #f8fafc;

            color: #1e293b;

            font-family: Arial, sans-serif;

            font-size: 14px;

            outline: none;

            transition: all 0.25s ease;
        }

        .form-input:hover {
            border-color: #a5b4fc;
        }

        .form-input:focus {
            border-color: #6366f1;

            background: #ffffff;

            box-shadow:
                0 0 0 4px rgba(99, 102, 241, 0.10);
        }


        /* ========================================
           LOGIN BUTTON
        ======================================== */

        .login-button {
            width: 100%;

            padding: 14px;

            margin-top: 5px;

            border: none;

            border-radius: 10px;

            background:
                linear-gradient(
                    135deg,
                    #6366f1,
                    #4f46e5
                );

            color: white;

            font-size: 15px;

            font-weight: 600;

            cursor: pointer;

            transition: all 0.25s ease;
        }

        .login-button:hover {
            transform: translateY(-2px);

            box-shadow:
                0 10px 22px rgba(79, 70, 229, 0.30);
        }

        .login-button:active {
            transform: translateY(0);
        }


        /* ========================================
           MESSAGE
        ======================================== */

        .message {
            display: block;

            min-height: 18px;

            margin-top: 18px;

            text-align: center;

            color: #dc2626;

            font-size: 13px;

            font-weight: 600;
        }


        /* ========================================
           REGISTER LINK
        ======================================== */

        .register-area {
            margin-top: 25px;

            padding-top: 20px;

            border-top: 1px solid #e2e8f0;

            text-align: center;

            color: #64748b;

            font-size: 13px;
        }

        .register-link {
            color: #4f46e5;

            font-weight: 600;

            text-decoration: none;
        }

        .register-link:hover {
            text-decoration: underline;
        }


        /* ========================================
           SECURITY TEXT
        ======================================== */

        .security-text {
            margin-top: 18px;

            text-align: center;

            color: #94a3b8;

            font-size: 11px;
        }


        /* ========================================
           MOBILE
        ======================================== */

        @media (max-width: 500px) {

            .login-page {
                padding: 25px 15px;
            }

            .login-card {
                padding: 35px 25px;

                border-radius: 20px;
            }

            .login-title {
                font-size: 27px;
            }

            .login-icon {
                width: 62px;
                height: 62px;

                font-size: 26px;
            }

        }

    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="login-page">

        <div class="login-card">


            <!-- LOGIN ICON -->

            <div class="login-icon">
                🔐
            </div>


            <!-- TITLE -->

            <h1 class="login-title">
                Welcome Back
            </h1>

            <p class="login-subtitle">
                Sign in to your account and continue
                shopping with us.
            </p>


            <!-- USERNAME -->

            <div class="form-group">

                <asp:Label ID="Label1"
                    runat="server"
                    Text="Username"
                    CssClass="form-label">
                </asp:Label>

                <div class="input-wrapper">

                    <span class="input-icon">
                        👤
                    </span>

                    <asp:TextBox ID="TextBox1"
                        runat="server"
                        CssClass="form-input"
                        placeholder="Enter your username">
                    </asp:TextBox>

                </div>

            </div>


            <!-- PASSWORD -->

            <div class="form-group">

                <asp:Label ID="Label2"
                    runat="server"
                    Text="Password"
                    CssClass="form-label">
                </asp:Label>

                <div class="input-wrapper">

                    <span class="input-icon">
                        🔒
                    </span>

                    <asp:TextBox ID="TextBox2"
                        runat="server"
                        TextMode="Password"
                        CssClass="form-input"
                        placeholder="Enter your password">
                    </asp:TextBox>

                </div>

            </div>


            <!-- LOGIN BUTTON -->

            <asp:Button ID="Button1"
                runat="server"
                Text="Sign In"
                OnClick="Button1_Click"
                CssClass="login-button" />


            <!-- MESSAGE -->

            <asp:Label ID="Label3"
                runat="server"
                Text=""
                CssClass="message">
            </asp:Label>


            <!-- REGISTER -->

            <div class="register-area">

                Don't have an account?

                <a href="user_wf2.aspx"
                   class="register-link">
                    Create Account
                </a>

            </div>


            <!-- SECURITY -->

            <div class="security-text">
                🔒 Your account information is protected
            </div>

        </div>

    </div>

</asp:Content>
