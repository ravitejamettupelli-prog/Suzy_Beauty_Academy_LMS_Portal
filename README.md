# SUZY Beauty Academy LMS

A simple web portal for running online beauty classes.

## Features
- Student sign-up and login with email and password
- Student dashboard: attendance, fee balance and payments, exam results, live class link
- Google Drive buttons for each student's class recordings and materials
- Admin dashboard: manage students, mark attendance, edit fees and payments, add results and recordings
- Each student can see only their own records

## Built with
- HTML, CSS and JavaScript (single file: `beauty-academy-lms.html`)
- Supabase for the database and login
- Hosted on Vercel

## Files
- `beauty-academy-lms.html` : the complete website
- `supabase-setup.sql` : database tables and security rules

## Setup
1. Create a Supabase project and run `supabase-setup.sql` in the SQL Editor (change the admin email inside it first).
2. Create the admin user in Supabase under Authentication, then turn off "Confirm email" in Sign In / Providers.
3. Put your project URL and publishable key at the top of the script in `beauty-academy-lms.html`.
4. Deploy `beauty-academy-lms.html` on Vercel.

## Updating the site
Edit `beauty-academy-lms.html` in this repository and commit the change. Vercel redeploys automatically.

## Security note
Never commit the Supabase secret key. Only the publishable key belongs in `beauty-academy-lms.html`.

ravitejamettupelli@gmail.com
6305365715
www.linkedin.com/in/raviteja-mettupelli-a296a5343
