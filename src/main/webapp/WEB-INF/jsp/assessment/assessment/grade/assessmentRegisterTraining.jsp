<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<%-- 오늘날짜 yyyy-MM-dd --%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="SYSDATE">
	<fmt:formatDate value="${now}" pattern="yyyy-MM-dd" />
</c:set>

<div class="page-content gap-2 flex-fill h-100" id="assessmentRegisterTraining" style="padding: 10px 3px 3px 3px">
	<!--breadcrumb-->	
	<!-- 검색 영역 -->
	<div class="card mb-1">
		<div class="card-body d-flex flex-row gap-4" style="padding: 8px;">
			<!-- 좌측 -->
			<div class="d-flex flex-column align-items-left gap-2">
				<!-- 윗줄 -->
				<div class="d-flex flex-column gap-2 w-80">
					<div class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
						<div class="col-4 d-flex gap-2">
							<input type="number" size="4" maxlength="4" value="${SYSDATE.substring(0, 4)}" class="form-control form-control-sm text-center" name="s_year" id="s_year" title="연도 입력" />
							<select class="form-select form-select-sm" name="s_gwajeongGb" id="s_gwajeongGb" title="과정구분 선택">
								<option value="" disabled selected hidden>과정구분</option>
							</select>
						</div>
						<div class="d-flex align-items-center gap-2 flex-fill">
							<input type="text" class="form-control form-control-sm" name="s_userId" id="s_userId" placeholder="사용자 아이디" title="사용자 아이디">
							<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect01">
								<i class="bx bx-search"></i>
							</button>
							<input type="text" class="form-control form-control-sm" name="s_userNm" id="s_userNm" placeholder="사용자 이름" title="사용자 이름" readonly disabled tabindex="-1">
						</div>
					</div>
				</div>
				<!-- 아랫줄 -->
				<div
					class="d-flex flex-row align-items-center flex-wrap gap-2 w-100">
					<div class="col-sm-4">
						<select class="form-select form-select-sm" name="s_hunryeonChasu" id="s_hunryeonChasu" title="훈련명 선택">
							<option value="" disabled selected hidden>훈련명</option>
						</select>
					</div>
					<div class="d-flex flex-row col-4 flex-fill gap-2">
						<input type="text" class="form-control form-control-sm" name="s_gwamokCd" id="s_gwamokCd" placeholder="과목코드" title="과목코드">
						<button type="button" class="btn btn-sm btn-outline-primary" id="btnSelect02">
							<i class="bx bx-search"></i>
						</button>
						<input type="text" class="form-control form-control-sm" name="s_gwamokNm" id="s_gwamokNm" placeholder="과목 이름" title="과목 이름"  readonly disabled tabindex="-1">
					</div>
				</div>
			</div>
			<!-- 조회 버튼 영역 -->
			<div class="d-flex align-items-start">
				<button type="button" class="btn btn-sm btn-outline-primary"
					id="btnSelect03">
					<i class="bx bx-search"></i> 조회
				</button>
			</div>
		</div>
	</div>
	<!-- 리스트 영역 -->
	<div class="card mb-1 flex-fill h-100">
		<div class="card-body d-flex flex-row gap-1 w-100" style="padding: 8px;">
			<!-- 왼쪽 카드 - 6 -->
			<div class="card col-7 overflow-scroll h-100" style="padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-row align-item-center w-100">
					<div class="d-flex flex-row flex-grow-1">
						<div class="font-14 text-primary">
							<i class="bx bx-right-arrow"></i>
						</div>
						<div>
							과목별 세부과제 <span class="text-danger">( 성적입력할 과제를 더블클릭하세요 )</span>
						</div>
					</div>
					<div class="text-end" id="rowCnt01">총 0 건</div>
				</div>
				<div class="row flex-grow-1">
					<div class="col-12 h-100" id="gradeassessmentRegisterTraining-myContainer01">
						<div id="assessmentRegisterTraining-myGrid01"
							class="slick-container alpine-theme h-100"></div>
					</div>
				</div>
			</div>
			<!-- 오른쪽 카드 - 4 -->
			<div class="card col-5 overflow-scroll h-100 d-flex flex-column" style="padding: 8px; margin-bottom: 0">
				<div class="d-flex flex-column align-item-center mb-2 gap-2">
					<div class="d-flex flex-row align-item-center">
						<div class="d-flex flex-row w-60">
							<div class="font-14 text-primary">
								<i class="bx bx-right-arrow"></i>
							</div>
							<div> 성적 입력대상 선택 </div>
						</div>
					</div>
					<div class="d-flex flex-row align-items-start">
						<table class="table table-bordered table-striped table-hover align-middle" style="max-width: 800px;">
							<tbody>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important;box-shadow: none;">미입력</td>
									<td style="box-shadow:none">세부과제 성적이 입력되지 않은 상태</td>
									<td style="box-shadow:none"></td>
								</tr>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important;">입력중</td>
									<td style="box-shadow:none">세부과제 성적이 1명이라도 입력된 상태</td>
									<td style="box-shadow:none"></td>
								</tr>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important; box-shadow: none;">성적공개</td>
									<td style="box-shadow:none">세부과제 성적이 후보생에게 공개된 상태</td>
									<td style="box-shadow:none">수정, 제출취소 및 기간변경 가능</td>
								</tr>
								<tr>
									<td class="table-light" style="width: 100px; background-color: #f8f9fa !important;">최종제출</td>
									<td style="box-shadow:none">과목성적과 평가결과 제출완료된 상태</td>
									<td style="box-shadow:none">수정, 제출취소 및 기간변경 불가</td>
								</tr>
							</tbody>
						</table>
				    </div>
					<div class="row align-items-center">
						<div class="col-sm-12" id="gradeassessmentRegisterTraining-myContainer02">
							<div id="assessmentRegisterTraining-myGrid02"
								class="slick-container alpine-theme"></div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
