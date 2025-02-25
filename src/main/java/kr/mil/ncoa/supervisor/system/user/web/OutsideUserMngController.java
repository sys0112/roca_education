package kr.mil.ncoa.supervisor.system.user.web;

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
import kr.mil.ncoa.supervisor.system.user.service.OutsideUserMngService;

@Controller
public class OutsideUserMngController {

	@Resource(name = "supervisorOutsideUserMngService")
	private OutsideUserMngService outsideUserMngService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 외부인정보관리 화면
	@SuppressWarnings("unchecked")
	@RequestMapping(value = {"/supervisor/system/user/outsideUserMng.do"})
	public String outsideUserMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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
		
		// 외부인구분 리스트 가져오기(CS370)
		paramMap.put("daeCd", "CS370");
		ReturnHashMap userGbMap = commonService.selectCommonCodeList(paramMap);
		if (userGbMap != null && userGbMap.containsKey("resultList")) {
			model.addAttribute("userGbList", CommonUtil.convertListToJson( (List<Map<String, Object>>) userGbMap.get("resultList") ));
		}
		
		// 성별코드 리스트 가져오기(CS180)
		paramMap.put("daeCd", "CS180");
		ReturnHashMap sexCdMap = commonService.selectCommonCodeList(paramMap);
		if (sexCdMap != null && sexCdMap.containsKey("resultList")) {
			model.addAttribute("sexCdList", CommonUtil.convertListToJson( (List<Map<String, Object>>) sexCdMap.get("resultList") ));
		}

		return "supervisor/system/user/outsideUserMng";
	}
	
	// 외부사용자 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/user/outsideUserMng/selectOutsideUserList.do")
	public @ResponseBody ReturnHashMap selectOutsideUserList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = outsideUserMngService.selectOutsideUserList(paramMap);
		
		return resultMap;
	}

	// 외부사용자 삭제
	@RequestMapping(value ="/supervisor/system/user/outsideUserMng/deleteOutsideUser.do")
	public @ResponseBody ReturnHashMap deleteOutsideUser(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = outsideUserMngService.deleteOutsideUser(paramMap);
		
		return resultMap;
	}

	// 외부사용자 저장
	@RequestMapping(value ="/supervisor/system/user/outsideUserMng/saveOutsideUser.do")
	public @ResponseBody ReturnHashMap saveOutsideUser(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = outsideUserMngService.saveOutsideUser(paramMapList);

		return resultMap;
	}
}
