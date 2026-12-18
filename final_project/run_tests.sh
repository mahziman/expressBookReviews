#!/bin/bash

echo '$ curl -s http://localhost:5000/' > getallbooks
curl -s http://localhost:5001/ >> getallbooks

echo '$ curl -s http://localhost:5000/isbn/1' > getbooksbyISBN
curl -s http://localhost:5001/isbn/1 >> getbooksbyISBN

echo '$ curl -s http://localhost:5000/author/Chinua%20Achebe' > getbooksbyauthor
curl -s http://localhost:5001/author/Chinua%20Achebe >> getbooksbyauthor

echo '$ curl -s http://localhost:5000/title/Things%20Fall%20Apart' > getbooksbytitle
curl -s http://localhost:5001/title/Things%20Fall%20Apart >> getbooksbytitle

echo '$ curl -s http://localhost:5000/review/1' > getbookreview
curl -s http://localhost:5001/review/1 >> getbookreview

echo '$ curl -s -X POST http://localhost:5000/register -H "Content-Type: application/json" -d "{\"username\":\"mahziman\",\"password\":\"password123\"}"' > register
curl -s -X POST http://localhost:5001/register -H "Content-Type: application/json" -d '{"username":"mahziman","password":"password123"}' >> register

echo '$ curl -s -c cookies.txt -X POST http://localhost:5000/customer/login -H "Content-Type: application/json" -d "{\"username\":\"mahziman\",\"password\":\"password123\"}"' > login
curl -s -c cookies.txt -X POST http://localhost:5001/customer/login -H "Content-Type: application/json" -d '{"username":"mahziman","password":"password123"}' >> login

echo '$ curl -s -b cookies.txt -X PUT "http://localhost:5000/customer/auth/review/1?review=Great%20book"' > reviewadded
curl -s -b cookies.txt -X PUT "http://localhost:5001/customer/auth/review/1?review=Great%20book" >> reviewadded

echo '$ curl -s -b cookies.txt -X DELETE "http://localhost:5000/customer/auth/review/1"' > deletereview
curl -s -b cookies.txt -X DELETE "http://localhost:5001/customer/auth/review/1" >> deletereview

head -n 25 getallbooks getbooksbyISBN getbooksbyauthor getbooksbytitle getbookreview register login reviewadded deletereview