<script>
	$(document).ready(function() {
		$('#assessmentRegisterTraining').find("#s_year").on("change", function(e) {
		// 훈련명 select 설정
			$('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
					,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
			});
		});

		$('#assessmentRegisterTraining').find('#s_gwajeongGb').setCommonCodeList({
			daeCd  	 : 'DC010'
			,item02		 : "Y"
			,sayongYn 	 : "Y"
			,item03		 : "110"
			,callbackFunc : function() {
				//훈련명 조회
				$('#assessmentRegisterTraining').find('#s_hunryeonChasu').setCommonCodeList({
					url  	     : contextRoot + "/education/education/basicinfo/createTrainingSchedule/selectTrainingScheduleList.do"
					,valueField  : 'chasu'
					,labelField  : 'hunryeonNm'
					,s_year      : $('#assessmentRegisterTraining').find("#s_year").val()
					,s_gwajeongGb: $('#assessmentRegisterTraining').find("#s_gwajeongGb").val()
				});
			}
		});

		//---------------------------------------------------
		// 이벤트 핸들러
		//---------------------------------------------------
		// 조회
		$("#assessmentRegisterTraining").find("#btnSelect01").on("click", function() {
			// 사용자 검색 모달 열기
			var ajaxOption = {
				url: contextRoot + "/supervisor/system/auth/userAuthMng/selectUserList.do",
				data: {
					s_userId: $('#assessmentRegisterTraining').find("#s_userId").val(),
					s_userNm: $('#assessmentRegisterTraining').find("#s_userNm").val(),
				},
				success: function(responseData, resultList) {
					openModalPopup('searchUserModal');
				}
			};
			ajaxRequest(ajaxOption);
		});

		$('#assessmentRegisterTraining').find("#btnSelect02").on("click", function() {
			assessmentRegisterTraining.selectList02();
		});

		$('#assessmentRegisterTraining').find("#btnSelect03").on("click", function() {
			let params = {};
			
			// 각 값이 있을 때만 파라미터에 추가
			const year = $('#assessmentRegisterTraining').find("#s_year").val();
			const gwajeongGb = $('#assessmentRegisterTraining').find("#s_gwajeongGb").val();
			const chasu = $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val();
			const gwamokCd = $('#assessmentRegisterTraining').find("#s_gwamokCd").val();
			
			if (year) params.nyeondo = year;
			if (gwajeongGb) params.gwajeongGb = gwajeongGb;
			if (chasu) params.chasu = chasu;
			if (gwamokCd) params.gwamokCd = gwamokCd;
			
			assessmentRegisterTraining.selectList03(params);
		});

		// 사용자 검색 모달의 이벤트를 추가만 하고 기존 이벤트는 유지
		$("#searchUserModal").find(".confirm").on("click", function(e) {
			if (searchUserModal.setReturnItem()) {
				var returnItem = searchUserModal.returnItem;
				
				// 사용자 ID와 이름 설정
				$('#assessmentRegisterTraining').find("#s_userId").val(returnItem.userId);
				$('#assessmentRegisterTraining').find("#s_userNm").val(returnItem.userNm);
				closeModalPopup('searchUserModal');
			}
		});

		// 과목 검색 모달의 이벤트를 추가만 하고 기존 이벤트는 유지
		$("#searchSubjectModal").find(".confirm").on("click", function(e) {
			if (searchSubjectModal.setReturnItem()) {
				var returnItem = searchSubjectModal.returnItem;
				
				// 과목 정보 설정
				$('#assessmentRegisterTraining').find("#s_gwamokCd").val(returnItem.gwamokCd);
				$('#assessmentRegisterTraining').find("#s_gwamokNm").val(returnItem.gwamokNm);

				// 모달 닫기
				closeModalPopup('searchSubjectModal');
			}
		});
		var assessmentRegisterTraining = {
			initGrid01 : function() {
				if (assessmentRegisterTraining.dataView02) assessmentRegisterTraining.dataView02.destroy();
				if (assessmentRegisterTraining.grid01) assessmentRegisterTraining.grid01.destroy();

				assessmentRegisterTraining.columns02 = [
					{id: "no"             ,name: "No."        ,field: "no"              ,maxWidth:  40  ,cssClass: "text-center" ,resizable: false ,sortable: false},
					{id: "nyeondo"        ,name: "연도"        ,field: "nyeondo"         ,minWidth: 100  ,hidden: true},
					{id: "gwajeongGb"     ,name: "과정구분"     ,field: "gwajeongGb"      ,minWidth: 100  ,hidden: true},
					{id: "chasu"          ,name: "훈련명"       ,field: "chasu"          ,minWidth: 100  ,hidden: true},
					{id: "gwamokCd"       ,name: "과목코드"     ,field: "gwamokCd"       ,minWidth: 60   ,hidden: true},
					{id: "sebuGwajeCd"    ,name: "세부과제코드"  ,field: "sebuGwajeCd"    ,minWidth: 100  ,hidden: true},
					{id: "sebuGwajeNo"    ,name: "과제번호"     ,field: "sebuGwajeNo"    ,minWidth: 60   ,cssClass: "text-center" ,resizable: true ,sortable: false},
					{id: "sebuGwajeNm"    ,name: "과제명"       ,field: "sebuGwajeNm"    ,minWidth: 100  ,cssClass: ""           ,resizable: true ,sortable: false},
					{id: "baejeom"        ,name: "배점"        ,field: "baejeom"        ,minWidth: 60   ,cssClass: "text-center" ,resizable: true ,sortable: false},
					{id: "bigo"           ,name: "비고"        ,field: "bigo"           ,minWidth: 60   ,cssClass: ""           ,resizable: true ,sortable: false},
				];

				assessmentRegisterTraining.dataView02 = new Slick.Data.DataView({ inlineFilters: true });
				assessmentRegisterTraining.grid01 = new Slick.Grid("#assessmentRegisterTraining-myGrid01", assessmentRegisterTraining.dataView02, assessmentRegisterTraining.columns02, assessmentRegisterTraining.options02);
				assessmentRegisterTraining.grid01.setSelectionModel(new Slick.RowSelectionModel());

				assessmentRegisterTraining.resizer02 = new Slick.Plugins.Resizer({
					container: '#assessmentRegisterTraining-myContainer01',
					rightPadding: 0,    
					bottomPadding: 30,  
					minHeight: 100,     
					minWidth: 300,    
				}

				);
				assessmentRegisterTraining.grid01.registerPlugin(assessmentRegisterTraining.resizer02);
				
				// 총 건수 초기화
				$('#assessmentRegisterTraining').find('#rowCnt01').text("총 0 건");	    

				//---------------------------------------------------
				// 그리드 이벤트 처리
				//---------------------------------------------------
				assessmentRegisterTraining.dataView02.onRowsOrCountChanged.subscribe(function (e, args) {
					assessmentRegisterTraining.grid01.updateRowCount();
					assessmentRegisterTraining.grid01.render();
					
					// 총 건수 표시
					$('#assessmentRegisterTraining').find('#rowCnt01').text("총 " + args.itemCount + " 건");
				});
				
				assessmentRegisterTraining.dataView02.onRowsChanged.subscribe(function (e, args) {
					assessmentRegisterTraining.grid01.invalidateRows(args.rows);
					assessmentRegisterTraining.grid01.render();
				});
				
				assessmentRegisterTraining.grid01.onSort.subscribe(function (e, args) {
					sortCol = args.sortCol.field;
					
					// using native sort with comparer
					assessmentRegisterTraining.dataView02.sort(comparer, args.sortAsc);
				});

				assessmentRegisterTraining.grid01.onCellChange.subscribe(function (e, args) {
					// 해당 Row의 stat="R" 이면 "U"로 변경
					if (args.item.stat == "R") assessmentRegisterTraining.dataView02.items[args.row].stat = "U";
				});
				
				assessmentRegisterTraining.grid01.onSelectedRowsChanged.subscribe(function (e, args) {
					var item = assessmentRegisterTraining.dataView02.getItem(args.rows[0]);
				});
			},
			//---------------------------------------------------
			// 리스트 조회
			//---------------------------------------------------
			selectList01 : function() {
				var ajaxOption = {
						url : contextRoot + "/supervisor/system/auth/userAuthMng/selectUserList.do",
						data : {
							s_userId	: $('#assessmentRegisterTraining').find("#s_userId").val(),
							s_userNm	: $('#assessmentRegisterTraining').find("#s_userNm").val(),
						},
						success : assessmentRegisterTraining.selectListCallback01
				};
				ajaxRequest(ajaxOption);
			},
			selectListCallback01 : function(responseData, resultList) {
				openModalPopup('searchUserModal');
			},
			selectList02 : function(item) {
				var paramMap = new ParamMap();  // ParamMap 객체 생성
				paramMap.put("nyeondo", $('#assessmentRegisterTraining').find("#s_year").val());
				paramMap.put("gwajeongGb", $('#assessmentRegisterTraining').find("#s_gwajeongGb").val());
				paramMap.put("chasu", $('#assessmentRegisterTraining').find("#s_hunryeonChasu").val());
				paramMap.put("gwamokCd", $('#assessmentRegisterTraining').find("#s_gwamokCd").val());

				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/registerTask/selectGwajeList.do",
					data : paramMap,
					success : assessmentRegisterTraining.selectListCallback02
				};
				ajaxRequest(ajaxOption);
			},
			selectListCallback02 : function(responseData, resultList) {
				openModalPopup('searchSubjectModal');
			},
			selectList03 : function(item) {
				console.log(item)
				// 훈련명 필수값 체크
				if (!item.chasu) {
					warningModal.show("확인", "훈련명을 선택해 주세요.");
					return;
				}

				var ajaxOption = {
					url : contextRoot + "/assessment/assessment/standard/registerChecklist/selectSubjectDetailList.do",
					data : item,
					success : assessmentRegisterTraining.selectListCallback03
				};
				ajaxRequest(ajaxOption);
			},
			selectListCallback03 : function(responseData, resultList) {
				console.log(responseData)
				if (responseData.resultCode === "0" && resultList && resultList.length > 0) {
					assessmentRegisterTraining.initGrid01();
					
					assessmentRegisterTraining.data02 = resultList;
					
					for (var i = 0; i < assessmentRegisterTraining.data02.length; i++){
						assessmentRegisterTraining.data02[i].stat = "R";
						assessmentRegisterTraining.data02[i].id = "id_" + i;
						assessmentRegisterTraining.data02[i].no = i + 1;
						assessmentRegisterTraining.data02[i].sort = (assessmentRegisterTraining.data02[i].sort) ? assessmentRegisterTraining.data02[i].sort + "" : "";
					}
					assessmentRegisterTraining.dataView02.beginUpdate();
					assessmentRegisterTraining.dataView02.setItems(assessmentRegisterTraining.data02);
					assessmentRegisterTraining.dataView02.endUpdate();
					
					assessmentRegisterTraining.grid01.setFocus();
					assessmentRegisterTraining.grid01.invalidate();
					
					assessmentRegisterTraining.grid01.setActiveCell(0, 0);
				} 
			},
		}	
	})
</script>