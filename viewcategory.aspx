<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="viewcategory.aspx.cs" Inherits="ECommerce.viewcategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%--<style type="text/css">
        .auto-style1 {
            height: 33px;
        }
        .auto-style2 {
            height: 34px;
        }
    </style>--%>
    <style type="text/css">

    /* Page Background */
    .category-page {
        padding: 35px 25px;
        background: #f5f7fb;
        min-height: 650px;
    }

    /* Main Card */
    .category-card {
        max-width: 1200px;
        margin: 0 auto;
        background: #ffffff;
        border-radius: 16px;
        padding: 30px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
    }

    /* Header */
    .category-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        border-bottom: 1px solid #eeeeee;
        padding-bottom: 20px;
    }

    .category-title {
        margin: 0;
        color: #22223b;
        font-size: 28px;
        font-weight: 700;
    }

    .category-subtitle {
        margin: 6px 0 0;
        color: #777;
        font-size: 14px;
    }

    .category-icon {
        width: 50px;
        height: 50px;
        border-radius: 12px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 23px;
    }

    /* GridView */
    .category-grid {
        width: 100%;
        border-collapse: separate !important;
        border-spacing: 0;
        overflow: hidden;
        border: 1px solid #e8eaf0;
        border-radius: 12px;
    }

    .category-grid th {
        background: #f8f9fc;
        color: #4a4a68;
        padding: 16px 14px;
        font-size: 13px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        font-weight: 700;
        border-bottom: 1px solid #e5e7eb;
    }

    .category-grid td {
        padding: 16px 14px;
        color: #555;
        font-size: 14px;
        vertical-align: middle;
        border-bottom: 1px solid #eeeeee;
    }

    .category-grid tr:last-child td {
        border-bottom: none;
    }

    .category-grid tr:hover td {
        background: #fafaff;
    }

    /* Image */
    .category-grid img {
        width: 120px !important;
        height: 85px !important;
        object-fit: cover;
        border-radius: 10px;
        border: 1px solid #e5e7eb;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
    }

    /* Action Buttons */
    .category-grid a {
        text-decoration: none;
        font-weight: 600;
        display: inline-block;
        padding: 8px 13px;
        border-radius: 7px;
        margin: 2px;
        transition: all 0.2s ease;
    }

    /* Delete */
    .category-grid a[href*="Delete"] {
        color: #dc3545;
        background: #fff0f1;
    }

    .category-grid a[href*="Delete"]:hover {
        background: #dc3545;
        color: white;
    }

    /* Edit */
    .category-grid a[href*="Edit"] {
        color: #667eea;
        background: #eef0ff;
    }

    .category-grid a[href*="Edit"]:hover {
        background: #667eea;
        color: white;
    }

    /* Responsive */
    @media screen and (max-width: 768px) {

        .category-page {
            padding: 20px 10px;
        }

        .category-card {
            padding: 15px;
            border-radius: 10px;
        }

        .category-header {
            align-items: flex-start;
        }

        .category-title {
            font-size: 22px;
        }

        .category-grid {
            display: block;
            overflow-x: auto;
            white-space: nowrap;
        }

        .category-grid img {
            width: 100px !important;
            height: 70px !important;
        }
    }

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="category-page">

    <div class="category-card">

        <!-- Page Header -->
        <div class="category-header">

            <div>
                <h1 class="category-title">Manage Categories</h1>
                <p class="category-subtitle">
                    View, edit and delete your product categories
                </p>
            </div>

            <div class="category-icon">
                📂
            </div>

        </div>


        <!-- Category Grid -->
        <asp:GridView 
            ID="GridView1" 
            runat="server" 
            AutoGenerateColumns="False"
            DataKeyNames="cate_id,cate_image"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowDeleting="GridView1_RowDeleting"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating"
            CssClass="category-grid"
            GridLines="None">

            <Columns>

                
                <asp:CommandField 
                    HeaderText="Action"
                    ShowDeleteButton="True" />

                
                <asp:CommandField 
                    HeaderText="Edit"
                    ShowEditButton="True" />

                
                <asp:BoundField 
                    DataField="cate_name" 
                    HeaderText="Category Name" />

                
                <asp:BoundField 
                    DataField="cate_desc" 
                    HeaderText="Description" />

                
                <asp:TemplateField HeaderText="Photo">

                    <EditItemTemplate>

                        <asp:FileUpload 
                            ID="FileUpload1" 
                            runat="server" />

                    </EditItemTemplate>

                    <ItemTemplate>

                        <asp:Image 
                            ID="Image1" 
                            runat="server"
                            ImageUrl='<%# Eval("cate_image") %>'
                            AlternateText="Category Image" />

                    </ItemTemplate>

                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</div>

    <%--<table class="w-100">
        <tr>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="cate_id,cate_image" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" >
                    <Columns>
                        <asp:CommandField HeaderText="delete" ShowDeleteButton="True" />
                        <asp:CommandField HeaderText="Update" ShowEditButton="True" />
                        <asp:BoundField DataField="cate_name" HeaderText="Name" />
                        <asp:BoundField DataField="cate_desc" HeaderText="Description" />
                        <asp:TemplateField HeaderText="Photo">
                            <EditItemTemplate>
                                <asp:FileUpload ID="FileUpload1" runat="server" />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("cate_image") %>' />
                            </ItemTemplate>
                            <ControlStyle Height="200px" Width="300px" />
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td class="auto-style1"></td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td class="auto-style2">
            </td>
            <td class="auto-style2"></td>
            <td class="auto-style2"></td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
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
    </table>--%>

</asp:Content>
