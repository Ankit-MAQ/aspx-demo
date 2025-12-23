using System;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using Newtonsoft.Json;

namespace StudentPortal_Poc
{
	public partial class StudentEntryForm : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{
		}

		protected async void btnSubmit_Click(object sender, EventArgs e)
		{
			btnSubmit.Enabled = true;
			try
			{
				var studentPayload = new
				{
					studentId = txtStudentId.Text,
					studentName = txtStudentName.Text,
					course = txtCourse.Text,
					email = txtEmail.Text,
					mobile = txtMobile.Text,
					status = "Pending"
				};

				string json = JsonConvert.SerializeObject(studentPayload);

				using (HttpClient client = new HttpClient())
				{
					client.Timeout = TimeSpan.FromSeconds(30);
					var content = new StringContent(json, Encoding.UTF8, "application/json");

					try
					{
						System.Diagnostics.Debug.WriteLine("[DEBUG] Sending POST request to Beeceptor...");

						HttpResponseMessage response =
							await client.PostAsync(
								"https://mp493fbdb64c15395114.free.beeceptor.com/api/users",
								content
							);

						System.Diagnostics.Debug.WriteLine($"[DEBUG] Response Status: {response.StatusCode}");
						System.Diagnostics.Debug.WriteLine($"[DEBUG] Is Success: {response.IsSuccessStatusCode}");

						if (response.IsSuccessStatusCode)
						{
							System.Diagnostics.Debug.WriteLine("[DEBUG] API call successful! Redirecting to Google...");
							// Redirect to Google on successful API call
							//Response.Redirect("https://www.google.com");
						}
						else
						{
							string responseBody = await response.Content.ReadAsStringAsync();
							System.Diagnostics.Debug.WriteLine($"[DEBUG] API Error: {response.StatusCode} - {responseBody}");

							Response.Write("<h2 style='color: red;'>✗ Approval Failed</h2>");
							Response.Write($"<p><strong>Status Code:</strong> {response.StatusCode}</p>");
							Response.Write($"<p><strong>Response:</strong> {responseBody}</p>");
							Response.Write("<br/><a href='Education.aspx'><button>Try Again</button></a>");
						}
					}
					catch (TaskCanceledException ex)
					{
						System.Diagnostics.Debug.WriteLine($"[DEBUG] Request Timeout: {ex.Message}");
						Response.Write("<h2 style='color: red;'>✗ Request Timeout</h2>");
						Response.Write("<p>The API request took too long to complete. Please try again.</p>");
						Response.Write("<br/><a href='Education.aspx'><button>Try Again</button></a>");
					}
					catch (HttpRequestException ex)
					{
						System.Diagnostics.Debug.WriteLine($"[DEBUG] Network Error: {ex.Message}");
						Response.Write("<h2 style='color: red;'>✗ Network Error</h2>");
						Response.Write($"<p><strong>Error:</strong> {ex.Message}</p>");
						Response.Write("<p>Please check your internet connection and ensure the API endpoint is reachable.</p>");
						Response.Write("<br/><a href='Education.aspx'><button>Try Again</button></a>");
					}
				}
			}
			catch (Exception ex)
			{
				System.Diagnostics.Debug.WriteLine($"[DEBUG] Unexpected Error: {ex.GetType().Name} - {ex.Message}");
				Response.Write("<h2 style='color: red;'>✗ Error</h2>");
				Response.Write($"<p><strong>{ex.GetType().Name}:</strong> {ex.Message}</p>");
				Response.Write("<br/><a href='Education.aspx'><button>Try Again</button></a>");
			}
			finally
			{
				btnSubmit.Enabled = true;
			}
		}

	}
}
