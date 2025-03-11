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
	        List<EgovMap> list = commonDao.selectList(NAMESPACE, "selectBusinessNoticeList", paramMap);
	        resultMap.put("resultList", list);
	        return resultMap;
	    }
	    
	    // 업무공지 등록
	    public ReturnHashMap insertBusinessNoticeMng(ParamMap paramMap) {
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
				resultCount = commonDao.insert(NAMESPACE, "insertBusinessNoticeMng", paramMap);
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
//	        ReturnHashMap resultMap = new ReturnHashMap();
//	        int resultCount = commonDao.insert(NAMESPACE, "insertBusinessNoticeMng", paramMap);
//	        resultMap.put("resultCode", resultCount > 0 ? "0" : "-1");
//	        resultMap.put("resultMsg", resultCount > 0 ? "저장 성공" : "저장 실패");
	        return resultMap;
	    }
	    
	    // 업무공지 수정
	    public ReturnHashMap updateBusinessNoticeMng(ParamMap paramMap) {
	        ReturnHashMap resultMap = new ReturnHashMap();
	        int resultCount = commonDao.update(NAMESPACE, "updateBusinessNoticeMng", paramMap);
	        resultMap.put("resultCode", resultCount > 0 ? "0" : "-1");
	        resultMap.put("resultMsg", resultCount > 0 ? "수정 성공" : "수정 실패");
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
	        int count = commonDao.selectOne(NAMESPACE, "checkEditPermission", paramMap);
	        return count > 0;
	    }
}
