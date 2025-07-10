package kr.mil.ncoa.commissioned.commissioned.commissioner.service;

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
@Service("commissionedAppointmentProcessingService")
public class AppointmentProcessingService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "commissioned.commissioned.commissioner.appointmentProcessing.";

	public ReturnHashMap selectHakgundanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakgundanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	public ReturnHashMap selectImgwanList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectImgwanList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	//  수료처리 전 체크 
	public ReturnHashMap checkImgwan(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 이관된 자료가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkImResultCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "이미 임관결과가 반영되었습니다.");
				return resultMap;
			}
			
			// 이관된 자료가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkGunbeonCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "군번이 부여되지 않았습니다. 군번 부여 후 처리하세요.");
				return resultMap;
			}
			
			// 이관된 자료가 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkByeonggwaCount", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "병과가 선택되지 않은 후보생이 있습니다.");
				return resultMap;
			}
			
			// 작성된 병과신청 내역이 있는지 확인
			resultCount = commonDao.selectOne(SQLNAMESPACE, "checkGyeolgwaCount", paramMap);
			
			if (resultCount > 0) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관결과가 반영되지 않은 후보생이 있습니다.");
				return resultMap;
			} else {
				resultMap.put("resultCode", "1");
				resultMap.put("resultMsg" , paramMap.get("s_year") + "년도"  + paramMap.get("gwajeongGbNm") + " 과정 임관결과를 반영하시겠습니까?");
				return resultMap;
			}
			
		} catch (Exception e) {
			log.info("checkImgwan error!" + e);
		}

		return resultMap;
	}
	
	//  수료처리
	public ReturnHashMap saveImgwan(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		int resultCount = 0;
		
		try {
			// 사용자 IP
			paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
			// 사용자 ID
			paramMap.put("inputId", SessionUtil.getUserId());
			paramMap.put("updateId", SessionUtil.getUserId());
			// 수정 URI
			paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
			
			// 부서코드
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBuseoCd", paramMap);
			paramMap.put("buseoCd", resultList.get(0).get("buseoCd"));
			String sDate = paramMap.getAsString("s_date").replaceAll("-", "");
			paramMap.put("s_date", sDate);
			// 학적부 반영
			resultCount = commonDao.update(SQLNAMESPACE, "updateImgwan", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "임관결과를 반영이 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "임관결과를 반영에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveImgwan error!");
		}

		return resultMap;
	}
}
