
<%@ Page Title="Manage Products" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="viewproduct.aspx.cs" Inherits="ECommerce.viewproduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style type="text/css">

    /* Main Page */
    .product-page {
        padding: 35px 25px;
        background: #f5f7fb;
        min-height: 650px;
    }

    /* Main Card */
    .product-card {
        max-width: 1300px;
        margin: 0 auto;
        background: #ffffff;
        border-radius: 18px;
        padding: 30px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
    }

    /* Header */
    .product-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        padding-bottom: 20px;
        border-bottom: 1px solid #eeeeee;
    }

    .product-title {
        margin: 0;
        color: #22223b;
        font-size: 28px;
        font-weight: 700;
    }

    .product-subtitle {
        margin: 6px 0 0;
        color: #777;
        font-size: 14px;
    }

    .product-icon {
        width: 52px;
        height: 52px;
        border-radius: 13px;
        background: linear-gradient(135deg, #667eea, #764ba2);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
    }

    /* Category Section */
    .filter-section {
        display: flex;
        align-items: center;
        gap: 15px;
        background: #f8f9fc;
        border: 1px solid #e8eaf0;
        padding: 18px 20px;
        border-radius: 12px;
        margin-bottom: 25px;
    }

    .filter-label {
        color: #444;
        font-size: 14px;
        font-weight: 600;
    }

    /* Dropdown */
    .category-dropdown {
        min-width: 210px;
        padding: 10px 14px;
        border: 1px solid #dfe2e8;
        border-radius: 8px;
        background: #ffffff;
        color: #444;
        font-size: 14px;
        outline: none;
        cursor: pointer;
        transition: 0.2s;
    }

    .category-dropdown:focus {
        border-color: #667eea;
        box-shadow: 0 0 0 3px rgba(102,126,234,0.12);
    }

    /* GridView */
    .product-grid {
        width: 100%;
        border-collapse: separate !important;
        border-spacing: 0;
        border: 1px solid #e5e7eb;
        border-radius: 12px;
        overflow: hidden;
    }

    /* Header */
    .product-grid th {
        background: #f8f9fc;
        color: #4a4a68;
        padding: 16px 14px;
        font-size: 12px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        font-weight: 700;
        border-bottom: 1px solid #e5e7eb;
        white-space: nowrap;
    }

    /* Cells */
    .product-grid td {
        padding: 15px 14px;
        color: #555;
        font-size: 14px;
        vertical-align: middle;
        border-bottom: 1px solid #eeeeee;
    }

    .product-grid tr:last-child td {
        border-bottom: none;
    }

    .product-grid tr:hover td {
        background: #fafaff;
    }

    /* Product Image */
    .product-grid img {
        width: 120px !important;
        height: 100px !important;
        object-fit: cover;
        border-radius: 10px;
        border: 1px solid #e5e7eb;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        transition: transform 0.2s ease;
    }

    .product-grid img:hover {
        transform: scale(1.05);
    }

    /* Price */
    .product-grid td:nth-child(5) {
        color: #16a34a;
        font-weight: 700;
    }

    /* Stock */
    .product-grid td:nth-child(6) {
        font-weight: 600;
    }

    /* Action Links */
    .product-grid a {
        text-decoration: none;
        font-weight: 600;
        display: inline-block;
        padding: 8px 12px;
        border-radius: 7px;
        margin: 2px;
        transition: all 0.2s ease;
    }

    /* Delete */
    .product-grid a[href*="Delete"] {
        color: #dc3545;
        background: #fff0f1;
    }

    .product-grid a[href*="Delete"]:hover {
        color: white;
        background: #dc3545;
    }

    /* Edit */
    .product-grid a[href*="Edit"] {
        color: #667eea;
        background: #eef0ff;
    }

    .product-grid a[href*="Edit"]:hover {
        color: white;
        background: #667eea;
    }

    /* File Upload */
    .product-grid input[type="file"] {
        width: 180px;
        padding: 7px;
        border: 1px solid #ddd;
        border-radius: 7px;
        background: #fafafa;
    }

    /* Responsive */
    @media screen and (max-width: 900px) {

        .product-page {
            padding: 20px 10px;
        }

        .product-card {
            padding: 18px;
        }

        .product-title {
            font-size: 23px;
        }

        .filter-section {
            flex-direction: column;
            align-items: flex-start;
        }

        .category-dropdown {
            width: 100%;
        }

        .product-grid {
            display: block;
            overflow-x: auto;
            white-space: nowrap;
        }

        .product-grid img {
            width: 90px !important;
            height: 75px !important;
        }
    }

</style>


</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<div class="product-page">

    <div class="product-card">

        <!-- Header -->
        <div class="product-header">

            <div>
                <h1 class="product-title">Manage Products</h1>

                <p class="product-subtitle">
                    View, update and delete products from your store
                </p>
            </div>

            <div class="product-icon">
                🛍️
            </div>

        </div>


        <!-- Category Filter -->
        <div class="filter-section">

            <span class="filter-label">
                Filter by Category
            </span>

            <asp:DropDownList
                ID="DropDownList1"
                runat="server"
                AutoPostBack="True"
                OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged"
                CssClass="category-dropdown">

                <asp:ListItem Value="5">Women</asp:ListItem>
                <asp:ListItem Value="6">Men</asp:ListItem>
                <asp:ListItem Value="7">Kids</asp:ListItem>
                <asp:ListItem Value="9">Sportswear</asp:ListItem>

            </asp:DropDownList>

        </div>


        <!-- Product Grid -->
        <asp:GridView
            ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="pro_id,pro_image"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowDeleting="GridView1_RowDeleting"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating"
            CssClass="product-grid"
            GridLines="None">

            <Columns>

                
                <asp:CommandField
                    HeaderText="Action"
                    ShowDeleteButton="True" />

               
                <asp:CommandField
                    HeaderText="Edit"
                    ShowEditButton="True" />

               
                <asp:BoundField
                    DataField="pro_name"
                    HeaderText="Product Name" />

                
                <asp:BoundField
                    DataField="pro_desc"
                    HeaderText="Description" />

                
                <asp:BoundField
                    DataField="pro_price"
                    HeaderText="Price" />

                <asp:BoundField
                    DataField="stock"
                    HeaderText="Stock" />

              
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
                            ImageUrl='<%# Eval("pro_image") %>'
                            AlternateText="Product Image" />

                    </ItemTemplate>

                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</div>


</asp:Content>




<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="viewproduct.aspx.cs" Inherits="ECommerce.viewproduct" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table class="w-100">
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
            <td>
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
                    <asp:ListItem Value="5">Women</asp:ListItem>
                    <asp:ListItem Value="6">Men</asp:ListItem>
                    <asp:ListItem Value="7">Kids</asp:ListItem>
                    <asp:ListItem Value="9">Sportswear</asp:ListItem>
                </asp:DropDownList>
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
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="pro_id,pro_image" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" Width="401px">
                    <Columns>
                        <asp:CommandField HeaderText="Delete" ShowDeleteButton="True" />
                        <asp:CommandField HeaderText="Update" ShowEditButton="True" />
                        <asp:BoundField DataField="pro_name" HeaderText="Product Name" />
                        <asp:BoundField DataField="pro_desc" HeaderText="Description" />
                        <asp:BoundField DataField="pro_price" HeaderText="Price" />
                        <asp:BoundField DataField="stock" HeaderText="Stock" />
                        <asp:TemplateField HeaderText="Photo">
                            <EditItemTemplate>
                                <asp:FileUpload ID="FileUpload1" runat="server" />
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("pro_image") %>' />
                            </ItemTemplate>
                            <ControlStyle Height="200px" Width="250px" />
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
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
    </table>

</asp:Content>--%>
