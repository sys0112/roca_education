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
@Service("assessmentRegisterTraining")
public class RegisterTrainingService {

    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.registerTraining.";
    // 
    public ReturnHashMap selectSubjectList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
    
    public ReturnHashMap selectRankList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRankList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
    
    public ReturnHashMap selectFormData(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectFormData", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
    
    public ReturnHashMap selectJeomsuList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectJeomsuList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
    
    public ReturnHashMap selectRankValueList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectRankValueList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
    // 
    public ReturnHashMap saveJeomsu(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "saveJeomsu", paramMap);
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
    
    public ReturnHashMap deleteJeomsu(List<Map<String, Object>> paramMapList) {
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
			resultCount = commonDao.update(SQLNAMESPACE, "deleteJeomsu", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveRegisterTask error!");
		}

		return resultMap;
	}
    
    public ReturnHashMap checkCnt(ParamMap paramMap) {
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
			resultCount = commonDao.selectOne(SQLNAMESPACE, "selectCtn", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "성적이 미입력된 후보생이 있습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , "성적을 제출하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
		}

		return resultMap;
	}
    
    public ReturnHashMap JeomsuJechul(ParamMap paramMap) {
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
			
			String s_sdate = paramMap.getAsString("s_sdate").replaceAll("-", "");
			paramMap.put("s_sdate", s_sdate);
			String s_edate = paramMap.getAsString("s_edate").replaceAll("-", "");
			paramMap.put("s_edate", s_edate);
			// 복사 처리
			resultCount = commonDao.update(SQLNAMESPACE, "JeomsuJechul", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "성적제출이 완료되었습니다");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다");
			}
		} catch (Exception e) {
			log.info("deleteTrainingSchedule error!");
			resultMap.put("resultCode", "-1");
			resultMap.put("resultMsg" , "저장에 실패하였습니다");
		}

		return resultMap;
	}
    //
    public ReturnHashMap selectBaejeomBiyulList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejeomBiyulList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
}
