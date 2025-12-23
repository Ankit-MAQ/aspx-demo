<%@ Page Language="C#"
    MasterPageFile="~/Site.Master"
    Async="true"
    AutoEventWireup="true"
    CodeBehind="StudentEntryForm.aspx.cs"
    Inherits="StudentPortal_Poc.StudentEntryForm" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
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

        .btn-approve {
            padding: 10px 18px;
            font-size: 13px;
            font-weight: 600;
            background-color: #4caf50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: background-color 0.2s ease;
            white-space: nowrap;
        }

        .btn-approve:hover {
            background-color: #45a049;
        }

        .form-container {
            max-width: 600px;
            padding: 32px;
            border: 1px solid #e0e0e0;
            border-radius: 6px;
            background-color: #fff;
        }

        .form-container h2 {
            margin: 0 0 28px 0;
            font-size: 20px;
            font-weight: 600;
            color: #333;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }

        .form-group label {
            font-weight: 600;
            margin-bottom: 8px;
            font-size: 14px;
            color: #555;
        }

        .form-group input[type="text"],
        .form-group input[type="email"],
        .form-group input[type="tel"] {
            padding: 10px 12px;
            font-size: 14px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-family: inherit;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }

        .form-group input[type="text"]:focus,
        .form-group input[type="email"]:focus,
        .form-group input[type="tel"]:focus {
            outline: none;
            border-color: #1976d2;
            box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.1);
        }

        .btn-submit {
            margin-top: 8px;
            padding: 12px 24px;
            font-size: 15px;
            font-weight: 600;
            background-color: #1976d2;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.2s ease;
        }

        .btn-submit:hover {
            background-color: #1565c0;
        }

        .btn-submit:active {
            background-color: #0d47a1;
        }

        .status {
            margin-top: 20px;
            padding: 12px 16px;
            text-align: center;
            font-weight: 600;
            border-radius: 4px;
            display: none;
        }

        .status.show {
            display: block;
        }

        .status.success {
            background-color: #e8f5e9;
            color: #2e7d32;
            border: 1px solid #c8e6c9;
        }

        .status.error {
            background-color: #ffebee;
            color: #c62828;
            border: 1px solid #ffcdd2;
        }
    </style>

    <div class="page-header">
        <h1>Add Student</h1>
        <a class="btn-approve" href="http://localhost:4200/approve-student">
            Go to Approval Dashboard
        </a>
    </div>

    <div class="form-container">
        <h2>Student Registration Form</h2>

        <div class="form-group">
            <label>Student ID</label>
            <asp:TextBox ID="txtStudentId" runat="server" />
        </div>

        <div class="form-group">
            <label>Student Name</label>
            <asp:TextBox ID="txtStudentName" runat="server" />
        </div>

        <div class="form-group">
            <label>Course</label>
            <asp:TextBox ID="txtCourse" runat="server" />
        </div>

        <div class="form-group">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" />
        </div>

        <div class="form-group">
            <label>Mobile</label>
            <asp:TextBox ID="txtMobile" runat="server" TextMode="Phone" />
        </div>

        <!-- Status always Pending -->
        <asp:HiddenField ID="hdnStatus" runat="server" Value="Pending" />

        <div class="form-group">
            <asp:Button
                ID="btnSubmit"
                runat="server"
                Text="Submit Student"
                CssClass="btn-submit"
                OnClick="btnSubmit_Click" />
        </div>

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="status" />
    </div>

</asp:Content>
