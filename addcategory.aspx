<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addcategory.aspx.cs" Inherits="ECommerce.category"  MasterPageFile="~/MasterPage.Master"%>

<%--<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>--%>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <style>

        .category-page {
            min-height: 85vh;
            padding: 45px 20px;
            background: linear-gradient(135deg, #f8fafc, #eef2ff, #f5f3ff);
            font-family: Arial, sans-serif;
        }

        .category-container {
            max-width: 800px;
            margin: auto;
        }

        /* Header */

        .category-header {
            padding: 30px;
            margin-bottom: 25px;
            border-radius: 20px;
            color: white;
            background: linear-gradient(135deg, #4338ca, #6366f1, #7c3aed);
            box-shadow: 0 15px 35px rgba(79, 70, 229, 0.22);
        }

        .header-content {
            display: flex;
            align-items: center;
        }

        .header-icon {
            width: 62px;
            height: 62px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 18px;
            border-radius: 16px;
            background: rgba(255,255,255,0.18);
            font-size: 30px;
        }

        .header-title {
            margin: 0;
            font-size: 28px;
            font-weight: 700;
        }

        .header-subtitle {
            margin: 6px 0 0;
            color: rgba(255,255,255,0.85);
            font-size: 14px;
        }

        /* Form Card */

        .category-card {
            padding: 35px;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            box-shadow: 0 12px 30px rgba(15,23,42,0.08);
        }

        .form-row {
            margin-bottom: 22px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            color: #334155;
            font-size: 14px;
            font-weight: 600;
        }

        /* Textboxes */

        .form-input {
            width: 100%;
            box-sizing: border-box;
            padding: 13px 14px;
            border: 1px solid #dbe2ea;
            border-radius: 10px;
            background: #f8fafc;
            color: #1e293b;
            font-size: 14px;
            outline: none;
            transition: 0.25s;
        }

        .form-input:focus {
            border-color: #6366f1;
            background: white;
            box-shadow: 0 0 0 4px rgba(99,102,241,0.10);
        }

        .description-input {
            min-height: 100px;
            resize: vertical;
        }

        /* Photo */

        .photo-box {
            display: flex;
            align-items: center;
            gap: 25px;
            padding: 20px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
        }

        .image-preview {
            width: 110px;
            height: 110px;
            object-fit: cover;
            padding: 4px;
            border: 2px solid #e2e8f0;
            border-radius: 14px;
            background: #eef2ff;
        }

        .upload-area {
            flex: 1;
        }

        .upload-text {
            display: block;
            margin-bottom: 10px;
            color: #475569;
            font-size: 13px;
            font-weight: 600;
        }

        .file-upload {
            width: 100%;
            padding: 10px;
            box-sizing: border-box;
            border: 1px dashed #a5b4fc;
            border-radius: 9px;
            background: #eef2ff;
            color: #475569;
        }

        /* Button */

        .add-button {
            width: 100%;
            padding: 14px;
            margin-top: 5px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #6366f1, #4f46e5);
            color: white;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.25s;
        }

        .add-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 22px rgba(79,70,229,0.28);
        }

        /* Message */

        .status-message {
            display: block;
            margin-top: 18px;
            padding: 12px;
            text-align: center;
            border-radius: 9px;
            color: #475569;
            background: #f8fafc;
            font-size: 13px;
            font-weight: 600;
        }

        /* Mobile */

        @media (max-width: 600px) {

            .category-page {
                padding: 25px 15px;
            }

            .category-card {
                padding: 25px 20px;
            }

            .header-title {
                font-size: 23px;
            }

            .photo-box {
                flex-direction: column;
                align-items: stretch;
            }

            .image-preview {
                margin: auto;
            }
        }

    </style>

        <div class="category-page">

        <div class="category-container">


            <!-- HEADER -->

            <div class="category-header">

                <div class="header-content">

                    <div class="header-icon">
                        🗂️
                    </div>

                    <div>

                        <h1 class="header-title">
                            Categories
                        </h1>

                        <p class="header-subtitle">
                            Add and manage categories for your store
                        </p>

                    </div>

                </div>

            </div>


            <!-- FORM -->

            <div class="category-card">


                <!-- CATEGORY NAME -->

                <div class="form-row">

                    <asp:Label
                        ID="Label2"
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

                <div class="form-row">

                    <asp:Label
                        ID="Label3"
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

                <div class="form-row">

                    <asp:Label
                        ID="Label4"
                        runat="server"
                        Text="Category Photo"
                        CssClass="form-label">
                    </asp:Label>


                    <div class="photo-box">

                        <asp:Image
                            ID="Image1"
                            runat="server"
                            Height="100px"
                            Width="100px"
                            CssClass="image-preview" />


                        <div class="upload-area">

                            <span class="upload-text">
                                Select category image
                            </span>

                            <asp:FileUpload
                                ID="FileUpload1"
                                runat="server"
                                CssClass="file-upload" />

                        </div>

                    </div>

                </div>


                <!-- ADD BUTTON -->

                <asp:Button
                    ID="Button1"
                    runat="server"
                    Text="Add Category"
                    OnClick="Button1_Click"
                    CssClass="add-button" />


                <!-- STATUS -->

                <asp:Label
                    ID="Label5"
                    runat="server"
                    Text=""
                    CssClass="status-message">
                </asp:Label>


            </div>

        </div>

    </div>

</asp:Content>



            <%--<table class="auto-style1">
                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="CATEGORIES"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="Name"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Desc"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server" Text="Photo"></asp:Label>
                    </td>
                    <td>
                        <asp:Image ID="Image1" runat="server" Height="100px" Width="100px" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style2">
                        <asp:FileUpload ID="FileUpload1" runat="server" />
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
                <tr>
                    <td class="auto-style2"></td>
                    <td class="auto-style2">
                        <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="add" />
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
                    </td>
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
            </table>
     </asp:Content>--%>

       <%-- </div>
    </form>
</body>
</html>--%>
