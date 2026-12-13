# AI 활용 기록

형식: 날짜 | 파일 | AI가 한 일 | 검증

- 2026-12-06 | python/00_read_stat.py | 변수 라벨 확인 코드 제공 | 라벨을 CDC 설명과 대조
- 2026-12-06 | python/03_load_mortality.py | 직접 작성한 적재 코드 리뷰 | 행 수를 DEMO와 대조
- 2026-12-07 | sql/03~05_staging_*.sql | 직접 작성한 staging 쿼리 리뷰 | 행 수 확인
- 2026-12-08 | sql/06_cohort_flow.sql | 인원 흐름 쿼리 구조 예시 제공, 직접 재작성 | 단계별 인원 확인
- 2026-12-09 | sql/06_cohort_flow.sql | DXA 유효 기준 점검 쿼리 제공 | 사람별 값 개수(0/5) 확인
- 2026-12-09 | sql/07_analysis_cohort.sql | 분석용 표 구조 예시 제공, 직접 재작성 | 행 수·인원·결측 확인
- 2026-12-09 | docs/data_dictionary.md | 변수 설명 초안 작성 | demo·dxx 코드값을 CDC 문서와 대조
- 2026-12-09 | sql/08_staging_design.sql | 설계 변수 표 구조 예시 제공, 직접 재작성 | 사이클별 행 수, 가중치 합 확인
- 2026-12-09 | python/04_load_bmx.py | BMX 적재 반복 코드 제공 | 행 수 확인
- 2026-12-09 | sql/09_staging_bmx.sql | 직접 작성한 쿼리 리뷰 | 사이클별 행 수를 raw와 대조
- 2026-12-10 | sql/07_analysis_cohort.sql | 가중치·BMX·ALMI 구조 설명, 재현 리뷰 | 행 수·인원, 가중치 이상값 0
- 2026-12-10 | R/01_load_cohort.R | DB 접속 코드 제공, 설치 오류 해결 | 행 수·인원이 SQL 결과와 일치
- 2026-12-10 | sql/10_check_height_missing.sql | 키 결측자 비교 쿼리 구조 설명, 재현 리뷰 | 결측자 145명 특성 비교
- 2026-12-10 | sql/06·07, docs/decisions.md | 키 결측 제외 단계 안내, 결정 메모 초안 | 16,508명, 흐름표와 일치
- 2026-12-11 | R/02_bodycomp_type.R | 체성분 유형 코드 구조 설명, 재현 리뷰 | 그룹 합계 일치, NA 0
- 2026-12-11 | sql/06·07, R/01·02 | 체중 결측 33명 제외 안내, bmi_cat 리뷰 | 16,475명/82,375행, 결측 0
- 2026-12-11 | R/03_table1.R | 가중 Table 1 구조 설명, 재현 리뷰, 표 서식 코드 제공 | 전체 N 16,475, 그룹 합 일치
- 2026-12-12 | R/04_km.R | 가중 KM 개념 설명, 재현 리뷰 | 생존곡선 순서가 Table 1 사망률과 일치
- 2026-12-12 | R/05_cox.R, docs/decisions.md | 가중 Cox 개념 설명, 재현 리뷰 | HR 방향이 KM과 일치, pir_cat 합 16,475
- 2026-12-13 | README.md, docs/decisions.md | README 초안 작성, 기준값 출처 정리 | 숫자를 R 결과와 대조, 기준값은 원문 확인