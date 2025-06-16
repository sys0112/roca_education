<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!-- 교관/훈육관 권한 부여 모달 -->
<div class="modal fade" id="submitRegisterTrainingModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
	<div class="modal-dialog modal-dialog-centered" style="max-width: 1200px;">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" style="color: blue">상대평가 인원 비율 검증</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
			</div>
			<div class="modal-body">
				<form class="form-valid" name="submitRegisterTrainingForm" id="submitRegisterTrainingForm">
					<input type="hidden" name="g_nyeondo" id="g_nyeondo" />
					<input type="hidden" name="g_gwajeongGb" id="g_gwajeongGb" />
					<input type="hidden" name="g_chasu" id="g_chasu" />
					<input type="hidden" name="g_gwamokCd" id="g_gwamokCd" />
					<input type="hidden" name="g_gwamokNm" id="g_gwamokNm" />
					<input type="hidden" name="g_gwajeCd" id="g_gwajeCd" />
					<input type="hidden" name="g_gwajeNm" id="g_gwajeNm" />
					<input type="hidden" name="g_sebuGwajeCd" id="g_sebuGwajeCd" />
					<input type="hidden" name="g_sebuGwajeNm" id="g_sebuGwajeNm" />
					<input type="hidden" name="g_dae" id="g_dae" />
					<input type="hidden" name="g_jung" id="g_jung" />
					<input type="hidden" name="g_sodae" id="g_sodae" />
					<input type="hidden" name="g_gyogwan" id="g_gyogwan" />
					<input type="hidden" name="g_adminYn" id="g_adminYn" />
					<!-- 상단 영역 -->
					<div class="card mb-1">
						<div class="card-body" style="padding: 8px;">
							<p id="gwamokText"></p>
							<p id="gwajeText"></p>
							<p id="sebuGwajeText"></p>
							<p>위 세부과제의 성적을 제출하시겠습니까?\n\n</p>
							<p>제출할 경우 더 이상 성적수정이 불가능하며,\n</p>
							<p>사관후보생에게 성적이 공개됩니다.</p>
						</div>
					</div>
				</form>

			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary cancel" data-bs-dismiss="modal">닫기</button>
				<button type="button" class="btn btn-primary confirm">처리</button>
			</div>
		</div>
	</div>
</div>

<script>

	
</script>
