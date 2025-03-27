package kr.mil.ncoa.education.support.equipment.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("educationSubmitEquipmentMngService")
public class SubmitEquipmentMngService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "education.support.equipment.submitEquipmentMng.";

	// 일괄처리
	public ReturnHashMap saveBatch(ParamMap paramMap) {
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
			
			// 일괄 처리
			resultCount = commonDao.update(SQLNAMESPACE, "saveBatch", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "불출처리가 완료되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "불출처리에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveBatch error!");
		}

		return resultMap;
	}

}
