using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using System.Web.UI;
using Newtonsoft.Json;
using System.Diagnostics;

namespace StudentPortal_Poc
{
    public partial class StudentList : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                await LoadStudentData();
            }
        }

        private async Task LoadStudentData()
        {
            try
            {
                using (HttpClient client = new HttpClient())
                {
                    client.Timeout = TimeSpan.FromSeconds(30);

                    HttpResponseMessage response = await client.GetAsync(
                        "https://mp493fbdb64c15395114.free.beeceptor.com/api/users"
                    );

                    if (response.IsSuccessStatusCode)
                    {
                        string responseBody = await response.Content.ReadAsStringAsync();
                        
                        // Log the response for debugging
                        Debug.WriteLine($"API Response: {responseBody}");

                        if (string.IsNullOrEmpty(responseBody))
                        {
                            ShowMessage("No student data available from API.", "error");
                            return;
                        }

                        List<Student> students = JsonConvert.DeserializeObject<List<Student>>(responseBody);

                        if (students != null && students.Count > 0)
                        {
                            gvStudents.DataSource = students;
                            gvStudents.DataBind();
                        }
                        else
                        {
                            ShowMessage("No student records found in the API response.", "error");
                        }
                    }
                    else
                    {
                        ShowMessage($"Error: {response.StatusCode} - {response.ReasonPhrase}", "error");
                    }
                }
            }
            catch (HttpRequestException ex)
            {
                ShowMessage($"Network error: {ex.Message}. Please check the API endpoint.", "error");
                Debug.WriteLine($"HttpRequestException: {ex}");
            }
            catch (JsonException ex)
            {
                ShowMessage($"Data format error: {ex.Message}. The API response format may be invalid.", "error");
                Debug.WriteLine($"JsonException: {ex}");
            }
            catch (Exception ex)
            {
                ShowMessage($"Error loading students: {ex.Message}", "error");
                Debug.WriteLine($"Exception: {ex}");
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"message {type}";
            lblMessage.Visible = true;
        }
    }
}