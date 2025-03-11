package kr.mil.ncoa.supervisor.common.common.web;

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
import kr.mil.ncoa.supervisor.common.common.service.BusinessNoticeMngService;

@Controller
public class BusinessNoticeMngController {
	
	@Resource(name = "supervisorBusinessNoticeMngService")
	private BusinessNoticeMngService businessNoticeMngService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 업무공지 화면
	@RequestMapping(value ="/supervisor/common/common/businessNoticeMng.do")
	public String businessNoticeMng(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
        
        return "supervisor/common/common/businessNoticeMng";
    }
	
	// 업무공지 리스트 가져오기
	@RequestMapping(value ="/supervisor/common/common/businessNoticeMng/selectBusinessNoticeMngList.do")
	public @ResponseBody ReturnHashMap selectBusinessNoticeMngList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = businessNoticeMngService.selectBusinessNoticeMngList(paramMap);
		
		return resultMap;
	}
	
	// 업무공지 등록
	@RequestMapping(value ="/supervisor/common/common/businessNoticeMng/insertBusinessNoticeMngList.do")
	public @ResponseBody ReturnHashMap insertBusinessNoticeMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = businessNoticeMngService.insertBusinessNoticeMng(paramMap);
		
		return resultMap;
	}
	
	// 업무공지 수정
    @RequestMapping(value ="/supervisor/common/common/businessNoticeMng/updateBusinessNoticeMngList.do")
    public @ResponseBody ReturnHashMap updateBusinessNoticeMng(ParamMap paramMap) {
        ReturnHashMap resultMap = new ReturnHashMap();
        Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
        if (!isAuthenticated) {
            resultMap.put("resultCode", "-9999");
            resultMap.put("resultMsg", "세션이 종료되어 로그인 페이지로 이동합니다.");
            return resultMap;
        }
        resultMap = businessNoticeMngService.updateBusinessNoticeMng(paramMap);
        return resultMap;
    }
    
	// 업무공지 삭제
	@RequestMapping(value ="/supervisor/common/common/businessNoticeMng/deleteBusinessNoticeMngList.do")
	public @ResponseBody ReturnHashMap deleteBusinessNoticeMng(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		if (!businessNoticeMngService.hasEditPermission(paramMap)) {
            resultMap.put("resultCode", "-1");
            resultMap.put("resultMsg", "삭제 권한이 없습니다.");
            return resultMap;
        }
		
		resultMap = businessNoticeMngService.deleteBusinessNoticeMng(paramMap);
		
		return resultMap;
	}
}
