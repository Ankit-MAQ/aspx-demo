using Newtonsoft.Json;
using System;

namespace StudentPortal_Poc
{
    public class Student
    {
        [JsonProperty("studentId", NullValueHandling = NullValueHandling.Ignore)]
        public string StudentId { get; set; }

        [JsonProperty("studentName", NullValueHandling = NullValueHandling.Ignore)]
        public string StudentName { get; set; }

        [JsonProperty("name", NullValueHandling = NullValueHandling.Ignore)]
        public string Name { get; set; }

        [JsonProperty("email", NullValueHandling = NullValueHandling.Ignore)]
        public string Email { get; set; }

        [JsonProperty("course", NullValueHandling = NullValueHandling.Ignore)]
        public string Course { get; set; }

        [JsonProperty("degree", NullValueHandling = NullValueHandling.Ignore)]
        public string Degree { get; set; }

        [JsonProperty("university", NullValueHandling = NullValueHandling.Ignore)]
        public string University { get; set; }

        [JsonProperty("mobile", NullValueHandling = NullValueHandling.Ignore)]
        public string Mobile { get; set; }

        [JsonProperty("status", NullValueHandling = NullValueHandling.Ignore)]
        public string Status { get; set; }

        [JsonProperty("id", NullValueHandling = NullValueHandling.Ignore)]
        public string Id { get; set; }

        // Helper properties to normalize data
        [JsonIgnore]
        public string DisplayName => !string.IsNullOrEmpty(StudentName) ? StudentName : Name;

        [JsonIgnore]
        public string DisplayCourse => !string.IsNullOrEmpty(Course) ? Course : Degree;

        [JsonIgnore]
        public string DisplayUniversity => !string.IsNullOrEmpty(University) ? University : string.Empty;
    }
}
