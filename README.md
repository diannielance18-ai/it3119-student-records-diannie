# Student Records System

**Author:** Diannie Lance  
**Section:** BSIT-3B-NT

A simple class system for managing fictional student records.

## Features

- Approved operator sign in
- Student CRUD (Create, Read, Update, Delete)
- Search by student name or student number
- Course and department labels
- Student counts by course
- Automatic update timestamp

Departments and courses are maintained in Supabase Table Editor.

## Tools

VS Code, Node.js and npm, HTML/CSS/JavaScript, Vite, Supabase, GitHub, and Vercel.

These steps use hosted free options; not all services are open source.

## Links

**Live system:** https://it3119-student-records-diannie.vercel.app/

**Repository:** https://github.com/diannielance18-ai/it3119-student-records-diannie

## Local setup

1. Install current Node.js LTS.
2. Download or clone this repository, then open its root in VS Code.
3. Run `npm install`.
4. Copy `.env.example` to `.env.local` and enter your public client settings.
5. Follow `documentation/setup-guide.md` to prepare a fresh database.
6. Run `npm run dev`.
7. Run `npm run build` before deployment.

## Database and access

Three tables: `departments`, `course`, and `students`, with two foreign-key relationships.

Apply database scripts in the order documented in `documentation/setup-guide.md` when preparing a fresh database.

Users register with email/password. Confirm email and update the RLS UID allowlist for approved operators.

Only approved operators can access shared records.

Do not publish credentials. Use synthetic student records only.

## Limitations

- Registration requires email confirmation and instructor approval for records access.
- There is no separate admin role or per-user record ownership.
- No course or department CRUD in the website.