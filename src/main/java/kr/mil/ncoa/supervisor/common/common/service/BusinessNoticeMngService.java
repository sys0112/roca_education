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

	    public ReturnHashMap selectBusinessNoticeMngList(ParamMap paramMap) {
	        ReturnHashMap resultMap = new ReturnHashMap();
	        List<EgovMap> list = commonDao.selectList(NAMESPACE, "selectBusinessNoticeList", paramMap);
	        resultMap.put("resultList", list);
	        return resultMap;
	    }
}
