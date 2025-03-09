package kr.mil.ncoa.common.util;

import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.commons.io.FileUtils;
import org.apache.commons.io.FilenameUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

@Component
public class FileHelper {

	private static final Logger LOGGER = LoggerFactory.getLogger(FileHelper.class);

	/**
	 * 특정시간이 지난 파일 지우기
	 * 
	 */
	public static int deleteFileDays(String dir, int days) {
		// Calendar 객체 생성
		Calendar cal = Calendar.getInstance();
		long todayMil = cal.getTimeInMillis(); // 현재 시간(밀리 세컨드)
		long oneDayMil = 24 * 60 * 60 * 1000; // 일 단위

		Calendar fileCal = Calendar.getInstance();
		Date fileDate = null;

		File path = new File(dir);
		File[] list = path.listFiles(); // 파일 리스트 가져오기
		
		int result = 0;
		if (list != null) {
			for (int j = 0; j < list.length; j++) {
				
				// 파일의 마지막 수정시간 가져오기
				fileDate = new Date(list[j].lastModified());

				// 현재시간과 파일 수정시간 시간차 계산(단위 : 밀리 세컨드)
				fileCal.setTime(fileDate);
				long diffMil = todayMil - fileCal.getTimeInMillis();

				// 날짜로 계산
				int diffDay = (int) (diffMil / oneDayMil);

				// days 일이 지난 파일 삭제
				if (diffDay > days && list[j].exists()) {
					// list[j].delete();
					FileHelper.FileDelete(list[j]);
					result++;
				}

			}
		}
		return result;
	}

	public static int deleteFileDays(String dir, int days, String prefix, String ext) {
		// Calendar 객체 생성
		Calendar cal = Calendar.getInstance() ;
		long todayMil = cal.getTimeInMillis() ;     // 현재 시간(밀리 세컨드)
		long oneDayMil = 24*60*60*1000 ;            // 일 단위
		 
		Calendar fileCal = Calendar.getInstance() ;
		Date fileDate = null ;
		 
		 
		File path = new File(dir) ;
		File[] list = path.listFiles() ;            // 파일 리스트 가져오기
		 
		int result = 0;
		for(int j=0 ; j < list.length; j++){
			File f = list[j];
			String baseName = FilenameUtils.getBaseName(f.getName());
			String extension = FilenameUtils.getExtension(f.getName());

		    if(f.exists() && f.isFile() && baseName.indexOf(prefix) == 0 && ext.equals(extension)){            
				// 파일의 마지막 수정시간 가져오기
				fileDate = new Date(f.lastModified()) ;
				
				// 현재시간과 파일 수정시간 시간차 계산(단위 : 밀리 세컨드)
				fileCal.setTime(fileDate);
				long diffMil = todayMil - fileCal.getTimeInMillis() ;
				
				//날짜로 계산
				int diffDay = (int)(diffMil/oneDayMil) ;
			
				
				// days 일이 지난 파일 삭제
				if(diffDay > days && list[j].exists()){
					f.delete() ;
					result++;
				}
			}
		     
		}
		return result;
	}


	/**
	 * 특정디렉토리에 포함한 파일명을 검색한다.
	 * 
	 */

	public static List<Map<String, Object>> getDirFileByName(String FilePath) {
		List<Map<String, Object>> list = new ArrayList<>();

		if (FilePath.length() > 0) {
			File FileList = new File(FilePath);

			// 해당 폴더의 전체 파일리스트 조회
			String fileList[] = FileList.list();
			if (fileList != null) {
				// 전체파일
				for (int i = 0; i < fileList.length; i++) {

					// 파일명 조회
					String file_name = fileList[i];
                    String file_head = file_name.substring(0, file_name.lastIndexOf("."));
                    String file_ext = file_name.substring(file_name.lastIndexOf(".") + 1); // 파일 확장자
                    Map<String, Object> file_map = new HashMap<>();
                    file_map.put("file_name", file_name);
                    file_map.put("file_head", file_head);
                    file_map.put("file_ext", file_ext);
                    list.add(file_map);

				}
			}
		}
		return list;
	}
	/**
	 * 특정디렉토리에 포함한 파일명을 검색하여 삭제한다.
	 * 
	 */

