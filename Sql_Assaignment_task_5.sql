SELECT b.title,l.issue_date,l.due_date
FROM books b
JOIN loans l ON b.book_id=l.book_id
WHERE l.return_date IS not null

SELECT b.title,l.issue_date,l.return_date,
DATEDIFF(l.issue_date,l.return_date) AS days_return
FROM books b
RIGHT JOIN loans l ON b.book_id=l.book_id
WHERE DATEDIFF(l.issue_date,l.return_date)<12

SELECT b.book_id,l.issue_date,l.due_date
FROM books b
RIGHT JOIN loans l ON b.book_id=l.book_id
WHERE l.return_date LIKE '2025-07%'

SELECT b.title,count(*) AS borrow_count
FROM loans l
LEFT JOIN books b ON l.book_id=b.book_id
GROUP BY b.title
ORDER BY borrow_count ASC
LIMIT 1

SELECT m.name,count(*) AS books_borrowed
FROM loans l
RIGHT JOIN members m ON m.member_id=l.member_id
GROUP BY m.name

SELECT m.name,count(*) AS books_borrowed
FROM loans l
INNER JOIN members m ON m.member_id=l.member_id
GROUP BY m.name
