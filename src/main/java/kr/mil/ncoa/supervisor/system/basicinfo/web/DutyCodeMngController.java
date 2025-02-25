package kr.mil.ncoa.supervisor.system.basicinfo.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.supervisor.system.basicinfo.service.DutyCodeMngService;

@Controller
public class DutyCodeMngController {

	@Resource(name = "supervisorDutyCodeMngService")
	private DutyCodeMngService dutyCodeMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 직책코드관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/supervisor/system/basicinfo/dutyCodeMng.do"})
	public String dutyCodeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
		
		// 직책구분 리스트 가져오기(CS210)
		paramMap.put("daeCd", "CS030");
		paramMap.put("sayongYn", "Y");
		ReturnHashMap bojikGbMap = commonService.selectCommonCodeList(paramMap);
		if (bojikGbMap != null && bojikGbMap.containsKey("resultList")) {
			model.addAttribute("bojikGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) bojikGbMap.get("resultList") ));
		}

		return "supervisor/system/basicinfo/dutyCodeMng";
	}
	
	// 직책코드 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/basicinfo/dutyCodeMng/selectDutyCodeList.do")
	public @ResponseBody ReturnHashMap selectDutyCodeList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dutyCodeMngService.selectDutyCodeList(paramMap);
		
		return resultMap;
	}

	// 직책코드 삭제
	@RequestMapping(value ="/supervisor/system/basicinfo/dutyCodeMng/deleteDutyCode.do")
	public @ResponseBody ReturnHashMap deleteDutyCode(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dutyCodeMngService.deleteDutyCode(paramMap);
		
		return resultMap;
	}

	// 직책코드 저장
	@RequestMapping(value ="/supervisor/system/basicinfo/dutyCodeMng/saveDutyCode.do")
	public @ResponseBody ReturnHashMap saveDutyCode(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = dutyCodeMngService.saveDutyCode(paramMapList);

		return resultMap;
	}
}
