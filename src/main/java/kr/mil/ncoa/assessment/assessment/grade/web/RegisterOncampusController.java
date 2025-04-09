package kr.mil.ncoa.assessment.assessment.grade.web;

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
import kr.mil.ncoa.assessment.assessment.grade.service.RegisterOncampusService;

@Controller
public class RegisterOncampusController {

    @Resource(name = "assessmentRegisterOncampusService")
    private RegisterOncampusService registerOncampusService;

    @Resource(name = "CommonService")
    private CommonService commonService;

    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus.do")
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
        model.addAttribute("menuInfo", CommonUtil.convertMapToJson(paramMap.getMap()));

        return "assessment/assessment/grade/registerOncampus";
    }

    // 권역구분 목록 조회
    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus/selectGunyeokList.do")
    @ResponseBody
    public ReturnHashMap selectGunyeokList(ParamMap paramMap, HttpServletRequest request) throws Exception {
        // 사용자권한 처리
        // Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
        // if (!isAuthenticated) {
        //     throw new Exception("세션이 종료되었습니다.");
        // }

        return registerOncampusService.selectGunyeokList(paramMap);
    }

    // 학군단 목록 조회
    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus/selectHakgundanList.do")
    @ResponseBody
    public ReturnHashMap selectHakgundanList(ParamMap paramMap, HttpServletRequest request) throws Exception {
        // 사용자권한 처리
        // Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
        // if (!isAuthenticated) {
        //     throw new Exception("세션이 종료되었습니다.");
        // }

        return registerOncampusService.selectHakgundanList(paramMap);
    }
    
    
    @RequestMapping(value = "/assessment/assessment/grade/registerOncampus/selectCandidatorList.do")
    @ResponseBody
    public ReturnHashMap selectCandidatorList(ParamMap paramMap, HttpServletRequest request) throws Exception {
        // 사용자권한 처리
        // Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
        // if (!isAuthenticated) {
        //     throw new Exception("세션이 종료되었습니다.");
        // }

        return registerOncampusService.selectCandidatorList(paramMap);
    }
}
