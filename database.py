from flask import Flask, render_template
import psycopg2

def get_connection():
    return psycopg2.connect(
        host="localhost",
        database="blog_criptos",
        user="postgres",
        password="12345",
        port=5433
    )
    