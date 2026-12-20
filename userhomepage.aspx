<%--<%@ Page Title="Home" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="userhomepage.aspx.cs"
    Inherits="ECommerce.userhomeMP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">
        .category-section {
            padding: 40px 24px 60px;
            max-width: 1400px;
            margin: 0 auto;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .category-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .category-heading h2 {
            font-size: 32px;
            font-weight: 700;
            color: #222;
            margin: 0 0 10px;
        }

        .category-heading p {
            color: #777;
            font-size: 16px;
            margin: 0;
        }

        .heading-line {
            width: 65px;
            height: 4px;
            background: linear-gradient(90deg, #ff6b35, #ffb347);
            border-radius: 5px;
            margin: 15px auto 0;
        }

        .category-list {
            width: 100%;
            border-collapse: separate;
            border-spacing: 18px;
            table-layout: fixed;
        }

        .category-list td {
            vertical-align: top;
        }

        .category-card {
            background: #fff;
            border-radius: 16px;
            overflow: hidden;
            border: 1px solid #eee;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.07);
            transition: transform 0.3s ease,
                        box-shadow 0.3s ease;
            height: 100%;
        }

        .category-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 14px 30px rgba(0, 0, 0, 0.13);
        }

        .category-image-button {
            display: block;
            width: 100%;
            height: 220px;
            padding: 0;
            border: none;
            cursor: pointer;
            background: #f7f7f7;
            overflow: hidden;
        }

        .category-image-button img {
            display: block;
            width: 100%;
            height: 220px;
            object-fit: cover;
            transition: transform 0.4s ease;
        }

        .category-card:hover .category-image-button img {
            transform: scale(1.07);
        }

        .category-info {
            padding: 18px 14px 20px;
            text-align: center;
        }

        .category-name {
            display: block;
            color: #222;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 12px;
            overflow-wrap: anywhere;
        }

        .category-link {
            display: inline-block;
            padding: 9px 20px;
            background: #ff6b35;
            color: #fff !important;
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            transition: background 0.25s ease;
        }

        .category-link:hover {
            background: #e9511e;
            text-decoration: none;
        }

        @media (max-width: 768px) {
            .category-section {
                padding: 28px 10px 40px;
            }

            .category-heading h2 {
                font-size: 26px;
            }

            .category-list {
                border-spacing: 8px;
            }

            .category-image-button,
            .category-image-button img {
                height: 150px;
            }

            .category-info {
                padding: 12px 6px;
            }

            .category-name {
                font-size: 15px;
            }

            .category-link {
                padding: 8px 12px;
                font-size: 12px;
            }
        }

        @media (max-width: 480px) {
            .category-image-button,
            .category-image-button img {
                height: 115px;
            }

            .category-heading h2 {
                font-size: 23px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <section class="category-section">

        <div class="category-heading">
            <h2>Explore Our Categories</h2>
            <p>Discover products you'll love, all in one place.</p>
            <div class="heading-line"></div>
        </div>

        <asp:DataList ID="DataList1"
            runat="server"
            RepeatColumns="3"
            RepeatDirection="Horizontal"
            CssClass="category-list"
            CellPadding="0"
            CellSpacing="0"
            Width="100%">

            <ItemTemplate>

                <div class="category-card">

                    <asp:ImageButton
                        ID="ImageButton1"
                        runat="server"
                        CssClass="category-image-button"
                        ImageUrl='<%# Eval("cate_image") %>'
                        CommandArgument='<%# Eval("cate_id") %>'
                        AlternateText='<%# Eval("cate_name") %>'
                        ToolTip='<%# Eval("cate_name") %>'
                        OnCommand="ImageButton1_Command" Height="300px" Width="350px" />

                    <div class="category-info">

                        <asp:Label
                            ID="Label1"
                            runat="server"
                            CssClass="category-name"
                            Text='<%# Eval("cate_name") %>'>
                        </asp:Label>

                        <asp:LinkButton
                            ID="LinkButton1"
                            runat="server"
                            CssClass="category-link"
                            Text="Explore Category &#8594;"
                            CommandArgument='<%# Eval("cate_id") %>'
                            OnCommand="ImageButton1_Command">
                        </asp:LinkButton>

                        
                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>

       
    </section>

</asp:Content>--%>


<%@ Page Title="Home" Language="C#" MasterPageFile="~/MasterPage.Master"
    AutoEventWireup="true" CodeBehind="userhomepage.aspx.cs"
    Inherits="ECommerce.userhomeMP" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">

    * {
        box-sizing: border-box;
    }

    .category-section {
        padding: 65px 35px 80px;
        max-width: 1450px;
        margin: auto;
        font-family: 'Segoe UI', Arial, sans-serif;
        background: #fff;
    }

    /* Heading */

    .category-heading {
        text-align: center;
        margin-bottom: 50px;
    }

    .category-tag {
        display: inline-block;
        background: #fff0e9;
        color: #ff6633;
        padding: 8px 22px;
        border-radius: 30px;
        font-size: 12px;
        font-weight: 700;
        letter-spacing: 2px;
        text-transform: uppercase;
        margin-bottom: 15px;
    }

    .category-heading h2 {
        font-size: 38px;
        font-weight: 800;
        color: #20232a;
        margin: 0 0 12px;
        letter-spacing: -1px;
    }

    .category-heading h2 span {
        color: #ff6938;
    }

    .category-heading p {
        color: #888;
        font-size: 16px;
        margin: 0;
        line-height: 1.7;
    }

    .heading-line {
        width: 75px;
        height: 5px;
        background: linear-gradient(90deg, #ff6033, #ffbd59);
        border-radius: 10px;
        margin: 20px auto 0;
    }

    /* Category Grid */

    .category-list {
        width: 100%;
        border-collapse: separate;
        border-spacing: 20px;
        table-layout: fixed;
    }

    .category-list td {
        vertical-align: top;
    }

    /* Category Card */

    .category-card {
        background: #fff;
        border-radius: 20px;
        overflow: hidden;
        border: 1px solid #f0f0f0;
        box-shadow: 0 8px 28px rgba(0,0,0,0.07);
        transition: all 0.35s ease;
        height: 100%;
        position: relative;
    }

    .category-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 18px 40px rgba(255,105,56,0.16);
        border-color: #ffd3c2;
    }

    /* Image */

    .category-image-button {
        display: block;
        width: 100% !important;
        height: 245px !important;
        padding: 0;
        border: none;
        cursor: pointer;
        background: #f5f5f5;
        overflow: hidden;
    }

    .category-image-button img {
        display: block;
        width: 100%;
        height: 245px !important;
        object-fit: cover;
        transition: transform 0.6s ease;
    }

    .category-card:hover .category-image-button img {
        transform: scale(1.10);
    }

    /* Card Information */

    .category-info {
        padding: 22px 15px 25px;
        text-align: center;
    }

    .category-name {
        display: block;
        color: #252525;
        font-size: 19px;
        font-weight: 700;
        margin-bottom: 17px;
        overflow-wrap: anywhere;
        transition: color 0.3s ease;
    }

    .category-card:hover .category-name {
        color: #ff6938;
    }

    /* Explore Button */

    .category-link {
        display: inline-block;
        padding: 11px 25px;
        background: linear-gradient(135deg, #ff6633, #ff914d);
        color: #fff !important;
        border-radius: 30px;
        font-size: 13px;
        font-weight: 700;
        text-decoration: none;
        box-shadow: 0 5px 15px rgba(255,102,51,0.25);
        transition: all 0.3s ease;
    }

    .category-link:hover {
        background: linear-gradient(135deg, #e94d20, #ff7035);
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(255,102,51,0.35);
        text-decoration: none;
    }

    /* Bottom Section */

    .category-footer {
        text-align: center;
        margin-top: 35px;
        color: #999;
        font-size: 14px;
    }

    /* Responsive */

    @media (max-width: 992px) {

        .category-section {
            padding: 45px 20px;
        }

        .category-heading h2 {
            font-size: 32px;
        }

        .category-image-button,
        .category-image-button img {
            height: 190px !important;
        }
    }

    @media (max-width: 768px) {

        .category-section {
            padding: 35px 10px 45px;
        }

        .category-heading {
            margin-bottom: 25px;
        }

        .category-heading h2 {
            font-size: 27px;
        }

        .category-heading p {
            font-size: 14px;
        }

        .category-list {
            border-spacing: 9px;
        }

        .category-image-button,
        .category-image-button img {
            height: 145px !important;
        }

        .category-info {
            padding: 15px 6px;
        }

        .category-name {
            font-size: 15px;
            margin-bottom: 12px;
        }

        .category-link {
            padding: 9px 12px;
            font-size: 11px;
        }
    }

    @media (max-width: 480px) {

        .category-heading h2 {
            font-size: 23px;
        }

        .category-image-button,
        .category-image-button img {
            height: 115px !important;
        }

        .category-list {
            border-spacing: 6px;
        }

        .category-info {
            padding: 12px 4px;
        }

        .category-name {
            font-size: 13px;
        }

        .category-link {
            padding: 8px 9px;
            font-size: 10px;
        }
    }

</style>

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <section class="category-section">

        <!-- Heading -->

        <div class="category-heading">

            <div class="category-tag">
                ✨ Discover More
            </div>

            <h2>
                Explore Our <span>Categories</span>
            </h2>

            <p>
                Find everything you love, all in one place.
                Shop your favourites and discover something new!
            </p>

            <div class="heading-line"></div>

        </div>


        <!-- Category Cards -->

        <asp:DataList ID="DataList1"
            runat="server"
            RepeatColumns="3"
            RepeatDirection="Horizontal"
            CssClass="category-list"
            CellPadding="0"
            CellSpacing="0"
            Width="100%">

            <ItemTemplate>

                <div class="category-card">

                    <asp:ImageButton
                        ID="ImageButton1"
                        runat="server"
                        CssClass="category-image-button"
                        ImageUrl='<%# Eval("cate_image") %>'
                        CommandArgument='<%# Eval("cate_id") %>'
                        AlternateText='<%# Eval("cate_name") %>'
                        ToolTip='<%# Eval("cate_name") %>'
                        OnCommand="ImageButton1_Command" />

                    <div class="category-info">

                        <asp:Label
                            ID="Label1"
                            runat="server"
                            CssClass="category-name"
                            Text='<%# Eval("cate_name") %>'>
                        </asp:Label>

                        <asp:LinkButton
                            ID="LinkButton1"
                            runat="server"
                            CssClass="category-link"
                            Text="Explore Category &#8594;"
                            CommandArgument='<%# Eval("cate_id") %>'
                            OnCommand="ImageButton1_Command">
                        </asp:LinkButton>

                    </div>

                </div>

            </ItemTemplate>

        </asp:DataList>


        <div class="category-footer">
            ❤️ Thank you for shopping with us!
        </div>

    </section>

</asp:Content>



<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="userhomeMP.aspx.cs" Inherits="ECommerce.userhomeMP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 807px;
        }
        .auto-style2 {
            width: 252px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="w-100">
        <tr>
            <td class="auto-style1">
                <asp:DataList ID="DataList1" runat="server"  RepeatColumns="3">
                    <ItemTemplate>
                        <table class="w-100">
                            <tr>
                                <td class="auto-style2">
                                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl='<%# Eval("cate_image") %>' CommandArgument='<%# Eval("cate_id") %>' Height="200px"   Width="250px" OnCommand="ImageButton1_Command" />
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("cate_name") %>'></asp:Label>
                                </td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                            <tr>
                                <td class="auto-style2">&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                                <td>&nbsp;</td>
                            </tr>
                        </table>
                    </ItemTemplate>
                </asp:DataList>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>

</asp:Content>--%>
