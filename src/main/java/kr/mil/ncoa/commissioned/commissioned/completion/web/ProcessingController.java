package kr.mil.ncoa.commissioned.commissioned.completion.web;

import java.util.HashMap;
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
import egovframework.rte.psl.dataaccess.util.EgovMap;
import kr.mil.ncoa.common.service.CommonService;
import kr.mil.ncoa.common.util.CommonUtil;
import kr.mil.ncoa.common.vo.ParamMap;
import kr.mil.ncoa.common.vo.ReturnHashMap;
import kr.mil.ncoa.commissioned.commissioned.completion.service.ProcessingService;

@Controller
public class ProcessingController {
	
	@Resource(name = "commissionedProcessingService")
	private ProcessingService processingService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 수료처리 화면
	@RequestMapping(value ="/commissioned/commissioned/completion/processing.do")
	public String registerTask(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			model.addAttribute("loginMessage", "세션이 종료되어 로그인 페이지로 이동합니다.");
			return "login/sessionExpired";
		}
		
		// 메뉴 접속로그 저장
		commonService.insertLogMenu(paramMap);

		// 메뉴정보 selectHakgundanList
		model.addAttribute("menuInfo", CommonUtil.convertMapToJson( paramMap.getMap() ));
        
        return "commissioned/commissioned/completion/processing";
    }
	
	// 평가과목 리스트 가져오기 
	@RequestMapping(value ="/commissioned/commissioned/completion/processing/selectSuryoList.do")
	public @ResponseBody ReturnHashMap selectSuryoList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = processingService.selectSuryoList(paramMap);
		
		return resultMap;
	}
}
