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
@Service("assessmentInqueryIndivisualService")
public class InqueryIndivisualService {

    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.";

    // public ReturnHashMap selectGwajeongUp(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwajeongUp", paramMap);
    //     resultMap.put("resultList", resultList);
    //     return resultMap;
    // }

    public ReturnHashMap selectCandidatorList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectCandidatorList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }
}
