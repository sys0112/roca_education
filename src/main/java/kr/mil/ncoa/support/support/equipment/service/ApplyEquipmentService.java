package kr.mil.ncoa.support.support.equipment.service;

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
@Service("supportApplyEquipmentService")
public class ApplyEquipmentService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "support.support.equipment.applyEquipment.";

	// 교육장비/교보재 신청 리스트 가져오기
	public ReturnHashMap selectApplyEquipmentList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectApplyEquipmentList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교육장비/교보재 신청 상세 리스트 가져오기
	public ReturnHashMap selectApplyEquipmentDetailList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectApplyEquipmentDetailList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}

	// 교육장비/교보재 수령 및 반납 리스트 가져오기
	public ReturnHashMap selectApplyEquipmentInOutList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();
		
		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectApplyEquipmentInOutList", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 교육장비/교보재 신청서 정보 가져오기(popup)
	public ReturnHashMap selectApplyEquipmentInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectApplyEquipmentInfo", paramMap);

		resultMap.put("resultDetail", result);

		return resultMap;
	}
	
	// 교육장비/교보재 신청 상세정보 가져오기(popup)
	public ReturnHashMap selectApplyEquipmentDetailInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectApplyEquipmentDetailInfo", paramMap);

		resultMap.put("resultDetail", resultList);

		return resultMap;
	}
	
	// 교육장비/교보재 수령 정보 가져오기(popup)
	public ReturnHashMap selectReceiveInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectReceiveInfo", paramMap);

		resultMap.put("resultDetail", resultList);

		return resultMap;
	}
	
	// 교육장비/교보재 반납 정보 가져오기(popup)
	public ReturnHashMap selectReturnInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectReturnInfo", paramMap);

		resultMap.put("resultDetail", resultList);

		return resultMap;
	}
	
	// 교육장비/교보재 신청서 삭제
	public ReturnHashMap deleteApplyEquipment(ParamMap paramMap) {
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
			
			// 진행상태 확인
			String result = commonDao.selectOne(SQLNAMESPACE, "checkStatus", paramMap);
			if (!result.equals("01")) {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "결재가 진행중인 문서이므로 삭제할 수 없습니다.");
				return resultMap;
			}
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteApplyEquipment", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteApplyEquipment error!");
		}

		return resultMap;
	}

	// 교육장비/교보재 신청서 상세항목 삭제
	public ReturnHashMap deleteApplyEquipmentDetail(ParamMap paramMap) {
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
			
			// 삭제 처리
			resultCount = commonDao.delete(SQLNAMESPACE, "deleteApplyEquipmentDetail", paramMap);
			if (resultCount > -1) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "삭제 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "삭제에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("deleteApplyEquipmentDetail error!");
		}

		return resultMap;
	}

	// 교육장비/교보재 신청서 저장
	public ReturnHashMap saveApplyEquipment(ParamMap paramMap, List<Map<String, Object>> paramMapList) {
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

			for (int i = 0; i < paramMapList.size(); i++) {
				// 사용자 IP
				paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMapList.get(i).put("inputId", SessionUtil.getUserId());
				paramMapList.get(i).put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
				
				paramMapList.get(i).put("stat", paramMap.get("stat"));
				paramMapList.get(i).put("sincheongNo", paramMap.get("sincheongNo"));
				paramMapList.get(i).put("jakseongId", paramMap.get("jakseongId"));
				paramMapList.get(i).put("sayongStartDt", paramMap.get("sayongStartDt"));
				paramMapList.get(i).put("sayongStartTime", paramMap.get("sayongStartTime"));
				paramMapList.get(i).put("sayongEndDt", paramMap.get("sayongEndDt"));
				paramMapList.get(i).put("sayongEndTime", paramMap.get("sayongEndTime"));
				
				// 교육장비/교보재 중복신청 체크
				resultCount = commonDao.selectOne(SQLNAMESPACE, "checkCount", paramMapList.get(i));
				if (resultCount > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "이미 신청한 교육장비/교보재가 포함되어 있습니다. 기존 신청내역을 확인하십시오.");
					return resultMap;
				}
			}
			
			// 저장 처리
			paramMap.put("dataList", paramMapList);
			resultCount = commonDao.update(SQLNAMESPACE, "saveApplyEquipment", paramMap);
			if (resultCount > 0) {
				resultMap.put("resultCode", "0");
				resultMap.put("resultMsg" , "저장 되었습니다.");
			} else {
				resultMap.put("resultCode", "-1");
				resultMap.put("resultMsg" , "저장에 실패하였습니다.");
			}
		} catch (Exception e) {
			log.info("saveApplyEquipment error!");
		}

		return resultMap;
	}
}
