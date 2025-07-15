package kr.mil.ncoa.reserve.trainee.personal.service;

import java.util.ArrayList;
import java.util.HashMap;


import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("reserveInfoService")
public class InfoService {
	
		@Autowired
		private CommonDao commonDao;
		
		@Resource(name = "EgovFileMngUtil")
		private EgovFileMngUtil fileUtil;
	
		private final String SQLNAMESPACE = "reserve.trainee.personal.info.";

	
		// 학적 팝업 리스트 가져오기
		public ReturnHashMap selectHakjeokPopup(ParamMap paramMap) {

			ReturnHashMap resultMap = new ReturnHashMap();

			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakjeokList", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		
		// 학적 리스트1 가져오기
		public ReturnHashMap selectHakjeokList1(ParamMap paramMap) {
			
			System.out.println("qwqw paramMap2: " + paramMap);

			ReturnHashMap resultMap = new ReturnHashMap();

			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakjeokList1", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		
		// 학적 리스트2 가져오기
		public ReturnHashMap selectHakjeokList2(ParamMap paramMap) {
			
			System.out.println("qwqw paramMap2: " + paramMap);

			ReturnHashMap resultMap = new ReturnHashMap();

			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakjeokList2", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		
		// 학적 리스트3 가져오기
		public ReturnHashMap selectHakjeokList3(ParamMap paramMap) {
			


			ReturnHashMap resultMap = new ReturnHashMap();

			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectHakjeokList3", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		
	   //학적 수정
	   public ReturnHashMap savetHakjeok(List<Map<String, Object>> paramMapList) {
			ReturnHashMap resultMap = new ReturnHashMap();
			
			int resultCount = 0;

			try {
				System.out.println("qwqw paramMap2: " + paramMapList);
				for (int i = 0; i < paramMapList.size(); i++) {
					// 사용자 IP
					paramMapList.get(i).put("updateIp", EgovHttpRequestHelper.getRequestIp());
					// 사용자 ID
					paramMapList.get(i).put("inputId", SessionUtil.getUserId());
					paramMapList.get(i).put("updateId", SessionUtil.getUserId());
					// 수정 URI
					paramMapList.get(i).put("updatePg", EgovHttpRequestHelper.getRequestURI());
				}
				
				
				
				// 저장 처리
				Map<String, Object> paramMap = new HashMap<String, Object>();
				paramMap.put("dataList", paramMapList);
				
				int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "sinsangCntCheck", paramMap);

				// check 값 추가 (cnt > 0 이면 1, 아니면 0)
				paramMap.put("check", cnt > 0 ? 1 : 0);

				
				System.out.println("qwqw paramMap4: " + paramMap);
				
				resultCount = commonDao.update(SQLNAMESPACE, "savetHakjeok", paramMap);
				if (resultCount > 0) {
					resultMap.put("resultCode", "0");
					resultMap.put("resultMsg" , "저장 되었습니다.");
				} else {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "저장에 실패하였습니다.");
				}
			} catch (Exception e) {
				log.info("saveRegisterTask error!");
			}

			return resultMap;
		}

}
