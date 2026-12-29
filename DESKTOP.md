# 검증 범위

2026-12-29 학습용 모델을 SQLite로 다시 작성했다. sqlite3 :memory: < web-order.sql 로 스키마를 만든다. 빈 주문 방지는 결제 완료 시 별도로 검사한다.
