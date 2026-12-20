
<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="adminhomepage.aspx.cs"
    Inherits="ECommerce.adminhome2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        /* ===== MAIN BACKGROUND ===== */

        .admin-page {
            min-height: 80vh;
            padding: 50px 25px;
            background: linear-gradient(135deg, #eef2ff, #f8fafc);
        }

        .admin-wrapper {
            max-width: 1050px;
            margin: auto;
        }


        /* ===== HEADER ===== */

        .dashboard-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .dashboard-icon {
            width: 75px;
            height: 75px;
            margin: 0 auto 18px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 22px;

            background: linear-gradient(
                135deg,
                #6366f1,
                #4f46e5
            );

            color: white;
            font-size: 34px;

            box-shadow:
                0 12px 30px rgba(79,70,229,0.25);
        }

        .dashboard-title {
            margin: 0;
            color: #1e293b;
            font-size: 34px;
            font-weight: 750;
        }

        .dashboard-subtitle {
            margin-top: 10px;
            color: #64748b;
            font-size: 15px;
        }


        /* ===== WELCOME BOX ===== */

        .welcome-box {
            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 28px 32px;
            margin-bottom: 35px;

            border-radius: 20px;

            background: linear-gradient(
                135deg,
                #6366f1,
                #4f46e5
            );

            color: white;

            box-shadow:
                0 15px 35px rgba(79,70,229,0.25);
        }

        .welcome-text h2 {
            margin: 0 0 7px;
            font-size: 24px;
        }

        .welcome-text p {
            margin: 0;
            font-size: 14px;
            opacity: 0.85;
        }

        .welcome-symbol {
            width: 60px;
            height: 60px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 16px;

            background: rgba(255,255,255,0.18);

            font-size: 28px;
        }


        /* ===== SECTION TITLE ===== */

        .section-title {
            margin-bottom: 18px;

            color: #334155;

            font-size: 20px;
            font-weight: 700;
        }


        /* ===== CARDS ===== */

        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .dashboard-card {
            position: relative;
            overflow: hidden;

            padding: 30px;

            min-height: 250px;

            display: flex;
            flex-direction: column;
            justify-content: space-between;

            background: rgba(255,255,255,0.95);

            border: 1px solid #e2e8f0;

            border-radius: 20px;

            box-shadow:
                0 12px 30px rgba(15,23,42,0.08);

            transition: all 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-7px);

            box-shadow:
                0 20px 40px rgba(15,23,42,0.14);
        }

        .dashboard-card::before {
            content: "";

            position: absolute;

            top: 0;
            left: 0;

            width: 100%;
            height: 5px;

            background: linear-gradient(
                90deg,
                #6366f1,
                #8b5cf6
            );
        }


        /* ===== CARD ICON ===== */

        .card-icon {
            width: 60px;
            height: 60px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 16px;

            background: #eef2ff;

            color: #4f46e5;

            font-size: 28px;
        }


        /* ===== CARD TEXT ===== */

        .card-title {
            margin: 18px 0 7px;

            color: #1e293b;

            font-size: 21px;
            font-weight: 700;
        }

        .card-description {
            margin: 0;

            color: #64748b;

            font-size: 14px;

            line-height: 1.6;
        }


        /* ===== BUTTON ===== */

        .dashboard-button {
            display: block;

            width: 100%;

            margin-top: 25px;

            padding: 13px 18px;

            border-radius: 10px;

            background: linear-gradient(
                135deg,
                #6366f1,
                #4f46e5
            );

            color: white !important;

            text-align: center;

            text-decoration: none !important;

            font-size: 14px;
            font-weight: 650;

            transition: all 0.25s ease;
        }

        .dashboard-button:hover {
            transform: translateY(-2px);

            box-shadow:
                0 8px 20px rgba(79,70,229,0.3);
        }


        /* ===== PRODUCT CARD ===== */

        .product-card::before {
            background: linear-gradient(
                90deg,
                #0ea5e9,
                #2563eb
            );
        }

        .product-card .card-icon {
            background: #eff6ff;
            color: #2563eb;
        }

        .product-card .dashboard-button {
            background: linear-gradient(
                135deg,
                #0ea5e9,
                #2563eb
            );
        }


        /* ===== HIDDEN OLD LABEL ===== */

        .admin-label {
            display: none;
        }


        /* ===== MOBILE ===== */

        @media (max-width: 700px) {

            .admin-page {
                padding: 30px 15px;
            }

            .dashboard-title {
                font-size: 28px;
            }

            .welcome-box {
                padding: 23px;
            }

            .dashboard-cards {
                grid-template-columns: 1fr;
            }

            .dashboard-card {
                min-height: 220px;
            }

        }

    </style>

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">


    <div class="admin-page">

        <div class="admin-wrapper">


            <!-- HEADER -->

            <div class="dashboard-header">

                <div class="dashboard-icon">
                    ⚙️
                </div>

                <h1 class="dashboard-title">
                    Admin Dashboard
                </h1>

                <p class="dashboard-subtitle">
                    Manage your e-commerce store easily
                </p>

            </div>


            <!-- WELCOME -->

            <div class="welcome-box">

                <div class="welcome-text">

                    <h2>
                        <asp:Label ID="lblWelcome" runat="server"></asp:Label>👋
                        <%--Welcome, Admin 👋--%>
                    </h2>

                    <p>
                        Add categories and products to keep your
                        online store organized.
                    </p>

                </div>

                <div class="welcome-symbol">
                    👨‍💼
                </div>

            </div>


            <!-- OLD LABEL -->

            <asp:Label
                ID="Label1"
                runat="server"
                Text=""
                CssClass="admin-label">
            </asp:Label>


            <!-- SECTION -->

            <div class="section-title">
                Store Management
            </div>


            <!-- CARDS -->

            <div class="dashboard-cards">

                <!-- FEEDBACK CARD -->

