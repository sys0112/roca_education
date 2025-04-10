package kr.mil.ncoa.assessment.assessment.grade.service;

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
@Service("assessmentUpdateSeongjuckDateChangeService")
public class UpdateSeongjuckDateChangeService {

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "assessment.assessment.grade.assessmentUpdateSeongjuckDateChange.";
	
	
		public ReturnHashMap saveSeongjuckDateChange(ParamMap paramMap) {
			ReturnHashMap resultMap = new ReturnHashMap();
			
			try {
				// 사용자 IP
				paramMap.put("updateIp", EgovHttpRequestHelper.getRequestIp());
				// 사용자 ID
				paramMap.put("inputId", SessionUtil.getUserId());
				paramMap.put("updateId", SessionUtil.getUserId());
				// 수정 URI
				paramMap.put("updatePg", EgovHttpRequestHelper.getRequestURI());
				
				
			} catch (Exception e) {
				log.info("deleteAnnouncement error!");
			}
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "saveSeongjuckDateChange", paramMap);
	
			resultMap.put("resultList", resultList);
	
			return resultMap;
		}
		
	// 평가과목별 과제 저장 
		public ReturnHashMap saveSeongjuckDateChange2(List<Map<String, Object>> paramMapList) {
			ReturnHashMap resultMap = new ReturnHashMap();
			
			int resultCount = 0;

			try {
				for (int i = 0; i < paramMapList.size(); i++) {
					Map<String, Object> map = paramMapList.get(i);
					
					// 들어온 값 개별 출력
					System.out.println("📌 [index " + i + "] 전달된 값 확인:");
					System.out.println("psDaedae: " + map.get("psDaedae"));
					System.out.println("nyeondo: " + map.get("nyeondo"));
					System.out.println("gwajeongGb: " + map.get("gwajeongGb"));
					System.out.println("chasu: " + map.get("chasu"));
					System.out.println("gwamokCd: " + map.get("gwamokCd"));
					System.out.println("gwajeCd: " + map.get("gwajeCd"));
					System.out.println("sebuGwajeCd: " + map.get("sebuGwajeCd"));
					System.out.println("startDate: " + map.get("startDate"));
					System.out.println("endDate: " + map.get("endDate"));

					 // 사용자 정보 변수에 담기
			        String updateIp = EgovHttpRequestHelper.getRequestIp();
			        String userId = SessionUtil.getUserId();
			        String updatePg = EgovHttpRequestHelper.getRequestURI();

			        // map에 넣기
			        paramMapList.get(i).put("updateIp", updateIp);
			        paramMapList.get(i).put("inputId", userId);
			        paramMapList.get(i).put("updateId", userId);
			        paramMapList.get(i).put("updatePg", updatePg);
					
					
					System.out.println("updateIp: " + updateIp);
				    System.out.println("inputId: " + userId);
				    System.out.println("updateId: " + userId);
				    System.out.println("updatePg: " + updatePg);
				}
				
				// 저장 처리
				Map<String, Object> paramMap = new HashMap<String, Object>();
				paramMap.put("dataList", paramMapList);
				resultCount = commonDao.update(SQLNAMESPACE, "saveSeongjuckDateChange2", paramMapList.get(0));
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
