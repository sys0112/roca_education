package kr.mil.ncoa.assessment.assessment.grade.service;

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
@Service("assessmentRegisterOncampusService")
public class RegisterOncampusService {

    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.registerOncampus";

    // 권역구분 목록 조회
    public ReturnHashMap selectGunyeokList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGunyeokList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }

    // 학군단 목록 조회
    public ReturnHashMap selectHakgundanList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakgundanList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }
    
    public ReturnHashMap selectCandidatorList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCandidatorList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }
}
