package kr.mil.ncoa.assessment.cadet.grade.service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import egovframework.rte.fdl.security.userdetails.util.EgovUserDetailsHelper;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.util.EgovHttpRequestHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.util.SessionUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("assessmentSubmitService")
public class SubmitService {
	
	@Autowired
	private CommonDao commonDao;
	
	private final String SQLNAMESPACE = "assessment.cadet.grade.submit.";
	
	// selectVChk 가져오기
		public ReturnHashMap selectVChk(ParamMap paramMap) {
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
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectVChk", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		
		// selectVChk 가져오기
		public ReturnHashMap procD(ParamMap paramMap) {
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
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "procD", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
	
		// LIST1 가져오기
		public ReturnHashMap selectSubmitList(ParamMap paramMap) {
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
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubmitList", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		

		// LIST2 가져오기
		public ReturnHashMap selectSubmitList2(ParamMap paramMap) {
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
			paramMap.put("nyeondo", paramMap.get("item[nyeondo]"));
			paramMap.put("chasu", paramMap.get("item[chasu]"));
			paramMap.put("gwajeongGb", paramMap.get("item[gwajeongGb]"));
			paramMap.put("gwamokCd", paramMap.get("item[gwamokCd]"));
			//paramMap.put("nyeondo", paramMap.get("item[nyeondo]"));
			
			System.out.println("selectSubmitList2service???" + paramMap);
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubmitList2", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}
		
		
		
		// LIST3 가져오기
		public ReturnHashMap selectSubmitList3(ParamMap paramMap) {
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
			
			paramMap.put("nyeondo", paramMap.get("item[nyeondo]"));
			paramMap.put("chasu", paramMap.get("item[chasu]"));
			paramMap.put("gwajeongGb", paramMap.get("item[gwajeongGb]"));
			paramMap.put("gwamokCd", paramMap.get("item[gwamokCd]"));
			
			List<EgovMap> resultList = commonDao.selectList(SQLNAMESPACE, "selectSubmitList3", paramMap);

			resultMap.put("resultList", resultList);

			return resultMap;
		}

		// fnJipgye 가져오기
		public ReturnHashMap fnJipgye(ParamMap paramMap) {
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

		        
				//System.out.println("📦 sendRegisterSubject paramMap2: " + paramMap);

		        // ParamMap에 값 추가
		        paramMap.put("updateIp", updateIp);
		        paramMap.put("inputId", inputId);
		        paramMap.put("updateId", updateId);
		        paramMap.put("updatePg", updatePg);
		        
		        paramMap.put("nyeondo", paramMap.get("item[nyeondo]"));
				paramMap.put("chasu", paramMap.get("item[chasu]"));
				paramMap.put("gwajeongGb", paramMap.get("item[gwajeongGb]"));
				paramMap.put("gwamokCd", paramMap.get("item[gwamokCd]"));
				
				// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
				int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectAlreadySubmittedCount", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "이미 최종제출된 내역이 있습니다.");
					return resultMap;
				}
				
				// ---------------------- 조건 1: 최종제출 여부 확인 ----------------------
				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectAlreadyJipgeaCount", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "이미 성적집계된 내역이 있습니다.\\n삭제 후 재집계하시겠습니까?");
				}
				/*
				// ---------------------- 조건 2: 수강내역 확인 ----------------------
				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectSugangMn", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "수강중인 후보생이 없습니다.");
					return resultMap;
				}
				
				// ---------------------- 조건 3: 정정내역 확인 ----------------------
				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectJeongJeong1", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "성적이 제출되지 않은 과제가 있습니다.");
					return resultMap;
				}
				
				// ---------------------- 조건 4: 정정내역 확인 ----------------------
				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectJeongJeong2", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "성적 미확인 사관후보생이 존재합니다.");
					return resultMap;
				}
				
				// ---------------------- 조건 5: 정정내역 확인 ----------------------
				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectJeongJeong3", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "성적 이의제기가 처리되지 않은 내역이 있습니다.");
					return resultMap;
				}
				
				*/
				
				commonDao.delete(SQLNAMESPACE, "deleteJipgye", paramMap);
				
				// 전송 처리
				resultCount = commonDao.insert(SQLNAMESPACE, "fnJipgye", paramMap);
				
				
				if (resultCount > -1) {
					resultMap.put("resultCode", "0");
					resultMap.put("resultMsg" , "과목성적 집계가 완료되었습니다.");
				} else {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "제출에 실패하였습니다.");
				}
			} catch (Exception e) {
				log.info("insertAnnouncement error!");
				throw new RuntimeException("fnJipgye 처리 중 오류 발생", e); // 트랜잭션 롤백 유도
			}

			return resultMap;
		}
		
		
		// 최종제출
		public ReturnHashMap fnJaechul(ParamMap paramMap) {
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

		        
				System.out.println("fnJaechul: " + paramMap);

		        // ParamMap에 값 추가
		        paramMap.put("updateIp", updateIp);
		        paramMap.put("inputId", inputId);
		        paramMap.put("updateId", updateId);
		        paramMap.put("updatePg", updatePg);
		        
		        paramMap.put("nyeondo", paramMap.get("item1[nyeondo]"));
				paramMap.put("chasu", paramMap.get("item1[chasu]"));
				paramMap.put("gwajeongGb", paramMap.get("item1[gwajeongGb]"));
				paramMap.put("gwamokCd", paramMap.get("item1[gwamokCd]"));
				
				// ---------------------- 조건 1: 성적 집계 내역 존재 확인 ----------------------
				int cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectJipgyeTarget", paramMap);
				if (cnt <= 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "성적집계 내역이 없습니다.\n집계 후 처리하세요.");
					return resultMap;
				}

				// ---------------------- 조건 2: 최종제출 여부 확인 ----------------------
				cnt = (int) commonDao.selectOne(SQLNAMESPACE, "selectAlreadySubmittedCount", paramMap);
				if (cnt > 0) {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg", "이미 최종제출된 내역이 있습니다.");
					return resultMap;
				}
				
				// 전송 처리
				resultCount = commonDao.update(SQLNAMESPACE, "fnJaechul", paramMap);
				if (resultCount > -1) {
					resultMap.put("resultCode", "0");
					resultMap.put("resultMsg" , "최종제출이 처리되었습니다");
				} else {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "제출에 실패하였습니다.");
				}
			} catch (Exception e) {
				log.info("insertAnnouncement error!");
			}

			return resultMap;
		}
				
}
