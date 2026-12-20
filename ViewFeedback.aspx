<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="ECommerce.ViewFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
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
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" AutoGenerateSelectButton="True" DataKeyNames="feedback_id">
                    <Columns>
                        <asp:BoundField DataField="feedback_id" HeaderText="Feedback ID" />
                        <asp:BoundField DataField="user_name" HeaderText="Customer Name" />
                        <asp:BoundField DataField="feedback" HeaderText="Feedback" />
                        <asp:BoundField DataField="feedback_date" HeaderText="Feedback Date" />
                        <asp:BoundField DataField="admin_reply" HeaderText="Admin Reply" />
                        
                    </Columns>
                </asp:GridView>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Send Reply" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            </td>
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


<%@ Page Title="View Feedback" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="ECommerce.ViewFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>

        .feedback-admin-page {
            min-height: 700px;
            padding: 45px 20px;
            background: #f4f7fb;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .feedback-container {
            max-width: 1200px;
            margin: auto;
        }

        .page-heading {
            margin-bottom: 30px;
        }

        .page-heading h2 {
            font-size: 29px;
            font-weight: 700;
            color: #263445;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #84909e;
            font-size: 15px;
        }

        .feedback-table-card {
            background: #fff;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.06);
            overflow-x: auto;
        }

        .feedback-grid {
            width: 100%;
            min-width: 750px;
            border-collapse: collapse;
        }

        .feedback-grid th {
            background: #263b80;
            color: white;
            padding: 16px 12px;
            text-align: center;
            font-size: 14px;
            font-weight: 600;
            white-space: nowrap;
        }

        .feedback-grid td {
            padding: 15px 12px;
            text-align: center;
            font-size: 14px;
            color: #475467;
            border-bottom: 1px solid #edf0f4;
            vertical-align: middle;
        }

        .feedback-grid tr:nth-child(even) {
            background: #f8fafc;
        }

        .feedback-grid tr:hover {
            background: #eef4ff;
        }

        .feedback-grid a {
            display: inline-block;
            background: #e8efff;
            color: #263b80;
            padding: 7px 15px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            font-size: 13px;
        }

        .feedback-grid a:hover {
            background: #263b80;
            color: white;
        }

        .reply-card {
            margin-top: 30px;
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.06);
        }

        .reply-heading {
            color: #263445;
            font-size: 21px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .reply-description {
            color: #84909e;
            font-size: 14px;
            margin-bottom: 22px;
        }

        .reply-label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #344054;
            margin-bottom: 10px;
        }

        .reply-textbox {
            width: 100%;
            min-height: 120px;
            padding: 14px;
            border: 1px solid #dce2eb;
            border-radius: 9px;
            outline: none;
            resize: vertical;
            font-family: inherit;
            font-size: 15px;
            box-sizing: border-box;
            transition: 0.3s;
        }

        .reply-textbox:focus {
            border-color: #263b80;
            box-shadow: 0 0 0 3px rgba(38,59,128,0.1);
        }

        .reply-button {
            margin-top: 20px;
            padding: 13px 30px;
            background: #263b80;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .reply-button:hover {
            background: #1b2c63;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(38,59,128,0.2);
        }

        .admin-message {
            display: block;
            margin-top: 20px;
            padding: 12px;
            background: #e5f8ed;
            color: #159957;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
        }

        @media(max-width: 600px) {

            .feedback-admin-page {
                padding: 25px 10px;
            }

            .page-heading h2 {
                font-size: 24px;
            }

            .feedback-table-card,
            .reply-card {
                padding: 15px;
            }

            .reply-button {
                width: 100%;
            }

        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="feedback-admin-page">

        <div class="feedback-container">

            <!-- Page Heading -->

            <div class="page-heading">

                <h2>Customer Feedback</h2>

                <p>
                    View customer feedback and respond to their
                    questions and suggestions.
                </p>

            </div>


            <!-- Feedback Grid -->

            <div class="feedback-table-card">

                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    AutoGenerateSelectButton="True"
                    DataKeyNames="feedback_id"
                    CssClass="feedback-grid"
                    GridLines="None"
                    EmptyDataText="No customer feedback available.">

                    <Columns>

                        <asp:BoundField
                            DataField="feedback_id"
                            HeaderText="Feedback ID" />

                        <asp:BoundField
                            DataField="user_name"
                            HeaderText="Customer Name" />

                        <asp:BoundField
                            DataField="feedback"
                            HeaderText="Customer Feedback" />

                        <asp:BoundField
                            DataField="feedback_date"
                            HeaderText="Feedback Date"
                            DataFormatString="{0:dd MMM yyyy}" />

                        <asp:BoundField
                            DataField="admin_reply"
                            HeaderText="Admin Reply" />

                    </Columns>

                    <EmptyDataRowStyle
                        ForeColor="#84909e"
                        Font-Bold="True"
                        Height="80px" />

                </asp:GridView>

            </div>


            <!-- Admin Reply Section -->

            <div class="reply-card">

                <h3 class="reply-heading">
                    <span style="color:#263b80;">&#9993;</span>
                    Reply to Customer
                </h3>

                <p class="reply-description">
                    Select a feedback record from the table above
                    and write your response below.
                </p>

                <asp:Label ID="ReplyLabel" runat="server"
                    CssClass="reply-label"
                    Text="Your Reply">
                </asp:Label>

                <asp:TextBox ID="TextBox1" runat="server"
                    TextMode="MultiLine"
                    CssClass="reply-textbox"
                    placeholder="Write your reply to the customer here..."
                    MaxLength="1000">
                </asp:TextBox>

                <asp:Button ID="Button1" runat="server"
                    Text="&#9993;  Send Reply"
                    CssClass="reply-button"
                    OnClick="Button1_Click" />

                <asp:Label ID="Label1" runat="server"
                    Text=""
                    Visible="false"
                    CssClass="admin-message">
                </asp:Label>

            </div>

        </div>

    </div>

</asp:Content>
