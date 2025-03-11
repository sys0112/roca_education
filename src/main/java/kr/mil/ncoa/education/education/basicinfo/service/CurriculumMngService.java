package kr.mil.ncoa.education.education.basicinfo.service;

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
@Service("educationCurriculumMngService")
public class CurriculumMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.education.basicinfo.curriculumMng.";

	// 과정별 교육과목 및 배점 리스트 가져오기
	public ReturnHashMap selectCurriculumList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCurriculumList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 과정별 교육과목 및 배점 삭제
	public ReturnHashMap deleteCurriculum(ParamMap paramMap) {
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
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteCurriculum", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteCurriculum error!");
		}

		return resultMap;
	}

	// 과정별 교육과목 및 배점 저장
	public ReturnHashMap saveCurriculum(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveCurriculum", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveCurriculum error!");
		}

		return resultMap;
	}
	
	// 과정별 교육과목 및 배점 복사
	public ReturnHashMap copyCurriculum(ParamMap paramMap) {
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

			// 복사원본 존재하는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCopySource", paramMap);
			if (resultCount == 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "등록된 " + paramMap.get("s_gwajeongGbNm") + " " + paramMap.get("s_gisu") + "기수의 시간편성 및 배점이 없습니다.");
				return resultMap;
			}

			// 복사대상 존재하는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCopyTarget", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "등록된 " + paramMap.get("c_gwajeongGbNm") + " " + paramMap.get("c_gisu") + "기수의 등록된 시간편성 및 배점이 있습니다.");
				return resultMap;
			}

			resultCount = commonDao.insert(SQLNAMESPACE, "copyCurriculum", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "복사 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "복사에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("copyCurriculum error!");
		}
			
		return resultMap;
	}

}
