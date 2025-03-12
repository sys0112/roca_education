package kr.mil.ncoa.supervisor.common.common.service;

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
@Service("supervisorBusinessNoticeMngService")
public class BusinessNoticeMngService {
	
	 @Autowired
	    private CommonDao commonDao;

	    private final String NAMESPACE = "supervisor.common.common.businessNoticeMng.";

	    // 업무공지 리스트 가져오기
	    public ReturnHashMap selectBusinessNoticeMngList(ParamMap paramMap) {
	        ReturnHashMap resultMap = new ReturnHashMap();
	        String startDt = paramMap.getAsString("startDt").replaceAll("-", "");
			String endDt = paramMap.getAsString("endDt").replaceAll("-", "");
			// startDt String 형태 변환
			paramMap.put("startDt", startDt);
			// endDt String 형태 변환
			paramMap.put("endDt", endDt);
			
	        
	        List<EgovMap> list = commonDao.selectList(NAMESPACE, "selectBusinessNoticeMngList", paramMap);
	        resultMap.put("resultList", list);
	        return resultMap;
	    }
	    
	    // 업무공지 저장
	    public ReturnHashMap saveBusinessNoticeMng(List<Map<String, Object>> paramMapList) {
	    	ReturnHashMap resultMap = new ReturnHashMap();
			
			int resultCount = 0;
			try {				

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
				resultCount = commonDao.update(NAMESPACE, "saveBusinessNoticeMng", paramMap);
				if (resultCount > -1) {
					resultMap.put("resultCode", "0");
					resultMap.put("resultMsg" , "등록 되었습니다.");
				} else {
					resultMap.put("resultCode", "-1");
					resultMap.put("resultMsg" , "등록에 실패하였습니다.");
				}
			} catch (Exception e) {
				log.info("insertAnnouncement error!");
			}

	        return resultMap;
	    }
	    
	    // 업무공지 삭제
	    public ReturnHashMap deleteBusinessNoticeMng(ParamMap paramMap) {
	        ReturnHashMap resultMap = new ReturnHashMap();
	        int resultCount = commonDao.delete(NAMESPACE, "deleteBusinessNoticeMng", paramMap);
	        resultMap.put("resultCode", resultCount > 0 ? "0" : "-1");
	        resultMap.put("resultMsg", resultCount > 0 ? "삭제 되었습니다." : "삭제에 실패했습니다.");
	        return resultMap;
	    }
	    
	    // 수정 및 삭제 권한 체크
	    public boolean hasEditPermission(ParamMap paramMap) {
	    	paramMap.put("inputId", SessionUtil.getUserId());
	    	System.out.println("paramMap : " + paramMap.getMap());
	        int count = commonDao.selectOne(NAMESPACE, "checkEditPermission", paramMap);
	        return count > 0;
	    }
}
