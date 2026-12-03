# healthcare-appointment-analytics
# Healthcare Appointment No-Show Analysis

An end-to-end analysis of 110,516 cleaned medical appointment records: data cleaning, SQL analysis in MySQL, and an interactive Power BI dashboard.

![Dashboard overview](dashboard-overview.png)

## Dataset
Kaggle "Medical Appointment No Shows" (public dataset of appointments in Brazil, 2016). It has no department column, so analysis is by age group, waiting time, weekday, SMS reminder and neighbourhood.

## Tools
Google Sheets (cleaning), MySQL (analysis), Power BI (dashboard)

## Data cleaning
| Step | Records |
|---|---|
| Starting records | 110,527 |
| Duplicate AppointmentIDs removed | 0 |
| Invalid ages removed (5 rows aged 115, 1 row aged -1) | 6 |
| Negative waiting days removed (appointment before booking) | 5 |
| **Final records** | **110,516** |

Other checks: Gender, No_show and the 0/1 columns had no invalid values. Handicap holds levels 0 to 4 and was kept as is. Added columns: WaitingDays, Weekday, AgeGroup, WaitingBucket, NoShowFlag.

## Key findings
- Overall no-show rate: **20.19%** (22,311 of 110,516 appointments).
- **Waiting time matters most:** 4.65% for same-day appointments, 24.14% for 1-7 days, 31.72% for 8-30 days and 33.00% for 30+ days.
- **Age:** ages 13-25 miss the most (25.68%); ages 60+ the least (15.20%).
- **SMS reminders:** overall, patients with an SMS had a higher no-show rate (27.58% vs 16.69%), but this is misleading because same-day appointments never received an SMS. Within the same waiting bucket, patients with an SMS missed fewer appointments for waits of 8+ days (for example 29.13% vs 35.55% for 8-30 days, and 30.20% vs 37.51% for 30+ days).
- **Weekday:** Friday is highest among well-populated days (21.23%) and Thursday lowest (19.34%); the gap is small.
- **Neighbourhoods** (500+ appointments): Santos Dumont is highest at 28.92%.

## Limitations
- These are associations, not proof of cause (for example, SMS reminders may be sent to different kinds of appointments).
- Saturday has only 39 appointments, so its rate is not reliable.
- Health conditions (hypertension 17.30%, diabetes 18.00% no-show) overlap with age, so I draw no conclusion about them.

## Files
- `Appointments.csv`: cleaned data
- `analysis.sql`: the 8 MySQL queries
- `Healthcare Appointment Dashboard.pbix`: Power BI file
- `Healthcare Appointment Dashboard.pdf`: dashboard export
- `dashboard-overview.png`, `dashboard-age-13-25.png`: screenshots
