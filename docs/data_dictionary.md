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