<%--<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="ECommerce.Feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" />
        </td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Label ID="Label1" runat="server" Text="Label" Visible="true"></asp:Label>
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


<%@ Page Title="Customer Feedback" Language="C#" MasterPageFile="~/MasterPage.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="ECommerce.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .feedback-page {
            min-height: 650px;
            background: #f4f7fb;
            padding: 60px 15px;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .feedback-card {
            max-width: 600px;
            margin: auto;
            background: white;
            padding: 40px;
            border-radius: 18px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.07);
        }

        .feedback-icon {
            width: 75px;
            height: 75px;
            background: #e8efff;
            color: #263b80;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 35px;
            margin: 0 auto 20px;
        }

        .feedback-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .feedback-heading h2 {
            color: #263445;
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .feedback-heading p {
            color: #84909e;
            font-size: 15px;
        }

        .feedback-label {
            display: block;
            color: #344054;
            font-weight: 600;
            font-size: 15px;
            margin-bottom: 12px;
        }

        .feedback-textbox {
            width: 100%;
            min-height: 160px;
            padding: 15px;
            border: 1px solid #dce2eb;
            border-radius: 10px;
            resize: vertical;
            outline: none;
            font-family: inherit;
            font-size: 15px;
            color: #344054;
            box-sizing: border-box;
            transition: 0.3s;
        }

        .feedback-textbox:focus {
            border-color: #263b80;
            box-shadow: 0 0 0 3px rgba(38,59,128,0.1);
        }

        .feedback-submit {
            width: 100%;
            padding: 14px;
            margin-top: 22px;
            border: none;
            border-radius: 9px;
            background: #263b80;
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .feedback-submit:hover {
            background: #1b2c63;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(38,59,128,0.2);
        }

        .feedback-message {
            display: block;
            margin-top: 20px;
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            color: #159957;
            background: #e5f8ed;
            font-size: 14px;
            font-weight: 600;
        }

        .feedback-footer {
            text-align: center;
            margin-top: 25px;
            color: #98a2b3;
            font-size: 13px;
        }

        @media(max-width: 576px) {
            .feedback-card {
                padding: 25px 18px;
            }

            .feedback-heading h2 {
                font-size: 24px;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="feedback-page">

        <div class="feedback-card">

            <div class="feedback-icon">
                &#9998;
            </div>

            <div class="feedback-heading">

                <h2>Share Your Feedback</h2>

                <p>
                    We value your opinion! Tell us about your
                    shopping experience and help us improve.
                </p>

            </div>

            <div>

                <asp:Label ID="FeedbackLabel" runat="server"
                    CssClass="feedback-label"
                    Text="Write Your Feedback">
                </asp:Label>

                <asp:TextBox ID="TextBox1" runat="server"
                    TextMode="MultiLine"
                    CssClass="feedback-textbox"
                    placeholder="Tell us what you liked or how we can improve..."
                    MaxLength="1000">
                </asp:TextBox>

                <asp:Button ID="Button1" runat="server"
                    Text="Submit Feedback"
                    CssClass="feedback-submit"
                    OnClick="Button1_Click" />

                <asp:Label ID="Label1" runat="server"
                    Text=""
                    Visible="true"
                    CssClass="feedback-message">
                </asp:Label>

            </div>

            <div class="feedback-footer">
                Thank you for choosing us! We appreciate your support.
            </div>

        </div>

    </div>

</asp:Content>
