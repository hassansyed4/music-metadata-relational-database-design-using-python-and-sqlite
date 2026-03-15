# Music Metadata Relational Database Design using Python and SQLite

This project builds a normalized music track database from a CSV file using Python and SQLite. It demonstrates relational database design, schema normalization, SQL joins, and structured data ingestion from an iTunes-style export file.

## Project Overview

The application reads a `tracks.csv` file and creates a normalized SQLite database with the following entities:

- Artist
- Genre
- Album
- Track

The goal is to transform raw CSV data into a properly structured relational database by reducing redundancy and maintaining relationships through primary and foreign keys.

## Features

- Builds a normalized relational database using SQLite
- Imports music metadata from CSV
- Creates and populates Artist, Genre, Album, and Track tables
- Uses primary key and foreign key relationships
- Demonstrates 1NF, 2NF, and 3NF normalization concepts
- Supports SQL queries with multi-table joins
- Validates output using ordered SELECT queries

## Technologies Used

- Python
- SQLite3
- SQL
- CSV data processing

## Overview of Database Schema

```sql
CREATE TABLE Artist (
    id  INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT UNIQUE,
    name TEXT UNIQUE
);

CREATE TABLE Genre (
    id  INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT UNIQUE,
    name TEXT UNIQUE
);

CREATE TABLE Album (
    id  INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT UNIQUE,
    artist_id INTEGER,
    title TEXT UNIQUE
);

CREATE TABLE Track (
    id  INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT UNIQUE,
    title TEXT UNIQUE,
    album_id INTEGER,
    genre_id INTEGER,
    len INTEGER,
    rating INTEGER,
    count INTEGER
);
