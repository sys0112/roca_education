package kr.mil.ncoa.assessment.cadet.grade.service;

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
@Service("assessmentComprehensiveMngService")
public class ComprehensiveMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "assessment.cadet.grade.comprehensiveMng.";

	// 대분류 리스트 가져오기
	public ReturnHashMap selectCodeList(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCodeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 소분류 리스트 가져오기
	public ReturnHashMap selectCodeList2(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCodeList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 소분류 리스트 가져오기
	public ReturnHashMap selectCodeList3(ParamMap paramMap) {
		System.out.println("selectSubmitList3service???//" + paramMap);
		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCodeList3", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과목선택 리스트 가져오기
	public ReturnHashMap selectGwamokList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwamokList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 훈련명 선택 리스트 가져오기
	public ReturnHashMap selectSebuGwajeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSebuGwajeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 훈련명 선택 리스트 가져오기
	public ReturnHashMap daesangjaCheck(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "daesangjaCheck", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 대분류코드 삭제
	public ReturnHashMap deleteCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteCode", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteCode error!");
		}

		return resultMap;
	}

	// 대분류코드 저장
	public ReturnHashMap saveCode(List<Map<String, Object>> paramMapList) {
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
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveCode", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveCode error!");
		}

		return resultMap;
	}

	// 소분류코드 삭제
	public ReturnHashMap deleteDetailCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteDetailCode", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteDetailCode error!");
		}

		return resultMap;
	}

	// 소분류코드 저장
	public ReturnHashMap saveDetailCode(List<Map<String, Object>> paramMapList) {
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
			
			// 저장 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveDetailCode", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveDetailCode error!");
		}

		return resultMap;
	}
	
	// 대상자 제출 가져오기
	public ReturnHashMap imgwanJechul(ParamMap paramMap) {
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
	        
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "ipChasuMCheck", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "해당 임평차수는 이미 확정되었습니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "ipDaesangMCheck", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "이미 임관종합평가 대상자가 확정되었습니다.");
				return resultMap;
			}

	        
			//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);
	        

			commonDao.delete(SQLNAMESPACE, "deletegIpDaesangM", paramMap);
			
			// 전송 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "insertgIpDaesangM", paramMap);
			
			
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "과목성적 집계가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "제출에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
		}

		return resultMap;
	}
	
	// 대상자 확정 가져오기
	public ReturnHashMap addHwakJeong1(ParamMap paramMap) {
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
	        
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "hwakJeongCheck1", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "임관종합평가 대상자가 없습니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "hwakJeongCheck2", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "미확정된 내역이 없습니다.");
				return resultMap;
			}
	
	        
			//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);
	
	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);
	        
	
			commonDao.update(SQLNAMESPACE, "hwakJeongChange", paramMap);
			
			// 전송 처리
			resultCount = commonDao.insert(SQLNAMESPACE, "hwakJeongInsert", paramMap);
			
			
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "확정이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "확정에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			throw new RuntimeException("확정 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
		}
	
		return resultMap;
	}
	
	// 대상자 제출 가져오기
	public ReturnHashMap deleteHwakJeong1(ParamMap paramMap) {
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
	        
			// ---------------------- 조건 1: 확정 취소 여부 확인 ----------------------
			int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "deleteHwakJeongCheck1", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "임관종합평가 대상자가 없습니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 2: 확정 취소 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "deleteHwakJeongCheck2", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "확정된 내역이 없습니다.");
				return resultMap;
			}
			
			// ---------------------- 조건 3: 확정취소 여부 확인 ----------------------
			cnt = (int) commonDao.selectOne(SQLNAMESPACE, "deleteHwakJeongCheck3", paramMap);
			if (cnt > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg", "이미 임관종합평가 결과가 입력되었습니다.");
				return resultMap;
			}
	
	        
			//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);
	
	        // ParamMap에 값 추가
	        paramMap.put("updateIp", updateIp);
	        paramMap.put("inputId", inputId);
	        paramMap.put("updateId", updateId);
	        paramMap.put("updatePg", updatePg);
	        
	
			commonDao.update(SQLNAMESPACE, "deleteHwakJeongChange", paramMap);
			
			// 전송 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteHwakJeongUpdate", paramMap);
			
			
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "확정취소가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "확정취소에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("insertAnnouncement error!");
			throw new RuntimeException("확정 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
		}
	
		return resultMap;
	}
}
