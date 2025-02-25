package kr.mil.ncoa.common.resolver;

import java.util.Enumeration;

import javax.servlet.http.HttpServletRequest;

import org.springframework.core.MethodParameter;
import org.springframework.web.bind.support.WebDataBinderFactory;
import org.springframework.web.context.request.NativeWebRequest;
import org.springframework.web.method.support.HandlerMethodArgumentResolver;
import org.springframework.web.method.support.ModelAndViewContainer;

import kr.mil.ncoa.common.vo.ParamMap;

public class CustomMapArgumentResolver implements HandlerMethodArgumentResolver {

	@Override
	public boolean supportsParameter(MethodParameter parameter) {
		return ParamMap.class.isAssignableFrom(parameter.getParameterType());
	}

	@Override
	public Object resolveArgument(MethodParameter parameter,
			ModelAndViewContainer mavContainer,
			NativeWebRequest webRequest,
			WebDataBinderFactory binderFactory) throws Exception {
		
		ParamMap paramMap = new ParamMap();
		
		HttpServletRequest request = (HttpServletRequest) webRequest.getNativeRequest();
		Enumeration<String> enumeration = request.getParameterNames();
		
		String key = null;
		String[] values = null;
		
		while (enumeration.hasMoreElements()) {
			key = enumeration.nextElement();
			values = request.getParameterValues(key);
			
			if (values != null) {
				paramMap.put(key, values.length > 1 ? values : values[0]);
			}
		}
		
		return paramMap;
	}

}
