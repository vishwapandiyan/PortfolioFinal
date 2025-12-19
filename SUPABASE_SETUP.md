# Supabase Setup Guide

This guide will help you set up your Supabase database for the contact form in your portfolio application.

**Note:** The gallery now uses local assets. See `GALLERY_SETUP.md` for gallery setup instructions.

## Step 1: Create a Supabase Project

1. Go to [https://supabase.com](https://supabase.com)
2. Sign up or log in to your account
3. Click "New Project"
4. Fill in your project details:
   - Name: Your project name
   - Database Password: Choose a strong password
   - Region: Select the region closest to your users
5. Click "Create new project" and wait for it to be set up

## Step 2: Get Your Project Credentials

1. In your Supabase project dashboard, go to **Settings** → **API**
2. Copy the following:
   - **Project URL** (under "Project URL")
   - **anon/public key** (under "Project API keys" → "anon public")

## Step 3: Configure the App

1. Open `lib/config/supabase_config.dart`
2. Replace `YOUR_SUPABASE_PROJECT_URL` with your Project URL
3. Replace `YOUR_SUPABASE_ANON_KEY` with your anon/public key

Example:
```dart
static const String supabaseUrl = 'https://your-project-id.supabase.co';
static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
```

## Step 4: Create Database Table

### Table: `messages` (for contact form)

Run this SQL in the Supabase SQL Editor (go to **SQL Editor** → **New Query**):

```sql
-- Create messages table for contact form submissions
CREATE TABLE IF NOT EXISTS messages (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  first_name TEXT NOT NULL,
  last_name TEXT,
  email TEXT NOT NULL,
  phone_number TEXT,
  message TEXT NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Enable Row Level Security (RLS)
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;

-- Create a policy that allows anyone to insert messages (for contact form)
CREATE POLICY "Allow public insert on messages"
  ON messages
  FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

-- Optional: Create a policy for authenticated users to read messages
-- (You can remove this if you don't need to read messages from the app)
CREATE POLICY "Allow authenticated read on messages"
  ON messages
  FOR SELECT
  TO authenticated
  USING (true);
```

## Step 4: Install Dependencies

Run the following command to install the required packages:

```bash
flutter pub get
```

## Step 5: Test the Application

1. Run your Flutter app: `flutter run`
2. Test the contact form by submitting a message
3. Check your Supabase dashboard → **Table Editor** → `messages` to see the submitted data

## Security Notes

- The `anon` key is safe to use in client-side applications
- Row Level Security (RLS) policies ensure that:
  - Anyone can submit contact form messages
  - Only authenticated users can read messages (optional, you can change this)
- For production, consider:
  - Using environment variables for sensitive configuration
  - Setting up proper authentication if you need admin access
  - Reviewing and tightening RLS policies based on your needs

## Troubleshooting

### Error: "Invalid API key"
- Double-check that you've copied the correct URL and anon key
- Make sure there are no extra spaces or characters

### Error: "relation does not exist"
- Make sure you've run the SQL script to create the `messages` table
- Check that the table name matches exactly (`messages`)

### Contact form not working
- Check the Supabase dashboard → **Table Editor** → `messages` to see if data is being inserted
- Check the browser/app console for error messages
- Verify that the RLS policy allows inserts

## Next Steps

- Add email notifications for new contact form submissions using Supabase Edge Functions
- Set up authentication if you want to restrict message reading to authenticated users
- Review and manage submitted messages through the Supabase dashboard

