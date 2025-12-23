using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace StudentPortal_Poc
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            HighlightActiveLink();
        }

        private void HighlightActiveLink()
        {
            string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath).ToLower();
            
            // Map pages to their corresponding links using FindControl
            if (currentPage == "studententryform.aspx" || currentPage == "default.aspx")
            {
                var link = FindControl("linkAddStudent") as HtmlAnchor;
                if (link != null)
                {
                    link.Attributes["class"] = "active";
                }
            }
            else if (currentPage == "studentlist.aspx")
            {
                var link = FindControl("linkStudentList") as HtmlAnchor;
                if (link != null)
                {
                    link.Attributes["class"] = "active";
                }
            }
        }
    }
}