
<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="categorywith2.aspx.cs" Inherits="ECommerce.categorywith2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        /* ===== PAGE ===== */

        .category-page {
            min-height: 80vh;
            padding: 50px 20px;

            display: flex;
            justify-content: center;
            align-items: center;

            background:
                radial-gradient(
                    circle at top left,
                    #ddd6fe 0%,
                    transparent 32%
                ),
                radial-gradient(
                    circle at bottom right,
                    #bfdbfe 0%,
                    transparent 32%
                ),
                linear-gradient(
                    135deg,
                    #f8fafc,
                    #eef2ff
                );
        }


        /* ===== CARD ===== */

        .category-card {
            width: 100%;
            max-width: 550px;

            padding: 40px;

            background: rgba(255,255,255,0.96);

            border: 1px solid #e2e8f0;

            border-radius: 24px;

            box-shadow:
                0 20px 50px rgba(15,23,42,0.12);

            backdrop-filter: blur(10px);
        }


        /* ===== ICON ===== */

        .category-icon {
            width: 70px;
            height: 70px;

            margin: 0 auto 18px;

            display: flex;
            align-items: center;
            justify-content: center;

            border-radius: 20px;

            background: linear-gradient(
                135deg,
                #6366f1,
                #4f46e5
            );

            color: white;

            font-size: 32px;

            box-shadow:
                0 12px 28px rgba(79,70,229,0.28);
        }


        /* ===== TITLE ===== */

        .category-title {
            margin: 0;

            text-align: center;

            color: #1e293b;

            font-size: 30px;
            font-weight: 750;
        }

        .category-subtitle {
            margin: 9px 0 30px;

            text-align: center;

            color: #64748b;

            font-size: 14px;

            line-height: 1.5;
        }


        /* ===== FORM ===== */

        .form-group {
            margin-bottom: 21px;
        }

        .form-label {
            display: block;

            margin-bottom: 8px;

            color: #334155;

            font-size: 14px;

            font-weight: 650;
        }


        /* ===== INPUT ===== */

        .form-input {
            width: 100%;
            height: 48px;

            padding: 12px 15px;

            border: 1px solid #dbe2ea;

            border-radius: 11px;

            outline: none;

            background: #f8fafc;

            color: #1e293b;

            font-size: 15px;

            transition: all 0.25s ease;
        }

        .form-input:hover {
            border-color: #a5b4fc;
        }

        .form-input:focus {
            border-color: #6366f1;

            background: #ffffff;

            box-shadow:
                0 0 0 4px
                rgba(99,102,241,0.12);
        }


        /* ===== DESCRIPTION ===== */

        .description-input {
            height: 110px;

            resize: vertical;

            font-family: inherit;
        }


        /* ===== IMAGE AREA ===== */

        .image-upload-box {
            padding: 20px;

            border: 2px dashed #c7d2fe;

            border-radius: 14px;

            background: #f8faff;

            text-align: center;

            transition: all 0.25s ease;
        }

        .image-upload-box:hover {
            border-color: #6366f1;

            background: #f5f3ff;
        }

        .image-preview {
            display: block;

            width: 150px;
            height: 120px;

            margin: 0 auto 15px;

            object-fit: cover;

            border-radius: 12px;

            border: 1px solid #e2e8f0;

            background: #f1f5f9;
        }


        /* ===== FILE UPLOAD ===== */

        .file-upload {
            width: 100%;

            color: #475569;

            font-size: 14px;
        }


        /* ===== BUTTON ===== */

        .add-button {
            width: 100%;

            height: 50px;

            margin-top: 5px;

            border: none;

            border-radius: 11px;

            background: linear-gradient(
                135deg,
                #6366f1,
                #4f46e5
            );

            color: white;

            font-size: 16px;

            font-weight: 650;

            cursor: pointer;

            box-shadow:
                0 8px 20px
                rgba(79,70,229,0.22);

            transition: all 0.25s ease;
        }

        .add-button:hover {
            transform: translateY(-2px);

            box-shadow:
                0 12px 25px
                rgba(79,70,229,0.32);
        }

        .add-button:active {
            transform: translateY(0);
        }


        /* ===== MESSAGE ===== */

        .message {
            display: block;

            margin-top: 18px;

            padding: 11px;

            border-radius: 9px;

            text-align: center;

            color: #15803d;

            background: #f0fdf4;

            font-size: 14px;

            font-weight: 600;
        }


        /* ===== MOBILE ===== */

        @media (max-width: 600px) {

            .category-page {
                padding: 30px 15px;
            }

            .category-card {
                padding: 30px 22px;

                border-radius: 18px;
            }

            .category-title {
                font-size: 26px;
            }

        }

    </style>

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">


    <div class="category-page">

        <div class="category-card">


            <!-- ICON -->

            <div class="category-icon">
                📂
            </div>


            <!-- TITLE -->

            <h1 class="category-title">
                Add Category
            </h1>

            <p class="category-subtitle">
                Create a new product category for your online store.
            </p>


            <!-- CATEGORY NAME -->

            <div class="form-group">

                <asp:Label
                    ID="Label1"
                    runat="server"
                    Text="Category Name"
                    CssClass="form-label">
                </asp:Label>

                <asp:TextBox
                    ID="TextBox1"
                    runat="server"
                    CssClass="form-input"
                    placeholder="Enter category name">
                </asp:TextBox>

            </div>


            <!-- DESCRIPTION -->

            <div class="form-group">

                <asp:Label
                    ID="Label2"
                    runat="server"
                    Text="Description"
                    CssClass="form-label">
                </asp:Label>

                <asp:TextBox
                    ID="TextBox2"
                    runat="server"
                    CssClass="form-input description-input"
                    TextMode="MultiLine"
                    placeholder="Enter category description">
                </asp:TextBox>

            </div>


            <!-- PHOTO -->

            <div class="form-group">

                <asp:Label
                    ID="Label3"
                    runat="server"
                    Text="Category Photo"
                    CssClass="form-label">
                </asp:Label>


                <div class="image-upload-box">


                    <asp:Image
                        ID="Image1"
                        runat="server"
                        CssClass="image-preview" />


                    <asp:FileUpload
                        ID="FileUpload1"
                        runat="server"
                        CssClass="file-upload" />


                </div>

            </div>


            <!-- BUTTON -->

            <asp:Button
                ID="Button1"
                runat="server"
                Text="Add Category"
                CssClass="add-button"
                OnClick="Button1_Click1" />


            <!-- MESSAGE -->

            <asp:Label
                ID="Label4"
                runat="server"
                Text=""
                CssClass="message">
            </asp:Label>


        </div>

    </div>


</asp:Content>



<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="categorywith2.aspx.cs" Inherits="ECommerce.categorywith2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">



</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <table class="w-100">
        <tr>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Category name"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label2" runat="server" Text="Description"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Photo"></asp:Label>
            </td>
            <td>
                <asp:Image ID="Image1" runat="server" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click1" Text="add" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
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