	public static int deleteFileByName(String FilePath, String file_body_name) {
		int cnt = 0;

		if (FilePath.length() > 0 && file_body_name.length() > 0) {
			File FileList = new File(FilePath);

			// 해당 폴더의 전체 파일리스트 조회
			String fileList[] = FileList.list();
			if (fileList != null) {
				// 전체파일
				for (int i = 0; i < fileList.length; i++) {

					// 파일명 조회
					String FileName = fileList[i];

					// 파일명에 file_body_name 값이 존재하는지 체크
					if (FileName.contains(file_body_name)) {
						File deleteFile = new File(FilePath + FileName);
						// 존재하면 파일삭제
						if (deleteFile.exists()) {
							if (deleteFile.isDirectory()) {
								try {
									FileUtils.deleteDirectory(deleteFile);
									cnt++;
								} catch (IOException e) {
									// TODO Auto-generated catch block
									e.printStackTrace();
								} // 하위포함삭제
							} else {
								boolean result = deleteFile.delete();
								if (result)
									cnt++;
							}
						}
					}
				}
			}
		}
		return cnt;
	}

	/* 파일 이동 */
	public static void move(File sFile, File dFile) throws IOException {
		byte[] buf = null;
		FileInputStream fin = null;
		FileOutputStream fout = null;

		File oldFile = sFile;
		File newFile = dFile;

		if (!oldFile.renameTo(newFile)) {
			try {
				buf = new byte[1024];
				fin = new FileInputStream(oldFile);
				fout = new FileOutputStream(newFile);
				int read = 0;
				while ((read = fin.read(buf, 0, buf.length)) != -1) {
					fout.write(buf, 0, read);
				}

			} finally {
				// TODO: handle finally clause
				if(fin!=null) fin.close();
				if(fout!=null) fout.close();
				oldFile.delete();
			}
		}

	}

	// 파일쓰기
	public static void writeFile(String file_name, String str) {
		BufferedOutputStream bs = null;
		try {
			bs = new BufferedOutputStream(new FileOutputStream(file_name));
			bs.write(str.getBytes("UTF-8")); // Byte형으로만 넣을 수 있음

		} catch (IOException e) {
			e.getStackTrace();
		} catch (Exception e) {
			e.getStackTrace();
		} finally {
			try {
				if (bs != null)
					bs.close();
			} catch (IOException e) {
				e.printStackTrace();
			}
		}
	}

	// 파일읽기
	public static String readFile(String file_name) {
		String str = "";
		try {
			// 바이트 단위로 파일읽기
			// String filePath = "D:/Eclipse/Java/Output.txt"; // 대상 파일
			FileInputStream fileStream = null; // 파일 스트림

			fileStream = new FileInputStream(file_name);// 파일 스트림 생성
			// 버퍼 선언
			byte[] readBuffer = new byte[fileStream.available()];
			while (fileStream.read(readBuffer) != -1) {
			}
			str = new String(readBuffer, Charset.forName("UTF-8")); // 출력

			fileStream.close(); // 스트림 닫기
		} catch (IOException e) {
			e.getStackTrace();
		} catch (Exception e) {
			e.getStackTrace();
		}
		return str;
	}

	// 파일에 특수문자 제거
	public static String convertFilename(String orgnStr) {
		String restrictChars = "|\\\\?*<\":>/";
		String regExpr = "[" + restrictChars + "]+";

		// 파일명으로 사용 불가능한 특수문자 제거
		String tmpStr = orgnStr.replaceAll(regExpr, "");

		// 공백문자 "_"로 치환
		return tmpStr.replaceAll(" ", "_");
	}

	// 서버 아이피 주소 가져오기
	public static String getServerIp() {
		String result = null;
		try {
			result = InetAddress.getLocalHost().getHostAddress();
		} catch (UnknownHostException e) {
			result = "";
		}
		return result;
	}

	// Delete 동기화 함수
	public synchronized static void FileDelete(File deleteFile) {
		if (deleteFile.exists()) {
			deleteFile.delete();
		}
	}

	// 디렉토리 제귀적으로 제거
	public static void deleteFolder(String path) {

		File folder = new File(path);
		try {
			if (folder.exists()) {
				File[] folder_list = folder.listFiles(); // 파일리스트 얻어오기

				for (int i = 0; i < folder_list.length; i++) {
					if (folder_list[i].isFile()) {
						folder_list[i].delete();
					} else {
						deleteFolder(folder_list[i].getPath()); // 재귀함수호출
					}
					folder_list[i].delete();
				}
				folder.delete(); // 폴더 삭제
			}
		} catch (Exception e) {
			e.getStackTrace();
		}
	}

