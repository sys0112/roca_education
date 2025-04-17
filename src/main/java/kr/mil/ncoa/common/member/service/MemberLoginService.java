package kr.mil.ncoa.common.member.service;

import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.com.cmm.config.EgovLoginConfig;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.com.utl.sim.service.EgovFileScrty;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.dao.CommonDao;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Service("MemberLoginService")
public class MemberLoginService {

	@Resource(name = "egovLoginConfig")
	EgovLoginConfig egovLoginConfig;

	@Autowired
	private CommonDao commonDao;

	private final String SQLNAMESPACE = "member.login.";

	// 로그인 회원 정보 조회
	public ReturnHashMap selectMemberLoginInfo(ParamMap paramMap) {

		ReturnHashMap resultMap = new ReturnHashMap();

		EgovMap result = commonDao.selectOne(SQLNAMESPACE, "selectMemberLoginInfo", paramMap);

		resultMap.put("result", result);

		return resultMap;
	}

	// 로그인인증제한 조회
	public EgovMap selectLoginIncorrect(ParamMap paramMap) {
		return commonDao.selectOne(SQLNAMESPACE, "selectLoginIncorrect", paramMap);
	}

	// 로그인인증제한을 처리한다.
	public String processLoginIncorrect(HttpServletRequest request, ParamMap paramMap, Map<?,?> mapLockUserInfo) throws Exception{
    	String sRtnCode = "C";
    	//KISA 보안약점 조치 (2018-10-29, 윤창원)
    	String enpassword = EgovFileScrty.encryptPassword(paramMap.get("password").toString(), EgovStringUtil.isNullToString(paramMap.get("id").toString()));
    	Map<String,String> mapParam = new HashMap<String,String>();
    	mapParam.put("ip", EgovStringUtil.isNullToString(paramMap.get("ip").toString()));
		mapParam.put("id", EgovStringUtil.isNullToString(paramMap.get("id").toString()));//KISA 보안약점 조치 (2018-10-29, 윤창원)
		
    	//잠김시 
		if("Y".equals(((String)mapLockUserInfo.get("isLockYn")))){
			sRtnCode = "L";
		//패드워드 인증시 
		}else if( ((String)mapLockUserInfo.get("bimilNo")).equals(enpassword) ){
    		//LOCK 해제
    		mapParam.put("updateAt", "E");
    		commonDao.update(SQLNAMESPACE, "updateLoginIncorrect", mapParam);
    		System.err.println(mapParam.toString());
    		sRtnCode = "E";
    		
    		// 세션에 로그인No 저장
			HttpSession session = request.getSession();
			session.setAttribute("logNo", mapParam.get("logNo"));
        //패드워드 비인증시 
    	}else if(!"Y".equals(((String)mapLockUserInfo.get("isLockYn")))){
    		//LOCK 설정
    		if( Integer.parseInt(String.valueOf(mapLockUserInfo.get("loginFailCnt")))+1 >= egovLoginConfig.getLockCount() ){    			
	    		mapParam.put("updateAt", "L");
	    		commonDao.update(SQLNAMESPACE, "updateLoginIncorrect", mapParam);
	    		sRtnCode = "L";
	    	//LOCK 증가
    		}else{
	    		mapParam.put("updateAt", "C");
	    		commonDao.update(SQLNAMESPACE, "updateLoginIncorrect", mapParam);
	    		sRtnCode = "C";
    		}
    	}
    	return sRtnCode;
	}

	// 로그아웃 시간 업데이트
	public void updateLogout(ParamMap paramMap) {
		commonDao.selectOne(SQLNAMESPACE, "updateLogout", paramMap);
	}
}
