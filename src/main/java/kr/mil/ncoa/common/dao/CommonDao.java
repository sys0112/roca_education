package kr.mil.ncoa.common.dao;

import java.util.List;

import org.mybatis.spring.SqlSessionTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Repository;

import kr.mil.ncoa.common.vo.ParamMap;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Repository
public class CommonDao {
	@Autowired
	@Qualifier("egov.sqlSessionTemplate")
	private SqlSessionTemplate sqlSession;
	
	
	// 목록 조회
	public <E> List<E> selectList(String namespace, String sqlId) {
		return this.selectList(namespace, sqlId, null);
	}
	
	public <E> List<E> selectList(String namespace, String sqlId, Object parameter) {
		this.printSqlId(namespace, sqlId);
		parameter = this.changeParameterToMap(parameter);
		
		return sqlSession.selectList(namespace + sqlId, parameter);
	}
	
	// 단일 건 조회
	public <T> T selectOne(String namespace, String sqlId, Object parameter) {
		this.printSqlId(namespace, sqlId);
		parameter = this.changeParameterToMap(parameter);
		
		return sqlSession.selectOne(namespace + sqlId, parameter);
	}
	
	// 등록
	public int insert(String namespace, String sqlId, Object parameter) {
		this.printSqlId(namespace, sqlId);
		parameter = this.changeParameterToMap(parameter);
		
		return sqlSession.insert(namespace + sqlId, parameter); 
	}
	
	// 수정
	public int update(String namespace, String sqlId, Object parameter) {
		this.printSqlId(namespace, sqlId);
		parameter = this.changeParameterToMap(parameter);
		
		return sqlSession.update(namespace + sqlId, parameter); 
	}
	
	// 삭제
	public int delete(String namespace, String sqlId, Object parameter) {
		this.printSqlId(namespace, sqlId);
		parameter = this.changeParameterToMap(parameter);
		
		return sqlSession.delete(namespace + sqlId, parameter); 
	}
	
	// SQL ID 로깅 - TODO 가능하면 AOP로 뺄 것
	private void printSqlId(String namespace, String sqlId) {
		log.info("\n########## SQL ID : " + namespace + sqlId + " ##########\n");
	}
	
	// ParamMap에서 HashMap 추출
	private Object changeParameterToMap(Object parameter) {
		if (parameter instanceof ParamMap) {
			parameter = ((ParamMap) parameter).getMap();
		}
		
		return parameter;
	}
}
