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
import kr.mil.ncoa.supervisor.common.common.service.AnnouncementService;
import kr.mil.ncoa.supervisor.system.menu.service.BusinessMngService;
import kr.mil.ncoa.supervisor.system.user.service.UserMngService;

@Controller
public class AnnouncementController {
	
	@Resource(name = "supervisorAnnouncementService")
	private AnnouncementService announcementService;
	
	@Resource(name = "CommonService")
	private CommonService commonService;
	
	// 공지사항 화면
	@RequestMapping(value ="/supervisor/common/common/announcement.do")
	public String announcement(ParamMap paramMap, HttpServletRequest request, HttpSession session, ModelMap model) throws Exception {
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
		
		return "supervisor/common/common/announcement";
	}
	
	// 공지사항리스트 가져오기
	@RequestMapping(value ="/supervisor/common/common/announcement/selectAnnouncementList.do")
	public @ResponseBody ReturnHashMap selectAnnouncementList(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = announcementService.selectAnnouncementList(paramMap);
		
		return resultMap;
	}
	
	// 공지사항 삭제
	@RequestMapping(value ="/supervisor/common/common/announcement/deleteAnnouncement.do")
	public @ResponseBody ReturnHashMap deleteAnnouncement(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = announcementService.deleteAnnouncement(paramMap);
		
		return resultMap;
	}
	
	// 공지사항 상세정보 가져오기
	@RequestMapping(value ="/supervisor/common/common/announcement/selectAnnouncementDetail.do")
	public @ResponseBody ReturnHashMap selectAnnouncementDetail(ParamMap paramMap) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = announcementService.selectAnnouncementDetail(paramMap);
		
		return resultMap;
	}
	
	// 공지사항 저장
	@RequestMapping(value ="/supervisor/common/common/announcement/saveAnnouncement.do")
	public @ResponseBody ReturnHashMap saveAnnouncement(List<Map<String, Object>> paramMapList) {
		ReturnHashMap resultMap = new ReturnHashMap();

		// 사용자권한 처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (!isAuthenticated) {
			resultMap.put("resultCode", "-9999");
			resultMap.put("resultMsg" , "세션이 종료되어 로그인 페이지로 이동합니다.");
			return resultMap;
		}
		
		resultMap = announcementService.saveAnnouncement(paramMapList);

		return resultMap;
	}
}
