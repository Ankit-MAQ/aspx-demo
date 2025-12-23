<%@ Page Language="C#" 
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" 
    CodeBehind="StudentList.aspx.cs" 
    Inherits="StudentPortal_Poc.StudentList" 
    Async="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .page-header {
            margin-bottom: 32px;
            padding-bottom: 16px;
            border-bottom: 2px solid #e0e0e0;
        }

        .page-header h1 {
            margin: 0;
            font-size: 24px;
            font-weight: 600;
            color: #333;
        }

        .content-container {
            background-color: white;
            padding: 24px;
            border-radius: 6px;
            border: 1px solid #e0e0e0;
        }

        .message {
            padding: 12px 16px;
            margin: 16px 0;
            border-radius: 4px;
            text-align: center;
            font-weight: 600;
        }

        .message.error {
            background-color: #ffebee;
            color: #c62828;
            border: 1px solid #ffcdd2;
        }

        .message.success {
            background-color: #e8f5e9;
            color: #2e7d32;
            border: 1px solid #c8e6c9;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        thead {
            background-color: #1976d2;
            color: white;
        }

        th {
            padding: 12px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #ddd;
            font-size: 14px;
        }

        td {
            padding: 12px;
            border: 1px solid #ddd;
            font-size: 14px;
        }

        tbody tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tbody tr:hover {
            background-color: #f5f5f5;
        }

        .status-pending {
            background-color: #fff3cd;
            color: #856404;
            padding: 6px 12px;
            border-radius: 4px;
            font-weight: 600;
            font-size: 12px;
            display: inline-block;
        }

        .status-approved {
            background-color: #d4edda;
            color: #155724;
            padding: 6px 12px;
            border-radius: 4px;
            font-weight: 600;
            font-size: 12px;
            display: inline-block;
        }

        .status-rejected {
            background-color: #ffebee;
            color: #c62828;
            padding: 6px 12px;
            border-radius: 4px;
            font-weight: 600;
            font-size: 12px;
            display: inline-block;
        }

        .no-data {
            text-align: center;
            padding: 40px 20px;
            color: #999;
            font-size: 16px;
        }
    </style>

    <div class="page-header">
        <h1>Student List</h1>
    </div>

    <div class="content-container">
        <asp:Label ID="lblMessage" runat="server" Visible="false"></asp:Label>

        <asp:GridView ID="gvStudents" runat="server" AutoGenerateColumns="false" CssClass="table">
            <Columns>
                <asp:BoundField DataField="StudentId" HeaderText="Student ID" />
                <asp:BoundField DataField="DisplayName" HeaderText="Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="DisplayCourse" HeaderText="Course/Degree" />
                <asp:BoundField DataField="DisplayUniversity" HeaderText="University" />
                <asp:BoundField DataField="Mobile" HeaderText="Mobile" />
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <asp:Label ID="lblStatus" runat="server" 
                            CssClass='<%# "status-" + (Eval("Status") ?? "pending").ToString().ToLower() %>'
                            Text='<%# Eval("Status") ?? "Pending" %>'>
                        </asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <EmptyDataTemplate>
                <div class="no-data">No student records found.</div>
            </EmptyDataTemplate>
        </asp:GridView>
    </div>

</asp:Content>
