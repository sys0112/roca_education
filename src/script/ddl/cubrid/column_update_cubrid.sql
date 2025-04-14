/* 첨부파일 아이디 컬럼 추가
     업무상 첨부파일 연계를 위해 file_id 컬럼을 테이블에 추가함 */

ALTER TABLE NCOA."gc_ip_chasu_m"
ADD "file_id" VARCHAR(20);