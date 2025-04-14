package kr.mil.ncoa.assessment.assessment.standard.service;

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
@Service("assessmentRegisterTaskService")
public class RegisterTaskService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.standard.registerTask.";
	
	// 평가과목 리스트 가져오기
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목별 과제 리스트 가져오기
	public ReturnHashMap selectGwajeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwajeList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 평가과목 저장
	public ReturnHashMap saveRegisterTask(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveRegisterTask", paramMap);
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
	
	// 평가과목별 과제 저장
	public ReturnHashMap saveGwaje(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveGwaje", paramMap);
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
	
	//  평가과목 삭제 
	public ReturnHashMap deleteRegisterTask(ParamMap paramMap) {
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
			
			// 과제 삭제 처리 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkGwajeCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "과제를 먼저 삭제한 후 처리하세요.");
				return resultMap;
			}
			
			// 세부과제 삭제 처리 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSebuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "세부과제를 먼저 삭제한 후 처리하세요.");
				return resultMap;
			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteRegisterTask", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
		}

		return resultMap;
	}
	
	//  평가과목별 과제 삭제
	public ReturnHashMap deleteGwaje(ParamMap paramMap) {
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
			
			// 세부과제 삭제 처리 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkSebuGwajeCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "세부과제를 먼저 삭제한 후 처리하세요.");
				return resultMap;
			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteGwaje", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
		}

		return resultMap;
	}
	//  평가 과목, 과제, 세부과제 복사
	public ReturnHashMap checkCopyRegisterTask(ParamMap paramMap) {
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
			
			// 기준 과정, 과제 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkGijunGaeseolGwamokCount", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , paramMap.get("s_gwajeongGbNm") + ", " + paramMap.get("s_chasu") + " 의 등록된 평가과목 및 과제가 없습니다.");
				return resultMap;
			}
			
			// 복사 과정, 과제 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCopyGaeseolGwamokCount", paramMap);
			System.out.println("리절트 : " + resultCount);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , paramMap.get("c_gwajeongGbNm") + ", " + paramMap.get("c_chasu") + " 의 등록된 평가과목 및 과제가 있습니다. \n 기존 자료를 삭제 후 생성하시겠습니까?");
				return resultMap;
			} else {
				resultMap.put("resultCode", "0");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
		}

		return resultMap;
	}
	//  평가 과목, 과제, 세부과제 복사
	public ReturnHashMap copyRegisterTask(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteCopyGwaje", paramMap);
			// 복사 처리
			resultCount = commonDao.update(SQLNAMESPACE, "CopyGwaje", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "복사 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "복사에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
			resultMap.put("resultCode", "-1");
			resultMap.put("resultMsg" , "복사에 실패하였습니다.");
		}

		return resultMap;
	}
}
