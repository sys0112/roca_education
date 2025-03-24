<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date() %>"/>
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd"/>
</c:set>

<div class="page-content" id="assessmentRegisterTraining" style="padding: 10px 3px 3px 3px">
	<!--breadcrumb-->
	<div class="page-breadcrumb d-none d-sm-flex align-items-center mb-1">
		<div class="">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb mb-0 p-0">
					<li class="breadcrumb-item" style="font-size: 14px;"><i class="bx bx-home-alt"></i></li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm1}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm2}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm3}</li>
					<li class="breadcrumb-item" style="font-size: 14px;">${menuInfo.menuNm}</li>
				</ol>
			</nav>
		</div>
	</div>
	<!--end breadcrumb-->

	<!-- 검색 영역 -->
	<div class="card mb-1">
			<div class="card-body" style="padding: 8px;">
				<div class="row align-items-center">
					<div class="col-sm-1">
						<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm" name="s_year" id="s_year" title="연도 입력" />
					</div>
					<div class="col-sm-2">
						<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택"></select>
					</div>
					<div class="col-sm-auto">
						<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자" title="사용자 아이디" />
					</div>
					<div class="col-sm-auto">
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect01"><i class="bx bx-search"></i></button>
					</div>
					<div class="col-sm-auto">
						<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" title="사용자 이름" />
					</div>
					<div class="col-sm-3">
						<select class="form-select form-select-sm" name="s_hunryeongChasu" id="s_hunryeongChasu" title="훈련명 선택"></select>
					</div>
					<div class="col-sm-auto">
						<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드" />
					</div>
					<div class="col-sm-auto">
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect02"><i class="bx bx-search"></i></button>
					</div>
					<div class="col-sm-auto">
						<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" title="과목 이름" />
					</div>
					<div class="col-sm-auto">
						<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSelect03"><i class="bx bx-search"></i>조회</button>
					</div>
				</div>
			</div>
		</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-6">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">과정별 세부과제 ( 성적입력할 과제를 더블클릭하세요 )</div>
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm-12 d-flex" id="assessmentRegisterTraining-myContainer01">
					<div id="assessmentRegisterTraining-myGrid01" class="slick-container alpine-theme"></div>
				</div>
			</div>
				<div class="col-sm-6">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">등급조회</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="row">
							<div class="col-sm-12" id="gradeRegisterTraining-myContainer02">
								<div id="gradeRegisterTraining-myGrid02" class="slick-container alpine-theme"></div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row align-items-center mb-2">
				<div class="col-sm-6 d-flex">
					<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
					<div class="ms-1">후보생별 성적입력</div>
				</div>
				<div class="col-sm-5 text-end">									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave01"><i class="bx bx-save"></i>저장</button>									
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDelete01"><i class="bx bx-eraser"></i>삭제</button>	
					<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnPubilc01"><i class="bx bx-book-add"></i>공개</button>								
				</div>
				<div class="col-sm text-end" id="rowCnt01">총 0 건</div>
			</div>
			<div class="row align-items-center">
				<div class="col-sm d-flex" id="registerTraining-myContainer01">
					<div id="registerTraining-myGrid01" class="slick-container alpine-theme"></div>
				</div>
				<div id="registerTraining-pagination01" class="tui-pagination"></div>
			</div>
		</div>
	</div>
</div>