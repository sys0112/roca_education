package kr.mil.ncoa.supervisor.system.menu.web;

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
import kr.mil.ncoa.supervisor.system.menu.service.BusinessMngService;

@Controller
public class BusinessMngController {

	@Resource(name = "supervisorBusinessMngService")
	private BusinessMngService businessMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 업무관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/supervisor/system/menu/businessMng.do"})
	public String businessMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		// 업무구분 리스트 가져오기(CS210)
		paramMap.put("daeCd", "CS210");
		//paramMap.put("sayongYn", "Y");
		ReturnHashMap eopmuGbMap = commonService.selectCommonCodeList(paramMap);
		if (eopmuGbMap != null && eopmuGbMap.containsKey("resultList")) {
			model.addAttribute("eopmuGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) eopmuGbMap.get("resultList") ));
		}
		
		return "supervisor/system/menu/businessMng";
	}
	
	// 업무리스트 가져오기
	@RequestMapping(value ="/supervisor/system/menu/businessMng/selectBusinessList.do")
	public @ResponseBody ReturnHashMap selectBusinessList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = businessMngService.selectBusinessList(paramMap);
		
		return resultMap;
	}

	// 업무 삭제
	@RequestMapping(value ="/supervisor/system/menu/businessMng/deleteBusiness.do")
	public @ResponseBody ReturnHashMap deleteBusiness(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = businessMngService.deleteBusiness(paramMap);
		
		return resultMap;
	}

	// 업무 저장
	@RequestMapping(value ="/supervisor/system/menu/businessMng/saveBusiness.do")
	public @ResponseBody ReturnHashMap saveBusiness(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = businessMngService.saveBusiness(paramMapList);

		return resultMap;
	}
}
