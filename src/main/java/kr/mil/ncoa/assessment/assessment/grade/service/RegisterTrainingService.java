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
@Service("assessmentRegisterTraining")
public class RegisterTrainingService {

    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.registerTraining.";

    public ReturnHashMap selectTrainingSubjectList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();

        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTrainingSubjectList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }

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

    public ReturnHashMap selectBajeomList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();

        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBajeomList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }

    public ReturnHashMap selectGradeList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();

        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectGradeList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }

    public ReturnHashMap selectStandardList(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();

        List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectStandardList", paramMap);

        resultMap.put("resultList", resultList);

        return resultMap;
    }
}
