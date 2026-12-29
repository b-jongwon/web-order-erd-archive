"""Test two relationships, primary key and quantity using SQLite."""
import sqlite3
from pathlib import Path

db=sqlite3.connect(":memory:")
db.executescript(Path(__file__).with_name("web-order.sql").read_text(encoding="utf8"))
db.executescript("""
INSERT INTO customer(customer_id) VALUES(1);
INSERT INTO employee(employee_id) VALUES(1);
INSERT INTO part(part_id) VALUES(1);
INSERT INTO part(part_id) VALUES(2);
INSERT INTO orders(order_id,customer_id,employee_id) VALUES(1,1,1);
INSERT INTO order_item VALUES(1,1,2);
""")
for row in [(1,1,2),(2,1,2),(1,3,2),(1,2,-1)]:
    try:
        db.execute("INSERT INTO order_item VALUES(?,?,?)",row)
    except sqlite3.IntegrityError:
        continue
    raise AssertionError(row)
print("1 valid row accepted, 4 invalid rows rejected")
