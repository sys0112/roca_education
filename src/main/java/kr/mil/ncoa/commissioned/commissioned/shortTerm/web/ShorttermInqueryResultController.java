package kr.mil.ncoa.commissioned.commissioned.shortterm.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.com.cmm.util.EgovUserDetailsHelper;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;

import kr.mil.ncoa.commissioned.commissioned.shortterm.service.ShorttermInqueryResultService;

@Controller
public class ShorttermInqueryResultController {
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	@Resource(name = "commissionedShorttermInqueryResultService")
	private ShorttermInqueryResultService shorttermInqueryResultService;
	
	// 학사/단기 적부심의 임관심의 대상자 
	@RequestMapping(value ="/commissioned/commissioned/shortterm/shorttermInqueryResult.do")
	public String shorttermInqueryResult(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
        return "commissioned/commissioned/shortterm/shorttermInqueryResult";
    }
}
