package kr.mil.ncoa.common.member.web;

import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.config.EgovLoginConfig;
import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.member.service.MemberLoginService;
import kr.mil.ncoa.common.vo.LoginUserVO;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

@Controller
public class MemberLoginController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "MemberLoginService")
	private MemberLoginService memberLoginService;

	@Resource(name = "egovLoginConfig")
	EgovLoginConfig egovLoginConfig;

	// 인트로 화면
	@RequestMapping(value = {"/intro.do"})
	public String intro(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		return "login/intro";
	}
	
	// 로그인 화면
	@RequestMapping(value = {"/login.do"})
	public String memberLogin(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {

		String message = (String)request.getParameter("loginMessage");
		if (message!=null) model.addAttribute("loginMessage", message);

		return "login/login";
	}
	
	// 로그인 처리
	@RequestMapping(value = "/login/selectMemberloginInfo.do")
	public String selectMemberloginInfo(ParamMap paramMap, HttpServletRequest request, ModelMap model) throws Exception {
		
		// IP 설정
		paramMap.put("ip", request.getRemoteAddr());
		
		// 1. 로그인인증제한 활성화시 
		if( egovLoginConfig.isLock()){
		    Map<?,?> mapLockUserInfo = memberLoginService.selectLoginIncorrect(paramMap);
		    if(mapLockUserInfo != null){			
				//2.1 로그인인증제한 처리
				String sLoginIncorrectCode = memberLoginService.processLoginIncorrect(request, paramMap, mapLockUserInfo);
				if(!sLoginIncorrectCode.equals("E")){
					if(sLoginIncorrectCode.equals("L")){
						model.addAttribute("loginMessage", egovMessageSource.getMessageArgs("fail.common.loginIncorrect", new Object[] {egovLoginConfig.getLockCount(),request.getLocale()}));
					}else if(sLoginIncorrectCode.equals("C")){
						model.addAttribute("loginMessage", egovMessageSource.getMessage("fail.common.login",request.getLocale()));
					}
					return "login/login";
				}
		    }else{
		    	model.addAttribute("loginMessage", egovMessageSource.getMessage("fail.common.login",request.getLocale()));
		    	return "login/login";
		    }
		}

		// 사용자 정보 가져오기
		ReturnHashMap resultMap = memberLoginService.selectMemberLoginInfo(paramMap);

		// 사용자 정보 없음
		if (resultMap.get("result") == null) {

			model.addAttribute("loginMessage", egovMessageSource.getMessage("fail.common.login",request.getLocale()));
			
			return "login/login";

		} else {
			
			EgovMap loginMap = (EgovMap) resultMap.get("result");
			
			// 세션에 정보 저장
			HttpSession session = request.getSession();
			LoginUserVO loginUserVo = new LoginUserVO();
			loginUserVo.setAllMap(loginMap);
			session.setAttribute("LoginUserVO", loginUserVo);
			
			// egov용 loginVO 저장
			LoginVO loginVO = new LoginVO();
			loginVO.setId(loginUserVo.getUserId());
			session.setAttribute("loginVO", loginVO);			
			session.setAttribute("accessUser", loginVO.getId());
			
			resultMap.put("LoginUserVO", loginUserVo);
		}

		return "redirect:/main.do";
	}
	
	// 로그인 후 메인페이지로 이동
	@RequestMapping(value = "/main.do")
	public String actionMain(ModelMap model) throws Exception {
		
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", egovMessageSource.getMessage("fail.common.login"));
			return "login/login";
		}

		// 메인 페이지 이동
		String main_page = Globals.MAIN_PAGE;

		if (main_page.startsWith("/")) {
			return "forward:" + main_page;
		} else {
			return main_page;
		}
		
	}
	
	// 로그아웃 처리
	@RequestMapping(value = "/logout.do")
	public String memberLogout(ParamMap paramMap, HttpServletRequest request) {

		HttpSession session = request.getSession();

		// 로그아웃 로그 남기기
		paramMap.put("logNo", session.getAttribute("logNo"));
		memberLoginService.updateLogout(paramMap);
		
		// 사용자 정보 세션 삭제
		session.removeAttribute("LoginUserVO");
		session.removeAttribute("loginVO");
		session.removeAttribute("accessUser");

		return "redirect:/";
	}
	
}