<div class="dashboard-card">

    <div>

        <div class="card-icon">
            💬
        </div>

        <div class="card-title">
            Customer Feedback
        </div>

        <p class="card-description">
            View customer feedback and reply to their messages.
        </p>

    </div>

    <asp:LinkButton
        ID="LinkButton5"
        runat="server"
        OnClick="LinkButton5_Click"
        CssClass="dashboard-button" >

        View Feedback &nbsp; →

    </asp:LinkButton>

</div>


                <!-- CATEGORY -->

                <div class="dashboard-card">

                    <div>

                        <div class="card-icon">
                            📂
                        </div>

                        <div class="card-title">
                            Categories
                        </div>

                        <p class="card-description">
                            Create and manage categories for
                            your products. Keep your store
                            organized and easy to navigate.
                        </p>

                    </div>


                    <asp:LinkButton
                        ID="LinkButton1"
                        runat="server"
                        PostBackUrl="~/categorywith2.aspx"
                        CssClass="dashboard-button">

                        Add Category &nbsp; →

                    </asp:LinkButton>


                    <asp:LinkButton
                        ID="LinkButton3"
                        runat="server"
                        PostBackUrl="~/viewcategory.aspx"
                        CssClass="dashboard-button">

                        View Category &nbsp; →

                    </asp:LinkButton>

                </div>


                <!-- PRODUCT -->

                <div class="dashboard-card product-card">

                    <div>

                        <div class="card-icon">
                            🛍️
                        </div>

                        <div class="card-title">
                            Products
                        </div>

                        <p class="card-description">
                            Add new products and manage your
                            e-commerce product inventory
                            quickly and easily.
                        </p>

                    </div>


                    <asp:LinkButton
                        ID="LinkButton2"
                        runat="server"
                        PostBackUrl="~/productwith2.aspx"
                        CssClass="dashboard-button">

                        Add Product &nbsp; →

                    </asp:LinkButton>


                    <asp:LinkButton
                        ID="LinkButton4"
                        runat="server"
                        PostBackUrl="~/viewproduct.aspx"
                        CssClass="dashboard-button">

                        View Product &nbsp; →

                    </asp:LinkButton>

                </div>


            </div>

        </div>

    </div>


</asp:Content>



<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="adminhome2.aspx.cs" Inherits="ECommerce.adminhome2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>

        
        <table class="auto-style1">
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:LinkButton ID="LinkButton1" runat="server" PostBackUrl="~/category.aspx">Add  Category</asp:LinkButton>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:LinkButton ID="LinkButton2" runat="server" PostBackUrl="~/product.aspx">Add  Product</asp:LinkButton>
                </td>
                <td>&nbsp;</td>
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
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
   

</asp:Content>--%>

