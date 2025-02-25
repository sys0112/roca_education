package kr.mil.ncoa.common.util;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import kr.mil.ncoa.common.vo.LoginUserVO;

public class SessionUtil {
	
	// 세션 영역에서 어트리뷰트 조회
	@SuppressWarnings("unchecked")
	public static <T> T getAttribute(String name) {
		try {
			return (T) RequestContextHolder.getRequestAttributes().getAttribute(name, RequestAttributes.SCOPE_SESSION);
		} catch (NullPointerException | ClassCastException e) {
			return null;
		}
	}
	
	// 세션 영역에 어트리뷰트 추가
	public static void setAttribute(String name, Object value) {
		RequestContextHolder.getRequestAttributes().setAttribute(name, value, RequestAttributes.SCOPE_SESSION);
	}
	
	// 세션 영역에서 로그인 데이터 조회
	public static LoginUserVO getLoginUser() {
		try {
			return (LoginUserVO) RequestContextHolder.getRequestAttributes().getAttribute("LoginUserVO", RequestAttributes.SCOPE_SESSION);
		} catch (NullPointerException e) {
			return null;
		}
	}
	
	// 세션 영역에서 사용자 아이디 조회
	public static String getUserId() {
		try {
			return ((LoginUserVO) RequestContextHolder.getRequestAttributes().getAttribute("LoginUserVO", RequestAttributes.SCOPE_SESSION)).getUserId();
		} catch (NullPointerException e) {
			return null;
		}
	}
	
	// 세션 영역에서 사용자 이름 조회
	public static String getUsernm() {
		try {
			return ((LoginUserVO) RequestContextHolder.getRequestAttributes().getAttribute("LoginUserVO", RequestAttributes.SCOPE_SESSION)).getUserNm();
		} catch (NullPointerException e) {
			return null;
		}
	}
	
	// HttpServletRequest 반환
	public static HttpServletRequest getRequest() {
		return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
	}
	
	// HttpServletResponse 반환
	public static HttpServletResponse getResponse() {
		return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getResponse();
	}
	
	// HttpSession 반환
	public static HttpSession getSession() {
		return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest().getSession();
	}
	
}
