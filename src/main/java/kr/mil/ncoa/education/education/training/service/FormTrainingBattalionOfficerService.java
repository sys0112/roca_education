package kr.mil.ncoa.education.education.training.service;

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
@Service("educationFormTrainingBattalionOfficerService")
public class FormTrainingBattalionOfficerService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.education.training.formTrainingBattalionOfficer.";

	// 대대/중대 편성현황 가져오기
	public ReturnHashMap selectSituationList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSituationList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 사관후보생 편성현황 가져오기
	public ReturnHashMap selectCadetList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCadetList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 사관후보생 편성현황 저장
	public ReturnHashMap saveCadet(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveCadet", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveCadet error!");
		}

		return resultMap;
	}
	
	// 교육대대 편성여부 가져오기
	public ReturnHashMap checkExist(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "checkExist", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}

	// 후보생 교번 부여여부 가져오기
	public ReturnHashMap checkGrant(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "checkGrant", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}

	// 교번 일괄생성
	public ReturnHashMap batchGyobeon(ParamMap paramMap) {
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

			// 입교대상 후보생 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount1", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "입교대상 후보생이 없습니다.");
				return resultMap;
			}

			// 대대 편성여부 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "대대가 편성되지 않았습니다.");
				return resultMap;
			}

			// 교번 일괄생성
			resultCount = commonDao.update(SQLNAMESPACE, "batchGyobeon", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "교번생성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "교번생성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("batchGyobeon error!");
		}

		return resultMap;
	}
	
	// 대대 일괄변경
	public ReturnHashMap batchDaedae(List<Map<String, Object>> paramMapList) {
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
			
			// 대대 일괄변경 처리
			Map<String, Object> paramMap = new HashMap<String, Object>();
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "batchDaedae", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("batchDaedae error!");
		}

		return resultMap;
	}

	// 교육대대 훈련대상인원 가져오기(전국단위 팝업)
	public ReturnHashMap selectPersonList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPersonList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 전국단위 교육대대 편성(전국단위 팝업)
	public ReturnHashMap batchDaedaeAll(ParamMap paramMap) {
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

			// 입교대상 후보생 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount1", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "입교대상 후보생이 없습니다.");
				return resultMap;
			}

			// 확정된 성적 있는지 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount3", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 확정된 성적이 있습니다.");
				return resultMap;
			}

			// 대대 편성여부 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "대대가 편성되지 않았습니다.");
				return resultMap;
			}

			// 전국단위 교육대대 편성 처리
			resultCount = commonDao.update(SQLNAMESPACE, "batchDaedaeAll", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "일괄편성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "일괄편성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("batchDaedaeAll error!");
		}

		return resultMap;
	}
	
	// 편성현황 리스트 가져오기(권역/학군단 단위 팝업)
	public ReturnHashMap selectStatusList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectStatusList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 권역/학군단 단위 교육대대 편성(권역/학군단 단위 팝업)
	public ReturnHashMap batchDaedaeRntc(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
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

			// 입교대상 후보생 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount1", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "입교대상 후보생이 없습니다.");
				return resultMap;
			}

			// 확정된 성적 있는지 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount3", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 확정된 성적이 있습니다.");
				return resultMap;
			}

			// 대대 편성여부 체크
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount2", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "대대가 편성되지 않았습니다.");
				return resultMap;
			}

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
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "batchDaedaeRntc", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "일괄편성이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "일괄편성에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("batchDaedaeRntc error!");
		}

		return resultMap;
	}

	// 엑셀 저장용 데이터 가져오기
	public ReturnHashMap selectDataForExcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectDataForExcel", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}
