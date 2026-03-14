using System;
using System.Data;
using System.Globalization;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MovieTicketing
{
    public partial class Show_Time : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void FormView1_DataBound(object sender, EventArgs e)
        {
            if (FormView1.CurrentMode != FormViewMode.Edit) return;

            DataRowView row = FormView1.DataItem as DataRowView;
            if (row == null) return;

            string existing = Convert.ToString(row["SHOW_TIME"]);
            DropDownList periodList = FormView1.FindControl("SHOW_TIME_PERIOD") as DropDownList;
            TextBox timeText = FormView1.FindControl("SHOW_TIMETextBox") as TextBox;
            if (periodList == null || timeText == null) return;

            string period = ExtractPeriod(existing);
            string time = ExtractTimeForInput(existing);

            if (periodList.Items.FindByValue(period) != null)
                periodList.SelectedValue = period;

            timeText.Text = time;
        }

        protected void FormView1_ItemInserting(object sender, FormViewInsertEventArgs e)
        {
            DropDownList periodList = FormView1.FindControl("SHOW_TIME_PERIOD") as DropDownList;
            TextBox timeText = FormView1.FindControl("SHOW_TIMETextBox") as TextBox;
            e.Values["SHOW_TIME"] = BuildShowTimeValue(periodList, timeText);
        }

        protected void FormView1_ItemUpdating(object sender, FormViewUpdateEventArgs e)
        {
            DropDownList periodList = FormView1.FindControl("SHOW_TIME_PERIOD") as DropDownList;
            TextBox timeText = FormView1.FindControl("SHOW_TIMETextBox") as TextBox;
            e.NewValues["SHOW_TIME"] = BuildShowTimeValue(periodList, timeText);
        }

        private static string BuildShowTimeValue(DropDownList periodList, TextBox timeText)
        {
            string period = (periodList != null && !string.IsNullOrEmpty(periodList.SelectedValue))
                ? periodList.SelectedValue
                : "Morning";

            string timeRaw = (timeText != null ? timeText.Text : string.Empty).Trim();
            string formattedTime = "09:00 AM";

            if (!string.IsNullOrEmpty(timeRaw))
            {
                DateTime parsed;
                if (DateTime.TryParseExact(timeRaw, "HH:mm", CultureInfo.InvariantCulture, DateTimeStyles.None, out parsed))
                    formattedTime = parsed.ToString("hh:mm tt", CultureInfo.InvariantCulture);
                else if (DateTime.TryParse(timeRaw, out parsed))
                    formattedTime = parsed.ToString("hh:mm tt", CultureInfo.InvariantCulture);
            }

            return period + " " + formattedTime;
        }

        private static string ExtractPeriod(string value)
        {
            if (string.IsNullOrWhiteSpace(value)) return "Morning";
            string normalized = value.ToLowerInvariant();
            if (normalized.Contains("morning")) return "Morning";
            if (normalized.Contains("day")) return "Day";
            if (normalized.Contains("evening")) return "Evening";
            if (normalized.Contains("night")) return "Night";
            return "Morning";
        }

        private static string ExtractTimeForInput(string value)
        {
            if (string.IsNullOrWhiteSpace(value)) return "";

            Match m = Regex.Match(value, @"(\d{1,2}:\d{2}\s*[AaPp][Mm])");
            if (m.Success)
            {
                DateTime parsed;
                if (DateTime.TryParseExact(m.Groups[1].Value.Replace(" ", ""), "hh:mmtt", CultureInfo.InvariantCulture, DateTimeStyles.None, out parsed))
                    return parsed.ToString("HH:mm", CultureInfo.InvariantCulture);

                if (DateTime.TryParse(m.Groups[1].Value, out parsed))
                    return parsed.ToString("HH:mm", CultureInfo.InvariantCulture);
            }

            m = Regex.Match(value, @"(\d{1,2}:\d{2})");
            if (m.Success)
            {
                DateTime parsed;
                if (DateTime.TryParseExact(m.Groups[1].Value, "H:mm", CultureInfo.InvariantCulture, DateTimeStyles.None, out parsed) ||
                    DateTime.TryParseExact(m.Groups[1].Value, "HH:mm", CultureInfo.InvariantCulture, DateTimeStyles.None, out parsed))
                    return parsed.ToString("HH:mm", CultureInfo.InvariantCulture);
            }

            return "";
        }
    }
}