package kr.mil.ncoa.assessment.assessment.grade.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import egovframework.rte.fdl.security.userdetails.util.EgovUserDetailsHelper;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("assessmentObjectionMngInstructorService")
public class ObjectionMngInstructorService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.assessment.grade.objectionMngInstructor.";

	// LIST1 가져오기
	public ReturnHashMap selectObjectionMngInstructorList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

		} catch (Exception e) {
			log.info("deleteAnnouncement error!");
		}

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectObjectionMngInstructorList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	public ReturnHashMap selectObjectionMngInstructorDetailInfo(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

		} catch (Exception e) {
			log.info("deleteAnnouncement error!");
		}

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectObjectionMngInstructorDetailInfo", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}	

	public ReturnHashMap selectObjectionMngInstructorDetailInfoSE(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

		} catch (Exception e) {
			log.info("selectObjectionMngInstructorDetailInfoSE error!");
		}

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectObjectionMngInstructorDetailInfoSE", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}	
	
	public ReturnHashMap selectHwakjeongCountByGwamok(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		try {
			// 사용자 IP 및 정보 세팅
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

			// 단일 정수 값 조회 (COUNT)
			int count = (Integer) commonDao.selectOne(SQLNAMESPACE, "selectHwakjeongCountByGwamok", paramMap);
			resultMap.put("count", count);

		} catch (Exception e) {
			log.error("selectHwakjeongCountByGwamok error!", e);
			resultMap.put("resultCode", "-1");
			resultMap.put("resultMsg", "조회 중 오류가 발생했습니다.");
		}

		return resultMap;
	}	
	
	
	public ReturnHashMap saveObjectionMngInstructor01(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		try {
			// 사용자 IP 및 정보 세팅
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());

			// 단일 정수 값 조회 (COUNT)
			List<EgovMap> resultList = commonDao.selectOne(SQLNAMESPACE, "saveObjectionMngInstructor01", paramMap);
			resultMap.put("resultList", resultList);
			
			
			resultCount = commonDao.update(SQLNAMESPACE, "saveObjectionMngInstructor01", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");				
			}

		} catch (Exception e) {
			log.info("saveObjectionMngInstructor01 error!");
		}

		return resultMap;
	}	
	
}
