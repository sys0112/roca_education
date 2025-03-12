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
@Service("educationCreateTrainingScheduleService")
public class CreateTrainingScheduleService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.education.basicinfo.createTrainingSchedule.";

	// 훈련일정 리스트 가져오기
	public ReturnHashMap selectTrainingScheduleList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTrainingScheduleList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교관/훈육관 권한 리스트 가져오기
	public ReturnHashMap selectInstructorAuthList() {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectInstructorAuthList");

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 훈련일정 삭제
	public ReturnHashMap deleteTrainingSchedule(ParamMap paramMap) {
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
			
			// 훈련일정에 등록된 교육대상자 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "해당 훈련일정에 등록된 교육대상자가 있습니다.\n삭제할 수 없습니다.");
				return resultMap;
			}

			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteTrainingSchedule", paramMap);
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

	// 훈련일정 저장
	public ReturnHashMap saveTrainingSchedule(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveTrainingSchedule", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveTrainingSchedule error!");
		}

		return resultMap;
	}
	
	// 교관/훈육관 권한 부여
	public ReturnHashMap grantInstructorAuth(ParamMap paramMap) {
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
			
			// 권한 부여 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "grantInstructorAuth", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "권한부여 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "권한부여 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("grantInstructorAuth error!");
		}

		return resultMap;
	}

	// 교관/훈육관 권한 초기화
	public ReturnHashMap clearInstructorAuth(ParamMap paramMap) {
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
			
			// 권한 부여 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "clearInstructorAuth", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "권한 해제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "권한 해제 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("clearInstructorAuth error!");
		}

		return resultMap;
	}

}
