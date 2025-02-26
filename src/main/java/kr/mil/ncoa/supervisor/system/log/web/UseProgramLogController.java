package kr.mil.ncoa.supervisor.system.log.web;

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
import kr.mil.ncoa.supervisor.system.log.service.UseProgramLogService;

@Controller
public class UseProgramLogController {

	@Resource(name = "supervisorUseProgramLogService")
	private UseProgramLogService useProgramLogService;

	@Resource(name = "CommonService")
	private CommonService commonService;

	// 프로그램 사용 로그 조회 화면
	@RequestMapping(value = {"/supervisor/system/log/useProgramLog.do"})
	public String useProgramLog(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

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

		return "supervisor/system/log/useProgramLog";
	}
	
	// 프로그램 사용 로그 리스트 가져오기
	@RequestMapping(value ="/supervisor/system/log/useProgramLog/selectUseProgramLogList.do")
	public @ResponseBody ReturnHashMap selectLoginHistory(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = useProgramLogService.selectUseProgramLogList(paramMap);
		
		return resultMap;
	}
}
