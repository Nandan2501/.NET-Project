<%@ Page Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="Customers.aspx.cs"
    Inherits="WebApplication3.Customers" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Active Customers - Transpo
</asp:Content>

<asp:Content ID="PageTitleContent" ContentPlaceHolderID="PageTitle" runat="server">
    Customers
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="cu-content">

        <div class="d-flex flex-wrap justify-content-end align-items-center gap-2 mb-3">
            <asp:Button ID="btnToggleAddForm" runat="server" Text="+ Add Customer" CssClass="btn btn-primary px-3 py-2 fw-semibold" CausesValidation="false" UseSubmitBehavior="false" OnClick="btnToggleAddForm_Click" />
        </div>

        <asp:Label ID="lblCustomerMessage" runat="server" CssClass="d-block mb-2 fw-semibold" />

        <!-- ADD CUSTOMER PANEL -->
        <asp:Panel ID="pnlAddCustomer" runat="server" Visible="false" CssClass="cu-card mb-4">
            <div class="cu-card-title">Add New Customer</div>
            <div class="cu-form-body">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">Full Name</label>
                        <asp:TextBox ID="txtNewName" runat="server" CssClass="form-control cu-input" placeholder="Enter full name" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">Email</label>
                        <asp:TextBox ID="txtNewEmail" runat="server" CssClass="form-control cu-input" TextMode="Email" placeholder="customer@example.com" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">Phone</label>
                        <asp:TextBox ID="txtNewPhone" runat="server" CssClass="form-control cu-input" placeholder="+91 98765 43210" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">City</label>
                        <asp:TextBox ID="txtNewCity" runat="server" CssClass="form-control cu-input" placeholder="e.g. Rajkot" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">Address</label>
                        <asp:TextBox ID="txtNewAddress" runat="server" CssClass="form-control cu-input" placeholder="Street / office address" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">Default Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control cu-input" Text="123456" />
                    </div>
                </div>
                <div class="mt-4 pt-3 border-top d-flex justify-content-end gap-2">
                    <asp:Button ID="btnCancelAdd" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary px-3" CausesValidation="false" OnClick="btnCancelAdd_Click" />
                    <asp:Button ID="btnSaveCustomer" runat="server" Text="Save Customer" CssClass="btn btn-primary px-3 fw-semibold" CausesValidation="false" OnClick="btnSaveCustomer_Click" />
                </div>
            </div>
        </asp:Panel>

        <!-- CUSTOMER CARD -->
        <div class="cu-card">
            <div class="cu-card-title">
                <asp:Literal ID="litCustomerCount" runat="server" Text="All Registered Customers" />
            </div>

            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0 cu-table" style="min-width: 760px;">
                    <thead class="table-light">
                        <tr>
                            <th>Customer ID</th>
                            <th>Customer Name</th>
                            <th>Phone</th>
                            <th>City</th>
                            <th>Status</th>
                            <th>Email</th>
                            <th class="text-end">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptCustomers" runat="server" OnItemCommand="rptCustomers_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td class="cu-id fw-semibold">#CUST-<%# Eval("UserId") %></td>
                                    <td><%# Server.HtmlEncode(Eval("FullName").ToString()) %></td>
                                    <td><%# Server.HtmlEncode(Eval("Phone").ToString()) %></td>
                                    <td><%# Server.HtmlEncode(Eval("City").ToString()) %></td>
                                    <td>
                                        <span class='cu-status <%# Eval("AccountStatus").ToString().Equals("Active", StringComparison.OrdinalIgnoreCase) ? "active" : "inactive" %>'>
                                            <%# Eval("AccountStatus") %>
                                        </span>
                                    </td>
                                    <td><%# Server.HtmlEncode(Eval("Email").ToString()) %></td>
                                    <td class="text-end">
                                        <asp:LinkButton ID="btnToggleStatus" runat="server"
                                            CommandName="ToggleStatus"
                                            CommandArgument='<%# Eval("UserId") + "|" + Eval("AccountStatus") %>'
                                            Text='<%# Eval("AccountStatus").ToString().Equals("Active", StringComparison.OrdinalIgnoreCase) ? "Deactivate" : "Activate" %>'
                                            CssClass="btn btn-outline-secondary btn-sm px-3" />
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

        </div>

    </section>

</asp:Content>
