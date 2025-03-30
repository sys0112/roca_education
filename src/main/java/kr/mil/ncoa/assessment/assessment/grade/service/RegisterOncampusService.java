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
@Service("RegisterOncampusService")
public class RegisterOncampusService {

    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.";

    // // 세부과제 리스트 가져오기
    // public ReturnHashMap selectSubjectDetailList(ParamMap paramMap) {
    //     ReturnHashMap resultMap = new ReturnHashMap();
    //     List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectDetailList", paramMap);
    //     resultMap.put("resultList", resultList);
    //     return resultMap;
    // }
    // 권역구분 목록 조회
    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus/selectGunyeokList.do")
    public ReturnHashMap selectGunyeokList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGunyeokList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }

    // 학군단 목록 조회
    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus/selectHakgundanList.do")
    public ReturnHashMap selectHakgundanList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakgundanList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }

    // 분리학군단 목록 조회
    @RequestMapping(value = "/assessment/assessment/standard/registerChecklist/selectSubjectDetailList.do")
    public ReturnHashMap selectBunriHakgundanList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBunriHakgundanList", paramMap);
        resultMap.put("resultList", resultList);
        return resultMap;
    }
}
