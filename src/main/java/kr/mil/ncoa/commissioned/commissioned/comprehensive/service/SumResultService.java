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
@Service("commissionedSumResultService")
public class SumResultService {
	
	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.comprehensive.sumResult.";
	
	// 대대,학군단별 리스트 가져오기
	public ReturnHashMap selectSubjectList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubjectList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap checkHwakjeongCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImChasuCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"해당 임평차수는 이미 확정되었습니다.");
				return resultMap;
			}
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkGwamokCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"결과가 미등록된 평가과목이 존재합니다.");
				return resultMap;
			}
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkHwakjeongCount", paramMap);
			if (resultCount <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"미확정된 평가과목이 존재합니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,paramMap.get("s_year") + "년도 임관종합평가 최종결과를 확정하시겠습니까?");
				return resultMap;
			}
			
			
			
		} catch (Exception e) {
			log.info("checkHwakjeongCount error!");
		}

		return resultMap;
	}
	
	public ReturnHashMap updateHwakjeong(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 저장 처리 
			resultCount = commonDao.update(SQLNAMESPACE, "updateHwakjeong", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "확정이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "확정에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("updateHwakjeong error!");
		}

		return resultMap;
	}
	
	public ReturnHashMap checkCancelCount(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			paramMap.put("inputIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 임관종합평가 과목내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImChasuCount2", paramMap);
			if (resultCount <= 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" ,"해당 임평차수는 확정되지 않았습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" ,paramMap.get("s_year") + "년도 임관종합평가 최종결과를 취소하시겠습니까?");
				return resultMap;
			}
			
			
		} catch (Exception e) {
			log.info("checkCancelCount error!");
		}

		return resultMap;
	}
	
	public ReturnHashMap HwakjeongCalcel(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		try {
			
			// 저장 처리 
			resultCount = commonDao.update(SQLNAMESPACE, "updateHwakjeongCancel", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "확정취소가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "확정취소에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("HwakjeongCalcel error!");
		}

		return resultMap;
	}
}
