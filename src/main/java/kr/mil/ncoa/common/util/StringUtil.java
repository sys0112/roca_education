package kr.mil.ncoa.common.util;

import java.text.DecimalFormat;

public class StringUtil {
	public static String nvl(Object str) {
		try {
			String retVal = String.valueOf(str);

			return "null".equals(retVal) ?  "" : retVal;

		} catch (Exception e) {
			return "";
		}
	}

	public static String nvl(Object str1, String str2) {
		try {
			String retVal = String.valueOf(str1);

			return !"null".equals(retVal) ? retVal : (str2 != null ? str2 : "");

		} catch (Exception e) {
			return "";
		}
	}

	public static int zero(Object str) {
		try {
			String retVal = String.valueOf(str);

			return str != null ? Integer.parseInt(retVal) : 0;

		} catch (Exception e) {
			return 0;
		}
	}

	public static int zero(Object str, int i) {
		try {
			String retVal = String.valueOf(str);

			return str != null ? Integer.parseInt(retVal) : i;

		} catch (Exception e) {
			return 0;
		}
	}

	public static boolean isNotEmpty(String s) {
		return !org.springframework.util.StringUtils.isEmpty(s);
	}

	public static boolean isEmpty(String s) {
		return org.springframework.util.StringUtils.isEmpty(s);
	}

	public static String withComma(Object str) {
		try {
			String retVal = String.valueOf(str);
			
			retVal = retVal.replace(",", "");
			
			DecimalFormat df = new DecimalFormat("###,###");

			return !"null".equals(retVal) ? df.format(Integer.parseInt(retVal)) : "";

		} catch (Exception e) {
			return "0";
		}
	}
}
