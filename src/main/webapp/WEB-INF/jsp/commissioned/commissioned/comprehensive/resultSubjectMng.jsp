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

<div class="page-content" id="commissionedResultSubjectMng" style="padding: 0.25rem 3px 3px 3px">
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
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div
						class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<select class="form-select form-select-sm" name="s_pyeonggaGb" id="s_pyeonggaGb" title="평가구분 선택"></select>
							<select class="form-select form-select-sm" name="s_selGb" id="s_selGb" title="조회구분 선택"></select>
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-4 d-flex gap-2">
						<select class="form-select form-select-sm" name="s_chasu" id="s_chasu" title="임평차수 선택"></select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<select class="form-select form-select-sm" name="s_pgHangmokCd" id="s_pgHangmokCd" title="평가과목 선택"></select>
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect01">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
			<div class="d-flex align-items-start">
				<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnExcel01"><i class="bx bx-spreadsheet"></i>엑셀</button>	
			</div>
		</div>
	</div>
	
	<!-- 리스트 영역 -->
	<div class="card mb-1">
		<div class="card-body" style="padding: 8px;">
			<div class="row">
				<div class="col-sm-4">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">평가과목</div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-12 d-flex" id="commissionedResultSubjectMng-myContainer01">
							<div id="commissionedResultSubjectMng-myGrid01" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
				<div class="col-sm-8">
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1" id="TITLE"></div>
							<div class="col-sm text-end">(더블클릭하세요)</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnJechul02"><i class="bx bx-plus"></i>확정</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnCancel02"><i class="bx bx-minus"></i>확정취소</button>
						</div>
						<div class="col-sm text-end" id="rowCnt02">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultSubjectMng-myContainer02">
							<div id="commissionedResultSubjectMng-myGrid02" class="slick-container alpine-theme"></div>
						</div>
					</div>
					<div class="row align-items-center mb-2">
						<div class="col-sm-6 d-flex">
							<div class="font-14 text-primary"><i class="bx bx-right-arrow"></i></div>
							<div class="ms-1">임관종합쳥가 결과리스트</div>
						</div>
						<div class="col-sm-6 text-end">
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnDownload03"><i class="bx bx-plus"></i>양식다운로드</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnUpload"><i class="bx bx-minus"></i>엑셀업로드</button>
							<button type="button" class="font-14 btn btn-sm btn-outline-primary" id="btnSave03"><i class="bx bx-save"></i>저장</button>		
						</div>
						<div class="col-sm text-end" id="rowCnt03">총 0 건</div>
					</div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="commissionedResultSubjectMng-myContainer03">
							<div id="commissionedResultSubjectMng-myGrid03" class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>		
</div>