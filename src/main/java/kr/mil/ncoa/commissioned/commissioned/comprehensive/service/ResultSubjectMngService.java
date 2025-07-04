package kr.mil.ncoa.commissioned.commissioned.comprehensive.service;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.util.HtmlUtils;

import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.util.FileHelper;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.util.StringUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("commissionedResultSubjectMngService")
public class ResultSubjectMngService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.resultSubjectMng.";
	
	//
	public ReturnHashMap selectHangmokCdList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHangmokCdList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 대대,학군단별 리스트 가져오기 
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 과목별 교육생 리스트 가져오기 
	public ReturnHashMap selectPyeonggaList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPyeonggaList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectPyeonggaResultList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectPyeonggaResultList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
}
