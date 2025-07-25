package kr.mil.ncoa.reserve.supervisor.support.service;

import java.util.ArrayList;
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
@Service("reserveFormroomService")
public class FormroomService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "reserve.supervisor.support.formroom.";
	
	// 숙소편성 셀렉트 리스트 가져오기  
	public ReturnHashMap selectList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectBaejgList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejgList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 배정처리 리스트1 가져오기  
	public ReturnHashMap selectBaejgList2(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectBaejgList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
		
	// 숙소편성 셀렉트 폼 리스트 가져오기  
	public ReturnHashMap selectForm1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectForm1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 폼 리스트 가져오기  
	public ReturnHashMap selectFormData(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectFormData", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 리스트1 가져오기  
	public ReturnHashMap selectSincheongList1(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);
		
		System.out.println("paramMap11221: " + paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSincheongList1", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// 숙소편성 셀렉트 모달 리스트1 가져오기  
	public ReturnHashMap selectSincheongList2(ParamMap paramMap) {
		log.debug("selectPsBanList() paramMap: {}", paramMap);
		
		System.out.println("paramMap11221: " + paramMap);

		ReturnHashMap resultMap = new ReturnHashMap();

		List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSincheongList2", paramMap);

		resultMap.put("resultList", resultList);

		return resultMap;
	}
	
	// hwakjeongYogm1 가져오기
  	public ReturnHashMap updateCancelBea(ParamMap paramMap) {
  		ReturnHashMap resultMap = new ReturnHashMap();
  		
  		int resultCount = 0;
  		
  		try {
  			// 사용자 IP
  			String updateIp = EgovHttpRequestHelper.getRequestIp();
  	        // 사용자 ID
  	        String inputId = SessionUtil.getUserId();
  	        String updateId = SessionUtil.getUserId();
  	        // 수정 URI
  	        String updatePg = EgovHttpRequestHelper.getRequestURI();

  	        
  			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

  	        // ParamMap에 값 추가
  	        paramMap.put("updateIp", updateIp);
  	        paramMap.put("inputId", inputId);
  	        paramMap.put("updateId", updateId);
  	        paramMap.put("updatePg", updatePg);


  			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
			/*
			 * int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend1", paramMap); if
			 * (cnt == 0) { resultMap.put("resultCode", "-1"); resultMap.put("resultMsg",
			 * "요금산정된 내역이 없습니다."); return resultMap; }
			 */
  			

  			// 전송 처리
  			resultCount = commonDao.update(SQLNAMESPACE, "updateCancelBea", paramMap);
  			
  			
  			if (resultCount > -1) {
  				resultMap.put("resultCode", "0");
  				resultMap.put("resultMsg" , "배정취소가  완료되었습니다");
  			} else {
  				resultMap.put("resultCode", "-1");
  				resultMap.put("resultMsg" , "배정취소에 실패하였습니다");
  			}
  		} catch (Exception e) {
  			log.info("insertAnnouncement error!");
  			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
  		}

  		return resultMap;
  	}
  	
 // hwakjeongYogm1 가져오기
   	public ReturnHashMap updateBea(ParamMap paramMap) {
   		ReturnHashMap resultMap = new ReturnHashMap();
   		
   		int resultCount = 0;
   		
   		try {
   			// 사용자 IP
   			String updateIp = EgovHttpRequestHelper.getRequestIp();
   	        // 사용자 ID
   	        String inputId = SessionUtil.getUserId();
   	        String updateId = SessionUtil.getUserId();
   	        // 수정 URI
   	        String updatePg = EgovHttpRequestHelper.getRequestURI();

   	        
   			System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

   	        // ParamMap에 값 추가
   	        paramMap.put("updateIp", updateIp);
   	        paramMap.put("inputId", inputId);
   	        paramMap.put("updateId", updateId);
   	        paramMap.put("updatePg", updatePg);


   			// ---------------------- 조건 1: 요금제출 여부 확인 ----------------------
 			/*
 			 * int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "checkend1", paramMap); if
 			 * (cnt == 0) { resultMap.put("resultCode", "-1"); resultMap.put("resultMsg",
 			 * "요금산정된 내역이 없습니다."); return resultMap; }
 			 */
   			

   			// 전송 처리
   			resultCount = commonDao.update(SQLNAMESPACE, "updateBea", paramMap);
   			
   			
   			if (resultCount > -1) {
   				resultMap.put("resultCode", "0");
   				resultMap.put("resultMsg" , "배정이  완료되었습니다");
   			} else {
   				resultMap.put("resultCode", "-1");
   				resultMap.put("resultMsg" , "배정에 실패하였습니다");
   			}
   		} catch (Exception e) {
   			log.info("insertAnnouncement error!");
   			throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
   		}

   		return resultMap;
   	}


}
