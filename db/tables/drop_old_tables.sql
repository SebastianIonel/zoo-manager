-- Drop Old Gaming and Geographic Tables
-- Run this script to remove gaming and geographic tables from the database
-- WARNING: This will permanently delete data from these tables

SET ECHO ON
SET FEEDBACK ON

PROMPT ============================================
PROMPT Dropping Gaming and Geographic Tables
PROMPT ============================================

-- Drop gaming tables (in order of dependencies)
PROMPT 
PROMPT Dropping GAMES_HISTORY table...
DROP TABLE GAMES_HISTORY CASCADE CONSTRAINTS PURGE;

PROMPT Dropping USER_STATS table...
DROP TABLE USER_STATS CASCADE CONSTRAINTS PURGE;

PROMPT Dropping USERS table...
DROP TABLE USERS CASCADE CONSTRAINTS PURGE;

PROMPT Dropping GAMES table...
DROP TABLE GAMES CASCADE CONSTRAINTS PURGE;

PROMPT Dropping WRITING_SYSTEMS table...
DROP TABLE WRITING_SYSTEMS CASCADE CONSTRAINTS PURGE;

-- Drop geographic tables
PROMPT 
PROMPT Dropping COUNTRIES table...
DROP TABLE COUNTRIES CASCADE CONSTRAINTS PURGE;

PROMPT Dropping CONTINENTS table...
DROP TABLE CONTINENTS CASCADE CONSTRAINTS PURGE;

PROMPT 
PROMPT ============================================
PROMPT All old tables dropped successfully!
PROMPT ============================================
PROMPT 
PROMPT Remaining tables (Zoo Management):
SELECT table_name FROM user_tables ORDER BY table_name;

EXIT;
