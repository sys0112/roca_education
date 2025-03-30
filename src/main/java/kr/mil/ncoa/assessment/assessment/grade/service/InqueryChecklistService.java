// package kr.mil.ncoa.assessment.assessment.grade.service;

// import java.util.List;

// import org.springframework.beans.factory.annotation.Autowired;
// import org.springframework.stereotype.Service;

// import egovframework.rte.psl.dataaccess.util.EgovMap;
// import kr.mil.ncoa.common.dao.CommonDao;
// import kr.mil.ncoa.common.vo.ParamMap;
// import kr.mil.ncoa.common.vo.ReturnHashMap;

// @Service("assessmentGradeInqueryChecklistService")
// public class InqueryChecklistService {

// 	@Autowired
// 	private CommonDao commonDao;

// 	private final String SQLNAMESPACE = "assessment.assessment.grade.inqueryChecklist.";

// 	// 과정별 평가과목 리스트 가져오기
// 	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
// 		ReturnHashMap resultMap = new ReturnHashMap();
		
// 		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

// 		resultMap.put("resultList", resultList);

// 		return resultMap;
// 	}

// 	// 세부과제 리스트 가져오기
// 	public ReturnHashMap selectSubjectDetailList(ParamMap paramMap) {
// 		ReturnHashMap resultMap = new ReturnHashMap();
		
// 		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectDetailList", paramMap);

// 		resultMap.put("resultList", resultList);

// 		return resultMap;
// 	}
// }
