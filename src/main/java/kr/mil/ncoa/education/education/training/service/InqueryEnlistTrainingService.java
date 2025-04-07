package kr.mil.ncoa.education.education.training.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Service("educationInqueryEnlistTrainingService")
public class InqueryEnlistTrainingService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.education.training.inqueryEnlistTraining.";

	// 훈련일정별 인원 집계 가져오기
	public ReturnHashMap selectTotalList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTotalList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 후보생 리스트 가져오기
	public ReturnHashMap selectTrainingList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectTrainingList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

}
