# Variable Dict
[staging.demo] 1인 1행
seqn       사람 ID (모든 표를 잇는 열쇠)
sddsrvyr   조사 사이클 (1=1999-00, 2=2001-02, 3=2003-04, 4=2005-06)
riagendr   성별 (1=남, 2=여)
ridageyr   나이(세), 85세 이상은 85로 묶임
ridreth1   인종 (1=멕시코계, 2=기타 히스패닉, 3=백인, 4=흑인, 5=기타)

[staging.mort] 1인 1행
eligstat   사망 추적 가능 여부 (1=가능, 2=18세 미만, 3=정보 부족)
mortstat   추적 끝 시점 상태 (0=생존, 1=사망) → 생존분석의 "사건"
permth_int 면접일부터 추적 끝까지 개월 수
permth_exm 검진일부터 추적 끝까지 개월 수 → 생존분석의 "시간"
ucod_leading 주요 사망 원인 분류

[staging.dxx] 1인 5행 (다중 대체)
mult       대체본 번호 1~5
dxaexsts   DXA 검사 상태 (1=완료, 2=무효, 3=임신, 4=체중 초과, 5=키 초과, 6=기타)
dxdtopf    전신 체지방률(%)
dxdlale / dxdrale   왼팔 / 오른팔 제지방량(g)
dxdllle / dxdrlle   왼다리 / 오른다리 제지방량(g)
           → 네 개 합 = 팔다리 근육량(ALM), 키²로 나누면 ALMI

[staging.design] 1인 1행
sdmvstra   층(strata): 비슷한 지역을 묶은 큰 그룹
sdmvpsu    PSU: 층 안에서 뽑힌 지역 단위
wtmec2yr   2년 검진(MEC) 가중치: 이 사람이 미국인 몇 명을 대표하는지
wtmec4yr   4년 검진 가중치 (1999-2002에만 있음)
indfmpir   가구 소득 / 빈곤선 비율 (0~5, 5 이상은 5로 묶임)
→ 8년 합산 가중치: 1999-2002는 wtmec4yr × 2/4, 2003·2005는 wtmec2yr × 1/4

[staging.bmx] 1인 1행 (검진 받은 사람만)
bmxwt   체중(kg)
bmxht   키(cm)  → ALMI = alm(kg) / (키(m))²
bmxbmi  BMI(kg/m²)