	// 특정 디렉토리에 특정파일명으로 시작하는 파일 제거
	public static void deletePrefixFileName(String rootDir, String prefix) {
		File dir = new File(rootDir);
		String[] filenames = dir.list(new FilenameFilter() {
			public boolean accept(File f, String name) {
				return name.contains(prefix);
			}
		});
		for (String filename : filenames) {
			FileHelper.FileDelete(new File(rootDir + filename)); 
		}
	}

	/* 어떠한 폴더의 파일의 앞에가 같을경우 다른 폴더로 모두 */
	public static void move(String rootDir, String prefix, String targetRootDir) throws IOException {
		File dir = new File(rootDir);
		String[] filenames = dir.list(new FilenameFilter() {
			public boolean accept(File f, String name) {
				// 파일 이름에 "mine"가 붙은것들만 필터링
				return name.contains(prefix);
			}
		});
		for (String filename : filenames) {
			File f = new File(rootDir + "/" + filename);
			move(f, new File(targetRootDir + "/" + filename));
		}
	}

	// makeDir
	public static void makeDir(String file_name) {
		File dirFile = new File(file_name);
		if (!dirFile.exists()) {
			dirFile.mkdirs();
		}
	}

	/* 디렉토리 복사 붙여넣기(recursive) */
	public static void copyDirectoryCompatibityMode(File source, File destination) throws IOException {
		if (source.isDirectory()) {
			copyDirectory(source, destination);
		} else {
			copyFile(source, destination);
		}
	}

	/* 디렉토리 복사 붙여넣기 */
	private static void copyDirectory(File sourceDirectory, File destinationDirectory) throws IOException {
		if (!destinationDirectory.exists()) {
			destinationDirectory.mkdir();
		}
		for (String f : sourceDirectory.list()) {
			copyDirectoryCompatibityMode(new File(sourceDirectory, f), new File(destinationDirectory, f));
		}
	}

	/* 파일 하나 복사 붙여넣기 */
	public static void copyFile(File sourceFile, File destinationFile) throws IOException {
		try (InputStream in = new FileInputStream(sourceFile);
				OutputStream out = new FileOutputStream(destinationFile)) {
			byte[] buf = new byte[1024];
			int length;
			while ((length = in.read(buf)) > 0) {
				out.write(buf, 0, length);
			}
		}
	}

	/*파일 이름 필터링해서 파일 리스트 리턴*/
	public static List<String> fileListPrefix(String rootDir, String prefix) throws IOException {
		File dir = new File(rootDir);
		String[] filenames = dir.list(new FilenameFilter() {
			public boolean accept(File f, String name) {
				return name.contains(prefix);
			}
		});
		for(int i=0; i<filenames.length; ++i) {
			filenames[i] = rootDir + "/" + filenames[i];
		}
		return new ArrayList<>(Arrays.asList(filenames));
	}

	/*파일 확장자 필터링해서 파일 리스트 리턴 example:txt */
	public static List<String> fileListExt(String rootDir, String ext) throws IOException {
		File dir = new File(rootDir);
		String[] filenames = dir.list(new FilenameFilter() {
			public boolean accept(File f, String name) {
				String _ext = FilenameUtils.getExtension(name);
				return _ext.toLowerCase().equals(ext);
			}
		});
		for(int i=0; i<filenames.length; ++i) {
			filenames[i] = rootDir + "/" + filenames[i];
		}
		return new ArrayList<>(Arrays.asList(filenames));
	}

	/*스트링 파일을 개행 단위로 읽어 key=value 형태를 map으로 리턴*/
	public static Map<String,Object> parsePropFile(File file) throws IOException{
		Map<String,Object> result = new HashMap<>();
		BufferedReader in = new BufferedReader(new InputStreamReader(new FileInputStream(file), Charset.forName("UTF-8")));
		String s;
	      
		while ((s = in.readLine()) != null) {
			if(s.length() > 2){
				String splits[] = s.split("=");
				String key = "";
				String value = "";
				if(splits.length > 1) {
					key = splits[0];
					value = splits[1];
				}else if(splits.length == 1) {
					key = splits[0];
				}
				result.put(key, value);
			}
		}
		in.close();
				
		return result;
	}

}
