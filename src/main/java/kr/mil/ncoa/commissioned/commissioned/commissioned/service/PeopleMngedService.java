package kr.mil.ncoa.commissioned.commissioned.commissioned.service;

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
@Service("commissionedPeopleMngedService")
public class PeopleMngedService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.commissioned.peopleMng.";
	
	// 임관 대상자 리스트 가져오기
	public ReturnHashMap selectImgwanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		//토달 개수와 점수 체크
		List<EgovMap> resultCountList = commonDao.selectList(SQLNAMESPACE, "selectImgwanCountAndAvg", paramMap);
		EgovMap countAndAvgMap = resultCountList.get(0);
		
		paramMap.put("totCnt", countAndAvgMap.get("vTotCnt"));
	    paramMap.put("totJeomsu", countAndAvgMap.get("vTotJeomsu"));
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectImgwanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

}
