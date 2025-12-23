using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentPortal_Poc
{
    public partial class _Default : Page
    {
		protected override void OnLoad(EventArgs e)
		{
			base.OnLoad(e);
			Response.AddHeader("Access-Control-Allow-Origin", "http://localhost:4200");
			Response.AddHeader("Access-Control-Allow-Methods", "GET, POST, OPTIONS");
			Response.AddHeader("Access-Control-Allow-Headers", "Content-Type");
		}   
		protected void btnNext_Click(object sender, EventArgs e)
        {
            // Store data temporarily in Session
            Session["Name"] = txtName.Text;
            Session["Email"] = txtEmail.Text;

            // Navigate to Step 2
            Response.Redirect("Education.aspx");
        }
    }
}
