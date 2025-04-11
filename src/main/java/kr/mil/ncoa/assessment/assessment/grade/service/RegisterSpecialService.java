package kr.mil.ncoa.assessment.assessment.grade.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import kr.mil.ncoa.common.dao.CommonDao;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service("assessmentRegisterSpecial")
public class RegisterSpecialService {   
    @Autowired
    private CommonDao commonDao;

    private final String SQLNAMESPACE = "assessment.assessment.grade.registerSpecial";
}