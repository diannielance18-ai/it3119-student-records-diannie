# Student Records System – Setup Guide

## Database Setup

Follow this order when recreating the database:

1. Create a Supabase project.
2. Run `database/schema.sql`.
3. Run `database/seed.sql`.
4. Run `database/views.sql`.
5. Run `database/functions.sql`.
6. Run `database/triggers.sql`.
7. Create authorized users in Supabase Authentication.
8. Replace the placeholder user IDs in `database/rls-policies.sql` with the authorized Auth user IDs.
9. Run the RLS policies script.

## Local Application Setup

1. Configure `.env.local` with the Supabase Project URL and publishable key.
2. Open the project folder in VS Code.
3. Open the terminal.
4. Run `npm install`.
5. Run `npm run dev`.
6. Open the local URL shown in the terminal.
7. Run `npm run build` to verify the production build.

## GitHub and Vercel Deployment

1. Upload the project source files to GitHub.
2. Connect the GitHub repository to Vercel.
3. Select Vite as the framework preset.
4. Set the build command to `npm run build`.
5. Set the output directory to `dist`.
6. Configure the required Vercel environment variables.
7. Deploy the application.
8. Open the production URL and test the system.

## Additional Notes

- Run `database/queries.sql` for reports and tests after seeding the database.
- Never upload `.env.local`, passwords, or secret keys to GitHub.
- Use fictional student records for demonstrations.
- Each authorized operator must have the correct UID in the RLS allowlist.