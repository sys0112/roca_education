package kr.mil.ncoa.reserve.supervisor.support.service;

import java.util.ArrayList;
import java.util.HashMap;


import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("reserveFormroomService")
public class FormroomService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "reserve.supervisor.support.formroom.";
	
	// 숙소편성 셀렉트 리스트 가져오기  
	public ReturnHashMap selectList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectBaejgList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejgList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectBaejgList2(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejgList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
		
	// 숙소편성 셀렉트 폼 리스트 가져오기  
	public ReturnHashMap selectForm1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectForm1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 폼 리스트 가져오기  
	public ReturnHashMap selectFormData(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectFormData", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 리스트1 가져오기  
	public ReturnHashMap selectSincheongList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);
		
		System.out.println("paramMap11221: " + paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSincheongList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 리스트1 가져오기  
	public ReturnHashMap selectSincheongList2(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);
		
		System.out.println("paramMap11221: " + paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSincheongList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 리스트1 가져오기  
	public ReturnHashMap checkBaeJ1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);
		
		System.out.println("paramMap4415: " + paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "checkBaeJ1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// hwakjeongYogm1 가져오기
  	public ReturnHashMap updateCancelBea(ParamMap paramMap) {
  		ReturnHashMap resultMap = new ReturnHashMap();
  		
  		int resultCount = 0;
  		
  		try {
  			// 사용자 IP
  			String updateIp = EgovHttpRequestHelper.getRequestIp();
  	        // 사용자 ID
  	        String inputId = SessionUtil.getUserId();
  	        String updateId = SessionUtil.getUserId();
  	        // 수정 URI
  	        String updatePg = EgovHttpRequestHelper.getRequestURI();

  	        
  			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

  	        // ParamMap에 값 추가
  	        paramMap.put("updateIp", updateIp);
  	        paramMap.put("inputId", inputId);
  	        paramMap.put("updateId", updateId);
  	        paramMap.put("updatePg", updatePg);


  			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
			/*
			 * int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend1", paramMap); if
			 * (cnt == 0) { resultMap.put("resultCode", "-1"); resultMap.put("resultMsg",
			 * "요금산정된 내역이 없습니다."); return resultMap; }
			 */
  			

  			// 전송 처리
  			resultCount = commonDao.update(SQLNAMESPACE, "updateCancelBea", paramMap);
  			
  			
  			if (resultCount > -1) {
  				resultMap.put("resultCode", "0");
  				resultMap.put("resultMsg" , "배정취소가  완료되었습니다");
  			} else {
  				resultMap.put("resultCode", "-1");
  				resultMap.put("resultMsg" , "배정취소에 실패하였습니다");
  			}
  		} catch (Exception e) {
  			log.info("insertAnnouncement error!");
  			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
  		}

  		return resultMap;
  	}
  	
 // hwakjeongYogm1 가져오기
   	public ReturnHashMap updateBea(ParamMap paramMap) {
   		ReturnHashMap resultMap = new ReturnHashMap();
   		
   		int resultCount = 0;
   		
   		try {
   			// 사용자 IP
   			String updateIp = EgovHttpRequestHelper.getRequestIp();
   	        // 사용자 ID
   	        String inputId = SessionUtil.getUserId();
   	        String updateId = SessionUtil.getUserId();
   	        // 수정 URI
   	        String updatePg = EgovHttpRequestHelper.getRequestURI();

   	        
   			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

   	        // ParamMap에 값 추가
   	        paramMap.put("updateIp", updateIp);
   	        paramMap.put("inputId", inputId);
   	        paramMap.put("updateId", updateId);
   	        paramMap.put("updatePg", updatePg);


   			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
 			/*
 			 * int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend1", paramMap); if
 			 * (cnt == 0) { resultMap.put("resultCode", "-1"); resultMap.put("resultMsg",
 			 * "요금산정된 내역이 없습니다."); return resultMap; }
 			 */
   			

   			// 전송 처리
   			resultCount = commonDao.update(SQLNAMESPACE, "updateBea", paramMap);
   			
   			
   			if (resultCount > -1) {
   				resultMap.put("resultCode", "0");
   				resultMap.put("resultMsg" , "배정이  완료되었습니다");
   			} else {
   				resultMap.put("resultCode", "-1");
   				resultMap.put("resultMsg" , "배정에 실패하였습니다");
   			}
   		} catch (Exception e) {
   			log.info("insertAnnouncement error!");
   			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
   		}

   		return resultMap;
   	}
   	
 // hwakjeongYogm1 가져오기
//   	public ReturnHashMap updateBeajeongps(ParamMap paramMap) {
//   		ReturnHashMap resultMap = new ReturnHashMap();
//   		
//   		int resultCount = 0;
//   		
//   		try {
//   			// 사용자 IP
//   			String updateIp = EgovHttpRequestHelper.getRequestIp();
//   	        // 사용자 ID
//   	        String inputId = SessionUtil.getUserId();
//   	        String updateId = SessionUtil.getUserId();
//   	        // 수정 URI
//   	        String updatePg = EgovHttpRequestHelper.getRequestURI();
//
//   	        
//   			System.out.println("📦 updateBeajeongps paramMap2: " + paramMap);
//
//   	        // ParamMap에 값 추가
//   	        paramMap.put("updateIp", updateIp);
//   	        paramMap.put("inputId", inputId);
//   	        paramMap.put("updateId", updateId);
//   	        paramMap.put("updatePg", updatePg);
//
//
//   			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
// 			
//// 			 int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend1", paramMap); 
//// 			 if (cnt == 0) { resultMap.put("resultCode", "-1");
//// 			 resultMap.put("resultMsg", "요금산정된 내역이 없습니다."); 
//// 			 return resultMap; 
//// 			 }
//   	        List<Map<String, Object>> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejeongq1", paramMap);
// 			 
// 			System.out.println("resultList222: " + resultList);
//
//   			// 전송 처리
//   			resultCount = commonDao.update(SQLNAMESPACE, "updateBeajeongps", paramMap);
//   			
//   			
//   			if (resultCount > -1) {
//   				resultMap.put("resultCode", "0");
//   				resultMap.put("resultMsg" , "배정이  완료되었습니다");
//   			} else {
//   				resultMap.put("resultCode", "-1");
//   				resultMap.put("resultMsg" , "배정에 실패하였습니다");
//   			}
//   		} catch (Exception e) {
//   			log.info("insertAnnouncement error!");
//   			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
//   		}
//
//   		return resultMap;
//   	}

  //관리비 계좌변경
//    public ReturnHashMap updateBeajeongps(List<Map<String, Object>> paramMapList) {
//		ReturnHashMap resultMap = new ReturnHashMap();
//		
//		int resultCount = 0;
//		//System.out.println("조회 결과se: " + paramMapList);
//		try {
////			for (int i = 0; i < paramMapList.size(); i++) {
////				// 사용자 IP
////				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
////				// 사용자 ID
////				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
////				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
////				// 수정 URI
////				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
////			}
////			
//			for (Map<String, Object> row : paramMapList) {
//				// 사용자 정보 추가
////				row.put("updateIp", EgovHttpRequestHelper.getRequestIp());
////				row.put("inputId", SessionUtil.getUserId());
////				row.put("updateId", SessionUtil.getUserId());
////				row.put("updatePg", EgovHttpRequestHelper.getRequestURI());
//
//				// 각 row별로 SEX_CD 값 추출
//				Object sexCd = row.get("sexCd"); // 또는 "SEX_CD"로 대문자 key 사용 확인
//				if (sexCd == null) {
//					System.out.println("SEX_CD 값이 없음: " + row);
//					continue;
//				}
//
//				// 조회용 paramMap 구성
//				Map<String, Object> queryParam = new HashMap<>();
//				queryParam.put("sexCd", sexCd); // 이 키 이름은 실제 SQL 매퍼에서 사용하는 파라미터 이름과 일치해야 함
//				queryParam.put("nyeondo", row.get("nyeondo"));
//				queryParam.put("gwajeongGb", row.get("gwajeongGb"));
//				queryParam.put("chasu", row.get("chasu"));
//
//				// select 실행
//				List<Map<String, Object>> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejeongq1", queryParam);
//
//				// 콘솔 출력
////				System.out.println("조회 결과 (sexCd=" + sexCd + "): " + resultList);
//			}
//	    
//			
//			// 저장 처리
//			Map<String, Object> paramMap = new HashMap<String, Object>();
//			paramMap.put("dataList", paramMapList);
//			
//			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);
//
//			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
//			//paramMap.put("check", cnt > 0 ? 1 : 0);
//		    List<Map<String, Object>> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejeongq1", paramMap);
//			 
//			//System.out.println("resultListsez: " + resultList);
//			//System.out.println("babababa111: " + paramMap);
//
//			
//			
//			
//			resultCount = commonDao.update(SQLNAMESPACE, "updateBeajeongps", paramMap);
//			if (resultCount > 0) {
//				resultMap.put("resultCode", "0");
//				resultMap.put("resultMsg" , "저장 되었습니다.");
//			} else {
//				resultMap.put("resultCode", "-1");
//				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
//			}
//		} catch (Exception e) {
//			log.info("saveRegisterTask error!");
//		}
//
//		return resultMap;
//	}
   	
   	public ReturnHashMap updateBeajeongps(List<Map<String, Object>> paramMapList) {
   	    ReturnHashMap resultMap = new ReturnHashMap();
   	    int resultCount = 0;

   	    try {
   	        // 공통 부가정보 추가
   	        for (Map<String, Object> row : paramMapList) {
   	            row.put("updateIp", EgovHttpRequestHelper.getRequestIp());
   	            row.put("inputId", SessionUtil.getUserId());
   	            row.put("updateId", SessionUtil.getUserId());
   	            row.put("updatePg", EgovHttpRequestHelper.getRequestURI());
   	        }

   	        // ✅ list1 (체크된 호실 데이터)
   	        List<Map<String, Object>> list1 = paramMapList;

   	        // ✅ list2 (성별 목록 조회)
   	        Map<String, Object> queryParam = new HashMap<>();
   	        queryParam.put("s_year", list1.get(0).get("s_year"));
   	        queryParam.put("s_gwajeongGb", list1.get(0).get("s_gwajeongGb"));
   	        queryParam.put("s_hunryeonChasu", list1.get(0).get("s_hunryeonChasu"));

   	        List<Map<String, Object>> list2 = commonDao.selectList(SQLNAMESPACE, "selectBaejeongq2", queryParam);

   	        // ✅ 성별별 처리
   	        for (Map<String, Object> sexEntry : list2) {
   	            String sexCd = String.valueOf(sexEntry.get("sexCd"));

   	            // list3 (학번 목록 - 성별 기준 조회)
   	            Map<String, Object> list3Param = new HashMap<>();
   	            list3Param.put("s_year", list1.get(0).get("s_year"));
   	            list3Param.put("s_gwajeongGb", list1.get(0).get("s_gwajeongGb"));
   	            list3Param.put("s_hunryeonChasu", list1.get(0).get("s_hunryeonChasu"));
   	            list3Param.put("sexCd", sexCd);

   	            List<Map<String, Object>> list3 = commonDao.selectList(SQLNAMESPACE, "selectBaejeongq3", list3Param);

   	            int hakbeonIndex = 0;
   	            int allCnt = list3.size();

   	            for (Map<String, Object> row1 : list1) {
   	                String sayongYn = String.valueOf(row1.get("sayongYn"));
   	                String chkSexCd = String.valueOf(row1.get("chkSexCd"));

   	                if (
   	                    ("Y".equalsIgnoreCase(sayongYn) || "true".equalsIgnoreCase(sayongYn) || "1".equals(sayongYn))
   	                    && sexCd.equals(chkSexCd)
   	                ) {
   	                    int gijunInwon = Integer.parseInt(String.valueOf(row1.get("gijunInwon")));

   	                    for (int j = 0; j < gijunInwon; j++) {
   	                        if (hakbeonIndex >= allCnt) break;

   	                        Map<String, Object> hakbeonRow = list3.get(hakbeonIndex);
   	                        String hakbeon = String.valueOf(hakbeonRow.get("hakbeon"));

   	                        Map<String, Object> updateParam = new HashMap<>();
   	                        updateParam.put("UPDATE_ID", SessionUtil.getUserId());
   	                        updateParam.put("UPDATE_PG", EgovHttpRequestHelper.getRequestURI());
   	                        updateParam.put("UPDATE_IP", EgovHttpRequestHelper.getRequestIp());

   	                        updateParam.put("PS_GEONMUL_CD", row1.get("geonmulCd"));
   	                        updateParam.put("PS_HOSIL_CD", row1.get("hosilCd"));
   	                        updateParam.put("NYEONDO", row1.get("s_year"));
   	                        updateParam.put("GWAJEONG_GB", row1.get("s_gwajeongGb"));
   	                        updateParam.put("CHASU", row1.get("s_hunryeonChasu"));
   	                        updateParam.put("HAKBEON", hakbeon);

   	                        resultCount += commonDao.update(SQLNAMESPACE, "updateBeajeongps", updateParam);
   	                        hakbeonIndex++;
   	                    }
   	                }
   	            }
   	        }

   	        if (resultCount > 0) {
   	            resultMap.put("resultCode", "0");
   	            resultMap.put("resultMsg", "저장 되었습니다.");
   	        } else {
   	            resultMap.put("resultCode", "-1");
   	            resultMap.put("resultMsg", "저장에 실패하였습니다.");
   	        }

   	    } catch (Exception e) {
   	        log.error("updateBeajeongps error!", e);
   	        resultMap.put("resultCode", "-9999");
   	        resultMap.put("resultMsg", "오류가 발생했습니다.");
   	    }

   	    return resultMap;
   	}
   	
   	//배정취소
    public ReturnHashMap cancelBaejeongNn(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
			}
			
			 System.out.println("paramMapList1122ㅋㅋ : " + paramMapList);
			
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			
			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
			//paramMap.put("check", cnt > 0 ? 1 : 0);

			
			
			
			resultCount = commonDao.update(SQLNAMESPACE, "cancelBaejeongNn", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}

    //입실처리
    public ReturnHashMap insertBaejeongNn(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;

		try {
			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
			}
			
			 System.out.println("paramMapList1122ㅋㅋ : " + paramMapList);
			
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			
			//int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

			// check 값 추가 (cnt > 0 이면 1, 아니면 0)
			//paramMap.put("check", cnt > 0 ? 1 : 0);

			
			
			
			resultCount = commonDao.update(SQLNAMESPACE, "insertBaejeongNn", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}
    
    


}
