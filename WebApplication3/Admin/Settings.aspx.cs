using System;
using System.Data;

namespace WebApplication3
{
    public partial class AdminSettings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCompanyDetails();
            }
        }

        private void LoadCompanyDetails()
        {
            DataTable dt = DbHelper.ExecuteQuery("SELECT SettingKey, SettingValue FROM AppSettings");
            foreach (DataRow r in dt.Rows)
            {
                string k = r["SettingKey"]?.ToString();
                string v = r["SettingValue"]?.ToString() ?? "";

                if (k == "CompanyName") txtCompanyName.Text = v;
                else if (k == "State") txtState.Text = v;
                else if (k == "StreetAddress") txtStreetAddress.Text = v;
                else if (k == "Pincode") txtPincode.Text = v;
                else if (k == "City") txtCity.Text = v;
                else if (k == "Country" && ddlCountry.Items.FindByValue(v) != null) ddlCountry.SelectedValue = v;
                else if (k == "BillingEmail") txtBillingEmail.Text = v;
                else if (k == "SmtpHost" && !string.IsNullOrEmpty(v)) txtSmtpHost.Text = v;
                else if (k == "SmtpPort" && !string.IsNullOrEmpty(v)) txtSmtpPort.Text = v;
                else if (k == "SmtpEmail") txtSmtpEmail.Text = v;
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string companyName = txtCompanyName.Text.Trim();
            string state = txtState.Text.Trim();
            string address = txtStreetAddress.Text.Trim();
            string pincode = txtPincode.Text.Trim();
            string city = txtCity.Text.Trim();
            string country = ddlCountry.SelectedValue;
            string email = txtBillingEmail.Text.Trim();

            if (string.IsNullOrWhiteSpace(companyName) || string.IsNullOrWhiteSpace(state) ||
                string.IsNullOrWhiteSpace(address) || string.IsNullOrWhiteSpace(pincode) ||
                string.IsNullOrWhiteSpace(city) || string.IsNullOrWhiteSpace(email))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please fill in all required company profile fields.";
                return;
            }

            try
            {
                DbHelper.SaveAppSetting("CompanyName", companyName);
                DbHelper.SaveAppSetting("State", state);
                DbHelper.SaveAppSetting("StreetAddress", address);
                DbHelper.SaveAppSetting("Pincode", pincode);
                DbHelper.SaveAppSetting("City", city);
                DbHelper.SaveAppSetting("Country", country);
                DbHelper.SaveAppSetting("BillingEmail", email);

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Company profile updated and saved to database successfully.";
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error saving settings: " + ex.Message;
            }
        }

        protected void btnSaveSmtp_Click(object sender, EventArgs e)
        {
            string host = string.IsNullOrWhiteSpace(txtSmtpHost.Text) ? "smtp.gmail.com" : txtSmtpHost.Text.Trim();
            string port = string.IsNullOrWhiteSpace(txtSmtpPort.Text) ? "587" : txtSmtpPort.Text.Trim();
            string smtpEmail = txtSmtpEmail.Text.Trim();
            string smtpPass = txtSmtpPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(smtpEmail))
            {
                lblSmtpMessage.ForeColor = System.Drawing.Color.Red;
                lblSmtpMessage.Text = "Please enter the sender Gmail address.";
                return;
            }

            DbHelper.SaveAppSetting("SmtpHost", host);
            DbHelper.SaveAppSetting("SmtpPort", port);
            DbHelper.SaveAppSetting("SmtpEmail", smtpEmail);
            DbHelper.SaveAppSetting("SmtpEnableSsl", "true");
            if (!string.IsNullOrWhiteSpace(smtpPass))
            {
                DbHelper.SaveAppSetting("SmtpPassword", smtpPass);
            }

            lblSmtpMessage.ForeColor = System.Drawing.Color.Green;
            lblSmtpMessage.Text = "Email SMTP settings saved to database.";
        }

        protected void btnTestEmail_Click(object sender, EventArgs e)
        {
            string toEmail = txtSmtpEmail.Text.Trim();
            if (string.IsNullOrWhiteSpace(toEmail))
                toEmail = DbHelper.GetAppSetting("SmtpEmail", "");

            if (string.IsNullOrWhiteSpace(toEmail))
            {
                lblSmtpMessage.ForeColor = System.Drawing.Color.Red;
                lblSmtpMessage.Text = "Enter and save your Gmail address & App Password first.";
                return;
            }

            string err;
            string otp = EmailHelper.Generate4DigitOtp();
            if (EmailHelper.SendOtpEmail(toEmail, "Admin Test", otp, "SMTP Test", out err))
            {
                lblSmtpMessage.ForeColor = System.Drawing.Color.Green;
                lblSmtpMessage.Text = "Test OTP (" + otp + ") sent to " + toEmail + "!";
            }
            else
            {
                lblSmtpMessage.ForeColor = System.Drawing.Color.Red;
                lblSmtpMessage.Text = err;
            }
        }
    }
}
