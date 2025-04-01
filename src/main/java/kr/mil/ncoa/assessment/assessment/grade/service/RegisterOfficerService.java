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
@Service("RegisterOfficerService")
public class RegisterOfficerService {

    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.registerOfficer";

    // public ReturnHashMap selectPyeonggaMethod(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPyeonggaMethod", paramMap);
    //     resultMap.put("resultList", resultList);
    //     return resultMap;
    // }

    // public ReturnHashMap selectGwajeTeukseong(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGwajeTeukseong", paramMap);
    //     resultMap.put("resultList", resultList);
    //     return resultMap;
    // }

    // public ReturnHashMap selectInputMethod(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectInputMethod", paramMap);
    //     resultMap.put("resultList", resultList);
    //     return resultMap;
    // }

    // public ReturnHashMap selectGamjeomType(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGamjeomType", paramMap);
    //         resultMap.put("resultList", resultList);
    //         return resultMap;
    // }


    // public ReturnHashMap selectPyeonggaGb(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPyeonggaGb", paramMap);
    //     resultMap.put("resultList", resultList);
    //     return resultMap;
    // }
}
