CREATE TABLE "slice_slice"."assigned" (
  "learner" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "passage" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assigned_pk_72xowecbf7" PRIMARY KEY ("learner")
);

CREATE TABLE "slice_slice"."built" (
  "build" "__grizzle_slice"."domain_lcubkgychz" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__built_pk_5tj25hcq6k" PRIMARY KEY ("build")
);

CREATE TABLE "slice_slice"."chimed" (
  "hour" bigint NOT NULL,
  "bell" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chimed_pk_7p6ypuplhn" PRIMARY KEY ("hour", "bell")
);

CREATE TABLE "slice_slice"."concluded" (
  "learner" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "served" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "weighed" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__concluded_pk_b44jbktrki" PRIMARY KEY ("learner")
);

CREATE TABLE "slice_slice"."copied" (
  "relation" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "run" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__copied_pk_6dsi4gohbu" PRIMARY KEY ("relation", "run")
);

CREATE TABLE "slice_slice"."cursor" (
  "feed" "slice_slice"."feed" NOT NULL,
  "position" bigint NOT NULL,
  CONSTRAINT "__cursor_pk_wl2ngqny4j" PRIMARY KEY ("feed", "position")
);

CREATE TABLE "slice_slice"."delivered" (
  "attempt" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__delivered_pk_xzukubt47t" PRIMARY KEY ("attempt")
);

CREATE TABLE "slice_slice"."heard" (
  "key" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "answered" boolean NOT NULL,
  CONSTRAINT "__heard_pk_sdu7ysinks" PRIMARY KEY ("key")
);

CREATE TABLE "slice_slice"."item" (
  "feed" "slice_slice"."feed" NOT NULL,
  "seq" bigint NOT NULL,
  "n" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__item_pk_ai4obgmq4k" PRIMARY KEY ("feed", "seq", "n")
);

CREATE TABLE "slice_slice"."order" (
  "order" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice"."feed" NOT NULL,
  CONSTRAINT "__order_pk_qodq3est7o" PRIMARY KEY ("order")
);

CREATE TABLE "slice_slice"."passage" (
  "passage" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "topic" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "embedding" "vector_ext"."vector"(4) NOT NULL,
  CONSTRAINT "__passage_pk_kayjlxd3gv" PRIMARY KEY ("passage"),
  CONSTRAINT "__passage_norm_embedding_d2siyt575a" CHECK (("vector_ext"."vector_norm"("embedding") BETWEEN '3.3881317890172014e-21'::double precision AND '9223372036854776000'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice"."reviewed" (
  "review" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "group" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "count" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "total" bigint NOT NULL,
  CONSTRAINT "__reviewed_pk_z3sm6wzse2" PRIMARY KEY ("review", "group")
);

CREATE TABLE "slice_slice"."seen" (
  "learner" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "passage" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__seen_pk_g4ptcxwowb" PRIMARY KEY ("learner", "passage")
);

CREATE TABLE "slice_slice"."settled" (
  "batch" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__settled_pk_yitdz6z3ts" PRIMARY KEY ("batch")
);

CREATE TABLE "slice_slice"."summary" (
  "review" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "groups" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "total" bigint NOT NULL,
  CONSTRAINT "__summary_pk_rpajkerfah" PRIMARY KEY ("review")
);

CREATE TABLE "slice_slice"."tally" (
  "batch" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "count" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "total" bigint NOT NULL,
  CONSTRAINT "__tally_pk_7jc66uxxx4" PRIMARY KEY ("batch")
);

CREATE TABLE "slice_slice"."want" (
  "batch" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "size" bigint NOT NULL,
  CONSTRAINT "__want_pk_exjpgudfoz" PRIMARY KEY ("batch", "size")
);

CREATE TABLE "slice_slice"."weight" (
  "feed" "slice_slice"."feed" NOT NULL,
  "factor" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__weight_pk_p77rl634io" PRIMARY KEY ("feed", "factor")
);

CREATE TABLE "slice_slice_den"."assign_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_admitted_pk_gj2obtfaxk" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."assign_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_claim_pk_gy4yhzk2me" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."assign_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_done_pk_gzil7jvxpz" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."assign_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__assign_ended_pk_nriwwbcneu" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."assign_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_exhausted_pk_utz6lwqgv6" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."assign_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_failed_pk_ygxslcya4o" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."assign_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__assign_fenced_pk_y6jyfviepa" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."assign_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_finish_pk_kfe2ztwv2z" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__assign_finish_key_root_step_eqtmpheihj" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."assign_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__assign_held_pk_by245z7t45" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."assign_paused" (
  "target" "slice_slice_den"."assign_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_paused_pk_ulo4grv4e2" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."assign_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__assign_refusal_pk_xs5e4ryh4k" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__assign_refusal_nfc_law_lnyfua7ebu" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."assign_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_requested_with_pk_on2y3g7zqy" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."assign_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."assign_outcome" NOT NULL,
  CONSTRAINT "__assign_result_pk_i2yxmpkyzr" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."assign_resumed" (
  "target" "slice_slice_den"."assign_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__assign_resumed_pk_vy5pj6hbez" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."assign_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."assign_retry_why" NOT NULL,
  CONSTRAINT "__assign_retry_pk_4dcm5yzzhe" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."assign_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."assign_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__assign_root_pk_b23qqyryx4" PRIMARY KEY ("root"),
  CONSTRAINT "__assign_root_key_root_kind_albudrr2vv" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__assign_root_nfc_key_depry4o2rk" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."assign_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_scope_pk_xytntbncid" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__assign_scope_key_scope_6ayivwnr6w" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."assign_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_served_pk_gahaxyiegw" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."assign_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_skipped_pk_5qhgbueof7" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."assign_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_start_step_pk_jjcfkvptmp" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__assign_start_step_key_root_step_n7nc3rlewh" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."assign_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."assign_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__assign_step_pk_2oc4ehvfzd" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__assign_step_key_step_onrbsu6v67" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."audit" (
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "note" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__audit_pk_dcvpvv5cjz" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__audit_nfc_note_wxxbhjjsug" CHECK (("pg_catalog"."octet_length"("note") = "pg_catalog"."char_length"("note") OR "__grizzle_slice"."row_satmyic4tj"("note")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."chain_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_admitted_pk_iexc6ruxuv" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."chain_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__chain_claim_pk_nrr2rn3gui" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."chain_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_done_pk_tyyx2hmu3r" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."chain_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__chain_ended_pk_wusc7vjjx6" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."chain_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_exhausted_pk_nc4gvildnw" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."chain_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_failed_pk_m7o5m3xzrr" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."chain_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__chain_fenced_pk_wwbie4qq5k" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."chain_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_finish_pk_ebe75jmnzy" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__chain_finish_key_root_step_jhhtviztjs" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."chain_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__chain_held_pk_73idl7oo5c" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."chain_paused" (
  "target" "slice_slice_den"."chain_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__chain_paused_pk_oorovhvyps" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."chain_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__chain_refusal_pk_4j4yw3qc6m" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__chain_refusal_nfc_law_iaqz5egm5k" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."chain_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_requested_with_pk_lkg4jmp76c" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."chain_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."chain_outcome" NOT NULL,
  CONSTRAINT "__chain_result_pk_btw3jzlkgl" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."chain_resumed" (
  "target" "slice_slice_den"."chain_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__chain_resumed_pk_smdbyqzxn2" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."chain_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."chain_retry_why" NOT NULL,
  CONSTRAINT "__chain_retry_pk_522nodru3s" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."chain_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."chain_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__chain_root_pk_wqfycdg3x5" PRIMARY KEY ("root"),
  CONSTRAINT "__chain_root_key_root_kind_nrgbg46psl" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__chain_root_nfc_key_jf6pssl4hb" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."chain_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_scope_pk_fxzt444lf6" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__chain_scope_key_scope_w373uqpwyq" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."chain_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_served_pk_wzbdafznld" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."chain_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_skipped_pk_cjdtdttlyx" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."chain_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_start_step_pk_dgda7shxb4" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__chain_start_step_key_root_step_ncsd5g5nar" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."chain_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."chain_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__chain_step_pk_u6x5wnvfbv" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__chain_step_key_step_32tfhd2p5e" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."clock_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_admitted_pk_a7wwsyakra" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."clock_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__clock_claim_pk_ihqmnokjqm" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."clock_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_done_pk_f4vl6frrax" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."clock_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__clock_ended_pk_pqp6yh3qgg" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."clock_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_exhausted_pk_4m2tieyrky" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."clock_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_failed_pk_6twuzcs6kf" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."clock_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__clock_fenced_pk_mzppv2rrab" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."clock_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_finish_pk_eqj7fcnrnq" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__clock_finish_key_root_step_gg4t25lynz" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."clock_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__clock_held_pk_qqxrvee2gy" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."clock_paused" (
  "target" "slice_slice_den"."clock_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__clock_paused_pk_fsld2lekav" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."clock_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__clock_refusal_pk_dslb6cgxa3" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__clock_refusal_nfc_law_dolmbj7s3j" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."clock_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_requested_with_pk_4p3mwvs5e3" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."clock_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."clock_outcome" NOT NULL,
  CONSTRAINT "__clock_result_pk_yptcdjm6pu" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."clock_resumed" (
  "target" "slice_slice_den"."clock_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__clock_resumed_pk_iqjwv5tioc" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."clock_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."clock_retry_why" NOT NULL,
  CONSTRAINT "__clock_retry_pk_4kyiqeoeqd" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."clock_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."clock_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__clock_root_pk_rnmiw3efr2" PRIMARY KEY ("root"),
  CONSTRAINT "__clock_root_key_root_kind_e4vt5g6ggk" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__clock_root_nfc_key_vswjygeuyu" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."clock_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_scope_pk_dux445xz6c" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__clock_scope_key_scope_ikor7cy7lf" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."clock_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_served_pk_t5lm3cvd5b" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."clock_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_skipped_pk_2whj2jo6zo" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."clock_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_start_step_pk_qgw6bnuo54" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__clock_start_step_key_root_step_pknqcsg3yv" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."clock_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."clock_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__clock_step_pk_jjmk3diqpl" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__clock_step_key_step_hgcnovy6vv" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."fan_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_admitted_pk_jzt7rtrzny" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."fan_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "holds" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  "__pred_holds_lq7itfruzz" bigint GENERATED ALWAYS AS (CASE WHEN "holds" > 0::bigint THEN "holds"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__fan_claim_pk_e7zimqppco" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."fan_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_done_pk_5u65252q52" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."fan_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__fan_ended_pk_23aeteyyv7" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."fan_exclusive" (
  "kind" "slice_slice_den"."fan_root_kind" NOT NULL,
  "key" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__fan_exclusive_pk_m6sgdzlvmh" PRIMARY KEY ("kind", "key", "turn")
);

CREATE TABLE "slice_slice_den"."fan_exclusive_key" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "id" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__fan_exclusive_key_pk_dqq46aar7y" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_exclusive_key_nfc_key_77xxb5w7l6" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."fan_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_exhausted_pk_4t3sxjskvd" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."fan_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_failed_pk_z4etp5dmax" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."fan_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__fan_fenced_pk_6tkvirerez" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."fan_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_finish_pk_6mb33urjra" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_finish_key_root_step_4hpunaiysi" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."fan_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__fan_held_pk_4ic6tjvac4" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."fan_hold" (
  "resource" "slice_slice_den"."fan_resource" NOT NULL,
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "seat" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__next_holds_62qp3e5gsh" bigint NOT NULL,
  "__pred_at_xktcobhsti" bigint GENERATED ALWAYS AS (CASE WHEN "at" > 0::bigint THEN "at"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__fan_hold_pk_avuqdkljvb" PRIMARY KEY ("resource", "root", "step", "attempt"),
  CONSTRAINT "__fan_hold_key_root_step_attempt_at_vy3k4db54f" UNIQUE NULLS DISTINCT ("root", "step", "attempt", "at"),
  CONSTRAINT "__fan_hold_key_root_step_attempt_at_next_holds_tqunobacqw" UNIQUE NULLS DISTINCT ("root", "step", "attempt", "at", "__next_holds_62qp3e5gsh")
);

CREATE TABLE "slice_slice_den"."fan_paused" (
  "target" "slice_slice_den"."fan_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__fan_paused_pk_3eaz2xb4qg" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."fan_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__fan_refusal_pk_7va55wo2wj" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_refusal_nfc_law_dl4srb7443" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."fan_released" (
  "kind" "slice_slice_den"."fan_root_kind" NOT NULL,
  "key" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__fan_released_pk_kzdup6rx4m" PRIMARY KEY ("kind", "key", "turn")
);

CREATE TABLE "slice_slice_den"."fan_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_requested_with_pk_vaj2obx6si" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."fan_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."fan_outcome" NOT NULL,
  CONSTRAINT "__fan_result_pk_yeear352sx" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."fan_resumed" (
  "target" "slice_slice_den"."fan_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__fan_resumed_pk_w6ao5h3tp7" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."fan_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."fan_retry_why" NOT NULL,
  CONSTRAINT "__fan_retry_pk_7xubce4v66" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."fan_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."fan_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__fan_root_pk_jesu7xtefn" PRIMARY KEY ("root"),
  CONSTRAINT "__fan_root_key_root_kind_fhgsejgmzx" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__fan_root_nfc_key_oejkvxf3yu" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."fan_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_scope_pk_7bvjfihnef" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_scope_key_scope_ehh72plhww" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."fan_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_served_pk_hcfoxxhdsr" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."fan_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_skipped_pk_22erbmfzer" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."fan_start_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "child" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_start_scope_pk_nnms2gjwyi" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__fan_start_scope_key_root_child_7zmuuriysl" UNIQUE NULLS DISTINCT ("child", "root")
);

CREATE TABLE "slice_slice_den"."fan_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_start_step_pk_7e247xk4mz" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__fan_start_step_key_root_step_edhkhzfqxw" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."fan_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."fan_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__fan_step_pk_2f4tcxnofk" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_step_key_step_zhkwete5vm" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."fan_within" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "parent" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."fan_child_kind" NOT NULL,
  CONSTRAINT "__fan_within_pk_g5tswgjfa6" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."retry_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_admitted_pk_qyp7cminjx" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."retry_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__retry_claim_pk_aayzt5ni6z" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."retry_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_done_pk_vtkpce7rkq" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."retry_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__retry_ended_pk_hq35r7u2t2" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."retry_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_exhausted_pk_v56c23krid" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."retry_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_failed_pk_mygc4onczp" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."retry_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__retry_fenced_pk_umzicmiruo" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."retry_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_finish_pk_yhwp5uk5cg" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__retry_finish_key_root_step_lrmuwwupuk" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."retry_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__retry_held_pk_nvgeylmjp2" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."retry_paused" (
  "target" "slice_slice_den"."retry_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__retry_paused_pk_umm2nscqny" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."retry_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_refusal_pk_nifndsd6pp" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_refusal_nfc_law_uooi6aurkt" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."retry_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_requested_with_pk_hud2g5nhzq" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."retry_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."retry_outcome" NOT NULL,
  CONSTRAINT "__retry_result_pk_5fegihvmml" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."retry_resumed" (
  "target" "slice_slice_den"."retry_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__retry_resumed_pk_jdtjm5vy5r" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."retry_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."retry_retry_why" NOT NULL,
  CONSTRAINT "__retry_retry_pk_slrwn4rt5d" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."retry_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."retry_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__retry_root_pk_qi2iw36jky" PRIMARY KEY ("root"),
  CONSTRAINT "__retry_root_key_root_kind_fljwbhyeaq" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__retry_root_nfc_key_37ccx4p7aa" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."retry_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_scope_pk_fgji2phvxy" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__retry_scope_key_scope_cxzylhyf64" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."retry_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_served_pk_wgxtug7z34" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."retry_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_skipped_pk_au5z33ql7a" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."retry_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_start_step_pk_mp77csmi26" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__retry_start_step_key_root_step_zrielh73lq" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."retry_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."retry_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__retry_step_pk_opjqidwhzg" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_step_key_step_nrthvwlxer" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."review_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_admitted_pk_woy7ee4y4p" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."review_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "holds" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  "__pred_holds_lq7itfruzz" bigint GENERATED ALWAYS AS (CASE WHEN "holds" > 0::bigint THEN "holds"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__review_claim_pk_twa72qaol7" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."review_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_done_pk_ve6inioidy" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."review_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__review_ended_pk_2hihcuxln2" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."review_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_exhausted_pk_5bmktauwd3" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."review_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_failed_pk_7iszsjaybr" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."review_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__review_fenced_pk_chaexdbnzu" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."review_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_finish_pk_ovczbakxjz" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__review_finish_key_root_step_cq4yeqzi25" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."review_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__review_held_pk_cwyo7jovuu" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."review_hold" (
  "resource" "slice_slice_den"."review_resource" NOT NULL,
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "seat" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__next_holds_hd2pqy6tbd" bigint NOT NULL,
  "__pred_at_xktcobhsti" bigint GENERATED ALWAYS AS (CASE WHEN "at" > 0::bigint THEN "at"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__review_hold_pk_uhb6w3fp5v" PRIMARY KEY ("resource", "root", "step", "attempt"),
  CONSTRAINT "__review_hold_key_root_step_attempt_at_6p3v4lr6zi" UNIQUE NULLS DISTINCT ("root", "step", "attempt", "at"),
  CONSTRAINT "__review_hold_key_root_step_attempt_at_next_holds_ixjuwjpmbg" UNIQUE NULLS DISTINCT ("root", "step", "attempt", "at", "__next_holds_hd2pqy6tbd")
);

CREATE TABLE "slice_slice_den"."review_paused" (
  "target" "slice_slice_den"."review_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__review_paused_pk_eamccblv6g" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."review_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__review_refusal_pk_ajyglinn6r" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__review_refusal_nfc_law_47elrgyr4u" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."review_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_requested_with_pk_eauvdhg7kh" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."review_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."review_outcome" NOT NULL,
  CONSTRAINT "__review_result_pk_o5x5griurk" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."review_resumed" (
  "target" "slice_slice_den"."review_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__review_resumed_pk_jqgqbkvl65" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."review_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."review_retry_why" NOT NULL,
  CONSTRAINT "__review_retry_pk_is3m5sa5tx" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."review_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."review_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__review_root_pk_btvrw2kxvs" PRIMARY KEY ("root"),
  CONSTRAINT "__review_root_key_root_kind_g7dcwn7ekf" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__review_root_nfc_key_64me6c6nzl" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."review_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_scope_pk_grsivyyp7b" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__review_scope_key_scope_zikoayu732" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."review_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_served_pk_bkbrtbk3k7" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."review_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_skipped_pk_ymsn25w74u" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."review_start_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "child" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_start_scope_pk_qlm2r5uhqp" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__review_start_scope_key_root_child_cz7ajv7kqf" UNIQUE NULLS DISTINCT ("child", "root")
);

CREATE TABLE "slice_slice_den"."review_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_start_step_pk_w5suwqqg4p" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__review_start_step_key_root_step_sgv2fu4bpg" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."review_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."review_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__review_step_pk_gfbmnzqbc3" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__review_step_key_step_6zswnepqkd" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."review_within" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "parent" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."review_child_kind" NOT NULL,
  CONSTRAINT "__review_within_pk_ohgogpkz4s" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."sync_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_admitted_pk_ral53o3fpi" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."sync_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__sync_claim_pk_s2tqnziq4u" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."sync_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_done_pk_nllomjb7og" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."sync_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__sync_ended_pk_uxijjz7koz" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."sync_exclusive" (
  "kind" "slice_slice_den"."sync_root_kind" NOT NULL,
  "key" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__sync_exclusive_pk_joiibnjuvf" PRIMARY KEY ("kind", "key", "turn")
);

CREATE TABLE "slice_slice_den"."sync_exclusive_key" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "id" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__sync_exclusive_key_pk_dba4nxbky5" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__sync_exclusive_key_nfc_key_rnuofj7ojc" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."sync_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_exhausted_pk_ek6zxvo6it" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."sync_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_failed_pk_gqykngewxb" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."sync_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__sync_fenced_pk_tszx4qm2gz" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."sync_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_finish_pk_hn7tmx25xc" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__sync_finish_key_root_step_mccyu3467o" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."sync_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__sync_held_pk_wsme4moka4" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."sync_paused" (
  "target" "slice_slice_den"."sync_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__sync_paused_pk_tstk2okngj" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."sync_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__sync_refusal_pk_mbmfornc5c" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__sync_refusal_nfc_law_rqbaegddzc" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."sync_released" (
  "kind" "slice_slice_den"."sync_root_kind" NOT NULL,
  "key" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__sync_released_pk_k7qaw2iram" PRIMARY KEY ("kind", "key", "turn")
);

CREATE TABLE "slice_slice_den"."sync_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_requested_with_pk_dz754jk7j3" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."sync_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."sync_outcome" NOT NULL,
  CONSTRAINT "__sync_result_pk_jmwy2p3mqf" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."sync_resumed" (
  "target" "slice_slice_den"."sync_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__sync_resumed_pk_3xc5n2yvjk" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."sync_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."sync_retry_why" NOT NULL,
  CONSTRAINT "__sync_retry_pk_6q52red7iw" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."sync_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."sync_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__sync_root_pk_daktpubfe2" PRIMARY KEY ("root"),
  CONSTRAINT "__sync_root_key_root_kind_eiyeq632ma" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__sync_root_nfc_key_allild3skx" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."sync_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_scope_pk_bg72sm6p4z" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__sync_scope_key_scope_wd7ijpypy3" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."sync_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_served_pk_ed5gkrpyzv" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."sync_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_skipped_pk_yutjqacvws" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."sync_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_start_step_pk_4dv7h6kuu3" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__sync_start_step_key_root_step_otrdmdbrol" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."sync_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."sync_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__sync_step_pk_wfgcxdvbwo" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__sync_step_key_step_d7ugjkasz4" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."writeback_admitted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_admitted_pk_eplj3gsbzy" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."writeback_claim" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "until" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__root_yewsvvtcyz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "attempt" >= 1::bigint THEN "root" END) STORED,
  "__pred_attempt_oey4tm5xyl" bigint GENERATED ALWAYS AS (CASE WHEN "attempt" > 0::bigint THEN "attempt"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__writeback_claim_pk_j7bglnjq7b" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."writeback_done" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_done_pk_x32l3wxb3c" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."writeback_ended" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__writeback_ended_pk_atnezxtfz6" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."writeback_exhausted" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_exhausted_pk_sqddw6eedo" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."writeback_failed" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_failed_pk_g4uud6r5kb" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."writeback_fenced" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__writeback_fenced_pk_exblcoemag" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."writeback_finish" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_finish_pk_htcvidwpy6" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__writeback_finish_key_root_step_mwy36ww7ko" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."writeback_held" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__writeback_held_pk_5tktjcet5w" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."writeback_paused" (
  "target" "slice_slice_den"."writeback_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__pred_turn_qryngij6c4" bigint GENERATED ALWAYS AS (CASE WHEN "turn" > 0::bigint THEN "turn"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__writeback_paused_pk_ncs2aff76t" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."writeback_refusal" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "law" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__writeback_refusal_pk_lqictdn67w" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__writeback_refusal_nfc_law_nbr5mccavq" CHECK (("pg_catalog"."octet_length"("law") = "pg_catalog"."char_length"("law") OR "__grizzle_slice"."row_satmyic4tj"("law")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."writeback_requested_with" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "fingerprint" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "input" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_requested_with_pk_yiae7pktd3" PRIMARY KEY ("root")
);

CREATE TABLE "slice_slice_den"."writeback_result" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "outcome" "slice_slice_den"."writeback_outcome" NOT NULL,
  CONSTRAINT "__writeback_result_pk_lygppaax77" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."writeback_resumed" (
  "target" "slice_slice_den"."writeback_pausable" NOT NULL,
  "turn" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__writeback_resumed_pk_qrrua45xou" PRIMARY KEY ("target", "turn")
);

CREATE TABLE "slice_slice_den"."writeback_retry" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "why" "slice_slice_den"."writeback_retry_why" NOT NULL,
  CONSTRAINT "__writeback_retry_pk_j2ien3obty" PRIMARY KEY ("root", "step", "attempt")
);

CREATE TABLE "slice_slice_den"."writeback_root" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."writeback_root_kind" NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__writeback_root_pk_a5puwyrem6" PRIMARY KEY ("root"),
  CONSTRAINT "__writeback_root_key_root_kind_xcyyolrc7c" UNIQUE NULLS DISTINCT ("root", "kind"),
  CONSTRAINT "__writeback_root_nfc_key_wm3u6uegib" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."writeback_scope" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_scope_pk_aywjorzcsy" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__writeback_scope_key_scope_lessf5blgh" UNIQUE NULLS DISTINCT ("scope")
);

CREATE TABLE "slice_slice_den"."writeback_served" (
  "environment" "__grizzle_slice"."domain_k4n2uujlth" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "deployment" "__grizzle_slice"."domain_lgpvakza3v" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_served_pk_pw2fwekjjm" PRIMARY KEY ("environment", "at")
);

CREATE TABLE "slice_slice_den"."writeback_skipped" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "by" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_skipped_pk_3pijvusl26" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."writeback_start_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_start_step_pk_sp7hkcjz7m" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__writeback_start_step_key_root_step_td6hftw5pk" UNIQUE NULLS DISTINCT ("step", "root")
);

CREATE TABLE "slice_slice_den"."writeback_step" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "kind" "slice_slice_den"."writeback_kind" NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "due" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__writeback_step_pk_xsrl5j4mlf" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__writeback_step_key_step_js3rfiokua" UNIQUE NULLS DISTINCT ("step")
);

CREATE TABLE "slice_slice_den"."__assign_asked_ydsj2i3eaz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "from" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "to" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_asked_pk_5hpdamg2sv" PRIMARY KEY ("root", "from", "ordinal"),
  CONSTRAINT "__assign_asked_key_root_to_nusrq43or3" UNIQUE NULLS DISTINCT ("to", "root")
);

CREATE TABLE "slice_slice_den"."__assign_assignment_finish_output_tgx2l6dcwa" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_assignment_finish_output_pk_djholiuras" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__assign_assignment_input_jkityquzjz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "learner" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "topic" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "mode" "slice_slice_den"."__assign_assignment_input_mode_qgsuyzj2rf" NOT NULL,
  "__tag_kind_assignment_q5nqvzv6jc" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__assign_assignment_input_pk_rhoa22jovt" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__assign_assignment_input_nfc_learner_f5grh534sv" CHECK (("pg_catalog"."octet_length"("learner") = "pg_catalog"."char_length"("learner") OR "__grizzle_slice"."row_satmyic4tj"("learner")) IS TRUE),
  CONSTRAINT "__assign_assignment_input_nfc_topic_zjmr5iw2le" CHECK (("pg_catalog"."octet_length"("topic") = "pg_catalog"."char_length"("topic") OR "__grizzle_slice"."row_satmyic4tj"("topic")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_assignment_input_exclude_pk_53cp6tgi7q" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "__assign_assignment_input_exclude_nfc_value_i7gjxtfjlg" CHECK (("pg_catalog"."octet_length"("value") = "pg_catalog"."char_length"("value") OR "__grizzle_slice"."row_satmyic4tj"("value")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_assignment_input_mode_nearest_rphbo3zi77" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_assignment_input_mode_nearest_pk_fztb2eqo2a" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."__assign_assignment_input_mode_within_ct54emb5dy" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "radius" double precision NOT NULL,
  CONSTRAINT "__assign_assignment_input_mode_within_pk_udozvnjxuq" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "radius_finite" CHECK (("radius" > '-Infinity'::double precision AND "radius" < 'Infinity'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_assignment_input_near_6teditkssg" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" double precision NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_assignment_input_near_pk_yr4pki7m7t" PRIMARY KEY ("root", "scope", "ordinal"),
  CONSTRAINT "value_finite" CHECK (("value" > '-Infinity'::double precision AND "value" < 'Infinity'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_input_x2ivfl6dr6" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "learner" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "topic" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "vector" "vector_ext"."vector"(4) NOT NULL,
  "mode" "slice_slice_den"."__assign_decide_input_mode_uc225m6nfx" NOT NULL,
  CONSTRAINT "__assign_decide_input_pk_phi7dovwvq" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__assign_decide_input_norm_vector_it3heqzuab" CHECK (("vector_ext"."vector_norm"("vector") BETWEEN '3.3881317890172014e-21'::double precision AND '9223372036854776000'::double precision) IS TRUE),
  CONSTRAINT "__assign_decide_input_nfc_learner_5oygf3zxyl" CHECK (("pg_catalog"."octet_length"("learner") = "pg_catalog"."char_length"("learner") OR "__grizzle_slice"."row_satmyic4tj"("learner")) IS TRUE),
  CONSTRAINT "__assign_decide_input_nfc_topic_fhp4vbg7rr" CHECK (("pg_catalog"."octet_length"("topic") = "pg_catalog"."char_length"("topic") OR "__grizzle_slice"."row_satmyic4tj"("topic")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_decide_input_exclude_pk_emksiazulk" PRIMARY KEY ("root", "step", "ordinal"),
  CONSTRAINT "__assign_decide_input_exclude_nfc_value_ocitiw7qiq" CHECK (("pg_catalog"."octet_length"("value") = "pg_catalog"."char_length"("value") OR "__grizzle_slice"."row_satmyic4tj"("value")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_input_mode_nearest_cl7wnjtnl6" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_decide_input_mode_nearest_pk_ajsecg3xwl" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__assign_decide_input_mode_within_wyrtyk7xxz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "radius" double precision NOT NULL,
  CONSTRAINT "__assign_decide_input_mode_within_pk_5ir7rapaar" PRIMARY KEY ("root", "step"),
  CONSTRAINT "radius_finite" CHECK (("radius" > '-Infinity'::double precision AND "radius" < 'Infinity'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_output_lzpgzlkjyw" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "confidence" double precision NOT NULL,
  "stage" "slice_slice_den"."__assign_decide_output_stage_h6m76hjspn" NOT NULL,
  CONSTRAINT "__assign_decide_output_pk_tf6r7wtfse" PRIMARY KEY ("root", "step"),
  CONSTRAINT "confidence_finite" CHECK (("confidence" > '-Infinity'::double precision AND "confidence" < 'Infinity'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_output_stage_rest_zhvgamofet" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_decide_output_stage_rest_pk_6ufjdcdzhx" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__assign_decide_output_stage_serve_t5rc4e7rkh" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "passage" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "distance" double precision NOT NULL,
  CONSTRAINT "__assign_decide_output_stage_serve_pk_g54atpshow" PRIMARY KEY ("root", "step"),
  CONSTRAINT "distance_finite" CHECK (("distance" > '-Infinity'::double precision AND "distance" < 'Infinity'::double precision) IS TRUE),
  CONSTRAINT "__assign_decide_output_stage_serve_nfc_passage_dkaxusk4x6" CHECK (("pg_catalog"."octet_length"("passage") = "pg_catalog"."char_length"("passage") OR "__grizzle_slice"."row_satmyic4tj"("passage")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "passage" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "distance" double precision NOT NULL,
  "passed" boolean NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_decide_output_weighed_pk_gf74rfsfbw" PRIMARY KEY ("root", "step", "ordinal"),
  CONSTRAINT "distance_finite" CHECK (("distance" > '-Infinity'::double precision AND "distance" < 'Infinity'::double precision) IS TRUE),
  CONSTRAINT "__assign_decide_output_weighed_nfc_passage_wjiof7ghfs" CHECK (("pg_catalog"."octet_length"("passage") = "pg_catalog"."char_length"("passage") OR "__grizzle_slice"."row_satmyic4tj"("passage")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_decide_read_nearest_rpgjzn2izt" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_decide_read_nearest_pk_22bk6frvyf" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__assign_decide_read_nearest_rgphb72gov" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "passage" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "topic" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "distance" double precision NOT NULL,
  CONSTRAINT "__assign_decide_read_nearest_row_pk_j5pwukyltc" PRIMARY KEY ("digest")
);

CREATE TABLE "slice_slice_den"."__assign_decide_read_seen_imbphpples" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_decide_read_seen_pk_wllnx7uy5j" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__assign_decide_read_seen_74cjs74p4e" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "learner" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  "passage" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_decide_read_seen_row_pk_fab2ngfdqq" PRIMARY KEY ("digest")
);

CREATE TABLE "slice_slice_den"."__assign_embed_input_plsl5oyfme" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "learner" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "topic" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "mode" "slice_slice_den"."__assign_embed_input_mode_kmqv2n54cy" NOT NULL,
  CONSTRAINT "__assign_embed_input_pk_q4ezcfvwia" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__assign_embed_input_nfc_learner_upiyqomoem" CHECK (("pg_catalog"."octet_length"("learner") = "pg_catalog"."char_length"("learner") OR "__grizzle_slice"."row_satmyic4tj"("learner")) IS TRUE),
  CONSTRAINT "__assign_embed_input_nfc_topic_jp46wrjgf3" CHECK (("pg_catalog"."octet_length"("topic") = "pg_catalog"."char_length"("topic") OR "__grizzle_slice"."row_satmyic4tj"("topic")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_embed_input_exclude_pk_5bklowmkgt" PRIMARY KEY ("root", "step", "ordinal"),
  CONSTRAINT "__assign_embed_input_exclude_nfc_value_dnao3257h4" CHECK (("pg_catalog"."octet_length"("value") = "pg_catalog"."char_length"("value") OR "__grizzle_slice"."row_satmyic4tj"("value")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_embed_input_mode_nearest_arzebnvbjm" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__assign_embed_input_mode_nearest_pk_wiskd5j54m" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__assign_embed_input_mode_within_ngfsonab43" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "radius" double precision NOT NULL,
  CONSTRAINT "__assign_embed_input_mode_within_pk_zldmxccjlo" PRIMARY KEY ("root", "step"),
  CONSTRAINT "radius_finite" CHECK (("radius" > '-Infinity'::double precision AND "radius" < 'Infinity'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" double precision NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__assign_embed_input_near_pk_bkusmda72a" PRIMARY KEY ("root", "step", "ordinal"),
  CONSTRAINT "value_finite" CHECK (("value" > '-Infinity'::double precision AND "value" < 'Infinity'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__assign_embed_output_outjkqxuwn" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "vector" "vector_ext"."vector"(4) NOT NULL,
  CONSTRAINT "__assign_embed_output_pk_noiv3qgtry" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__assign_embed_output_norm_vector_yuy6gaplly" CHECK (("vector_ext"."vector_norm"("vector") BETWEEN '3.3881317890172014e-21'::double precision AND '9223372036854776000'::double precision) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__chain_chain_run_finish_output_c5x6npov3q" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_chain_run_finish_output_pk_hj22ebjnf7" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice_den"."__chain_chain_run_input_feed_tu7p4zezp4" NOT NULL,
  "pages" bigint NOT NULL,
  "__tag_kind_chain_run_ccthhdybqw" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__chain_chain_run_input_pk_ezbgzw4jha" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."__chain_next_hix6yqf25z" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "from" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "to" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_next_pk_qeumlilvtk" PRIMARY KEY ("root", "from", "ordinal"),
  CONSTRAINT "__chain_next_key_root_to_jwrkpakwhb" UNIQUE NULLS DISTINCT ("to", "root")
);

CREATE TABLE "slice_slice_den"."__chain_ordered_finish_output_v4b6b7jaop" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_ordered_finish_output_pk_t5k5pqxfdo" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__chain_ordered_input_tlj4ihbubo" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice_den"."__chain_ordered_input_feed_mnwz7hkicc" NOT NULL,
  "pages" bigint NOT NULL,
  "__tag_kind_ordered_ms3hwzrkhl" smallint GENERATED ALWAYS AS (1::smallint) STORED NOT NULL,
  CONSTRAINT "__chain_ordered_input_pk_iv2357obqh" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."__chain_page_input_kbmuk2fo2o" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice_den"."__chain_page_input_feed_3lfpnabckm" NOT NULL,
  "seq" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "pages" bigint NOT NULL,
  "from" "slice_slice_den"."__chain_page_input_from_ljl7e7xtn7" NOT NULL,
  CONSTRAINT "__chain_page_input_pk_xuafsbu5vz" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__chain_page_input_from_after_qvwx42yn2m" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "cursor" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__chain_page_input_from_after_pk_27wv7ugl5u" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__chain_page_input_from_after_nfc_cursor_zlicodrpx6" CHECK (("pg_catalog"."octet_length"("cursor") = "pg_catalog"."char_length"("cursor") OR "__grizzle_slice"."row_satmyic4tj"("cursor")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__chain_page_input_from_start_wbzkwsuky7" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_page_input_from_start_pk_jt2jw7yoa5" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__chain_page_output_ar56neu7kw" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "seq" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "items" bigint NOT NULL,
  "earlier" bigint NOT NULL,
  "next" "slice_slice_den"."__chain_page_output_next_xyyqk634nh" NOT NULL,
  CONSTRAINT "__chain_page_output_pk_whwnpdfgmi" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__chain_page_output_next_last_tgx42zdcar" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_page_output_next_last_pk_ndvjbzhklh" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__chain_page_output_next_next_7terkuywkv" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "cursor" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__chain_page_output_next_next_pk_sghdqao2bu" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__chain_page_output_next_next_nfc_cursor_yymwzgrzi2" CHECK (("pg_catalog"."octet_length"("cursor") = "pg_catalog"."char_length"("cursor") OR "__grizzle_slice"."row_satmyic4tj"("cursor")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__chain_page_read_earlier_33grnly7mg" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_page_read_earlier_pk_2xyyf45r3u" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_earlier_z5dqatdfnb" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice"."feed" NOT NULL,
  "seq" bigint NOT NULL,
  "n" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__chain_page_read_earlier_row_pk_fzp2fq7wlv" PRIMARY KEY ("digest")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_tree_mt76djloc5" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_page_read_tree_pk_yi4lj5ou7f" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "feed" "slice_slice"."feed" NOT NULL,
  "seq" bigint NOT NULL,
  "n" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "page" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__next_items_5tl7oia6yv" bigint NOT NULL,
  "__digest_ecbot2qmdp" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "page" > 0::bigint THEN "digest" END) STORED,
  "__pred_at_xktcobhsti" bigint GENERATED ALWAYS AS (CASE WHEN "at" > 0::bigint THEN "at"::numeric - (1::bigint)::numeric END) STORED,
  "__pred_page_iym2ugxyuh" bigint GENERATED ALWAYS AS (CASE WHEN "page" > 0::bigint THEN "page"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__chain_page_read_tree_items_pk_fay3dxulye" PRIMARY KEY ("digest", "at"),
  CONSTRAINT "__chain_page_read_tree_items_key_digest_at_next_fzbc5t6qus" UNIQUE NULLS DISTINCT ("digest", "at", "__next_items_5tl7oia6yv"),
  CONSTRAINT "__chain_page_read_tree_items_key_digest_at_yznpcdzuxe" UNIQUE NULLS DISTINCT ("__digest_ecbot2qmdp", "at")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "at_2" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "n" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__next_page_afs5c7c6az" bigint NOT NULL,
  "__pred_at_2_pcoygrjc6q" bigint GENERATED ALWAYS AS (CASE WHEN "at_2" > 0::bigint THEN "at_2"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__chain_page_read_tree_items_page_pk_37euj5r746" PRIMARY KEY ("digest", "at", "at_2"),
  CONSTRAINT "__chain_page_read_tree_items_page_key_digest_at_at_ekehnycxad" UNIQUE NULLS DISTINCT ("digest", "at", "at_2", "__next_page_afs5c7c6az")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice"."feed" NOT NULL,
  "factor" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "items" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "__digest_7nxtpg25rz" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "items" > 0::bigint THEN "digest" END) STORED,
  "__pred_items_3qltx5cx27" bigint GENERATED ALWAYS AS (CASE WHEN "items" > 0::bigint THEN "items"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__chain_page_read_tree_row_pk_krei6zvz6t" PRIMARY KEY ("digest"),
  CONSTRAINT "__chain_page_read_tree_row_key_digest_e3kzriq3cu" UNIQUE NULLS DISTINCT ("__digest_7nxtpg25rz")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_weights_fcely5x3ye" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__chain_page_read_weights_pk_7oohwtj6x4" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__chain_page_read_weights_as4vhffas4" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice"."feed" NOT NULL,
  "factor" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__chain_page_read_weights_row_pk_bmwffycauu" PRIMARY KEY ("digest")
);

CREATE TABLE "slice_slice_den"."__clock_chime_input_nc7szz5fdz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "hour" bigint NOT NULL,
  "bell" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__clock_chime_input_pk_rx6722hrpy" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__clock_chime_input_nfc_bell_utxzzwrgs5" CHECK (("pg_catalog"."octet_length"("bell") = "pg_catalog"."char_length"("bell") OR "__grizzle_slice"."row_satmyic4tj"("bell")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_chime_output_yk3jszl3nz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "hour" bigint NOT NULL,
  "bell" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__clock_chime_output_pk_aqm3k5vyxa" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__clock_chime_output_nfc_bell_ekstldmq4b" CHECK (("pg_catalog"."octet_length"("bell") = "pg_catalog"."char_length"("bell") OR "__grizzle_slice"."row_satmyic4tj"("bell")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_close_input_h75u27cqtv" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sitting" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "deadline" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__clock_close_input_pk_kzcush3qdx" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__clock_close_input_nfc_sitting_lsfgiwr6on" CHECK (("pg_catalog"."octet_length"("sitting") = "pg_catalog"."char_length"("sitting") OR "__grizzle_slice"."row_satmyic4tj"("sitting")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_close_output_eburj7fb27" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sitting" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "deadline" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  CONSTRAINT "__clock_close_output_pk_ckrp5oabyy" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__clock_close_output_nfc_sitting_kgp3sn3rvl" CHECK (("pg_catalog"."octet_length"("sitting") = "pg_catalog"."char_length"("sitting") OR "__grizzle_slice"."row_satmyic4tj"("sitting")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_hourly_finish_output_4z7ppwlpey" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_hourly_finish_output_pk_6bcdc5q3dt" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__clock_hourly_input_nq4knj5mda" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "hour" bigint NOT NULL,
  "bell" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_hourly_axvj7zlyzy" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__clock_hourly_input_pk_s536mhvux3" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__clock_hourly_input_nfc_bell_p63xcswts5" CHECK (("pg_catalog"."octet_length"("bell") = "pg_catalog"."char_length"("bell") OR "__grizzle_slice"."row_satmyic4tj"("bell")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "at" bigint NOT NULL,
  "member" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "member_digest" "__grizzle_slice"."sha256" COMPRESSION lz4 GENERATED ALWAYS AS ("__grizzle_slice"."text_digest_t4dd2q37je"("member")) STORED NOT NULL,
  CONSTRAINT "__clock_hourly_key_pk_iqlcy244pv" PRIMARY KEY ("root"),
  CONSTRAINT "__clock_hourly_key_key_at_member_digest_kkthzqojax" UNIQUE NULLS DISTINCT ("at", "member_digest"),
  CONSTRAINT "__clock_hourly_key_nfc_member_xc7bk6xtnm" CHECK (("pg_catalog"."octet_length"("member") = "pg_catalog"."char_length"("member") OR "__grizzle_slice"."row_satmyic4tj"("member")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_rechime_finish_output_gwjpsb53d7" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_rechime_finish_output_pk_ugycx7ovac" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__clock_rechime_input_4apbico7xo" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "hour" bigint NOT NULL,
  "bell" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_rechime_cb4tat2lzo" smallint GENERATED ALWAYS AS (1::smallint) STORED NOT NULL,
  CONSTRAINT "__clock_rechime_input_pk_spfmknlj2a" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__clock_rechime_input_nfc_bell_7kbe3y3wt7" CHECK (("pg_catalog"."octet_length"("bell") = "pg_catalog"."char_length"("bell") OR "__grizzle_slice"."row_satmyic4tj"("bell")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_rechime_key_klesyahidt" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "hour" bigint NOT NULL,
  "bell" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "bell_digest" "__grizzle_slice"."sha256" COMPRESSION lz4 GENERATED ALWAYS AS ("__grizzle_slice"."text_digest_t4dd2q37je"("bell")) STORED NOT NULL,
  CONSTRAINT "__clock_rechime_key_pk_wkzkglozgx" PRIMARY KEY ("root"),
  CONSTRAINT "__clock_rechime_key_key_hour_bell_digest_cef7cbfjky" UNIQUE NULLS DISTINCT ("hour", "bell_digest"),
  CONSTRAINT "__clock_rechime_key_nfc_bell_ctswy6bqo4" CHECK (("pg_catalog"."octet_length"("bell") = "pg_catalog"."char_length"("bell") OR "__grizzle_slice"."row_satmyic4tj"("bell")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__clock_sitting_finish_output_fwh455o2k3" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__clock_sitting_finish_output_pk_pejmuwtji5" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sitting" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "deadline" "__grizzle_slice"."domain_l563s3hiz6" NOT NULL,
  "__tag_kind_sitting_zbhu3onph5" smallint GENERATED ALWAYS AS (2::smallint) STORED NOT NULL,
  CONSTRAINT "__clock_sitting_input_pk_le4qxvpabo" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__clock_sitting_input_nfc_sitting_apl5zn6kel" CHECK (("pg_catalog"."octet_length"("sitting") = "pg_catalog"."char_length"("sitting") OR "__grizzle_slice"."row_satmyic4tj"("sitting")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_batch_finish_output_w3ybhcpn32" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_batch_finish_output_pk_mq5omzswqd" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__fan_batch_input_g7ltcwxihg" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "batch" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "size" bigint NOT NULL,
  CONSTRAINT "__fan_batch_input_pk_bmhyfuy2bw" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_batch_input_nfc_batch_6dphwgjq3o" CHECK (("pg_catalog"."octet_length"("batch") = "pg_catalog"."char_length"("batch") OR "__grizzle_slice"."row_satmyic4tj"("batch")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_dust_input_nl5ryyxwda" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sweep" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__fan_dust_input_pk_xyleoykgmc" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_dust_input_nfc_sweep_yeqo75zuu2" CHECK (("pg_catalog"."octet_length"("sweep") = "pg_catalog"."char_length"("sweep") OR "__grizzle_slice"."row_satmyic4tj"("sweep")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_dust_output_g3a5zvfwyn" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sweep" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__fan_dust_output_pk_3ve4gi5x6b" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_dust_output_nfc_sweep_yks2qpotav" CHECK (("pg_catalog"."octet_length"("sweep") = "pg_catalog"."char_length"("sweep") OR "__grizzle_slice"."row_satmyic4tj"("sweep")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_fan_run_finish_output_tihwjhg4ga" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_fan_run_finish_output_pk_rhhjregxru" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__fan_fan_run_input_lbk743wucv" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "batch" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "size" bigint NOT NULL,
  "__tag_kind_fan_run_2liqlumqkj" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__fan_fan_run_input_pk_tbzpgbwe7g" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_fan_run_input_nfc_batch_bgczsqw2kg" CHECK (("pg_catalog"."octet_length"("batch") = "pg_catalog"."char_length"("batch") OR "__grizzle_slice"."row_satmyic4tj"("batch")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_mop_input_dygkjxsbxg" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sweep" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__fan_mop_input_pk_jwnqekad76" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_mop_input_nfc_sweep_n42midjofx" CHECK (("pg_catalog"."octet_length"("sweep") = "pg_catalog"."char_length"("sweep") OR "__grizzle_slice"."row_satmyic4tj"("sweep")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_mop_output_tpbr6xzihr" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sweep" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__fan_mop_output_pk_rcebyoc32v" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_mop_output_nfc_sweep_mpvry4ziwm" CHECK (("pg_catalog"."octet_length"("sweep") = "pg_catalog"."char_length"("sweep") OR "__grizzle_slice"."row_satmyic4tj"("sweep")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_square_input_nrma7ymfpq" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "batch" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "n" bigint NOT NULL,
  CONSTRAINT "__fan_square_input_pk_uzumoizv53" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__fan_square_input_nfc_batch_um6xmblzlf" CHECK (("pg_catalog"."octet_length"("batch") = "pg_catalog"."char_length"("batch") OR "__grizzle_slice"."row_satmyic4tj"("batch")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_square_output_gjyqmfzpg4" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "square" bigint NOT NULL,
  CONSTRAINT "__fan_square_output_pk_wcgarjqvhr" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__fan_square_read_weights_cklyqzyxuu" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_square_read_weights_pk_ud7xb7oxor" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__fan_square_read_weights_eidey2ydan" (
  "digest" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "feed" "slice_slice"."feed" NOT NULL,
  "factor" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  CONSTRAINT "__fan_square_read_weights_row_pk_4cnblv4zgc" PRIMARY KEY ("digest")
);

CREATE TABLE "slice_slice_den"."__fan_sweep_finish_output_x6kmrogoe4" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_sweep_finish_output_pk_7dvx2ngckn" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "sweep" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_sweep_4lmrlblufr" smallint GENERATED ALWAYS AS (1::smallint) STORED NOT NULL,
  CONSTRAINT "__fan_sweep_input_pk_zzlgjjqr6f" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_sweep_input_nfc_sweep_h65ofaceu3" CHECK (("pg_catalog"."octet_length"("sweep") = "pg_catalog"."char_length"("sweep") OR "__grizzle_slice"."row_satmyic4tj"("sweep")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_wanted_finish_output_fbbbpc7sk2" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__fan_wanted_finish_output_pk_yzfwxx7lln" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__fan_wanted_input_chczog66p4" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "batch" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "size" bigint NOT NULL,
  "__tag_kind_wanted_lpgalpid4g" smallint GENERATED ALWAYS AS (2::smallint) STORED NOT NULL,
  CONSTRAINT "__fan_wanted_input_pk_dnq2nzzzkx" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__fan_wanted_input_nfc_batch_xblfjptiao" CHECK (("pg_catalog"."octet_length"("batch") = "pg_catalog"."char_length"("batch") OR "__grizzle_slice"."row_satmyic4tj"("batch")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__fan_wanted_key_zqopchzdok" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "batch" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "batch_digest" "__grizzle_slice"."sha256" COMPRESSION lz4 GENERATED ALWAYS AS ("__grizzle_slice"."text_digest_t4dd2q37je"("batch")) STORED NOT NULL,
  CONSTRAINT "__fan_wanted_key_pk_uqg7pqcckj" PRIMARY KEY ("root"),
  CONSTRAINT "__fan_wanted_key_key_batch_digest_otdiqnej2r" UNIQUE NULLS DISTINCT ("batch_digest"),
  CONSTRAINT "__fan_wanted_key_nfc_batch_k75av6zgsw" CHECK (("pg_catalog"."octet_length"("batch") = "pg_catalog"."char_length"("batch") OR "__grizzle_slice"."row_satmyic4tj"("batch")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_brittle_input_zxa27dfpcf" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_brittle_input_pk_tlqssexohy" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_brittle_input_nfc_key_5zx5xyaops" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_brittle_output_bvdj5xglgr" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_brittle_output_pk_oecjcng2s4" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_brittle_output_nfc_key_txckg4vwy2" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_ladders_finish_output_lamvpr56cy" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_ladders_finish_output_pk_5352zkn7xu" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "steadfast" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "brittle" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_ladders_amjml3bobr" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__retry_ladders_input_pk_5cdnkfgg3x" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__retry_ladders_input_nfc_steadfast_6bzal542e6" CHECK (("pg_catalog"."octet_length"("steadfast") = "pg_catalog"."char_length"("steadfast") OR "__grizzle_slice"."row_satmyic4tj"("steadfast")) IS TRUE),
  CONSTRAINT "__retry_ladders_input_nfc_brittle_drbtczm7sx" CHECK (("pg_catalog"."octet_length"("brittle") = "pg_catalog"."char_length"("brittle") OR "__grizzle_slice"."row_satmyic4tj"("brittle")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_patient_input_jgz2ypwo6h" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_patient_input_pk_74247zb7wo" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_patient_input_nfc_key_w7372jswt4" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_patient_output_4efhqtb55s" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_patient_output_pk_whtgus732k" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_patient_output_nfc_key_yp43a3kdrt" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_polite_input_i6nfplmbrq" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_polite_input_pk_ptzd72dxff" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_polite_input_nfc_key_bm7ph6ct5j" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_polite_output_5gkkilaesu" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_polite_output_pk_2kuwfluplv" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_polite_output_nfc_key_4mvo6itjnk" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_steadfast_input_ktw6jkjsgs" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_steadfast_input_pk_omubooh2k3" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_steadfast_input_nfc_key_2clz5px74a" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_steadfast_output_mluqjs7euo" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__retry_steadfast_output_pk_xyvfgnpd5w" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__retry_steadfast_output_nfc_key_gwhbnqey5e" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_throttled_finish_output_km4aldifvp" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_throttled_finish_output_pk_o6epepnuox" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__retry_throttled_input_khzxxl3wcp" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_throttled_uy63hl6qg7" smallint GENERATED ALWAYS AS (1::smallint) STORED NOT NULL,
  CONSTRAINT "__retry_throttled_input_pk_zv264azw4s" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__retry_throttled_input_nfc_key_d7lab5suoo" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__retry_unhurried_finish_output_tvybo25flf" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__retry_unhurried_finish_output_pk_d5mmuqfkuq" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__retry_unhurried_input_2o2io4czfn" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "key" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_unhurried_yf3vrtngno" smallint GENERATED ALWAYS AS (2::smallint) STORED NOT NULL,
  CONSTRAINT "__retry_unhurried_input_pk_g5dkiedexm" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__retry_unhurried_input_nfc_key_srxmbab3zz" CHECK (("pg_catalog"."octet_length"("key") = "pg_catalog"."char_length"("key") OR "__grizzle_slice"."row_satmyic4tj"("key")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__review_analyze_input_ihh24uynlq" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "review" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "group" bigint NOT NULL,
  "question" bigint NOT NULL,
  CONSTRAINT "__review_analyze_input_pk_jr7qmhqwgi" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__review_analyze_input_nfc_review_miah3oiuz4" CHECK (("pg_catalog"."octet_length"("review") = "pg_catalog"."char_length"("review") OR "__grizzle_slice"."row_satmyic4tj"("review")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__review_analyze_output_q7frt4d7gx" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "score" bigint NOT NULL,
  CONSTRAINT "__review_analyze_output_pk_35aclxnkmb" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__review_gather_input_ctew4fh6k4" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "review" "__grizzle_slice"."text_o4zkxhedpj" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_gather_input_pk_rllaxtocmq" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" bigint NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__review_gather_input_sizes_pk_w5cgw65wpx" PRIMARY KEY ("root", "step", "ordinal")
);

CREATE TABLE "slice_slice_den"."__review_gather_output_wu55xueycd" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "groups" bigint NOT NULL,
  CONSTRAINT "__review_gather_output_pk_fecesmjazj" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__review_questions_finish_output_fzoucv66df" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "count" bigint NOT NULL,
  "total" bigint NOT NULL,
  CONSTRAINT "__review_questions_finish_output_pk_36plo53gmb" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__review_questions_input_mdxrdossfi" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "review" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "group" bigint NOT NULL,
  "size" bigint NOT NULL,
  CONSTRAINT "__review_questions_input_pk_4d27veaz4g" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__review_questions_input_nfc_review_6vdmz3gxjx" CHECK (("pg_catalog"."octet_length"("review") = "pg_catalog"."char_length"("review") OR "__grizzle_slice"."row_satmyic4tj"("review")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__review_review_run_finish_output_t6i22fh3a6" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_review_run_finish_output_pk_qwfb4ycp7r" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__review_review_run_input_jzp47telwo" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "review" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_review_run_npquoqpyk4" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__review_review_run_input_pk_7ommryhd6b" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__review_review_run_input_nfc_review_5ygxpw4zlf" CHECK (("pg_catalog"."octet_length"("review") = "pg_catalog"."char_length"("review") OR "__grizzle_slice"."row_satmyic4tj"("review")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "value" bigint NOT NULL,
  "__root_yjobx7uyrd" "pg_catalog"."bytea" COMPRESSION lz4 GENERATED ALWAYS AS (CASE WHEN "ordinal" >= 1::bigint THEN "root" END) STORED,
  "__pred_ordinal_e545zctcav" bigint GENERATED ALWAYS AS (CASE WHEN "ordinal" > 0::bigint THEN "ordinal"::numeric - (1::bigint)::numeric END) STORED,
  CONSTRAINT "__review_review_run_input_sizes_pk_bguaae726h" PRIMARY KEY ("root", "scope", "ordinal")
);

CREATE TABLE "slice_slice_den"."__review_save_input_co47sfi2mr" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "review" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "group" bigint NOT NULL,
  "count" bigint NOT NULL,
  "total" bigint NOT NULL,
  CONSTRAINT "__review_save_input_pk_iaqr5cg2c2" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__review_save_input_nfc_review_s7vankgq2c" CHECK (("pg_catalog"."octet_length"("review") = "pg_catalog"."char_length"("review") OR "__grizzle_slice"."row_satmyic4tj"("review")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__review_save_output_lyuy6h4srf" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "total" bigint NOT NULL,
  CONSTRAINT "__review_save_output_pk_usbddkytv7" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__review_saved_5iq7m2fmyr" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "from" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "to" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_saved_pk_mrkz2ovxcx" PRIMARY KEY ("root", "from", "ordinal"),
  CONSTRAINT "__review_saved_key_root_to_hfwtbsvtvv" UNIQUE NULLS DISTINCT ("to", "root")
);

CREATE TABLE "slice_slice_den"."__review_split_ggs6ku5tr5" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "from" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "ordinal" "__grizzle_slice"."domain_4rhue24ldm" NOT NULL,
  "to" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__review_split_pk_im65kbvnho" PRIMARY KEY ("root", "from", "ordinal"),
  CONSTRAINT "__review_split_key_root_to_3bsdaxl7fd" UNIQUE NULLS DISTINCT ("to", "root")
);

CREATE TABLE "slice_slice_den"."__sync_build_input_2ax6pwgsaz" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "build" "__grizzle_slice"."domain_lcubkgychz" NOT NULL,
  CONSTRAINT "__sync_build_input_pk_wtjr2xzecg" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__sync_build_output_q4gdmteauj" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "build" "__grizzle_slice"."domain_lcubkgychz" NOT NULL,
  CONSTRAINT "__sync_build_output_pk_rhnco3epch" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__sync_copy_input_wrlz7dd6wx" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "relation" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "run" bigint NOT NULL,
  CONSTRAINT "__sync_copy_input_pk_nzsbbbp6o5" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__sync_copy_input_nfc_relation_45b6lbucg3" CHECK (("pg_catalog"."octet_length"("relation") = "pg_catalog"."char_length"("relation") OR "__grizzle_slice"."row_satmyic4tj"("relation")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__sync_copy_output_bgyc3dxoz3" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "run" bigint NOT NULL,
  CONSTRAINT "__sync_copy_output_pk_x6s2tcx7ot" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__sync_gold_finish_output_bli5mgqtdu" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_gold_finish_output_pk_3z5gemduto" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__sync_gold_input_3odt2l5j2i" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "build" "__grizzle_slice"."domain_lcubkgychz" NOT NULL,
  "__tag_kind_gold_phmoz6zyym" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__sync_gold_input_pk_wp7hfx6n2e" PRIMARY KEY ("root", "scope")
);

CREATE TABLE "slice_slice_den"."__sync_sync_run_finish_output_h7vi6bsoxq" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__sync_sync_run_finish_output_pk_n74f63qvg6" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "relation" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "run" bigint NOT NULL,
  "__tag_kind_sync_run_wmr74dvsia" smallint GENERATED ALWAYS AS (1::smallint) STORED NOT NULL,
  CONSTRAINT "__sync_sync_run_input_pk_cpbaujyjwv" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__sync_sync_run_input_nfc_relation_57ybjm52el" CHECK (("pg_catalog"."octet_length"("relation") = "pg_catalog"."char_length"("relation") OR "__grizzle_slice"."row_satmyic4tj"("relation")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__writeback_deliver_input_ka7ox24nbt" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__writeback_deliver_input_pk_i7vk7dq3eb" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__writeback_deliver_input_nfc_attempt_uoqqbr5ten" CHECK (("pg_catalog"."octet_length"("attempt") = "pg_catalog"."char_length"("attempt") OR "__grizzle_slice"."row_satmyic4tj"("attempt")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__writeback_deliver_output_qjzukfor3j" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  CONSTRAINT "__writeback_deliver_output_pk_jkhggp3cer" PRIMARY KEY ("root", "step"),
  CONSTRAINT "__writeback_deliver_output_nfc_attempt_d3cgtlctje" CHECK (("pg_catalog"."octet_length"("attempt") = "pg_catalog"."char_length"("attempt") OR "__grizzle_slice"."row_satmyic4tj"("attempt")) IS TRUE)
);

CREATE TABLE "slice_slice_den"."__writeback_writeback_finish_output_ckitnszwtc" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__writeback_writeback_finish_output_pk_payvcqalt7" PRIMARY KEY ("root", "step")
);

CREATE TABLE "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "scope" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "attempt" "pg_catalog"."text" COMPRESSION lz4 COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "__tag_kind_writeback_7zc6o24iqm" smallint GENERATED ALWAYS AS (0::smallint) STORED NOT NULL,
  CONSTRAINT "__writeback_writeback_input_pk_ejs235aju2" PRIMARY KEY ("root", "scope"),
  CONSTRAINT "__writeback_writeback_input_nfc_attempt_h53n5d6cwf" CHECK (("pg_catalog"."octet_length"("attempt") = "pg_catalog"."char_length"("attempt") OR "__grizzle_slice"."row_satmyic4tj"("attempt")) IS TRUE)
);

CREATE TABLE "__grizzle_slice"."judge_secret" ("secret") AS SELECT "pg_catalog"."sha256"("pg_catalog"."uuid_send"("pg_catalog"."gen_random_uuid"()) || "pg_catalog"."uuid_send"("pg_catalog"."gen_random_uuid"()));

ALTER TABLE "__grizzle_slice"."judge_secret" ALTER COLUMN "secret" SET COMPRESSION lz4;

REVOKE ALL ON TABLE "__grizzle_slice"."judge_secret" FROM PUBLIC;

CREATE TABLE "__grizzle_slice"."live_secret" ("secret") AS SELECT "pg_catalog"."sha256"("pg_catalog"."uuid_send"("pg_catalog"."gen_random_uuid"()) || "pg_catalog"."uuid_send"("pg_catalog"."gen_random_uuid"()));

ALTER TABLE "__grizzle_slice"."live_secret" ALTER COLUMN "secret" SET COMPRESSION lz4;

REVOKE ALL ON TABLE "__grizzle_slice"."live_secret" FROM PUBLIC;

ALTER TABLE "slice_slice"."passage" REPLICA IDENTITY FULL;

CREATE TABLE "__grizzle_slice"."sessions" (
  "__pid" integer NOT NULL,
  "__started" bigint NOT NULL,
  "__secret" "pg_catalog"."uuid" NOT NULL,
  CONSTRAINT "__sessions_pk" PRIMARY KEY ("__pid")
);

REVOKE ALL ON TABLE "__grizzle_slice"."sessions" FROM PUBLIC;

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."assigned"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."built"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."chimed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."concluded"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."copied"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."cursor"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."delivered"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."heard"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."item"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."order"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."passage"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."reviewed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."seen"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."settled"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."summary"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."tally"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."want"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice"."weight"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."assign_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."audit"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."chain_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."clock_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_exclusive"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_exclusive_key"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_hold"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_released"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_start_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."fan_within"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."retry_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_hold"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_start_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."review_within"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_exclusive"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_exclusive_key"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_released"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."sync_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_admitted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_claim"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_done"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_ended"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_exhausted"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_failed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_fenced"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_finish"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_held"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_paused"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_refusal"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_requested_with"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_result"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_resumed"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_retry"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_root"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_scope"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_served"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_skipped"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_start_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."writeback_step"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_asked_ydsj2i3eaz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_assignment_finish_output_tgx2l6dcwa"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_assignment_input_jkityquzjz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_assignment_input_mode_nearest_rphbo3zi77"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_assignment_input_mode_within_ct54emb5dy"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_assignment_input_near_6teditkssg"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_input_x2ivfl6dr6"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_input_mode_nearest_cl7wnjtnl6"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_input_mode_within_wyrtyk7xxz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_output_lzpgzlkjyw"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_output_stage_rest_zhvgamofet"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_output_stage_serve_t5rc4e7rkh"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_read_nearest_rpgjzn2izt"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_read_nearest_rgphb72gov"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_read_seen_imbphpples"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_decide_read_seen_74cjs74p4e"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_embed_input_plsl5oyfme"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_embed_input_mode_nearest_arzebnvbjm"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_embed_input_mode_within_ngfsonab43"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_embed_input_near_jmllazcmpe"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__assign_embed_output_outjkqxuwn"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_chain_run_finish_output_c5x6npov3q"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_next_hix6yqf25z"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_ordered_finish_output_v4b6b7jaop"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_ordered_input_tlj4ihbubo"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_input_kbmuk2fo2o"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_input_from_after_qvwx42yn2m"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_input_from_start_wbzkwsuky7"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_output_ar56neu7kw"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_output_next_last_tgx42zdcar"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_output_next_next_7terkuywkv"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_earlier_33grnly7mg"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_earlier_z5dqatdfnb"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_tree_mt76djloc5"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_weights_fcely5x3ye"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__chain_page_read_weights_as4vhffas4"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_chime_input_nc7szz5fdz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_chime_output_yk3jszl3nz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_close_input_h75u27cqtv"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_close_output_eburj7fb27"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_hourly_finish_output_4z7ppwlpey"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_hourly_input_nq4knj5mda"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_rechime_finish_output_gwjpsb53d7"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_rechime_input_4apbico7xo"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_rechime_key_klesyahidt"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_sitting_finish_output_fwh455o2k3"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_batch_finish_output_w3ybhcpn32"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_batch_input_g7ltcwxihg"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_dust_input_nl5ryyxwda"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_dust_output_g3a5zvfwyn"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_fan_run_finish_output_tihwjhg4ga"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_fan_run_input_lbk743wucv"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_mop_input_dygkjxsbxg"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_mop_output_tpbr6xzihr"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_square_input_nrma7ymfpq"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_square_output_gjyqmfzpg4"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_square_read_weights_cklyqzyxuu"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_square_read_weights_eidey2ydan"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_sweep_finish_output_x6kmrogoe4"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_wanted_finish_output_fbbbpc7sk2"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_wanted_input_chczog66p4"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__fan_wanted_key_zqopchzdok"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_brittle_input_zxa27dfpcf"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_brittle_output_bvdj5xglgr"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_ladders_finish_output_lamvpr56cy"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_ladders_input_kwlnpvmkji"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_patient_input_jgz2ypwo6h"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_patient_output_4efhqtb55s"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_polite_input_i6nfplmbrq"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_polite_output_5gkkilaesu"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_steadfast_input_ktw6jkjsgs"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_steadfast_output_mluqjs7euo"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_throttled_finish_output_km4aldifvp"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_throttled_input_khzxxl3wcp"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_unhurried_finish_output_tvybo25flf"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__retry_unhurried_input_2o2io4czfn"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_analyze_input_ihh24uynlq"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_analyze_output_q7frt4d7gx"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_gather_input_ctew4fh6k4"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_gather_output_wu55xueycd"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_questions_finish_output_fzoucv66df"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_questions_input_mdxrdossfi"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_review_run_finish_output_t6i22fh3a6"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_review_run_input_jzp47telwo"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_save_input_co47sfi2mr"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_save_output_lyuy6h4srf"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_saved_5iq7m2fmyr"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__review_split_ggs6ku5tr5"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_build_input_2ax6pwgsaz"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_build_output_q4gdmteauj"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_copy_input_wrlz7dd6wx"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_copy_output_bgyc3dxoz3"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_gold_finish_output_bli5mgqtdu"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_gold_input_3odt2l5j2i"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_sync_run_finish_output_h7vi6bsoxq"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__writeback_deliver_input_ka7ox24nbt"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__writeback_deliver_output_qjzukfor3j"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__writeback_writeback_finish_output_ckitnszwtc"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

ALTER TABLE "slice_slice"."assigned" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."built" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."chimed" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."concluded" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."copied" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."cursor" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."delivered" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."heard" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."item" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."order" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."passage" SET (fillfactor = 50);

ALTER TABLE "slice_slice"."reviewed" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."settled" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."summary" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."tally" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."want" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice"."weight" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."assign_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."assign_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."assign_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."assign_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."assign_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."audit" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."chain_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."chain_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."chain_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."chain_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."chain_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."clock_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."clock_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."clock_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."clock_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."clock_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_exclusive" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_released" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."fan_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."retry_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."retry_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."retry_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."retry_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."retry_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."review_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."review_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."review_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."review_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."review_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_exclusive" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_released" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."sync_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."writeback_paused" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."writeback_requested_with" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."writeback_resumed" SET (autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."writeback_root" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."writeback_served" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__assign_decide_read_nearest_rgphb72gov" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__assign_decide_read_seen_74cjs74p4e" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__chain_page_read_earlier_z5dqatdfnb" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__chain_page_read_weights_as4vhffas4" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__clock_rechime_key_klesyahidt" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__fan_square_read_weights_eidey2ydan" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

ALTER TABLE "slice_slice_den"."__fan_wanted_key_zqopchzdok" SET (autovacuum_freeze_min_age = 0, toast.autovacuum_freeze_min_age = 0);

CREATE UNLOGGED TABLE "__grizzle_slice"."head_assign_claim_attempt_h744pvqs3v" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_assign_claim_attempt_pk_ukplhioyap" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_assign_claim_attempt_h744pvqs3v" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_chain_claim_attempt_n5yg3h2b6a" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_chain_claim_attempt_pk_uil6dupsak" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_chain_claim_attempt_n5yg3h2b6a" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_clock_claim_attempt_ddh5rjlfkk" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_clock_claim_attempt_pk_qk5yhk2dpe" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_clock_claim_attempt_ddh5rjlfkk" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_fan_claim_attempt_u34lm72lgr" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_fan_claim_attempt_pk_fxxlbksulz" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_fan_claim_attempt_u34lm72lgr" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_retry_claim_attempt_exbl6vgycp" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_retry_claim_attempt_pk_ejhdquayr7" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_retry_claim_attempt_exbl6vgycp" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_review_claim_attempt_lsmvyy7ajm" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_review_claim_attempt_pk_zws5xp3jki" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_review_claim_attempt_lsmvyy7ajm" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_sync_claim_attempt_dtv5nw4b3m" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_sync_claim_attempt_pk_xgyze7x7sx" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_sync_claim_attempt_dtv5nw4b3m" FROM PUBLIC;

CREATE UNLOGGED TABLE "__grizzle_slice"."head_writeback_claim_attempt_pk673p2jar" (
  "root" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  "step" "__grizzle_slice"."sha256" COMPRESSION lz4 NOT NULL,
  CONSTRAINT "__head_writeback_claim_attempt_pk_iervt3geuj" PRIMARY KEY ("root", "step")
);

REVOKE ALL ON TABLE "__grizzle_slice"."head_writeback_claim_attempt_pk673p2jar" FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_assign_claim_attempt_wafvnidpqp"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__assign_claim_pk_gy4yhzk2me) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_assign_claim_attempt_h744pvqs3v" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_assign_claim_attempt_pk_ukplhioyap" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."assign_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_assign_claim_attempt_wafvnidpqp"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_chain_claim_attempt_fn4w5elo4b"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__chain_claim_pk_nrr2rn3gui) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_chain_claim_attempt_n5yg3h2b6a" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_chain_claim_attempt_pk_uil6dupsak" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."chain_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_chain_claim_attempt_fn4w5elo4b"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_clock_claim_attempt_ofrgvxuwnp"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__clock_claim_pk_ihqmnokjqm) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_clock_claim_attempt_ddh5rjlfkk" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_clock_claim_attempt_pk_qk5yhk2dpe" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."clock_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_clock_claim_attempt_ofrgvxuwnp"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_fan_claim_attempt_chhiwa5h36"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__fan_claim_pk_e7zimqppco) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_fan_claim_attempt_u34lm72lgr" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_fan_claim_attempt_pk_fxxlbksulz" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."fan_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_fan_claim_attempt_chhiwa5h36"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_retry_claim_attempt_djs2c6uume"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__retry_claim_pk_aayzt5ni6z) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_retry_claim_attempt_exbl6vgycp" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_retry_claim_attempt_pk_ejhdquayr7" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."retry_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_retry_claim_attempt_djs2c6uume"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_review_claim_attempt_xxo4vl3amg"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__review_claim_pk_twa72qaol7) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_review_claim_attempt_lsmvyy7ajm" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_review_claim_attempt_pk_zws5xp3jki" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."review_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_review_claim_attempt_xxo4vl3amg"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_sync_claim_attempt_26b5li3j4v"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__sync_claim_pk_s2tqnziq4u) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_sync_claim_attempt_dtv5nw4b3m" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_sync_claim_attempt_pk_xgyze7x7sx" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."sync_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_sync_claim_attempt_26b5li3j4v"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."stamp_writeback_claim_attempt_iasyjokmx7"("__children_1" "__grizzle_slice"."sha256"[], "__children_2" "__grizzle_slice"."sha256"[]) RETURNS TABLE("root" "__grizzle_slice"."sha256", "step" "__grizzle_slice"."sha256", "attempt" "__grizzle_slice"."domain_4rhue24ldm")
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_ONLY_SCAN(r6@r5 slice_slice_den.__writeback_claim_pk_j7bglnjq7b) NO_GATHER(r6@r5) NO_GATHER(r3)'
AS $$
BEGIN
  INSERT INTO "__grizzle_slice"."head_writeback_claim_attempt_pk673p2jar" AS "r1" ("root", "step") SELECT DISTINCT "r2"."c1", ("__children_2")["r2"."c2"] FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r2"("c1", "c2") ORDER BY "r2"."c1", ("__children_2")["r2"."c2"] ON CONFLICT ON CONSTRAINT "__head_writeback_claim_attempt_pk_iervt3geuj" DO UPDATE SET "step" = "r1"."step" WHERE false ;
  RETURN QUERY SELECT "r3"."c1", "r3"."c2", "r3"."c3" FROM (SELECT DISTINCT "r4"."c1", ("__children_2")["r4"."c2"], COALESCE((SELECT "r5"."c1" FROM (SELECT "r6"."attempt" FROM "slice_slice_den"."writeback_claim" AS "r6" WHERE "r6"."root" = "r4"."c1" AND "r6"."step" = ("__children_2")["r4"."c2"] ORDER BY "r6"."attempt" DESC LIMIT 1::bigint OFFSET 0) AS "r5"("c1")) + 1::bigint, 0::bigint)::"__grizzle_slice"."domain_4rhue24ldm" FROM "pg_catalog"."unnest"("__children_1") WITH ORDINALITY AS "r4"("c1", "c2")) AS "r3"("c1", "c2", "c3") ;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."stamp_writeback_claim_attempt_iasyjokmx7"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) FROM PUBLIC;

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_assign_claim_attempt_h744pvqs3v"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_chain_claim_attempt_n5yg3h2b6a"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_clock_claim_attempt_ddh5rjlfkk"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_fan_claim_attempt_u34lm72lgr"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_retry_claim_attempt_exbl6vgycp"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_review_claim_attempt_lsmvyy7ajm"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_sync_claim_attempt_dtv5nw4b3m"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

CREATE TRIGGER "__truncate"
  BEFORE TRUNCATE ON "__grizzle_slice"."head_writeback_claim_attempt_pk673p2jar"
  FOR EACH STATEMENT EXECUTE FUNCTION "__grizzle_slice"."truncate_guard"();

ALTER TABLE "slice_slice_den"."assign_claim" ADD CONSTRAINT "__assign_claim_fk_root_step_pred_attempt_bt5m6xhi43" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."assign_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."assign_paused" ADD CONSTRAINT "__assign_paused_fk_target_pred_turn_xgirbknudp" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."assign_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."assign_requested_with" ADD CONSTRAINT "__assign_requested_with_fk_root_zx4lvtx6x5" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."assign_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."assign_resumed" ADD CONSTRAINT "__assign_resumed_fk_target_turn_3xan3ax2be" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."assign_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."assign_scope" ADD CONSTRAINT "__assign_scope_fk_root_j4jocebgtw" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."assign_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."assign_skipped"
  ADD CONSTRAINT "__assign_skipped_fk_by_2bt5slbwgj" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."assign_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__assign_skipped_fk_scope_x4sryze463" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."assign_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."chain_claim" ADD CONSTRAINT "__chain_claim_fk_root_step_pred_attempt_fmwmco64ak" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."chain_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."chain_paused" ADD CONSTRAINT "__chain_paused_fk_target_pred_turn_mokmv27wuy" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."chain_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."chain_requested_with" ADD CONSTRAINT "__chain_requested_with_fk_root_kaou5g6ytt" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."chain_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."chain_resumed" ADD CONSTRAINT "__chain_resumed_fk_target_turn_qdtxs3euay" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."chain_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."chain_scope" ADD CONSTRAINT "__chain_scope_fk_root_3oxsnvnyqm" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."chain_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."chain_skipped"
  ADD CONSTRAINT "__chain_skipped_fk_by_s5hrvg2lf3" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."chain_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__chain_skipped_fk_scope_2p7bml3674" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."chain_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."clock_claim" ADD CONSTRAINT "__clock_claim_fk_root_step_pred_attempt_s6bkkwaqnz" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."clock_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."clock_paused" ADD CONSTRAINT "__clock_paused_fk_target_pred_turn_7tgjovpr6x" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."clock_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."clock_requested_with" ADD CONSTRAINT "__clock_requested_with_fk_root_pyuj4tglmv" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."clock_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."clock_resumed" ADD CONSTRAINT "__clock_resumed_fk_target_turn_45dwn4cwo5" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."clock_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."clock_scope" ADD CONSTRAINT "__clock_scope_fk_root_xasutriv42" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."clock_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."clock_skipped"
  ADD CONSTRAINT "__clock_skipped_fk_by_nuxpfr6rlt" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."clock_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__clock_skipped_fk_scope_oi3a3bn4yj" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."clock_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_claim"
  ADD CONSTRAINT "__fan_claim_fk_root_step_attempt_pred_holds_pred_32qdc2urld" FOREIGN KEY ("root", "step", "attempt", "__pred_holds_lq7itfruzz", "__pred_holds_lq7itfruzz") REFERENCES "slice_slice_den"."fan_hold" ("root", "step", "attempt", "at", "__next_holds_62qp3e5gsh") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__fan_claim_fk_root_step_pred_attempt_thlj3gkwmg" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."fan_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."fan_exclusive" ADD CONSTRAINT "__fan_exclusive_fk_kind_key_pred_turn_dyvewabv75" FOREIGN KEY ("kind", "key", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."fan_released" ("kind", "key", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_hold" ADD CONSTRAINT "__fan_hold_fk_root_step_attempt_pred_at_at_fgjqjcfapp" FOREIGN KEY ("root", "step", "attempt", "__pred_at_xktcobhsti", "at") REFERENCES "slice_slice_den"."fan_hold" ("root", "step", "attempt", "at", "__next_holds_62qp3e5gsh") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."fan_paused" ADD CONSTRAINT "__fan_paused_fk_target_pred_turn_flvtnhgqoq" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."fan_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_released" ADD CONSTRAINT "__fan_released_fk_kind_key_turn_3w24p2wqa2" FOREIGN KEY ("kind", "key", "turn") REFERENCES "slice_slice_den"."fan_exclusive" ("kind", "key", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_requested_with" ADD CONSTRAINT "__fan_requested_with_fk_root_4p6mpdfivp" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."fan_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_resumed" ADD CONSTRAINT "__fan_resumed_fk_target_turn_c5d76zka2w" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."fan_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_scope" ADD CONSTRAINT "__fan_scope_fk_root_peo7vjux2b" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."fan_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."fan_skipped"
  ADD CONSTRAINT "__fan_skipped_fk_by_ptbn5ftpw3" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."fan_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__fan_skipped_fk_scope_5rsfnka2al" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."fan_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."retry_claim" ADD CONSTRAINT "__retry_claim_fk_root_step_pred_attempt_ygcziesx4q" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."retry_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."retry_paused" ADD CONSTRAINT "__retry_paused_fk_target_pred_turn_i33p2skdd4" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."retry_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."retry_requested_with" ADD CONSTRAINT "__retry_requested_with_fk_root_xpqnsapd2c" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."retry_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."retry_resumed" ADD CONSTRAINT "__retry_resumed_fk_target_turn_x2e4jllxuy" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."retry_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."retry_scope" ADD CONSTRAINT "__retry_scope_fk_root_p6ulzqc36r" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."retry_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."retry_skipped"
  ADD CONSTRAINT "__retry_skipped_fk_by_jf24rn5sep" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."retry_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__retry_skipped_fk_scope_my57tu4oty" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."retry_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."review_claim"
  ADD CONSTRAINT "__review_claim_fk_root_step_attempt_pred_holds_pred_ogrssb3myq" FOREIGN KEY ("root", "step", "attempt", "__pred_holds_lq7itfruzz", "__pred_holds_lq7itfruzz") REFERENCES "slice_slice_den"."review_hold" ("root", "step", "attempt", "at", "__next_holds_hd2pqy6tbd") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__review_claim_fk_root_step_pred_attempt_77xjl3onsd" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."review_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."review_hold" ADD CONSTRAINT "__review_hold_fk_root_step_attempt_pred_at_at_celzxhtvtr" FOREIGN KEY ("root", "step", "attempt", "__pred_at_xktcobhsti", "at") REFERENCES "slice_slice_den"."review_hold" ("root", "step", "attempt", "at", "__next_holds_hd2pqy6tbd") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."review_paused" ADD CONSTRAINT "__review_paused_fk_target_pred_turn_rig5fmgcvc" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."review_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."review_requested_with" ADD CONSTRAINT "__review_requested_with_fk_root_qr6x7qjzy6" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."review_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."review_resumed" ADD CONSTRAINT "__review_resumed_fk_target_turn_nvm252hscc" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."review_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."review_scope" ADD CONSTRAINT "__review_scope_fk_root_rc4vyqpoku" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."review_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."review_skipped"
  ADD CONSTRAINT "__review_skipped_fk_by_mzoxrlpp7w" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."review_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__review_skipped_fk_scope_zgzwa7kzos" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."review_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_claim" ADD CONSTRAINT "__sync_claim_fk_root_step_pred_attempt_bol6pjm3eo" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."sync_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."sync_exclusive" ADD CONSTRAINT "__sync_exclusive_fk_kind_key_pred_turn_opo5gkimc4" FOREIGN KEY ("kind", "key", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."sync_released" ("kind", "key", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_paused" ADD CONSTRAINT "__sync_paused_fk_target_pred_turn_ovy6ezc3ey" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."sync_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_released" ADD CONSTRAINT "__sync_released_fk_kind_key_turn_e54e5at4ya" FOREIGN KEY ("kind", "key", "turn") REFERENCES "slice_slice_den"."sync_exclusive" ("kind", "key", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_requested_with" ADD CONSTRAINT "__sync_requested_with_fk_root_bihshryreo" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."sync_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_resumed" ADD CONSTRAINT "__sync_resumed_fk_target_turn_x3nw56h4tx" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."sync_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_scope" ADD CONSTRAINT "__sync_scope_fk_root_wx7v6qyztc" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."sync_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."sync_skipped"
  ADD CONSTRAINT "__sync_skipped_fk_by_wk5g3hkdey" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."sync_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__sync_skipped_fk_scope_hufe6pzhes" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."sync_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."writeback_claim" ADD CONSTRAINT "__writeback_claim_fk_root_step_pred_attempt_4zvl2uw25a" FOREIGN KEY ("__root_yewsvvtcyz", "step", "__pred_attempt_oey4tm5xyl") REFERENCES "slice_slice_den"."writeback_ended" ("root", "step", "attempt") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."writeback_paused" ADD CONSTRAINT "__writeback_paused_fk_target_pred_turn_rvsgo6wgpe" FOREIGN KEY ("target", "__pred_turn_qryngij6c4") REFERENCES "slice_slice_den"."writeback_resumed" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."writeback_requested_with" ADD CONSTRAINT "__writeback_requested_with_fk_root_72fgh2eqe3" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."writeback_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."writeback_resumed" ADD CONSTRAINT "__writeback_resumed_fk_target_turn_vfx6l6vk75" FOREIGN KEY ("target", "turn") REFERENCES "slice_slice_den"."writeback_paused" ("target", "turn") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."writeback_scope" ADD CONSTRAINT "__writeback_scope_fk_root_ewz6khigbz" FOREIGN KEY ("root") REFERENCES "slice_slice_den"."writeback_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."writeback_skipped"
  ADD CONSTRAINT "__writeback_skipped_fk_by_3dxz35zl4d" FOREIGN KEY ("by") REFERENCES "slice_slice_den"."writeback_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__writeback_skipped_fk_scope_4nuhyyemgw" FOREIGN KEY ("scope") REFERENCES "slice_slice_den"."writeback_root" ("root") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_assignment_input_jkityquzjz" ADD CONSTRAINT "__assign_assignment_input_fk_scope_tag_kind_646lzaw56q" FOREIGN KEY ("scope", "__tag_kind_assignment_q5nqvzv6jc") REFERENCES "slice_slice_den"."assign_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" ADD CONSTRAINT "__assign_assignment_input_exclude_fk_root_scope_xyfmadmy2x" FOREIGN KEY ("__root_yjobx7uyrd", "scope", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" ("root", "scope", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_assignment_input_near_6teditkssg" ADD CONSTRAINT "__assign_assignment_input_near_fk_root_scope_pred_irjyvyphrh" FOREIGN KEY ("__root_yjobx7uyrd", "scope", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__assign_assignment_input_near_6teditkssg" ("root", "scope", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" ADD CONSTRAINT "__assign_decide_input_exclude_fk_root_step_pred_vc4il3cgp6" FOREIGN KEY ("__root_yjobx7uyrd", "step", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" ("root", "step", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" ADD CONSTRAINT "__assign_decide_output_weighed_fk_root_step_pred_ii5u7bfryh" FOREIGN KEY ("__root_yjobx7uyrd", "step", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" ("root", "step", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_decide_read_nearest_rpgjzn2izt" ADD CONSTRAINT "__assign_decide_read_nearest_fk_digest_bpdnxpzp5m" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__assign_decide_read_nearest_rgphb72gov" ("digest") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_decide_read_seen_imbphpples" ADD CONSTRAINT "__assign_decide_read_seen_fk_digest_zjwk3f7pfz" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__assign_decide_read_seen_74cjs74p4e" ("digest") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" ADD CONSTRAINT "__assign_embed_input_exclude_fk_root_step_pred_pcwizkmay4" FOREIGN KEY ("__root_yjobx7uyrd", "step", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" ("root", "step", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" ADD CONSTRAINT "__assign_embed_input_near_fk_root_step_pred_ordinal_tmq3bjkufn" FOREIGN KEY ("__root_yjobx7uyrd", "step", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" ("root", "step", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2" ADD CONSTRAINT "__chain_chain_run_input_fk_scope_tag_kind_chain_run_5wb4haod5z" FOREIGN KEY ("scope", "__tag_kind_chain_run_ccthhdybqw") REFERENCES "slice_slice_den"."chain_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__chain_ordered_input_tlj4ihbubo" ADD CONSTRAINT "__chain_ordered_input_fk_scope_tag_kind_ordered_3oj5bnc73t" FOREIGN KEY ("scope", "__tag_kind_ordered_ms3hwzrkhl") REFERENCES "slice_slice_den"."chain_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__chain_page_read_earlier_33grnly7mg" ADD CONSTRAINT "__chain_page_read_earlier_fk_digest_draxd5jrld" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__chain_page_read_earlier_z5dqatdfnb" ("digest") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_mt76djloc5" ADD CONSTRAINT "__chain_page_read_tree_fk_digest_cz6fzlmtk4" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" ("digest") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd"
  ADD CONSTRAINT "__chain_page_read_tree_items_fk_digest_myuh5xjhli" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" ("__digest_7nxtpg25rz") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__chain_page_read_tree_items_fk_digest_at_pred_page_haxewfwuj2" FOREIGN KEY ("digest", "at", "__pred_page_iym2ugxyuh", "__pred_page_iym2ugxyuh") REFERENCES "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" ("digest", "at", "at_2", "__next_page_afs5c7c6az") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__chain_page_read_tree_items_fk_digest_pred_at_at_ezqrnfzxva" FOREIGN KEY ("digest", "__pred_at_xktcobhsti", "at") REFERENCES "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" ("digest", "at", "__next_items_5tl7oia6yv") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp"
  ADD CONSTRAINT "__chain_page_read_tree_items_page_fk_digest_at_ew7yrdvugr" FOREIGN KEY ("digest", "at") REFERENCES "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" ("__digest_ecbot2qmdp", "at") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED,
  ADD CONSTRAINT "__chain_page_read_tree_items_page_fk_digest_at_pred_cj4tbtytwd" FOREIGN KEY ("digest", "at", "__pred_at_2_pcoygrjc6q", "at_2") REFERENCES "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" ("digest", "at", "at_2", "__next_page_afs5c7c6az") MATCH SIMPLE;

ALTER TABLE "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" ADD CONSTRAINT "__chain_page_read_tree_row_fk_digest_pred_items_te532yfbhd" FOREIGN KEY ("digest", "__pred_items_3qltx5cx27", "__pred_items_3qltx5cx27") REFERENCES "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" ("digest", "at", "__next_items_5tl7oia6yv") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__chain_page_read_weights_fcely5x3ye" ADD CONSTRAINT "__chain_page_read_weights_fk_digest_73zfvhpwus" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__chain_page_read_weights_as4vhffas4" ("digest") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__clock_hourly_input_nq4knj5mda" ADD CONSTRAINT "__clock_hourly_input_fk_scope_tag_kind_hourly_yqnjwt5yzr" FOREIGN KEY ("scope", "__tag_kind_hourly_axvj7zlyzy") REFERENCES "slice_slice_den"."clock_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__clock_rechime_input_4apbico7xo" ADD CONSTRAINT "__clock_rechime_input_fk_scope_tag_kind_rechime_4vcrpzgvzf" FOREIGN KEY ("scope", "__tag_kind_rechime_cb4tat2lzo") REFERENCES "slice_slice_den"."clock_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz" ADD CONSTRAINT "__clock_sitting_input_fk_scope_tag_kind_sitting_v4ep6mjxje" FOREIGN KEY ("scope", "__tag_kind_sitting_zbhu3onph5") REFERENCES "slice_slice_den"."clock_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__fan_fan_run_input_lbk743wucv" ADD CONSTRAINT "__fan_fan_run_input_fk_scope_tag_kind_fan_run_nkgxbb32ui" FOREIGN KEY ("scope", "__tag_kind_fan_run_2liqlumqkj") REFERENCES "slice_slice_den"."fan_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__fan_square_read_weights_cklyqzyxuu" ADD CONSTRAINT "__fan_square_read_weights_fk_digest_rnvv6wpz4y" FOREIGN KEY ("digest") REFERENCES "slice_slice_den"."__fan_square_read_weights_eidey2ydan" ("digest") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj" ADD CONSTRAINT "__fan_sweep_input_fk_scope_tag_kind_sweep_m67ubjgrsc" FOREIGN KEY ("scope", "__tag_kind_sweep_4lmrlblufr") REFERENCES "slice_slice_den"."fan_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__fan_wanted_input_chczog66p4" ADD CONSTRAINT "__fan_wanted_input_fk_scope_tag_kind_wanted_3573mr5njd" FOREIGN KEY ("scope", "__tag_kind_wanted_lpgalpid4g") REFERENCES "slice_slice_den"."fan_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" ADD CONSTRAINT "__retry_ladders_input_fk_scope_tag_kind_ladders_erl4knm7ui" FOREIGN KEY ("scope", "__tag_kind_ladders_amjml3bobr") REFERENCES "slice_slice_den"."retry_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__retry_throttled_input_khzxxl3wcp" ADD CONSTRAINT "__retry_throttled_input_fk_scope_tag_kind_throttled_trbhgfiswb" FOREIGN KEY ("scope", "__tag_kind_throttled_uy63hl6qg7") REFERENCES "slice_slice_den"."retry_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__retry_unhurried_input_2o2io4czfn" ADD CONSTRAINT "__retry_unhurried_input_fk_scope_tag_kind_unhurried_4hx7yzieur" FOREIGN KEY ("scope", "__tag_kind_unhurried_yf3vrtngno") REFERENCES "slice_slice_den"."retry_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" ADD CONSTRAINT "__review_gather_input_sizes_fk_root_step_pred_oebvwidbtm" FOREIGN KEY ("__root_yjobx7uyrd", "step", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" ("root", "step", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__review_review_run_input_jzp47telwo" ADD CONSTRAINT "__review_review_run_input_fk_scope_tag_kind_review_mewu5adpnd" FOREIGN KEY ("scope", "__tag_kind_review_run_npquoqpyk4") REFERENCES "slice_slice_den"."review_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" ADD CONSTRAINT "__review_review_run_input_sizes_fk_root_scope_pred_72aqqzv6rv" FOREIGN KEY ("__root_yjobx7uyrd", "scope", "__pred_ordinal_e545zctcav") REFERENCES "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" ("root", "scope", "ordinal") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__sync_gold_input_3odt2l5j2i" ADD CONSTRAINT "__sync_gold_input_fk_scope_tag_kind_gold_jrvjw7qlef" FOREIGN KEY ("scope", "__tag_kind_gold_phmoz6zyym") REFERENCES "slice_slice_den"."sync_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy" ADD CONSTRAINT "__sync_sync_run_input_fk_scope_tag_kind_sync_run_5ldve3xhyp" FOREIGN KEY ("scope", "__tag_kind_sync_run_wmr74dvsia") REFERENCES "slice_slice_den"."sync_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

ALTER TABLE "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs" ADD CONSTRAINT "__writeback_writeback_input_fk_scope_tag_kind_wy35jinrsh" FOREIGN KEY ("scope", "__tag_kind_writeback_7zc6o24iqm") REFERENCES "slice_slice_den"."writeback_root" ("root", "kind") MATCH SIMPLE DEFERRABLE INITIALLY DEFERRED;

COMMENT ON CONSTRAINT "__assigned_pk_72xowecbf7" ON "slice_slice"."assigned" IS 'primary key of Assigned';

COMMENT ON CONSTRAINT "__built_pk_5tj25hcq6k" ON "slice_slice"."built" IS 'primary key of Built';

COMMENT ON CONSTRAINT "__chimed_pk_7p6ypuplhn" ON "slice_slice"."chimed" IS 'primary key of Chimed';

COMMENT ON CONSTRAINT "__concluded_pk_b44jbktrki" ON "slice_slice"."concluded" IS 'primary key of Concluded';

COMMENT ON CONSTRAINT "__copied_pk_6dsi4gohbu" ON "slice_slice"."copied" IS 'primary key of Copied';

COMMENT ON CONSTRAINT "__cursor_pk_wl2ngqny4j" ON "slice_slice"."cursor" IS 'primary key of Cursor';

COMMENT ON CONSTRAINT "__delivered_pk_xzukubt47t" ON "slice_slice"."delivered" IS 'primary key of Delivered';

COMMENT ON CONSTRAINT "__heard_pk_sdu7ysinks" ON "slice_slice"."heard" IS 'primary key of Heard';

COMMENT ON CONSTRAINT "__item_pk_ai4obgmq4k" ON "slice_slice"."item" IS 'primary key of Item';

COMMENT ON CONSTRAINT "__order_pk_qodq3est7o" ON "slice_slice"."order" IS 'primary key of Order';

COMMENT ON CONSTRAINT "__passage_pk_kayjlxd3gv" ON "slice_slice"."passage" IS 'primary key of Passage';

COMMENT ON CONSTRAINT "__passage_norm_embedding_d2siyt575a" ON "slice_slice"."passage" IS 'cosine norm check of Passage.embedding';

COMMENT ON CONSTRAINT "__reviewed_pk_z3sm6wzse2" ON "slice_slice"."reviewed" IS 'primary key of Reviewed';

COMMENT ON CONSTRAINT "__seen_pk_g4ptcxwowb" ON "slice_slice"."seen" IS 'primary key of Seen';

COMMENT ON CONSTRAINT "__settled_pk_yitdz6z3ts" ON "slice_slice"."settled" IS 'primary key of Settled';

COMMENT ON CONSTRAINT "__summary_pk_rpajkerfah" ON "slice_slice"."summary" IS 'primary key of Summary';

COMMENT ON CONSTRAINT "__tally_pk_7jc66uxxx4" ON "slice_slice"."tally" IS 'primary key of Tally';

COMMENT ON CONSTRAINT "__want_pk_exjpgudfoz" ON "slice_slice"."want" IS 'primary key of Want';

COMMENT ON CONSTRAINT "__weight_pk_p77rl634io" ON "slice_slice"."weight" IS 'primary key of Weight';

COMMENT ON CONSTRAINT "__assign_admitted_pk_gj2obtfaxk" ON "slice_slice_den"."assign_admitted" IS 'primary key of AssignAdmitted';

COMMENT ON CONSTRAINT "__assign_claim_pk_gy4yhzk2me" ON "slice_slice_den"."assign_claim" IS 'primary key of AssignClaim';

COMMENT ON CONSTRAINT "__assign_done_pk_gzil7jvxpz" ON "slice_slice_den"."assign_done" IS 'primary key of AssignDone';

COMMENT ON CONSTRAINT "__assign_ended_pk_nriwwbcneu" ON "slice_slice_den"."assign_ended" IS 'primary key of AssignEnded';

COMMENT ON CONSTRAINT "__assign_exhausted_pk_utz6lwqgv6" ON "slice_slice_den"."assign_exhausted" IS 'primary key of AssignExhausted';

COMMENT ON CONSTRAINT "__assign_failed_pk_ygxslcya4o" ON "slice_slice_den"."assign_failed" IS 'primary key of AssignFailed';

COMMENT ON CONSTRAINT "__assign_fenced_pk_y6jyfviepa" ON "slice_slice_den"."assign_fenced" IS 'primary key of AssignFenced';

COMMENT ON CONSTRAINT "__assign_finish_pk_kfe2ztwv2z" ON "slice_slice_den"."assign_finish" IS 'primary key of AssignFinish';

COMMENT ON CONSTRAINT "__assign_finish_key_root_step_eqtmpheihj" ON "slice_slice_den"."assign_finish" IS 'key AssignFinish(root, step)';

COMMENT ON CONSTRAINT "__assign_held_pk_by245z7t45" ON "slice_slice_den"."assign_held" IS 'primary key of AssignHeld';

COMMENT ON CONSTRAINT "__assign_paused_pk_ulo4grv4e2" ON "slice_slice_den"."assign_paused" IS 'primary key of AssignPaused';

COMMENT ON CONSTRAINT "__assign_refusal_pk_xs5e4ryh4k" ON "slice_slice_den"."assign_refusal" IS 'primary key of AssignRefusal';

COMMENT ON CONSTRAINT "__assign_refusal_nfc_law_lnyfua7ebu" ON "slice_slice_den"."assign_refusal" IS 'NFC check of AssignRefusal.law';

COMMENT ON CONSTRAINT "__assign_requested_with_pk_on2y3g7zqy" ON "slice_slice_den"."assign_requested_with" IS 'primary key of AssignRequestedWith';

COMMENT ON CONSTRAINT "__assign_result_pk_i2yxmpkyzr" ON "slice_slice_den"."assign_result" IS 'primary key of AssignResult';

COMMENT ON CONSTRAINT "__assign_resumed_pk_vy5pj6hbez" ON "slice_slice_den"."assign_resumed" IS 'primary key of AssignResumed';

COMMENT ON CONSTRAINT "__assign_retry_pk_4dcm5yzzhe" ON "slice_slice_den"."assign_retry" IS 'primary key of AssignRetry';

COMMENT ON CONSTRAINT "__assign_root_pk_b23qqyryx4" ON "slice_slice_den"."assign_root" IS 'primary key of AssignRoot';

COMMENT ON CONSTRAINT "__assign_root_key_root_kind_albudrr2vv" ON "slice_slice_den"."assign_root" IS 'key AssignRoot(root, kind)';

COMMENT ON CONSTRAINT "__assign_root_nfc_key_depry4o2rk" ON "slice_slice_den"."assign_root" IS 'NFC check of AssignRoot.key';

COMMENT ON CONSTRAINT "__assign_scope_pk_xytntbncid" ON "slice_slice_den"."assign_scope" IS 'primary key of AssignScope';

COMMENT ON CONSTRAINT "__assign_scope_key_scope_6ayivwnr6w" ON "slice_slice_den"."assign_scope" IS 'key AssignScope(scope)';

COMMENT ON CONSTRAINT "__assign_served_pk_gahaxyiegw" ON "slice_slice_den"."assign_served" IS 'primary key of AssignServed';

COMMENT ON CONSTRAINT "__assign_skipped_pk_5qhgbueof7" ON "slice_slice_den"."assign_skipped" IS 'primary key of AssignSkipped';

COMMENT ON CONSTRAINT "__assign_start_step_pk_jjcfkvptmp" ON "slice_slice_den"."assign_start_step" IS 'primary key of AssignStartStep';

COMMENT ON CONSTRAINT "__assign_start_step_key_root_step_n7nc3rlewh" ON "slice_slice_den"."assign_start_step" IS 'key AssignStartStep(root, step)';

COMMENT ON CONSTRAINT "__assign_step_pk_2oc4ehvfzd" ON "slice_slice_den"."assign_step" IS 'primary key of AssignStep';

COMMENT ON CONSTRAINT "__assign_step_key_step_onrbsu6v67" ON "slice_slice_den"."assign_step" IS 'key AssignStep(step)';

COMMENT ON CONSTRAINT "__audit_pk_dcvpvv5cjz" ON "slice_slice_den"."audit" IS 'primary key of Audit';

COMMENT ON CONSTRAINT "__audit_nfc_note_wxxbhjjsug" ON "slice_slice_den"."audit" IS 'NFC check of Audit.note';

COMMENT ON CONSTRAINT "__chain_admitted_pk_iexc6ruxuv" ON "slice_slice_den"."chain_admitted" IS 'primary key of ChainAdmitted';

COMMENT ON CONSTRAINT "__chain_claim_pk_nrr2rn3gui" ON "slice_slice_den"."chain_claim" IS 'primary key of ChainClaim';

COMMENT ON CONSTRAINT "__chain_done_pk_tyyx2hmu3r" ON "slice_slice_den"."chain_done" IS 'primary key of ChainDone';

COMMENT ON CONSTRAINT "__chain_ended_pk_wusc7vjjx6" ON "slice_slice_den"."chain_ended" IS 'primary key of ChainEnded';

COMMENT ON CONSTRAINT "__chain_exhausted_pk_nc4gvildnw" ON "slice_slice_den"."chain_exhausted" IS 'primary key of ChainExhausted';

COMMENT ON CONSTRAINT "__chain_failed_pk_m7o5m3xzrr" ON "slice_slice_den"."chain_failed" IS 'primary key of ChainFailed';

COMMENT ON CONSTRAINT "__chain_fenced_pk_wwbie4qq5k" ON "slice_slice_den"."chain_fenced" IS 'primary key of ChainFenced';

COMMENT ON CONSTRAINT "__chain_finish_pk_ebe75jmnzy" ON "slice_slice_den"."chain_finish" IS 'primary key of ChainFinish';

COMMENT ON CONSTRAINT "__chain_finish_key_root_step_jhhtviztjs" ON "slice_slice_den"."chain_finish" IS 'key ChainFinish(root, step)';

COMMENT ON CONSTRAINT "__chain_held_pk_73idl7oo5c" ON "slice_slice_den"."chain_held" IS 'primary key of ChainHeld';

COMMENT ON CONSTRAINT "__chain_paused_pk_oorovhvyps" ON "slice_slice_den"."chain_paused" IS 'primary key of ChainPaused';

COMMENT ON CONSTRAINT "__chain_refusal_pk_4j4yw3qc6m" ON "slice_slice_den"."chain_refusal" IS 'primary key of ChainRefusal';

COMMENT ON CONSTRAINT "__chain_refusal_nfc_law_iaqz5egm5k" ON "slice_slice_den"."chain_refusal" IS 'NFC check of ChainRefusal.law';

COMMENT ON CONSTRAINT "__chain_requested_with_pk_lkg4jmp76c" ON "slice_slice_den"."chain_requested_with" IS 'primary key of ChainRequestedWith';

COMMENT ON CONSTRAINT "__chain_result_pk_btw3jzlkgl" ON "slice_slice_den"."chain_result" IS 'primary key of ChainResult';

COMMENT ON CONSTRAINT "__chain_resumed_pk_smdbyqzxn2" ON "slice_slice_den"."chain_resumed" IS 'primary key of ChainResumed';

COMMENT ON CONSTRAINT "__chain_retry_pk_522nodru3s" ON "slice_slice_den"."chain_retry" IS 'primary key of ChainRetry';

COMMENT ON CONSTRAINT "__chain_root_pk_wqfycdg3x5" ON "slice_slice_den"."chain_root" IS 'primary key of ChainRoot';

COMMENT ON CONSTRAINT "__chain_root_key_root_kind_nrgbg46psl" ON "slice_slice_den"."chain_root" IS 'key ChainRoot(root, kind)';

COMMENT ON CONSTRAINT "__chain_root_nfc_key_jf6pssl4hb" ON "slice_slice_den"."chain_root" IS 'NFC check of ChainRoot.key';

COMMENT ON CONSTRAINT "__chain_scope_pk_fxzt444lf6" ON "slice_slice_den"."chain_scope" IS 'primary key of ChainScope';

COMMENT ON CONSTRAINT "__chain_scope_key_scope_w373uqpwyq" ON "slice_slice_den"."chain_scope" IS 'key ChainScope(scope)';

COMMENT ON CONSTRAINT "__chain_served_pk_wzbdafznld" ON "slice_slice_den"."chain_served" IS 'primary key of ChainServed';

COMMENT ON CONSTRAINT "__chain_skipped_pk_cjdtdttlyx" ON "slice_slice_den"."chain_skipped" IS 'primary key of ChainSkipped';

COMMENT ON CONSTRAINT "__chain_start_step_pk_dgda7shxb4" ON "slice_slice_den"."chain_start_step" IS 'primary key of ChainStartStep';

COMMENT ON CONSTRAINT "__chain_start_step_key_root_step_ncsd5g5nar" ON "slice_slice_den"."chain_start_step" IS 'key ChainStartStep(root, step)';

COMMENT ON CONSTRAINT "__chain_step_pk_u6x5wnvfbv" ON "slice_slice_den"."chain_step" IS 'primary key of ChainStep';

COMMENT ON CONSTRAINT "__chain_step_key_step_32tfhd2p5e" ON "slice_slice_den"."chain_step" IS 'key ChainStep(step)';

COMMENT ON CONSTRAINT "__clock_admitted_pk_a7wwsyakra" ON "slice_slice_den"."clock_admitted" IS 'primary key of ClockAdmitted';

COMMENT ON CONSTRAINT "__clock_claim_pk_ihqmnokjqm" ON "slice_slice_den"."clock_claim" IS 'primary key of ClockClaim';

COMMENT ON CONSTRAINT "__clock_done_pk_f4vl6frrax" ON "slice_slice_den"."clock_done" IS 'primary key of ClockDone';

COMMENT ON CONSTRAINT "__clock_ended_pk_pqp6yh3qgg" ON "slice_slice_den"."clock_ended" IS 'primary key of ClockEnded';

COMMENT ON CONSTRAINT "__clock_exhausted_pk_4m2tieyrky" ON "slice_slice_den"."clock_exhausted" IS 'primary key of ClockExhausted';

COMMENT ON CONSTRAINT "__clock_failed_pk_6twuzcs6kf" ON "slice_slice_den"."clock_failed" IS 'primary key of ClockFailed';

COMMENT ON CONSTRAINT "__clock_fenced_pk_mzppv2rrab" ON "slice_slice_den"."clock_fenced" IS 'primary key of ClockFenced';

COMMENT ON CONSTRAINT "__clock_finish_pk_eqj7fcnrnq" ON "slice_slice_den"."clock_finish" IS 'primary key of ClockFinish';

COMMENT ON CONSTRAINT "__clock_finish_key_root_step_gg4t25lynz" ON "slice_slice_den"."clock_finish" IS 'key ClockFinish(root, step)';

COMMENT ON CONSTRAINT "__clock_held_pk_qqxrvee2gy" ON "slice_slice_den"."clock_held" IS 'primary key of ClockHeld';

COMMENT ON CONSTRAINT "__clock_paused_pk_fsld2lekav" ON "slice_slice_den"."clock_paused" IS 'primary key of ClockPaused';

COMMENT ON CONSTRAINT "__clock_refusal_pk_dslb6cgxa3" ON "slice_slice_den"."clock_refusal" IS 'primary key of ClockRefusal';

COMMENT ON CONSTRAINT "__clock_refusal_nfc_law_dolmbj7s3j" ON "slice_slice_den"."clock_refusal" IS 'NFC check of ClockRefusal.law';

COMMENT ON CONSTRAINT "__clock_requested_with_pk_4p3mwvs5e3" ON "slice_slice_den"."clock_requested_with" IS 'primary key of ClockRequestedWith';

COMMENT ON CONSTRAINT "__clock_result_pk_yptcdjm6pu" ON "slice_slice_den"."clock_result" IS 'primary key of ClockResult';

COMMENT ON CONSTRAINT "__clock_resumed_pk_iqjwv5tioc" ON "slice_slice_den"."clock_resumed" IS 'primary key of ClockResumed';

COMMENT ON CONSTRAINT "__clock_retry_pk_4kyiqeoeqd" ON "slice_slice_den"."clock_retry" IS 'primary key of ClockRetry';

COMMENT ON CONSTRAINT "__clock_root_pk_rnmiw3efr2" ON "slice_slice_den"."clock_root" IS 'primary key of ClockRoot';

COMMENT ON CONSTRAINT "__clock_root_key_root_kind_e4vt5g6ggk" ON "slice_slice_den"."clock_root" IS 'key ClockRoot(root, kind)';

COMMENT ON CONSTRAINT "__clock_root_nfc_key_vswjygeuyu" ON "slice_slice_den"."clock_root" IS 'NFC check of ClockRoot.key';

COMMENT ON CONSTRAINT "__clock_scope_pk_dux445xz6c" ON "slice_slice_den"."clock_scope" IS 'primary key of ClockScope';

COMMENT ON CONSTRAINT "__clock_scope_key_scope_ikor7cy7lf" ON "slice_slice_den"."clock_scope" IS 'key ClockScope(scope)';

COMMENT ON CONSTRAINT "__clock_served_pk_t5lm3cvd5b" ON "slice_slice_den"."clock_served" IS 'primary key of ClockServed';

COMMENT ON CONSTRAINT "__clock_skipped_pk_2whj2jo6zo" ON "slice_slice_den"."clock_skipped" IS 'primary key of ClockSkipped';

COMMENT ON CONSTRAINT "__clock_start_step_pk_qgw6bnuo54" ON "slice_slice_den"."clock_start_step" IS 'primary key of ClockStartStep';

COMMENT ON CONSTRAINT "__clock_start_step_key_root_step_pknqcsg3yv" ON "slice_slice_den"."clock_start_step" IS 'key ClockStartStep(root, step)';

COMMENT ON CONSTRAINT "__clock_step_pk_jjmk3diqpl" ON "slice_slice_den"."clock_step" IS 'primary key of ClockStep';

COMMENT ON CONSTRAINT "__clock_step_key_step_hgcnovy6vv" ON "slice_slice_den"."clock_step" IS 'key ClockStep(step)';

COMMENT ON CONSTRAINT "__fan_admitted_pk_jzt7rtrzny" ON "slice_slice_den"."fan_admitted" IS 'primary key of FanAdmitted';

COMMENT ON CONSTRAINT "__fan_claim_pk_e7zimqppco" ON "slice_slice_den"."fan_claim" IS 'primary key of FanClaim';

COMMENT ON CONSTRAINT "__fan_done_pk_5u65252q52" ON "slice_slice_den"."fan_done" IS 'primary key of FanDone';

COMMENT ON CONSTRAINT "__fan_ended_pk_23aeteyyv7" ON "slice_slice_den"."fan_ended" IS 'primary key of FanEnded';

COMMENT ON CONSTRAINT "__fan_exclusive_pk_m6sgdzlvmh" ON "slice_slice_den"."fan_exclusive" IS 'primary key of FanExclusive';

COMMENT ON CONSTRAINT "__fan_exclusive_key_pk_dqq46aar7y" ON "slice_slice_den"."fan_exclusive_key" IS 'primary key of FanExclusiveKey';

COMMENT ON CONSTRAINT "__fan_exclusive_key_nfc_key_77xxb5w7l6" ON "slice_slice_den"."fan_exclusive_key" IS 'NFC check of FanExclusiveKey.key';

COMMENT ON CONSTRAINT "__fan_exhausted_pk_4t3sxjskvd" ON "slice_slice_den"."fan_exhausted" IS 'primary key of FanExhausted';

COMMENT ON CONSTRAINT "__fan_failed_pk_z4etp5dmax" ON "slice_slice_den"."fan_failed" IS 'primary key of FanFailed';

COMMENT ON CONSTRAINT "__fan_fenced_pk_6tkvirerez" ON "slice_slice_den"."fan_fenced" IS 'primary key of FanFenced';

COMMENT ON CONSTRAINT "__fan_finish_pk_6mb33urjra" ON "slice_slice_den"."fan_finish" IS 'primary key of FanFinish';

COMMENT ON CONSTRAINT "__fan_finish_key_root_step_4hpunaiysi" ON "slice_slice_den"."fan_finish" IS 'key FanFinish(root, step)';

COMMENT ON CONSTRAINT "__fan_held_pk_4ic6tjvac4" ON "slice_slice_den"."fan_held" IS 'primary key of FanHeld';

COMMENT ON CONSTRAINT "__fan_hold_pk_avuqdkljvb" ON "slice_slice_den"."fan_hold" IS 'primary key of FanHold';

COMMENT ON CONSTRAINT "__fan_hold_key_root_step_attempt_at_vy3k4db54f" ON "slice_slice_den"."fan_hold" IS 'key FanHold(root, step, attempt, at)';

COMMENT ON CONSTRAINT "__fan_paused_pk_3eaz2xb4qg" ON "slice_slice_den"."fan_paused" IS 'primary key of FanPaused';

COMMENT ON CONSTRAINT "__fan_refusal_pk_7va55wo2wj" ON "slice_slice_den"."fan_refusal" IS 'primary key of FanRefusal';

COMMENT ON CONSTRAINT "__fan_refusal_nfc_law_dl4srb7443" ON "slice_slice_den"."fan_refusal" IS 'NFC check of FanRefusal.law';

COMMENT ON CONSTRAINT "__fan_released_pk_kzdup6rx4m" ON "slice_slice_den"."fan_released" IS 'primary key of FanReleased';

COMMENT ON CONSTRAINT "__fan_requested_with_pk_vaj2obx6si" ON "slice_slice_den"."fan_requested_with" IS 'primary key of FanRequestedWith';

COMMENT ON CONSTRAINT "__fan_result_pk_yeear352sx" ON "slice_slice_den"."fan_result" IS 'primary key of FanResult';

COMMENT ON CONSTRAINT "__fan_resumed_pk_w6ao5h3tp7" ON "slice_slice_den"."fan_resumed" IS 'primary key of FanResumed';

COMMENT ON CONSTRAINT "__fan_retry_pk_7xubce4v66" ON "slice_slice_den"."fan_retry" IS 'primary key of FanRetry';

COMMENT ON CONSTRAINT "__fan_root_pk_jesu7xtefn" ON "slice_slice_den"."fan_root" IS 'primary key of FanRoot';

COMMENT ON CONSTRAINT "__fan_root_key_root_kind_fhgsejgmzx" ON "slice_slice_den"."fan_root" IS 'key FanRoot(root, kind)';

COMMENT ON CONSTRAINT "__fan_root_nfc_key_oejkvxf3yu" ON "slice_slice_den"."fan_root" IS 'NFC check of FanRoot.key';

COMMENT ON CONSTRAINT "__fan_scope_pk_7bvjfihnef" ON "slice_slice_den"."fan_scope" IS 'primary key of FanScope';

COMMENT ON CONSTRAINT "__fan_scope_key_scope_ehh72plhww" ON "slice_slice_den"."fan_scope" IS 'key FanScope(scope)';

COMMENT ON CONSTRAINT "__fan_served_pk_hcfoxxhdsr" ON "slice_slice_den"."fan_served" IS 'primary key of FanServed';

COMMENT ON CONSTRAINT "__fan_skipped_pk_22erbmfzer" ON "slice_slice_den"."fan_skipped" IS 'primary key of FanSkipped';

COMMENT ON CONSTRAINT "__fan_start_scope_pk_nnms2gjwyi" ON "slice_slice_den"."fan_start_scope" IS 'primary key of FanStartScope';

COMMENT ON CONSTRAINT "__fan_start_scope_key_root_child_7zmuuriysl" ON "slice_slice_den"."fan_start_scope" IS 'key FanStartScope(root, child)';

COMMENT ON CONSTRAINT "__fan_start_step_pk_7e247xk4mz" ON "slice_slice_den"."fan_start_step" IS 'primary key of FanStartStep';

COMMENT ON CONSTRAINT "__fan_start_step_key_root_step_edhkhzfqxw" ON "slice_slice_den"."fan_start_step" IS 'key FanStartStep(root, step)';

COMMENT ON CONSTRAINT "__fan_step_pk_2f4tcxnofk" ON "slice_slice_den"."fan_step" IS 'primary key of FanStep';

COMMENT ON CONSTRAINT "__fan_step_key_step_zhkwete5vm" ON "slice_slice_den"."fan_step" IS 'key FanStep(step)';

COMMENT ON CONSTRAINT "__fan_within_pk_g5tswgjfa6" ON "slice_slice_den"."fan_within" IS 'primary key of FanWithin';

COMMENT ON CONSTRAINT "__retry_admitted_pk_qyp7cminjx" ON "slice_slice_den"."retry_admitted" IS 'primary key of RetryAdmitted';

COMMENT ON CONSTRAINT "__retry_claim_pk_aayzt5ni6z" ON "slice_slice_den"."retry_claim" IS 'primary key of RetryClaim';

COMMENT ON CONSTRAINT "__retry_done_pk_vtkpce7rkq" ON "slice_slice_den"."retry_done" IS 'primary key of RetryDone';

COMMENT ON CONSTRAINT "__retry_ended_pk_hq35r7u2t2" ON "slice_slice_den"."retry_ended" IS 'primary key of RetryEnded';

COMMENT ON CONSTRAINT "__retry_exhausted_pk_v56c23krid" ON "slice_slice_den"."retry_exhausted" IS 'primary key of RetryExhausted';

COMMENT ON CONSTRAINT "__retry_failed_pk_mygc4onczp" ON "slice_slice_den"."retry_failed" IS 'primary key of RetryFailed';

COMMENT ON CONSTRAINT "__retry_fenced_pk_umzicmiruo" ON "slice_slice_den"."retry_fenced" IS 'primary key of RetryFenced';

COMMENT ON CONSTRAINT "__retry_finish_pk_yhwp5uk5cg" ON "slice_slice_den"."retry_finish" IS 'primary key of RetryFinish';

COMMENT ON CONSTRAINT "__retry_finish_key_root_step_lrmuwwupuk" ON "slice_slice_den"."retry_finish" IS 'key RetryFinish(root, step)';

COMMENT ON CONSTRAINT "__retry_held_pk_nvgeylmjp2" ON "slice_slice_den"."retry_held" IS 'primary key of RetryHeld';

COMMENT ON CONSTRAINT "__retry_paused_pk_umm2nscqny" ON "slice_slice_den"."retry_paused" IS 'primary key of RetryPaused';

COMMENT ON CONSTRAINT "__retry_refusal_pk_nifndsd6pp" ON "slice_slice_den"."retry_refusal" IS 'primary key of RetryRefusal';

COMMENT ON CONSTRAINT "__retry_refusal_nfc_law_uooi6aurkt" ON "slice_slice_den"."retry_refusal" IS 'NFC check of RetryRefusal.law';

COMMENT ON CONSTRAINT "__retry_requested_with_pk_hud2g5nhzq" ON "slice_slice_den"."retry_requested_with" IS 'primary key of RetryRequestedWith';

COMMENT ON CONSTRAINT "__retry_result_pk_5fegihvmml" ON "slice_slice_den"."retry_result" IS 'primary key of RetryResult';

COMMENT ON CONSTRAINT "__retry_resumed_pk_jdtjm5vy5r" ON "slice_slice_den"."retry_resumed" IS 'primary key of RetryResumed';

COMMENT ON CONSTRAINT "__retry_retry_pk_slrwn4rt5d" ON "slice_slice_den"."retry_retry" IS 'primary key of RetryRetry';

COMMENT ON CONSTRAINT "__retry_root_pk_qi2iw36jky" ON "slice_slice_den"."retry_root" IS 'primary key of RetryRoot';

COMMENT ON CONSTRAINT "__retry_root_key_root_kind_fljwbhyeaq" ON "slice_slice_den"."retry_root" IS 'key RetryRoot(root, kind)';

COMMENT ON CONSTRAINT "__retry_root_nfc_key_37ccx4p7aa" ON "slice_slice_den"."retry_root" IS 'NFC check of RetryRoot.key';

COMMENT ON CONSTRAINT "__retry_scope_pk_fgji2phvxy" ON "slice_slice_den"."retry_scope" IS 'primary key of RetryScope';

COMMENT ON CONSTRAINT "__retry_scope_key_scope_cxzylhyf64" ON "slice_slice_den"."retry_scope" IS 'key RetryScope(scope)';

COMMENT ON CONSTRAINT "__retry_served_pk_wgxtug7z34" ON "slice_slice_den"."retry_served" IS 'primary key of RetryServed';

COMMENT ON CONSTRAINT "__retry_skipped_pk_au5z33ql7a" ON "slice_slice_den"."retry_skipped" IS 'primary key of RetrySkipped';

COMMENT ON CONSTRAINT "__retry_start_step_pk_mp77csmi26" ON "slice_slice_den"."retry_start_step" IS 'primary key of RetryStartStep';

COMMENT ON CONSTRAINT "__retry_start_step_key_root_step_zrielh73lq" ON "slice_slice_den"."retry_start_step" IS 'key RetryStartStep(root, step)';

COMMENT ON CONSTRAINT "__retry_step_pk_opjqidwhzg" ON "slice_slice_den"."retry_step" IS 'primary key of RetryStep';

COMMENT ON CONSTRAINT "__retry_step_key_step_nrthvwlxer" ON "slice_slice_den"."retry_step" IS 'key RetryStep(step)';

COMMENT ON CONSTRAINT "__review_admitted_pk_woy7ee4y4p" ON "slice_slice_den"."review_admitted" IS 'primary key of ReviewAdmitted';

COMMENT ON CONSTRAINT "__review_claim_pk_twa72qaol7" ON "slice_slice_den"."review_claim" IS 'primary key of ReviewClaim';

COMMENT ON CONSTRAINT "__review_done_pk_ve6inioidy" ON "slice_slice_den"."review_done" IS 'primary key of ReviewDone';

COMMENT ON CONSTRAINT "__review_ended_pk_2hihcuxln2" ON "slice_slice_den"."review_ended" IS 'primary key of ReviewEnded';

COMMENT ON CONSTRAINT "__review_exhausted_pk_5bmktauwd3" ON "slice_slice_den"."review_exhausted" IS 'primary key of ReviewExhausted';

COMMENT ON CONSTRAINT "__review_failed_pk_7iszsjaybr" ON "slice_slice_den"."review_failed" IS 'primary key of ReviewFailed';

COMMENT ON CONSTRAINT "__review_fenced_pk_chaexdbnzu" ON "slice_slice_den"."review_fenced" IS 'primary key of ReviewFenced';

COMMENT ON CONSTRAINT "__review_finish_pk_ovczbakxjz" ON "slice_slice_den"."review_finish" IS 'primary key of ReviewFinish';

COMMENT ON CONSTRAINT "__review_finish_key_root_step_cq4yeqzi25" ON "slice_slice_den"."review_finish" IS 'key ReviewFinish(root, step)';

COMMENT ON CONSTRAINT "__review_held_pk_cwyo7jovuu" ON "slice_slice_den"."review_held" IS 'primary key of ReviewHeld';

COMMENT ON CONSTRAINT "__review_hold_pk_uhb6w3fp5v" ON "slice_slice_den"."review_hold" IS 'primary key of ReviewHold';

COMMENT ON CONSTRAINT "__review_hold_key_root_step_attempt_at_6p3v4lr6zi" ON "slice_slice_den"."review_hold" IS 'key ReviewHold(root, step, attempt, at)';

COMMENT ON CONSTRAINT "__review_paused_pk_eamccblv6g" ON "slice_slice_den"."review_paused" IS 'primary key of ReviewPaused';

COMMENT ON CONSTRAINT "__review_refusal_pk_ajyglinn6r" ON "slice_slice_den"."review_refusal" IS 'primary key of ReviewRefusal';

COMMENT ON CONSTRAINT "__review_refusal_nfc_law_47elrgyr4u" ON "slice_slice_den"."review_refusal" IS 'NFC check of ReviewRefusal.law';

COMMENT ON CONSTRAINT "__review_requested_with_pk_eauvdhg7kh" ON "slice_slice_den"."review_requested_with" IS 'primary key of ReviewRequestedWith';

COMMENT ON CONSTRAINT "__review_result_pk_o5x5griurk" ON "slice_slice_den"."review_result" IS 'primary key of ReviewResult';

COMMENT ON CONSTRAINT "__review_resumed_pk_jqgqbkvl65" ON "slice_slice_den"."review_resumed" IS 'primary key of ReviewResumed';

COMMENT ON CONSTRAINT "__review_retry_pk_is3m5sa5tx" ON "slice_slice_den"."review_retry" IS 'primary key of ReviewRetry';

COMMENT ON CONSTRAINT "__review_root_pk_btvrw2kxvs" ON "slice_slice_den"."review_root" IS 'primary key of ReviewRoot';

COMMENT ON CONSTRAINT "__review_root_key_root_kind_g7dcwn7ekf" ON "slice_slice_den"."review_root" IS 'key ReviewRoot(root, kind)';

COMMENT ON CONSTRAINT "__review_root_nfc_key_64me6c6nzl" ON "slice_slice_den"."review_root" IS 'NFC check of ReviewRoot.key';

COMMENT ON CONSTRAINT "__review_scope_pk_grsivyyp7b" ON "slice_slice_den"."review_scope" IS 'primary key of ReviewScope';

COMMENT ON CONSTRAINT "__review_scope_key_scope_zikoayu732" ON "slice_slice_den"."review_scope" IS 'key ReviewScope(scope)';

COMMENT ON CONSTRAINT "__review_served_pk_bkbrtbk3k7" ON "slice_slice_den"."review_served" IS 'primary key of ReviewServed';

COMMENT ON CONSTRAINT "__review_skipped_pk_ymsn25w74u" ON "slice_slice_den"."review_skipped" IS 'primary key of ReviewSkipped';

COMMENT ON CONSTRAINT "__review_start_scope_pk_qlm2r5uhqp" ON "slice_slice_den"."review_start_scope" IS 'primary key of ReviewStartScope';

COMMENT ON CONSTRAINT "__review_start_scope_key_root_child_cz7ajv7kqf" ON "slice_slice_den"."review_start_scope" IS 'key ReviewStartScope(root, child)';

COMMENT ON CONSTRAINT "__review_start_step_pk_w5suwqqg4p" ON "slice_slice_den"."review_start_step" IS 'primary key of ReviewStartStep';

COMMENT ON CONSTRAINT "__review_start_step_key_root_step_sgv2fu4bpg" ON "slice_slice_den"."review_start_step" IS 'key ReviewStartStep(root, step)';

COMMENT ON CONSTRAINT "__review_step_pk_gfbmnzqbc3" ON "slice_slice_den"."review_step" IS 'primary key of ReviewStep';

COMMENT ON CONSTRAINT "__review_step_key_step_6zswnepqkd" ON "slice_slice_den"."review_step" IS 'key ReviewStep(step)';

COMMENT ON CONSTRAINT "__review_within_pk_ohgogpkz4s" ON "slice_slice_den"."review_within" IS 'primary key of ReviewWithin';

COMMENT ON CONSTRAINT "__sync_admitted_pk_ral53o3fpi" ON "slice_slice_den"."sync_admitted" IS 'primary key of SyncAdmitted';

COMMENT ON CONSTRAINT "__sync_claim_pk_s2tqnziq4u" ON "slice_slice_den"."sync_claim" IS 'primary key of SyncClaim';

COMMENT ON CONSTRAINT "__sync_done_pk_nllomjb7og" ON "slice_slice_den"."sync_done" IS 'primary key of SyncDone';

COMMENT ON CONSTRAINT "__sync_ended_pk_uxijjz7koz" ON "slice_slice_den"."sync_ended" IS 'primary key of SyncEnded';

COMMENT ON CONSTRAINT "__sync_exclusive_pk_joiibnjuvf" ON "slice_slice_den"."sync_exclusive" IS 'primary key of SyncExclusive';

COMMENT ON CONSTRAINT "__sync_exclusive_key_pk_dba4nxbky5" ON "slice_slice_den"."sync_exclusive_key" IS 'primary key of SyncExclusiveKey';

COMMENT ON CONSTRAINT "__sync_exclusive_key_nfc_key_rnuofj7ojc" ON "slice_slice_den"."sync_exclusive_key" IS 'NFC check of SyncExclusiveKey.key';

COMMENT ON CONSTRAINT "__sync_exhausted_pk_ek6zxvo6it" ON "slice_slice_den"."sync_exhausted" IS 'primary key of SyncExhausted';

COMMENT ON CONSTRAINT "__sync_failed_pk_gqykngewxb" ON "slice_slice_den"."sync_failed" IS 'primary key of SyncFailed';

COMMENT ON CONSTRAINT "__sync_fenced_pk_tszx4qm2gz" ON "slice_slice_den"."sync_fenced" IS 'primary key of SyncFenced';

COMMENT ON CONSTRAINT "__sync_finish_pk_hn7tmx25xc" ON "slice_slice_den"."sync_finish" IS 'primary key of SyncFinish';

COMMENT ON CONSTRAINT "__sync_finish_key_root_step_mccyu3467o" ON "slice_slice_den"."sync_finish" IS 'key SyncFinish(root, step)';

COMMENT ON CONSTRAINT "__sync_held_pk_wsme4moka4" ON "slice_slice_den"."sync_held" IS 'primary key of SyncHeld';

COMMENT ON CONSTRAINT "__sync_paused_pk_tstk2okngj" ON "slice_slice_den"."sync_paused" IS 'primary key of SyncPaused';

COMMENT ON CONSTRAINT "__sync_refusal_pk_mbmfornc5c" ON "slice_slice_den"."sync_refusal" IS 'primary key of SyncRefusal';

COMMENT ON CONSTRAINT "__sync_refusal_nfc_law_rqbaegddzc" ON "slice_slice_den"."sync_refusal" IS 'NFC check of SyncRefusal.law';

COMMENT ON CONSTRAINT "__sync_released_pk_k7qaw2iram" ON "slice_slice_den"."sync_released" IS 'primary key of SyncReleased';

COMMENT ON CONSTRAINT "__sync_requested_with_pk_dz754jk7j3" ON "slice_slice_den"."sync_requested_with" IS 'primary key of SyncRequestedWith';

COMMENT ON CONSTRAINT "__sync_result_pk_jmwy2p3mqf" ON "slice_slice_den"."sync_result" IS 'primary key of SyncResult';

COMMENT ON CONSTRAINT "__sync_resumed_pk_3xc5n2yvjk" ON "slice_slice_den"."sync_resumed" IS 'primary key of SyncResumed';

COMMENT ON CONSTRAINT "__sync_retry_pk_6q52red7iw" ON "slice_slice_den"."sync_retry" IS 'primary key of SyncRetry';

COMMENT ON CONSTRAINT "__sync_root_pk_daktpubfe2" ON "slice_slice_den"."sync_root" IS 'primary key of SyncRoot';

COMMENT ON CONSTRAINT "__sync_root_key_root_kind_eiyeq632ma" ON "slice_slice_den"."sync_root" IS 'key SyncRoot(root, kind)';

COMMENT ON CONSTRAINT "__sync_root_nfc_key_allild3skx" ON "slice_slice_den"."sync_root" IS 'NFC check of SyncRoot.key';

COMMENT ON CONSTRAINT "__sync_scope_pk_bg72sm6p4z" ON "slice_slice_den"."sync_scope" IS 'primary key of SyncScope';

COMMENT ON CONSTRAINT "__sync_scope_key_scope_wd7ijpypy3" ON "slice_slice_den"."sync_scope" IS 'key SyncScope(scope)';

COMMENT ON CONSTRAINT "__sync_served_pk_ed5gkrpyzv" ON "slice_slice_den"."sync_served" IS 'primary key of SyncServed';

COMMENT ON CONSTRAINT "__sync_skipped_pk_yutjqacvws" ON "slice_slice_den"."sync_skipped" IS 'primary key of SyncSkipped';

COMMENT ON CONSTRAINT "__sync_start_step_pk_4dv7h6kuu3" ON "slice_slice_den"."sync_start_step" IS 'primary key of SyncStartStep';

COMMENT ON CONSTRAINT "__sync_start_step_key_root_step_otrdmdbrol" ON "slice_slice_den"."sync_start_step" IS 'key SyncStartStep(root, step)';

COMMENT ON CONSTRAINT "__sync_step_pk_wfgcxdvbwo" ON "slice_slice_den"."sync_step" IS 'primary key of SyncStep';

COMMENT ON CONSTRAINT "__sync_step_key_step_d7ugjkasz4" ON "slice_slice_den"."sync_step" IS 'key SyncStep(step)';

COMMENT ON CONSTRAINT "__writeback_admitted_pk_eplj3gsbzy" ON "slice_slice_den"."writeback_admitted" IS 'primary key of WritebackAdmitted';

COMMENT ON CONSTRAINT "__writeback_claim_pk_j7bglnjq7b" ON "slice_slice_den"."writeback_claim" IS 'primary key of WritebackClaim';

COMMENT ON CONSTRAINT "__writeback_done_pk_x32l3wxb3c" ON "slice_slice_den"."writeback_done" IS 'primary key of WritebackDone';

COMMENT ON CONSTRAINT "__writeback_ended_pk_atnezxtfz6" ON "slice_slice_den"."writeback_ended" IS 'primary key of WritebackEnded';

COMMENT ON CONSTRAINT "__writeback_exhausted_pk_sqddw6eedo" ON "slice_slice_den"."writeback_exhausted" IS 'primary key of WritebackExhausted';

COMMENT ON CONSTRAINT "__writeback_failed_pk_g4uud6r5kb" ON "slice_slice_den"."writeback_failed" IS 'primary key of WritebackFailed';

COMMENT ON CONSTRAINT "__writeback_fenced_pk_exblcoemag" ON "slice_slice_den"."writeback_fenced" IS 'primary key of WritebackFenced';

COMMENT ON CONSTRAINT "__writeback_finish_pk_htcvidwpy6" ON "slice_slice_den"."writeback_finish" IS 'primary key of WritebackFinish';

COMMENT ON CONSTRAINT "__writeback_finish_key_root_step_mwy36ww7ko" ON "slice_slice_den"."writeback_finish" IS 'key WritebackFinish(root, step)';

COMMENT ON CONSTRAINT "__writeback_held_pk_5tktjcet5w" ON "slice_slice_den"."writeback_held" IS 'primary key of WritebackHeld';

COMMENT ON CONSTRAINT "__writeback_paused_pk_ncs2aff76t" ON "slice_slice_den"."writeback_paused" IS 'primary key of WritebackPaused';

COMMENT ON CONSTRAINT "__writeback_refusal_pk_lqictdn67w" ON "slice_slice_den"."writeback_refusal" IS 'primary key of WritebackRefusal';

COMMENT ON CONSTRAINT "__writeback_refusal_nfc_law_nbr5mccavq" ON "slice_slice_den"."writeback_refusal" IS 'NFC check of WritebackRefusal.law';

COMMENT ON CONSTRAINT "__writeback_requested_with_pk_yiae7pktd3" ON "slice_slice_den"."writeback_requested_with" IS 'primary key of WritebackRequestedWith';

COMMENT ON CONSTRAINT "__writeback_result_pk_lygppaax77" ON "slice_slice_den"."writeback_result" IS 'primary key of WritebackResult';

COMMENT ON CONSTRAINT "__writeback_resumed_pk_qrrua45xou" ON "slice_slice_den"."writeback_resumed" IS 'primary key of WritebackResumed';

COMMENT ON CONSTRAINT "__writeback_retry_pk_j2ien3obty" ON "slice_slice_den"."writeback_retry" IS 'primary key of WritebackRetry';

COMMENT ON CONSTRAINT "__writeback_root_pk_a5puwyrem6" ON "slice_slice_den"."writeback_root" IS 'primary key of WritebackRoot';

COMMENT ON CONSTRAINT "__writeback_root_key_root_kind_xcyyolrc7c" ON "slice_slice_den"."writeback_root" IS 'key WritebackRoot(root, kind)';

COMMENT ON CONSTRAINT "__writeback_root_nfc_key_wm3u6uegib" ON "slice_slice_den"."writeback_root" IS 'NFC check of WritebackRoot.key';

COMMENT ON CONSTRAINT "__writeback_scope_pk_aywjorzcsy" ON "slice_slice_den"."writeback_scope" IS 'primary key of WritebackScope';

COMMENT ON CONSTRAINT "__writeback_scope_key_scope_lessf5blgh" ON "slice_slice_den"."writeback_scope" IS 'key WritebackScope(scope)';

COMMENT ON CONSTRAINT "__writeback_served_pk_pw2fwekjjm" ON "slice_slice_den"."writeback_served" IS 'primary key of WritebackServed';

COMMENT ON CONSTRAINT "__writeback_skipped_pk_3pijvusl26" ON "slice_slice_den"."writeback_skipped" IS 'primary key of WritebackSkipped';

COMMENT ON CONSTRAINT "__writeback_start_step_pk_sp7hkcjz7m" ON "slice_slice_den"."writeback_start_step" IS 'primary key of WritebackStartStep';

COMMENT ON CONSTRAINT "__writeback_start_step_key_root_step_td6hftw5pk" ON "slice_slice_den"."writeback_start_step" IS 'key WritebackStartStep(root, step)';

COMMENT ON CONSTRAINT "__writeback_step_pk_xsrl5j4mlf" ON "slice_slice_den"."writeback_step" IS 'primary key of WritebackStep';

COMMENT ON CONSTRAINT "__writeback_step_key_step_js3rfiokua" ON "slice_slice_den"."writeback_step" IS 'key WritebackStep(step)';

COMMENT ON TABLE "slice_slice_den"."__assign_asked_ydsj2i3eaz" IS 'relation AssignAsked';

COMMENT ON CONSTRAINT "__assign_asked_pk_5hpdamg2sv" ON "slice_slice_den"."__assign_asked_ydsj2i3eaz" IS 'primary key of AssignAsked';

COMMENT ON CONSTRAINT "__assign_asked_key_root_to_nusrq43or3" ON "slice_slice_den"."__assign_asked_ydsj2i3eaz" IS 'key AssignAsked(root, to)';

COMMENT ON TABLE "slice_slice_den"."__assign_assignment_finish_output_tgx2l6dcwa" IS 'relation AssignAssignmentFinishOutput';

COMMENT ON CONSTRAINT "__assign_assignment_finish_output_pk_djholiuras" ON "slice_slice_den"."__assign_assignment_finish_output_tgx2l6dcwa" IS 'primary key of AssignAssignmentFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__assign_assignment_input_jkityquzjz" IS 'relation AssignAssignmentInput';

COMMENT ON CONSTRAINT "__assign_assignment_input_pk_rhoa22jovt" ON "slice_slice_den"."__assign_assignment_input_jkityquzjz" IS 'primary key of AssignAssignmentInput';

COMMENT ON CONSTRAINT "__assign_assignment_input_nfc_learner_f5grh534sv" ON "slice_slice_den"."__assign_assignment_input_jkityquzjz" IS 'NFC check of AssignAssignmentInput.learner';

COMMENT ON CONSTRAINT "__assign_assignment_input_nfc_topic_zjmr5iw2le" ON "slice_slice_den"."__assign_assignment_input_jkityquzjz" IS 'NFC check of AssignAssignmentInput.topic';

COMMENT ON TABLE "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" IS 'relation AssignAssignmentInputExclude';

COMMENT ON CONSTRAINT "__assign_assignment_input_exclude_pk_53cp6tgi7q" ON "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" IS 'primary key of AssignAssignmentInputExclude';

COMMENT ON CONSTRAINT "__assign_assignment_input_exclude_nfc_value_i7gjxtfjlg" ON "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" IS 'NFC check of AssignAssignmentInputExclude.value';

COMMENT ON TABLE "slice_slice_den"."__assign_assignment_input_mode_nearest_rphbo3zi77" IS 'relation AssignAssignmentInputModeNearest';

COMMENT ON CONSTRAINT "__assign_assignment_input_mode_nearest_pk_fztb2eqo2a" ON "slice_slice_den"."__assign_assignment_input_mode_nearest_rphbo3zi77" IS 'primary key of AssignAssignmentInputModeNearest';

COMMENT ON TABLE "slice_slice_den"."__assign_assignment_input_mode_within_ct54emb5dy" IS 'relation AssignAssignmentInputModeWithin';

COMMENT ON CONSTRAINT "__assign_assignment_input_mode_within_pk_udozvnjxuq" ON "slice_slice_den"."__assign_assignment_input_mode_within_ct54emb5dy" IS 'primary key of AssignAssignmentInputModeWithin';

COMMENT ON TABLE "slice_slice_den"."__assign_assignment_input_near_6teditkssg" IS 'relation AssignAssignmentInputNear';

COMMENT ON CONSTRAINT "__assign_assignment_input_near_pk_yr4pki7m7t" ON "slice_slice_den"."__assign_assignment_input_near_6teditkssg" IS 'primary key of AssignAssignmentInputNear';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_input_x2ivfl6dr6" IS 'relation AssignDecideInput';

COMMENT ON CONSTRAINT "__assign_decide_input_pk_phi7dovwvq" ON "slice_slice_den"."__assign_decide_input_x2ivfl6dr6" IS 'primary key of AssignDecideInput';

COMMENT ON CONSTRAINT "__assign_decide_input_norm_vector_it3heqzuab" ON "slice_slice_den"."__assign_decide_input_x2ivfl6dr6" IS 'cosine norm check of AssignDecideInput.vector';

COMMENT ON CONSTRAINT "__assign_decide_input_nfc_learner_5oygf3zxyl" ON "slice_slice_den"."__assign_decide_input_x2ivfl6dr6" IS 'NFC check of AssignDecideInput.learner';

COMMENT ON CONSTRAINT "__assign_decide_input_nfc_topic_fhp4vbg7rr" ON "slice_slice_den"."__assign_decide_input_x2ivfl6dr6" IS 'NFC check of AssignDecideInput.topic';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" IS 'relation AssignDecideInputExclude';

COMMENT ON CONSTRAINT "__assign_decide_input_exclude_pk_emksiazulk" ON "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" IS 'primary key of AssignDecideInputExclude';

COMMENT ON CONSTRAINT "__assign_decide_input_exclude_nfc_value_ocitiw7qiq" ON "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" IS 'NFC check of AssignDecideInputExclude.value';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_input_mode_nearest_cl7wnjtnl6" IS 'relation AssignDecideInputModeNearest';

COMMENT ON CONSTRAINT "__assign_decide_input_mode_nearest_pk_ajsecg3xwl" ON "slice_slice_den"."__assign_decide_input_mode_nearest_cl7wnjtnl6" IS 'primary key of AssignDecideInputModeNearest';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_input_mode_within_wyrtyk7xxz" IS 'relation AssignDecideInputModeWithin';

COMMENT ON CONSTRAINT "__assign_decide_input_mode_within_pk_5ir7rapaar" ON "slice_slice_den"."__assign_decide_input_mode_within_wyrtyk7xxz" IS 'primary key of AssignDecideInputModeWithin';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_output_lzpgzlkjyw" IS 'relation AssignDecideOutput';

COMMENT ON CONSTRAINT "__assign_decide_output_pk_tf6r7wtfse" ON "slice_slice_den"."__assign_decide_output_lzpgzlkjyw" IS 'primary key of AssignDecideOutput';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_output_stage_rest_zhvgamofet" IS 'relation AssignDecideOutputStageRest';

COMMENT ON CONSTRAINT "__assign_decide_output_stage_rest_pk_6ufjdcdzhx" ON "slice_slice_den"."__assign_decide_output_stage_rest_zhvgamofet" IS 'primary key of AssignDecideOutputStageRest';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_output_stage_serve_t5rc4e7rkh" IS 'relation AssignDecideOutputStageServe';

COMMENT ON CONSTRAINT "__assign_decide_output_stage_serve_pk_g54atpshow" ON "slice_slice_den"."__assign_decide_output_stage_serve_t5rc4e7rkh" IS 'primary key of AssignDecideOutputStageServe';

COMMENT ON CONSTRAINT "__assign_decide_output_stage_serve_nfc_passage_dkaxusk4x6" ON "slice_slice_den"."__assign_decide_output_stage_serve_t5rc4e7rkh" IS 'NFC check of AssignDecideOutputStageServe.passage';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" IS 'relation AssignDecideOutputWeighed';

COMMENT ON CONSTRAINT "__assign_decide_output_weighed_pk_gf74rfsfbw" ON "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" IS 'primary key of AssignDecideOutputWeighed';

COMMENT ON CONSTRAINT "__assign_decide_output_weighed_nfc_passage_wjiof7ghfs" ON "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" IS 'NFC check of AssignDecideOutputWeighed.passage';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_read_nearest_rpgjzn2izt" IS 'relation AssignDecideReadNearest';

COMMENT ON CONSTRAINT "__assign_decide_read_nearest_pk_22bk6frvyf" ON "slice_slice_den"."__assign_decide_read_nearest_rpgjzn2izt" IS 'primary key of AssignDecideReadNearest';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_read_nearest_rgphb72gov" IS 'relation AssignDecideReadNearestRow';

COMMENT ON CONSTRAINT "__assign_decide_read_nearest_row_pk_j5pwukyltc" ON "slice_slice_den"."__assign_decide_read_nearest_rgphb72gov" IS 'primary key of AssignDecideReadNearestRow';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_read_seen_imbphpples" IS 'relation AssignDecideReadSeen';

COMMENT ON CONSTRAINT "__assign_decide_read_seen_pk_wllnx7uy5j" ON "slice_slice_den"."__assign_decide_read_seen_imbphpples" IS 'primary key of AssignDecideReadSeen';

COMMENT ON TABLE "slice_slice_den"."__assign_decide_read_seen_74cjs74p4e" IS 'relation AssignDecideReadSeenRow';

COMMENT ON CONSTRAINT "__assign_decide_read_seen_row_pk_fab2ngfdqq" ON "slice_slice_den"."__assign_decide_read_seen_74cjs74p4e" IS 'primary key of AssignDecideReadSeenRow';

COMMENT ON TABLE "slice_slice_den"."__assign_embed_input_plsl5oyfme" IS 'relation AssignEmbedInput';

COMMENT ON CONSTRAINT "__assign_embed_input_pk_q4ezcfvwia" ON "slice_slice_den"."__assign_embed_input_plsl5oyfme" IS 'primary key of AssignEmbedInput';

COMMENT ON CONSTRAINT "__assign_embed_input_nfc_learner_upiyqomoem" ON "slice_slice_den"."__assign_embed_input_plsl5oyfme" IS 'NFC check of AssignEmbedInput.learner';

COMMENT ON CONSTRAINT "__assign_embed_input_nfc_topic_jp46wrjgf3" ON "slice_slice_den"."__assign_embed_input_plsl5oyfme" IS 'NFC check of AssignEmbedInput.topic';

COMMENT ON TABLE "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" IS 'relation AssignEmbedInputExclude';

COMMENT ON CONSTRAINT "__assign_embed_input_exclude_pk_5bklowmkgt" ON "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" IS 'primary key of AssignEmbedInputExclude';

COMMENT ON CONSTRAINT "__assign_embed_input_exclude_nfc_value_dnao3257h4" ON "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" IS 'NFC check of AssignEmbedInputExclude.value';

COMMENT ON TABLE "slice_slice_den"."__assign_embed_input_mode_nearest_arzebnvbjm" IS 'relation AssignEmbedInputModeNearest';

COMMENT ON CONSTRAINT "__assign_embed_input_mode_nearest_pk_wiskd5j54m" ON "slice_slice_den"."__assign_embed_input_mode_nearest_arzebnvbjm" IS 'primary key of AssignEmbedInputModeNearest';

COMMENT ON TABLE "slice_slice_den"."__assign_embed_input_mode_within_ngfsonab43" IS 'relation AssignEmbedInputModeWithin';

COMMENT ON CONSTRAINT "__assign_embed_input_mode_within_pk_zldmxccjlo" ON "slice_slice_den"."__assign_embed_input_mode_within_ngfsonab43" IS 'primary key of AssignEmbedInputModeWithin';

COMMENT ON TABLE "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" IS 'relation AssignEmbedInputNear';

COMMENT ON CONSTRAINT "__assign_embed_input_near_pk_bkusmda72a" ON "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" IS 'primary key of AssignEmbedInputNear';

COMMENT ON TABLE "slice_slice_den"."__assign_embed_output_outjkqxuwn" IS 'relation AssignEmbedOutput';

COMMENT ON CONSTRAINT "__assign_embed_output_pk_noiv3qgtry" ON "slice_slice_den"."__assign_embed_output_outjkqxuwn" IS 'primary key of AssignEmbedOutput';

COMMENT ON CONSTRAINT "__assign_embed_output_norm_vector_yuy6gaplly" ON "slice_slice_den"."__assign_embed_output_outjkqxuwn" IS 'cosine norm check of AssignEmbedOutput.vector';

COMMENT ON TABLE "slice_slice_den"."__chain_chain_run_finish_output_c5x6npov3q" IS 'relation ChainChainRunFinishOutput';

COMMENT ON CONSTRAINT "__chain_chain_run_finish_output_pk_hj22ebjnf7" ON "slice_slice_den"."__chain_chain_run_finish_output_c5x6npov3q" IS 'primary key of ChainChainRunFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2" IS 'relation ChainChainRunInput';

COMMENT ON CONSTRAINT "__chain_chain_run_input_pk_ezbgzw4jha" ON "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2" IS 'primary key of ChainChainRunInput';

COMMENT ON TABLE "slice_slice_den"."__chain_next_hix6yqf25z" IS 'relation ChainNext';

COMMENT ON CONSTRAINT "__chain_next_pk_qeumlilvtk" ON "slice_slice_den"."__chain_next_hix6yqf25z" IS 'primary key of ChainNext';

COMMENT ON CONSTRAINT "__chain_next_key_root_to_jwrkpakwhb" ON "slice_slice_den"."__chain_next_hix6yqf25z" IS 'key ChainNext(root, to)';

COMMENT ON TABLE "slice_slice_den"."__chain_ordered_finish_output_v4b6b7jaop" IS 'relation ChainOrderedFinishOutput';

COMMENT ON CONSTRAINT "__chain_ordered_finish_output_pk_t5k5pqxfdo" ON "slice_slice_den"."__chain_ordered_finish_output_v4b6b7jaop" IS 'primary key of ChainOrderedFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__chain_ordered_input_tlj4ihbubo" IS 'relation ChainOrderedInput';

COMMENT ON CONSTRAINT "__chain_ordered_input_pk_iv2357obqh" ON "slice_slice_den"."__chain_ordered_input_tlj4ihbubo" IS 'primary key of ChainOrderedInput';

COMMENT ON TABLE "slice_slice_den"."__chain_page_input_kbmuk2fo2o" IS 'relation ChainPageInput';

COMMENT ON CONSTRAINT "__chain_page_input_pk_xuafsbu5vz" ON "slice_slice_den"."__chain_page_input_kbmuk2fo2o" IS 'primary key of ChainPageInput';

COMMENT ON TABLE "slice_slice_den"."__chain_page_input_from_after_qvwx42yn2m" IS 'relation ChainPageInputFromAfter';

COMMENT ON CONSTRAINT "__chain_page_input_from_after_pk_27wv7ugl5u" ON "slice_slice_den"."__chain_page_input_from_after_qvwx42yn2m" IS 'primary key of ChainPageInputFromAfter';

COMMENT ON CONSTRAINT "__chain_page_input_from_after_nfc_cursor_zlicodrpx6" ON "slice_slice_den"."__chain_page_input_from_after_qvwx42yn2m" IS 'NFC check of ChainPageInputFromAfter.cursor';

COMMENT ON TABLE "slice_slice_den"."__chain_page_input_from_start_wbzkwsuky7" IS 'relation ChainPageInputFromStart';

COMMENT ON CONSTRAINT "__chain_page_input_from_start_pk_jt2jw7yoa5" ON "slice_slice_den"."__chain_page_input_from_start_wbzkwsuky7" IS 'primary key of ChainPageInputFromStart';

COMMENT ON TABLE "slice_slice_den"."__chain_page_output_ar56neu7kw" IS 'relation ChainPageOutput';

COMMENT ON CONSTRAINT "__chain_page_output_pk_whwnpdfgmi" ON "slice_slice_den"."__chain_page_output_ar56neu7kw" IS 'primary key of ChainPageOutput';

COMMENT ON TABLE "slice_slice_den"."__chain_page_output_next_last_tgx42zdcar" IS 'relation ChainPageOutputNextLast';

COMMENT ON CONSTRAINT "__chain_page_output_next_last_pk_ndvjbzhklh" ON "slice_slice_den"."__chain_page_output_next_last_tgx42zdcar" IS 'primary key of ChainPageOutputNextLast';

COMMENT ON TABLE "slice_slice_den"."__chain_page_output_next_next_7terkuywkv" IS 'relation ChainPageOutputNextNext';

COMMENT ON CONSTRAINT "__chain_page_output_next_next_pk_sghdqao2bu" ON "slice_slice_den"."__chain_page_output_next_next_7terkuywkv" IS 'primary key of ChainPageOutputNextNext';

COMMENT ON CONSTRAINT "__chain_page_output_next_next_nfc_cursor_yymwzgrzi2" ON "slice_slice_den"."__chain_page_output_next_next_7terkuywkv" IS 'NFC check of ChainPageOutputNextNext.cursor';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_earlier_33grnly7mg" IS 'relation ChainPageReadEarlier';

COMMENT ON CONSTRAINT "__chain_page_read_earlier_pk_2xyyf45r3u" ON "slice_slice_den"."__chain_page_read_earlier_33grnly7mg" IS 'primary key of ChainPageReadEarlier';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_earlier_z5dqatdfnb" IS 'relation ChainPageReadEarlierRow';

COMMENT ON CONSTRAINT "__chain_page_read_earlier_row_pk_fzp2fq7wlv" ON "slice_slice_den"."__chain_page_read_earlier_z5dqatdfnb" IS 'primary key of ChainPageReadEarlierRow';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_tree_mt76djloc5" IS 'relation ChainPageReadTree';

COMMENT ON CONSTRAINT "__chain_page_read_tree_pk_yi4lj5ou7f" ON "slice_slice_den"."__chain_page_read_tree_mt76djloc5" IS 'primary key of ChainPageReadTree';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'relation ChainPageReadTreeItems';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_pk_fay3dxulye" ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'primary key of ChainPageReadTreeItems';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" IS 'relation ChainPageReadTreeItemsPage';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_page_pk_37euj5r746" ON "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" IS 'primary key of ChainPageReadTreeItemsPage';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" IS 'relation ChainPageReadTreeRow';

COMMENT ON CONSTRAINT "__chain_page_read_tree_row_pk_krei6zvz6t" ON "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" IS 'primary key of ChainPageReadTreeRow';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_weights_fcely5x3ye" IS 'relation ChainPageReadWeights';

COMMENT ON CONSTRAINT "__chain_page_read_weights_pk_7oohwtj6x4" ON "slice_slice_den"."__chain_page_read_weights_fcely5x3ye" IS 'primary key of ChainPageReadWeights';

COMMENT ON TABLE "slice_slice_den"."__chain_page_read_weights_as4vhffas4" IS 'relation ChainPageReadWeightsRow';

COMMENT ON CONSTRAINT "__chain_page_read_weights_row_pk_bmwffycauu" ON "slice_slice_den"."__chain_page_read_weights_as4vhffas4" IS 'primary key of ChainPageReadWeightsRow';

COMMENT ON TABLE "slice_slice_den"."__clock_chime_input_nc7szz5fdz" IS 'relation ClockChimeInput';

COMMENT ON CONSTRAINT "__clock_chime_input_pk_rx6722hrpy" ON "slice_slice_den"."__clock_chime_input_nc7szz5fdz" IS 'primary key of ClockChimeInput';

COMMENT ON CONSTRAINT "__clock_chime_input_nfc_bell_utxzzwrgs5" ON "slice_slice_den"."__clock_chime_input_nc7szz5fdz" IS 'NFC check of ClockChimeInput.bell';

COMMENT ON TABLE "slice_slice_den"."__clock_chime_output_yk3jszl3nz" IS 'relation ClockChimeOutput';

COMMENT ON CONSTRAINT "__clock_chime_output_pk_aqm3k5vyxa" ON "slice_slice_den"."__clock_chime_output_yk3jszl3nz" IS 'primary key of ClockChimeOutput';

COMMENT ON CONSTRAINT "__clock_chime_output_nfc_bell_ekstldmq4b" ON "slice_slice_den"."__clock_chime_output_yk3jszl3nz" IS 'NFC check of ClockChimeOutput.bell';

COMMENT ON TABLE "slice_slice_den"."__clock_close_input_h75u27cqtv" IS 'relation ClockCloseInput';

COMMENT ON CONSTRAINT "__clock_close_input_pk_kzcush3qdx" ON "slice_slice_den"."__clock_close_input_h75u27cqtv" IS 'primary key of ClockCloseInput';

COMMENT ON CONSTRAINT "__clock_close_input_nfc_sitting_lsfgiwr6on" ON "slice_slice_den"."__clock_close_input_h75u27cqtv" IS 'NFC check of ClockCloseInput.sitting';

COMMENT ON TABLE "slice_slice_den"."__clock_close_output_eburj7fb27" IS 'relation ClockCloseOutput';

COMMENT ON CONSTRAINT "__clock_close_output_pk_ckrp5oabyy" ON "slice_slice_den"."__clock_close_output_eburj7fb27" IS 'primary key of ClockCloseOutput';

COMMENT ON CONSTRAINT "__clock_close_output_nfc_sitting_kgp3sn3rvl" ON "slice_slice_den"."__clock_close_output_eburj7fb27" IS 'NFC check of ClockCloseOutput.sitting';

COMMENT ON TABLE "slice_slice_den"."__clock_hourly_finish_output_4z7ppwlpey" IS 'relation ClockHourlyFinishOutput';

COMMENT ON CONSTRAINT "__clock_hourly_finish_output_pk_6bcdc5q3dt" ON "slice_slice_den"."__clock_hourly_finish_output_4z7ppwlpey" IS 'primary key of ClockHourlyFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__clock_hourly_input_nq4knj5mda" IS 'relation ClockHourlyInput';

COMMENT ON CONSTRAINT "__clock_hourly_input_pk_s536mhvux3" ON "slice_slice_den"."__clock_hourly_input_nq4knj5mda" IS 'primary key of ClockHourlyInput';

COMMENT ON CONSTRAINT "__clock_hourly_input_nfc_bell_p63xcswts5" ON "slice_slice_den"."__clock_hourly_input_nq4knj5mda" IS 'NFC check of ClockHourlyInput.bell';

COMMENT ON TABLE "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f" IS 'relation ClockHourlyKey';

COMMENT ON CONSTRAINT "__clock_hourly_key_pk_iqlcy244pv" ON "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f" IS 'primary key of ClockHourlyKey';

COMMENT ON CONSTRAINT "__clock_hourly_key_key_at_member_digest_kkthzqojax" ON "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f" IS 'key ClockHourlyKey(at, memberDigest)';

COMMENT ON CONSTRAINT "__clock_hourly_key_nfc_member_xc7bk6xtnm" ON "slice_slice_den"."__clock_hourly_key_ntq5bjzb5f" IS 'NFC check of ClockHourlyKey.member';

COMMENT ON TABLE "slice_slice_den"."__clock_rechime_finish_output_gwjpsb53d7" IS 'relation ClockRechimeFinishOutput';

COMMENT ON CONSTRAINT "__clock_rechime_finish_output_pk_ugycx7ovac" ON "slice_slice_den"."__clock_rechime_finish_output_gwjpsb53d7" IS 'primary key of ClockRechimeFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__clock_rechime_input_4apbico7xo" IS 'relation ClockRechimeInput';

COMMENT ON CONSTRAINT "__clock_rechime_input_pk_spfmknlj2a" ON "slice_slice_den"."__clock_rechime_input_4apbico7xo" IS 'primary key of ClockRechimeInput';

COMMENT ON CONSTRAINT "__clock_rechime_input_nfc_bell_7kbe3y3wt7" ON "slice_slice_den"."__clock_rechime_input_4apbico7xo" IS 'NFC check of ClockRechimeInput.bell';

COMMENT ON TABLE "slice_slice_den"."__clock_rechime_key_klesyahidt" IS 'relation ClockRechimeKey';

COMMENT ON CONSTRAINT "__clock_rechime_key_pk_wkzkglozgx" ON "slice_slice_den"."__clock_rechime_key_klesyahidt" IS 'primary key of ClockRechimeKey';

COMMENT ON CONSTRAINT "__clock_rechime_key_key_hour_bell_digest_cef7cbfjky" ON "slice_slice_den"."__clock_rechime_key_klesyahidt" IS 'key ClockRechimeKey(hour, bellDigest)';

COMMENT ON CONSTRAINT "__clock_rechime_key_nfc_bell_ctswy6bqo4" ON "slice_slice_den"."__clock_rechime_key_klesyahidt" IS 'NFC check of ClockRechimeKey.bell';

COMMENT ON TABLE "slice_slice_den"."__clock_sitting_finish_output_fwh455o2k3" IS 'relation ClockSittingFinishOutput';

COMMENT ON CONSTRAINT "__clock_sitting_finish_output_pk_pejmuwtji5" ON "slice_slice_den"."__clock_sitting_finish_output_fwh455o2k3" IS 'primary key of ClockSittingFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz" IS 'relation ClockSittingInput';

COMMENT ON CONSTRAINT "__clock_sitting_input_pk_le4qxvpabo" ON "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz" IS 'primary key of ClockSittingInput';

COMMENT ON CONSTRAINT "__clock_sitting_input_nfc_sitting_apl5zn6kel" ON "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz" IS 'NFC check of ClockSittingInput.sitting';

COMMENT ON TABLE "slice_slice_den"."__fan_batch_finish_output_w3ybhcpn32" IS 'relation FanBatchFinishOutput';

COMMENT ON CONSTRAINT "__fan_batch_finish_output_pk_mq5omzswqd" ON "slice_slice_den"."__fan_batch_finish_output_w3ybhcpn32" IS 'primary key of FanBatchFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__fan_batch_input_g7ltcwxihg" IS 'relation FanBatchInput';

COMMENT ON CONSTRAINT "__fan_batch_input_pk_bmhyfuy2bw" ON "slice_slice_den"."__fan_batch_input_g7ltcwxihg" IS 'primary key of FanBatchInput';

COMMENT ON CONSTRAINT "__fan_batch_input_nfc_batch_6dphwgjq3o" ON "slice_slice_den"."__fan_batch_input_g7ltcwxihg" IS 'NFC check of FanBatchInput.batch';

COMMENT ON TABLE "slice_slice_den"."__fan_dust_input_nl5ryyxwda" IS 'relation FanDustInput';

COMMENT ON CONSTRAINT "__fan_dust_input_pk_xyleoykgmc" ON "slice_slice_den"."__fan_dust_input_nl5ryyxwda" IS 'primary key of FanDustInput';

COMMENT ON CONSTRAINT "__fan_dust_input_nfc_sweep_yeqo75zuu2" ON "slice_slice_den"."__fan_dust_input_nl5ryyxwda" IS 'NFC check of FanDustInput.sweep';

COMMENT ON TABLE "slice_slice_den"."__fan_dust_output_g3a5zvfwyn" IS 'relation FanDustOutput';

COMMENT ON CONSTRAINT "__fan_dust_output_pk_3ve4gi5x6b" ON "slice_slice_den"."__fan_dust_output_g3a5zvfwyn" IS 'primary key of FanDustOutput';

COMMENT ON CONSTRAINT "__fan_dust_output_nfc_sweep_yks2qpotav" ON "slice_slice_den"."__fan_dust_output_g3a5zvfwyn" IS 'NFC check of FanDustOutput.sweep';

COMMENT ON TABLE "slice_slice_den"."__fan_fan_run_finish_output_tihwjhg4ga" IS 'relation FanFanRunFinishOutput';

COMMENT ON CONSTRAINT "__fan_fan_run_finish_output_pk_rhhjregxru" ON "slice_slice_den"."__fan_fan_run_finish_output_tihwjhg4ga" IS 'primary key of FanFanRunFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__fan_fan_run_input_lbk743wucv" IS 'relation FanFanRunInput';

COMMENT ON CONSTRAINT "__fan_fan_run_input_pk_tbzpgbwe7g" ON "slice_slice_den"."__fan_fan_run_input_lbk743wucv" IS 'primary key of FanFanRunInput';

COMMENT ON CONSTRAINT "__fan_fan_run_input_nfc_batch_bgczsqw2kg" ON "slice_slice_den"."__fan_fan_run_input_lbk743wucv" IS 'NFC check of FanFanRunInput.batch';

COMMENT ON TABLE "slice_slice_den"."__fan_mop_input_dygkjxsbxg" IS 'relation FanMopInput';

COMMENT ON CONSTRAINT "__fan_mop_input_pk_jwnqekad76" ON "slice_slice_den"."__fan_mop_input_dygkjxsbxg" IS 'primary key of FanMopInput';

COMMENT ON CONSTRAINT "__fan_mop_input_nfc_sweep_n42midjofx" ON "slice_slice_den"."__fan_mop_input_dygkjxsbxg" IS 'NFC check of FanMopInput.sweep';

COMMENT ON TABLE "slice_slice_den"."__fan_mop_output_tpbr6xzihr" IS 'relation FanMopOutput';

COMMENT ON CONSTRAINT "__fan_mop_output_pk_rcebyoc32v" ON "slice_slice_den"."__fan_mop_output_tpbr6xzihr" IS 'primary key of FanMopOutput';

COMMENT ON CONSTRAINT "__fan_mop_output_nfc_sweep_mpvry4ziwm" ON "slice_slice_den"."__fan_mop_output_tpbr6xzihr" IS 'NFC check of FanMopOutput.sweep';

COMMENT ON TABLE "slice_slice_den"."__fan_square_input_nrma7ymfpq" IS 'relation FanSquareInput';

COMMENT ON CONSTRAINT "__fan_square_input_pk_uzumoizv53" ON "slice_slice_den"."__fan_square_input_nrma7ymfpq" IS 'primary key of FanSquareInput';

COMMENT ON CONSTRAINT "__fan_square_input_nfc_batch_um6xmblzlf" ON "slice_slice_den"."__fan_square_input_nrma7ymfpq" IS 'NFC check of FanSquareInput.batch';

COMMENT ON TABLE "slice_slice_den"."__fan_square_output_gjyqmfzpg4" IS 'relation FanSquareOutput';

COMMENT ON CONSTRAINT "__fan_square_output_pk_wcgarjqvhr" ON "slice_slice_den"."__fan_square_output_gjyqmfzpg4" IS 'primary key of FanSquareOutput';

COMMENT ON TABLE "slice_slice_den"."__fan_square_read_weights_cklyqzyxuu" IS 'relation FanSquareReadWeights';

COMMENT ON CONSTRAINT "__fan_square_read_weights_pk_ud7xb7oxor" ON "slice_slice_den"."__fan_square_read_weights_cklyqzyxuu" IS 'primary key of FanSquareReadWeights';

COMMENT ON TABLE "slice_slice_den"."__fan_square_read_weights_eidey2ydan" IS 'relation FanSquareReadWeightsRow';

COMMENT ON CONSTRAINT "__fan_square_read_weights_row_pk_4cnblv4zgc" ON "slice_slice_den"."__fan_square_read_weights_eidey2ydan" IS 'primary key of FanSquareReadWeightsRow';

COMMENT ON TABLE "slice_slice_den"."__fan_sweep_finish_output_x6kmrogoe4" IS 'relation FanSweepFinishOutput';

COMMENT ON CONSTRAINT "__fan_sweep_finish_output_pk_7dvx2ngckn" ON "slice_slice_den"."__fan_sweep_finish_output_x6kmrogoe4" IS 'primary key of FanSweepFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj" IS 'relation FanSweepInput';

COMMENT ON CONSTRAINT "__fan_sweep_input_pk_zzlgjjqr6f" ON "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj" IS 'primary key of FanSweepInput';

COMMENT ON CONSTRAINT "__fan_sweep_input_nfc_sweep_h65ofaceu3" ON "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj" IS 'NFC check of FanSweepInput.sweep';

COMMENT ON TABLE "slice_slice_den"."__fan_wanted_finish_output_fbbbpc7sk2" IS 'relation FanWantedFinishOutput';

COMMENT ON CONSTRAINT "__fan_wanted_finish_output_pk_yzfwxx7lln" ON "slice_slice_den"."__fan_wanted_finish_output_fbbbpc7sk2" IS 'primary key of FanWantedFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__fan_wanted_input_chczog66p4" IS 'relation FanWantedInput';

COMMENT ON CONSTRAINT "__fan_wanted_input_pk_dnq2nzzzkx" ON "slice_slice_den"."__fan_wanted_input_chczog66p4" IS 'primary key of FanWantedInput';

COMMENT ON CONSTRAINT "__fan_wanted_input_nfc_batch_xblfjptiao" ON "slice_slice_den"."__fan_wanted_input_chczog66p4" IS 'NFC check of FanWantedInput.batch';

COMMENT ON TABLE "slice_slice_den"."__fan_wanted_key_zqopchzdok" IS 'relation FanWantedKey';

COMMENT ON CONSTRAINT "__fan_wanted_key_pk_uqg7pqcckj" ON "slice_slice_den"."__fan_wanted_key_zqopchzdok" IS 'primary key of FanWantedKey';

COMMENT ON CONSTRAINT "__fan_wanted_key_key_batch_digest_otdiqnej2r" ON "slice_slice_den"."__fan_wanted_key_zqopchzdok" IS 'key FanWantedKey(batchDigest)';

COMMENT ON CONSTRAINT "__fan_wanted_key_nfc_batch_k75av6zgsw" ON "slice_slice_den"."__fan_wanted_key_zqopchzdok" IS 'NFC check of FanWantedKey.batch';

COMMENT ON TABLE "slice_slice_den"."__retry_brittle_input_zxa27dfpcf" IS 'relation RetryBrittleInput';

COMMENT ON CONSTRAINT "__retry_brittle_input_pk_tlqssexohy" ON "slice_slice_den"."__retry_brittle_input_zxa27dfpcf" IS 'primary key of RetryBrittleInput';

COMMENT ON CONSTRAINT "__retry_brittle_input_nfc_key_5zx5xyaops" ON "slice_slice_den"."__retry_brittle_input_zxa27dfpcf" IS 'NFC check of RetryBrittleInput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_brittle_output_bvdj5xglgr" IS 'relation RetryBrittleOutput';

COMMENT ON CONSTRAINT "__retry_brittle_output_pk_oecjcng2s4" ON "slice_slice_den"."__retry_brittle_output_bvdj5xglgr" IS 'primary key of RetryBrittleOutput';

COMMENT ON CONSTRAINT "__retry_brittle_output_nfc_key_txckg4vwy2" ON "slice_slice_den"."__retry_brittle_output_bvdj5xglgr" IS 'NFC check of RetryBrittleOutput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_ladders_finish_output_lamvpr56cy" IS 'relation RetryLaddersFinishOutput';

COMMENT ON CONSTRAINT "__retry_ladders_finish_output_pk_5352zkn7xu" ON "slice_slice_den"."__retry_ladders_finish_output_lamvpr56cy" IS 'primary key of RetryLaddersFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" IS 'relation RetryLaddersInput';

COMMENT ON CONSTRAINT "__retry_ladders_input_pk_5cdnkfgg3x" ON "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" IS 'primary key of RetryLaddersInput';

COMMENT ON CONSTRAINT "__retry_ladders_input_nfc_steadfast_6bzal542e6" ON "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" IS 'NFC check of RetryLaddersInput.steadfast';

COMMENT ON CONSTRAINT "__retry_ladders_input_nfc_brittle_drbtczm7sx" ON "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" IS 'NFC check of RetryLaddersInput.brittle';

COMMENT ON TABLE "slice_slice_den"."__retry_patient_input_jgz2ypwo6h" IS 'relation RetryPatientInput';

COMMENT ON CONSTRAINT "__retry_patient_input_pk_74247zb7wo" ON "slice_slice_den"."__retry_patient_input_jgz2ypwo6h" IS 'primary key of RetryPatientInput';

COMMENT ON CONSTRAINT "__retry_patient_input_nfc_key_w7372jswt4" ON "slice_slice_den"."__retry_patient_input_jgz2ypwo6h" IS 'NFC check of RetryPatientInput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_patient_output_4efhqtb55s" IS 'relation RetryPatientOutput';

COMMENT ON CONSTRAINT "__retry_patient_output_pk_whtgus732k" ON "slice_slice_den"."__retry_patient_output_4efhqtb55s" IS 'primary key of RetryPatientOutput';

COMMENT ON CONSTRAINT "__retry_patient_output_nfc_key_yp43a3kdrt" ON "slice_slice_den"."__retry_patient_output_4efhqtb55s" IS 'NFC check of RetryPatientOutput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_polite_input_i6nfplmbrq" IS 'relation RetryPoliteInput';

COMMENT ON CONSTRAINT "__retry_polite_input_pk_ptzd72dxff" ON "slice_slice_den"."__retry_polite_input_i6nfplmbrq" IS 'primary key of RetryPoliteInput';

COMMENT ON CONSTRAINT "__retry_polite_input_nfc_key_bm7ph6ct5j" ON "slice_slice_den"."__retry_polite_input_i6nfplmbrq" IS 'NFC check of RetryPoliteInput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_polite_output_5gkkilaesu" IS 'relation RetryPoliteOutput';

COMMENT ON CONSTRAINT "__retry_polite_output_pk_2kuwfluplv" ON "slice_slice_den"."__retry_polite_output_5gkkilaesu" IS 'primary key of RetryPoliteOutput';

COMMENT ON CONSTRAINT "__retry_polite_output_nfc_key_4mvo6itjnk" ON "slice_slice_den"."__retry_polite_output_5gkkilaesu" IS 'NFC check of RetryPoliteOutput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_steadfast_input_ktw6jkjsgs" IS 'relation RetrySteadfastInput';

COMMENT ON CONSTRAINT "__retry_steadfast_input_pk_omubooh2k3" ON "slice_slice_den"."__retry_steadfast_input_ktw6jkjsgs" IS 'primary key of RetrySteadfastInput';

COMMENT ON CONSTRAINT "__retry_steadfast_input_nfc_key_2clz5px74a" ON "slice_slice_den"."__retry_steadfast_input_ktw6jkjsgs" IS 'NFC check of RetrySteadfastInput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_steadfast_output_mluqjs7euo" IS 'relation RetrySteadfastOutput';

COMMENT ON CONSTRAINT "__retry_steadfast_output_pk_xyvfgnpd5w" ON "slice_slice_den"."__retry_steadfast_output_mluqjs7euo" IS 'primary key of RetrySteadfastOutput';

COMMENT ON CONSTRAINT "__retry_steadfast_output_nfc_key_gwhbnqey5e" ON "slice_slice_den"."__retry_steadfast_output_mluqjs7euo" IS 'NFC check of RetrySteadfastOutput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_throttled_finish_output_km4aldifvp" IS 'relation RetryThrottledFinishOutput';

COMMENT ON CONSTRAINT "__retry_throttled_finish_output_pk_o6epepnuox" ON "slice_slice_den"."__retry_throttled_finish_output_km4aldifvp" IS 'primary key of RetryThrottledFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__retry_throttled_input_khzxxl3wcp" IS 'relation RetryThrottledInput';

COMMENT ON CONSTRAINT "__retry_throttled_input_pk_zv264azw4s" ON "slice_slice_den"."__retry_throttled_input_khzxxl3wcp" IS 'primary key of RetryThrottledInput';

COMMENT ON CONSTRAINT "__retry_throttled_input_nfc_key_d7lab5suoo" ON "slice_slice_den"."__retry_throttled_input_khzxxl3wcp" IS 'NFC check of RetryThrottledInput.key';

COMMENT ON TABLE "slice_slice_den"."__retry_unhurried_finish_output_tvybo25flf" IS 'relation RetryUnhurriedFinishOutput';

COMMENT ON CONSTRAINT "__retry_unhurried_finish_output_pk_d5mmuqfkuq" ON "slice_slice_den"."__retry_unhurried_finish_output_tvybo25flf" IS 'primary key of RetryUnhurriedFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__retry_unhurried_input_2o2io4czfn" IS 'relation RetryUnhurriedInput';

COMMENT ON CONSTRAINT "__retry_unhurried_input_pk_g5dkiedexm" ON "slice_slice_den"."__retry_unhurried_input_2o2io4czfn" IS 'primary key of RetryUnhurriedInput';

COMMENT ON CONSTRAINT "__retry_unhurried_input_nfc_key_srxmbab3zz" ON "slice_slice_den"."__retry_unhurried_input_2o2io4czfn" IS 'NFC check of RetryUnhurriedInput.key';

COMMENT ON TABLE "slice_slice_den"."__review_analyze_input_ihh24uynlq" IS 'relation ReviewAnalyzeInput';

COMMENT ON CONSTRAINT "__review_analyze_input_pk_jr7qmhqwgi" ON "slice_slice_den"."__review_analyze_input_ihh24uynlq" IS 'primary key of ReviewAnalyzeInput';

COMMENT ON CONSTRAINT "__review_analyze_input_nfc_review_miah3oiuz4" ON "slice_slice_den"."__review_analyze_input_ihh24uynlq" IS 'NFC check of ReviewAnalyzeInput.review';

COMMENT ON TABLE "slice_slice_den"."__review_analyze_output_q7frt4d7gx" IS 'relation ReviewAnalyzeOutput';

COMMENT ON CONSTRAINT "__review_analyze_output_pk_35aclxnkmb" ON "slice_slice_den"."__review_analyze_output_q7frt4d7gx" IS 'primary key of ReviewAnalyzeOutput';

COMMENT ON TABLE "slice_slice_den"."__review_gather_input_ctew4fh6k4" IS 'relation ReviewGatherInput';

COMMENT ON CONSTRAINT "__review_gather_input_pk_rllaxtocmq" ON "slice_slice_den"."__review_gather_input_ctew4fh6k4" IS 'primary key of ReviewGatherInput';

COMMENT ON TABLE "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" IS 'relation ReviewGatherInputSizes';

COMMENT ON CONSTRAINT "__review_gather_input_sizes_pk_w5cgw65wpx" ON "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" IS 'primary key of ReviewGatherInputSizes';

COMMENT ON TABLE "slice_slice_den"."__review_gather_output_wu55xueycd" IS 'relation ReviewGatherOutput';

COMMENT ON CONSTRAINT "__review_gather_output_pk_fecesmjazj" ON "slice_slice_den"."__review_gather_output_wu55xueycd" IS 'primary key of ReviewGatherOutput';

COMMENT ON TABLE "slice_slice_den"."__review_questions_finish_output_fzoucv66df" IS 'relation ReviewQuestionsFinishOutput';

COMMENT ON CONSTRAINT "__review_questions_finish_output_pk_36plo53gmb" ON "slice_slice_den"."__review_questions_finish_output_fzoucv66df" IS 'primary key of ReviewQuestionsFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__review_questions_input_mdxrdossfi" IS 'relation ReviewQuestionsInput';

COMMENT ON CONSTRAINT "__review_questions_input_pk_4d27veaz4g" ON "slice_slice_den"."__review_questions_input_mdxrdossfi" IS 'primary key of ReviewQuestionsInput';

COMMENT ON CONSTRAINT "__review_questions_input_nfc_review_6vdmz3gxjx" ON "slice_slice_den"."__review_questions_input_mdxrdossfi" IS 'NFC check of ReviewQuestionsInput.review';

COMMENT ON TABLE "slice_slice_den"."__review_review_run_finish_output_t6i22fh3a6" IS 'relation ReviewReviewRunFinishOutput';

COMMENT ON CONSTRAINT "__review_review_run_finish_output_pk_qwfb4ycp7r" ON "slice_slice_den"."__review_review_run_finish_output_t6i22fh3a6" IS 'primary key of ReviewReviewRunFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__review_review_run_input_jzp47telwo" IS 'relation ReviewReviewRunInput';

COMMENT ON CONSTRAINT "__review_review_run_input_pk_7ommryhd6b" ON "slice_slice_den"."__review_review_run_input_jzp47telwo" IS 'primary key of ReviewReviewRunInput';

COMMENT ON CONSTRAINT "__review_review_run_input_nfc_review_5ygxpw4zlf" ON "slice_slice_den"."__review_review_run_input_jzp47telwo" IS 'NFC check of ReviewReviewRunInput.review';

COMMENT ON TABLE "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" IS 'relation ReviewReviewRunInputSizes';

COMMENT ON CONSTRAINT "__review_review_run_input_sizes_pk_bguaae726h" ON "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" IS 'primary key of ReviewReviewRunInputSizes';

COMMENT ON TABLE "slice_slice_den"."__review_save_input_co47sfi2mr" IS 'relation ReviewSaveInput';

COMMENT ON CONSTRAINT "__review_save_input_pk_iaqr5cg2c2" ON "slice_slice_den"."__review_save_input_co47sfi2mr" IS 'primary key of ReviewSaveInput';

COMMENT ON CONSTRAINT "__review_save_input_nfc_review_s7vankgq2c" ON "slice_slice_den"."__review_save_input_co47sfi2mr" IS 'NFC check of ReviewSaveInput.review';

COMMENT ON TABLE "slice_slice_den"."__review_save_output_lyuy6h4srf" IS 'relation ReviewSaveOutput';

COMMENT ON CONSTRAINT "__review_save_output_pk_usbddkytv7" ON "slice_slice_den"."__review_save_output_lyuy6h4srf" IS 'primary key of ReviewSaveOutput';

COMMENT ON TABLE "slice_slice_den"."__review_saved_5iq7m2fmyr" IS 'relation ReviewSaved';

COMMENT ON CONSTRAINT "__review_saved_pk_mrkz2ovxcx" ON "slice_slice_den"."__review_saved_5iq7m2fmyr" IS 'primary key of ReviewSaved';

COMMENT ON CONSTRAINT "__review_saved_key_root_to_hfwtbsvtvv" ON "slice_slice_den"."__review_saved_5iq7m2fmyr" IS 'key ReviewSaved(root, to)';

COMMENT ON TABLE "slice_slice_den"."__review_split_ggs6ku5tr5" IS 'relation ReviewSplit';

COMMENT ON CONSTRAINT "__review_split_pk_im65kbvnho" ON "slice_slice_den"."__review_split_ggs6ku5tr5" IS 'primary key of ReviewSplit';

COMMENT ON CONSTRAINT "__review_split_key_root_to_3bsdaxl7fd" ON "slice_slice_den"."__review_split_ggs6ku5tr5" IS 'key ReviewSplit(root, to)';

COMMENT ON TABLE "slice_slice_den"."__sync_build_input_2ax6pwgsaz" IS 'relation SyncBuildInput';

COMMENT ON CONSTRAINT "__sync_build_input_pk_wtjr2xzecg" ON "slice_slice_den"."__sync_build_input_2ax6pwgsaz" IS 'primary key of SyncBuildInput';

COMMENT ON TABLE "slice_slice_den"."__sync_build_output_q4gdmteauj" IS 'relation SyncBuildOutput';

COMMENT ON CONSTRAINT "__sync_build_output_pk_rhnco3epch" ON "slice_slice_den"."__sync_build_output_q4gdmteauj" IS 'primary key of SyncBuildOutput';

COMMENT ON TABLE "slice_slice_den"."__sync_copy_input_wrlz7dd6wx" IS 'relation SyncCopyInput';

COMMENT ON CONSTRAINT "__sync_copy_input_pk_nzsbbbp6o5" ON "slice_slice_den"."__sync_copy_input_wrlz7dd6wx" IS 'primary key of SyncCopyInput';

COMMENT ON CONSTRAINT "__sync_copy_input_nfc_relation_45b6lbucg3" ON "slice_slice_den"."__sync_copy_input_wrlz7dd6wx" IS 'NFC check of SyncCopyInput.relation';

COMMENT ON TABLE "slice_slice_den"."__sync_copy_output_bgyc3dxoz3" IS 'relation SyncCopyOutput';

COMMENT ON CONSTRAINT "__sync_copy_output_pk_x6s2tcx7ot" ON "slice_slice_den"."__sync_copy_output_bgyc3dxoz3" IS 'primary key of SyncCopyOutput';

COMMENT ON TABLE "slice_slice_den"."__sync_gold_finish_output_bli5mgqtdu" IS 'relation SyncGoldFinishOutput';

COMMENT ON CONSTRAINT "__sync_gold_finish_output_pk_3z5gemduto" ON "slice_slice_den"."__sync_gold_finish_output_bli5mgqtdu" IS 'primary key of SyncGoldFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__sync_gold_input_3odt2l5j2i" IS 'relation SyncGoldInput';

COMMENT ON CONSTRAINT "__sync_gold_input_pk_wp7hfx6n2e" ON "slice_slice_den"."__sync_gold_input_3odt2l5j2i" IS 'primary key of SyncGoldInput';

COMMENT ON TABLE "slice_slice_den"."__sync_sync_run_finish_output_h7vi6bsoxq" IS 'relation SyncSyncRunFinishOutput';

COMMENT ON CONSTRAINT "__sync_sync_run_finish_output_pk_n74f63qvg6" ON "slice_slice_den"."__sync_sync_run_finish_output_h7vi6bsoxq" IS 'primary key of SyncSyncRunFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy" IS 'relation SyncSyncRunInput';

COMMENT ON CONSTRAINT "__sync_sync_run_input_pk_cpbaujyjwv" ON "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy" IS 'primary key of SyncSyncRunInput';

COMMENT ON CONSTRAINT "__sync_sync_run_input_nfc_relation_57ybjm52el" ON "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy" IS 'NFC check of SyncSyncRunInput.relation';

COMMENT ON TABLE "slice_slice_den"."__writeback_deliver_input_ka7ox24nbt" IS 'relation WritebackDeliverInput';

COMMENT ON CONSTRAINT "__writeback_deliver_input_pk_i7vk7dq3eb" ON "slice_slice_den"."__writeback_deliver_input_ka7ox24nbt" IS 'primary key of WritebackDeliverInput';

COMMENT ON CONSTRAINT "__writeback_deliver_input_nfc_attempt_uoqqbr5ten" ON "slice_slice_den"."__writeback_deliver_input_ka7ox24nbt" IS 'NFC check of WritebackDeliverInput.attempt';

COMMENT ON TABLE "slice_slice_den"."__writeback_deliver_output_qjzukfor3j" IS 'relation WritebackDeliverOutput';

COMMENT ON CONSTRAINT "__writeback_deliver_output_pk_jkhggp3cer" ON "slice_slice_den"."__writeback_deliver_output_qjzukfor3j" IS 'primary key of WritebackDeliverOutput';

COMMENT ON CONSTRAINT "__writeback_deliver_output_nfc_attempt_d3cgtlctje" ON "slice_slice_den"."__writeback_deliver_output_qjzukfor3j" IS 'NFC check of WritebackDeliverOutput.attempt';

COMMENT ON TABLE "slice_slice_den"."__writeback_writeback_finish_output_ckitnszwtc" IS 'relation WritebackWritebackFinishOutput';

COMMENT ON CONSTRAINT "__writeback_writeback_finish_output_pk_payvcqalt7" ON "slice_slice_den"."__writeback_writeback_finish_output_ckitnszwtc" IS 'primary key of WritebackWritebackFinishOutput';

COMMENT ON TABLE "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs" IS 'relation WritebackWritebackInput';

COMMENT ON CONSTRAINT "__writeback_writeback_input_pk_ejs235aju2" ON "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs" IS 'primary key of WritebackWritebackInput';

COMMENT ON CONSTRAINT "__writeback_writeback_input_nfc_attempt_h53n5d6cwf" ON "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs" IS 'NFC check of WritebackWritebackInput.attempt';

COMMENT ON COLUMN "slice_slice_den"."assign_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."assign_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."assign_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."chain_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."chain_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."chain_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."clock_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."clock_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."clock_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."fan_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."fan_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."fan_claim"."__pred_holds_lq7itfruzz" IS 'pred(holds)';

COMMENT ON COLUMN "slice_slice_den"."fan_exclusive"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."fan_hold"."__next_holds_62qp3e5gsh" IS 'the successor of the family FanClaim.holds';

COMMENT ON COLUMN "slice_slice_den"."fan_hold"."__pred_at_xktcobhsti" IS 'pred(at)';

COMMENT ON COLUMN "slice_slice_den"."fan_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."retry_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."retry_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."retry_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."review_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."review_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."review_claim"."__pred_holds_lq7itfruzz" IS 'pred(holds)';

COMMENT ON COLUMN "slice_slice_den"."review_hold"."__next_holds_hd2pqy6tbd" IS 'the successor of the family ReviewClaim.holds';

COMMENT ON COLUMN "slice_slice_den"."review_hold"."__pred_at_xktcobhsti" IS 'pred(at)';

COMMENT ON COLUMN "slice_slice_den"."review_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."sync_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."sync_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."sync_exclusive"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."sync_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."writeback_claim"."__root_yewsvvtcyz" IS 'root where Logic.ge(attempt, 1n)';

COMMENT ON COLUMN "slice_slice_den"."writeback_claim"."__pred_attempt_oey4tm5xyl" IS 'pred(attempt)';

COMMENT ON COLUMN "slice_slice_den"."writeback_paused"."__pred_turn_qryngij6c4" IS 'pred(turn)';

COMMENT ON COLUMN "slice_slice_den"."__assign_assignment_input_jkityquzjz"."__tag_kind_assignment_q5nqvzv6jc" IS 'tag AssignRoot.kind = Assignment';

COMMENT ON COLUMN "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__assign_assignment_input_near_6teditkssg"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__assign_assignment_input_near_6teditkssg"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__assign_embed_input_near_jmllazcmpe"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__assign_embed_input_near_jmllazcmpe"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2"."__tag_kind_chain_run_ccthhdybqw" IS 'tag ChainRoot.kind = ChainRun';

COMMENT ON COLUMN "slice_slice_den"."__chain_ordered_input_tlj4ihbubo"."__tag_kind_ordered_ms3hwzrkhl" IS 'tag ChainRoot.kind = Ordered';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd"."__next_items_5tl7oia6yv" IS 'the successor of the family ChainPageReadTreeRow.items';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd"."__digest_ecbot2qmdp" IS 'digest where Logic.gt(page, 0n)';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd"."__pred_at_xktcobhsti" IS 'pred(at)';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd"."__pred_page_iym2ugxyuh" IS 'pred(page)';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp"."__next_page_afs5c7c6az" IS 'the successor of the family ChainPageReadTreeItems.page';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp"."__pred_at_2_pcoygrjc6q" IS 'pred(at2)';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3"."__digest_7nxtpg25rz" IS 'digest where Logic.gt(items, 0n)';

COMMENT ON COLUMN "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3"."__pred_items_3qltx5cx27" IS 'pred(items)';

COMMENT ON COLUMN "slice_slice_den"."__clock_hourly_input_nq4knj5mda"."__tag_kind_hourly_axvj7zlyzy" IS 'tag ClockRoot.kind = Hourly';

COMMENT ON COLUMN "slice_slice_den"."__clock_rechime_input_4apbico7xo"."__tag_kind_rechime_cb4tat2lzo" IS 'tag ClockRoot.kind = Rechime';

COMMENT ON COLUMN "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz"."__tag_kind_sitting_zbhu3onph5" IS 'tag ClockRoot.kind = Sitting';

COMMENT ON COLUMN "slice_slice_den"."__fan_fan_run_input_lbk743wucv"."__tag_kind_fan_run_2liqlumqkj" IS 'tag FanRoot.kind = FanRun';

COMMENT ON COLUMN "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj"."__tag_kind_sweep_4lmrlblufr" IS 'tag FanRoot.kind = Sweep';

COMMENT ON COLUMN "slice_slice_den"."__fan_wanted_input_chczog66p4"."__tag_kind_wanted_lpgalpid4g" IS 'tag FanRoot.kind = Wanted';

COMMENT ON COLUMN "slice_slice_den"."__retry_ladders_input_kwlnpvmkji"."__tag_kind_ladders_amjml3bobr" IS 'tag RetryRoot.kind = Ladders';

COMMENT ON COLUMN "slice_slice_den"."__retry_throttled_input_khzxxl3wcp"."__tag_kind_throttled_uy63hl6qg7" IS 'tag RetryRoot.kind = Throttled';

COMMENT ON COLUMN "slice_slice_den"."__retry_unhurried_input_2o2io4czfn"."__tag_kind_unhurried_yf3vrtngno" IS 'tag RetryRoot.kind = Unhurried';

COMMENT ON COLUMN "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__review_review_run_input_jzp47telwo"."__tag_kind_review_run_npquoqpyk4" IS 'tag ReviewRoot.kind = ReviewRun';

COMMENT ON COLUMN "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl"."__root_yjobx7uyrd" IS 'root where Logic.ge(ordinal, 1n)';

COMMENT ON COLUMN "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl"."__pred_ordinal_e545zctcav" IS 'pred(ordinal)';

COMMENT ON COLUMN "slice_slice_den"."__sync_gold_input_3odt2l5j2i"."__tag_kind_gold_phmoz6zyym" IS 'tag SyncRoot.kind = Gold';

COMMENT ON COLUMN "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy"."__tag_kind_sync_run_wmr74dvsia" IS 'tag SyncRoot.kind = SyncRun';

COMMENT ON COLUMN "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs"."__tag_kind_writeback_7zc6o24iqm" IS 'tag WritebackRoot.kind = Writeback';

COMMENT ON CONSTRAINT "__fan_hold_key_root_step_attempt_at_next_holds_tqunobacqw" ON "slice_slice_den"."fan_hold" IS 'key FanHold(root, step, attempt, at, the successor of the family FanClaim.holds)';

COMMENT ON CONSTRAINT "__review_hold_key_root_step_attempt_at_next_holds_ixjuwjpmbg" ON "slice_slice_den"."review_hold" IS 'key ReviewHold(root, step, attempt, at, the successor of the family ReviewClaim.holds)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_key_digest_at_next_fzbc5t6qus" ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'key ChainPageReadTreeItems(digest, at, the successor of the family ChainPageReadTreeRow.items)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_key_digest_at_yznpcdzuxe" ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'key ChainPageReadTreeItems(digest where Logic.gt(page, 0n), at)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_page_key_digest_at_at_ekehnycxad" ON "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" IS 'key ChainPageReadTreeItemsPage(digest, at, at2, the successor of the family ChainPageReadTreeItems.page)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_row_key_digest_e3kzriq3cu" ON "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" IS 'key ChainPageReadTreeRow(digest where Logic.gt(items, 0n))';

COMMENT ON CONSTRAINT "__assign_claim_fk_root_step_pred_attempt_bt5m6xhi43" ON "slice_slice_den"."assign_claim" IS 'foreign key AssignClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to AssignEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__assign_paused_fk_target_pred_turn_xgirbknudp" ON "slice_slice_den"."assign_paused" IS 'foreign key AssignPaused(target, pred(turn)) to AssignResumed(target, turn)';

COMMENT ON CONSTRAINT "__assign_requested_with_fk_root_zx4lvtx6x5" ON "slice_slice_den"."assign_requested_with" IS 'foreign key AssignRequestedWith(root) to AssignRoot(root)';

COMMENT ON CONSTRAINT "__assign_resumed_fk_target_turn_3xan3ax2be" ON "slice_slice_den"."assign_resumed" IS 'foreign key AssignResumed(target, turn) to AssignPaused(target, turn)';

COMMENT ON CONSTRAINT "__assign_scope_fk_root_j4jocebgtw" ON "slice_slice_den"."assign_scope" IS 'foreign key AssignScope(root) to AssignRoot(root)';

COMMENT ON CONSTRAINT "__assign_skipped_fk_by_2bt5slbwgj" ON "slice_slice_den"."assign_skipped" IS 'foreign key AssignSkipped(by) to AssignRoot(root)';

COMMENT ON CONSTRAINT "__assign_skipped_fk_scope_x4sryze463" ON "slice_slice_den"."assign_skipped" IS 'foreign key AssignSkipped(scope) to AssignRoot(root)';

COMMENT ON CONSTRAINT "__chain_claim_fk_root_step_pred_attempt_fmwmco64ak" ON "slice_slice_den"."chain_claim" IS 'foreign key ChainClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to ChainEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__chain_paused_fk_target_pred_turn_mokmv27wuy" ON "slice_slice_den"."chain_paused" IS 'foreign key ChainPaused(target, pred(turn)) to ChainResumed(target, turn)';

COMMENT ON CONSTRAINT "__chain_requested_with_fk_root_kaou5g6ytt" ON "slice_slice_den"."chain_requested_with" IS 'foreign key ChainRequestedWith(root) to ChainRoot(root)';

COMMENT ON CONSTRAINT "__chain_resumed_fk_target_turn_qdtxs3euay" ON "slice_slice_den"."chain_resumed" IS 'foreign key ChainResumed(target, turn) to ChainPaused(target, turn)';

COMMENT ON CONSTRAINT "__chain_scope_fk_root_3oxsnvnyqm" ON "slice_slice_den"."chain_scope" IS 'foreign key ChainScope(root) to ChainRoot(root)';

COMMENT ON CONSTRAINT "__chain_skipped_fk_by_s5hrvg2lf3" ON "slice_slice_den"."chain_skipped" IS 'foreign key ChainSkipped(by) to ChainRoot(root)';

COMMENT ON CONSTRAINT "__chain_skipped_fk_scope_2p7bml3674" ON "slice_slice_den"."chain_skipped" IS 'foreign key ChainSkipped(scope) to ChainRoot(root)';

COMMENT ON CONSTRAINT "__clock_claim_fk_root_step_pred_attempt_s6bkkwaqnz" ON "slice_slice_den"."clock_claim" IS 'foreign key ClockClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to ClockEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__clock_paused_fk_target_pred_turn_7tgjovpr6x" ON "slice_slice_den"."clock_paused" IS 'foreign key ClockPaused(target, pred(turn)) to ClockResumed(target, turn)';

COMMENT ON CONSTRAINT "__clock_requested_with_fk_root_pyuj4tglmv" ON "slice_slice_den"."clock_requested_with" IS 'foreign key ClockRequestedWith(root) to ClockRoot(root)';

COMMENT ON CONSTRAINT "__clock_resumed_fk_target_turn_45dwn4cwo5" ON "slice_slice_den"."clock_resumed" IS 'foreign key ClockResumed(target, turn) to ClockPaused(target, turn)';

COMMENT ON CONSTRAINT "__clock_scope_fk_root_xasutriv42" ON "slice_slice_den"."clock_scope" IS 'foreign key ClockScope(root) to ClockRoot(root)';

COMMENT ON CONSTRAINT "__clock_skipped_fk_by_nuxpfr6rlt" ON "slice_slice_den"."clock_skipped" IS 'foreign key ClockSkipped(by) to ClockRoot(root)';

COMMENT ON CONSTRAINT "__clock_skipped_fk_scope_oi3a3bn4yj" ON "slice_slice_den"."clock_skipped" IS 'foreign key ClockSkipped(scope) to ClockRoot(root)';

COMMENT ON CONSTRAINT "__fan_claim_fk_root_step_attempt_pred_holds_pred_32qdc2urld" ON "slice_slice_den"."fan_claim" IS 'foreign key FanClaim(root, step, attempt, pred(holds), pred(holds)) to FanHold(root, step, attempt, at, the successor of the family FanClaim.holds)';

COMMENT ON CONSTRAINT "__fan_claim_fk_root_step_pred_attempt_thlj3gkwmg" ON "slice_slice_den"."fan_claim" IS 'foreign key FanClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to FanEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__fan_exclusive_fk_kind_key_pred_turn_dyvewabv75" ON "slice_slice_den"."fan_exclusive" IS 'foreign key FanExclusive(kind, key, pred(turn)) to FanReleased(kind, key, turn)';

COMMENT ON CONSTRAINT "__fan_hold_fk_root_step_attempt_pred_at_at_fgjqjcfapp" ON "slice_slice_den"."fan_hold" IS 'foreign key FanHold(root, step, attempt, pred(at), at) to FanHold(root, step, attempt, at, the successor of the family FanClaim.holds)';

COMMENT ON CONSTRAINT "__fan_paused_fk_target_pred_turn_flvtnhgqoq" ON "slice_slice_den"."fan_paused" IS 'foreign key FanPaused(target, pred(turn)) to FanResumed(target, turn)';

COMMENT ON CONSTRAINT "__fan_released_fk_kind_key_turn_3w24p2wqa2" ON "slice_slice_den"."fan_released" IS 'foreign key FanReleased(kind, key, turn) to FanExclusive(kind, key, turn)';

COMMENT ON CONSTRAINT "__fan_requested_with_fk_root_4p6mpdfivp" ON "slice_slice_den"."fan_requested_with" IS 'foreign key FanRequestedWith(root) to FanRoot(root)';

COMMENT ON CONSTRAINT "__fan_resumed_fk_target_turn_c5d76zka2w" ON "slice_slice_den"."fan_resumed" IS 'foreign key FanResumed(target, turn) to FanPaused(target, turn)';

COMMENT ON CONSTRAINT "__fan_scope_fk_root_peo7vjux2b" ON "slice_slice_den"."fan_scope" IS 'foreign key FanScope(root) to FanRoot(root)';

COMMENT ON CONSTRAINT "__fan_skipped_fk_by_ptbn5ftpw3" ON "slice_slice_den"."fan_skipped" IS 'foreign key FanSkipped(by) to FanRoot(root)';

COMMENT ON CONSTRAINT "__fan_skipped_fk_scope_5rsfnka2al" ON "slice_slice_den"."fan_skipped" IS 'foreign key FanSkipped(scope) to FanRoot(root)';

COMMENT ON CONSTRAINT "__retry_claim_fk_root_step_pred_attempt_ygcziesx4q" ON "slice_slice_den"."retry_claim" IS 'foreign key RetryClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to RetryEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__retry_paused_fk_target_pred_turn_i33p2skdd4" ON "slice_slice_den"."retry_paused" IS 'foreign key RetryPaused(target, pred(turn)) to RetryResumed(target, turn)';

COMMENT ON CONSTRAINT "__retry_requested_with_fk_root_xpqnsapd2c" ON "slice_slice_den"."retry_requested_with" IS 'foreign key RetryRequestedWith(root) to RetryRoot(root)';

COMMENT ON CONSTRAINT "__retry_resumed_fk_target_turn_x2e4jllxuy" ON "slice_slice_den"."retry_resumed" IS 'foreign key RetryResumed(target, turn) to RetryPaused(target, turn)';

COMMENT ON CONSTRAINT "__retry_scope_fk_root_p6ulzqc36r" ON "slice_slice_den"."retry_scope" IS 'foreign key RetryScope(root) to RetryRoot(root)';

COMMENT ON CONSTRAINT "__retry_skipped_fk_by_jf24rn5sep" ON "slice_slice_den"."retry_skipped" IS 'foreign key RetrySkipped(by) to RetryRoot(root)';

COMMENT ON CONSTRAINT "__retry_skipped_fk_scope_my57tu4oty" ON "slice_slice_den"."retry_skipped" IS 'foreign key RetrySkipped(scope) to RetryRoot(root)';

COMMENT ON CONSTRAINT "__review_claim_fk_root_step_attempt_pred_holds_pred_ogrssb3myq" ON "slice_slice_den"."review_claim" IS 'foreign key ReviewClaim(root, step, attempt, pred(holds), pred(holds)) to ReviewHold(root, step, attempt, at, the successor of the family ReviewClaim.holds)';

COMMENT ON CONSTRAINT "__review_claim_fk_root_step_pred_attempt_77xjl3onsd" ON "slice_slice_den"."review_claim" IS 'foreign key ReviewClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to ReviewEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__review_hold_fk_root_step_attempt_pred_at_at_celzxhtvtr" ON "slice_slice_den"."review_hold" IS 'foreign key ReviewHold(root, step, attempt, pred(at), at) to ReviewHold(root, step, attempt, at, the successor of the family ReviewClaim.holds)';

COMMENT ON CONSTRAINT "__review_paused_fk_target_pred_turn_rig5fmgcvc" ON "slice_slice_den"."review_paused" IS 'foreign key ReviewPaused(target, pred(turn)) to ReviewResumed(target, turn)';

COMMENT ON CONSTRAINT "__review_requested_with_fk_root_qr6x7qjzy6" ON "slice_slice_den"."review_requested_with" IS 'foreign key ReviewRequestedWith(root) to ReviewRoot(root)';

COMMENT ON CONSTRAINT "__review_resumed_fk_target_turn_nvm252hscc" ON "slice_slice_den"."review_resumed" IS 'foreign key ReviewResumed(target, turn) to ReviewPaused(target, turn)';

COMMENT ON CONSTRAINT "__review_scope_fk_root_rc4vyqpoku" ON "slice_slice_den"."review_scope" IS 'foreign key ReviewScope(root) to ReviewRoot(root)';

COMMENT ON CONSTRAINT "__review_skipped_fk_by_mzoxrlpp7w" ON "slice_slice_den"."review_skipped" IS 'foreign key ReviewSkipped(by) to ReviewRoot(root)';

COMMENT ON CONSTRAINT "__review_skipped_fk_scope_zgzwa7kzos" ON "slice_slice_den"."review_skipped" IS 'foreign key ReviewSkipped(scope) to ReviewRoot(root)';

COMMENT ON CONSTRAINT "__sync_claim_fk_root_step_pred_attempt_bol6pjm3eo" ON "slice_slice_den"."sync_claim" IS 'foreign key SyncClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to SyncEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__sync_exclusive_fk_kind_key_pred_turn_opo5gkimc4" ON "slice_slice_den"."sync_exclusive" IS 'foreign key SyncExclusive(kind, key, pred(turn)) to SyncReleased(kind, key, turn)';

COMMENT ON CONSTRAINT "__sync_paused_fk_target_pred_turn_ovy6ezc3ey" ON "slice_slice_den"."sync_paused" IS 'foreign key SyncPaused(target, pred(turn)) to SyncResumed(target, turn)';

COMMENT ON CONSTRAINT "__sync_released_fk_kind_key_turn_e54e5at4ya" ON "slice_slice_den"."sync_released" IS 'foreign key SyncReleased(kind, key, turn) to SyncExclusive(kind, key, turn)';

COMMENT ON CONSTRAINT "__sync_requested_with_fk_root_bihshryreo" ON "slice_slice_den"."sync_requested_with" IS 'foreign key SyncRequestedWith(root) to SyncRoot(root)';

COMMENT ON CONSTRAINT "__sync_resumed_fk_target_turn_x3nw56h4tx" ON "slice_slice_den"."sync_resumed" IS 'foreign key SyncResumed(target, turn) to SyncPaused(target, turn)';

COMMENT ON CONSTRAINT "__sync_scope_fk_root_wx7v6qyztc" ON "slice_slice_den"."sync_scope" IS 'foreign key SyncScope(root) to SyncRoot(root)';

COMMENT ON CONSTRAINT "__sync_skipped_fk_by_wk5g3hkdey" ON "slice_slice_den"."sync_skipped" IS 'foreign key SyncSkipped(by) to SyncRoot(root)';

COMMENT ON CONSTRAINT "__sync_skipped_fk_scope_hufe6pzhes" ON "slice_slice_den"."sync_skipped" IS 'foreign key SyncSkipped(scope) to SyncRoot(root)';

COMMENT ON CONSTRAINT "__writeback_claim_fk_root_step_pred_attempt_4zvl2uw25a" ON "slice_slice_den"."writeback_claim" IS 'foreign key WritebackClaim(root where Logic.ge(attempt, 1n), step, pred(attempt)) to WritebackEnded(root, step, attempt)';

COMMENT ON CONSTRAINT "__writeback_paused_fk_target_pred_turn_rvsgo6wgpe" ON "slice_slice_den"."writeback_paused" IS 'foreign key WritebackPaused(target, pred(turn)) to WritebackResumed(target, turn)';

COMMENT ON CONSTRAINT "__writeback_requested_with_fk_root_72fgh2eqe3" ON "slice_slice_den"."writeback_requested_with" IS 'foreign key WritebackRequestedWith(root) to WritebackRoot(root)';

COMMENT ON CONSTRAINT "__writeback_resumed_fk_target_turn_vfx6l6vk75" ON "slice_slice_den"."writeback_resumed" IS 'foreign key WritebackResumed(target, turn) to WritebackPaused(target, turn)';

COMMENT ON CONSTRAINT "__writeback_scope_fk_root_ewz6khigbz" ON "slice_slice_den"."writeback_scope" IS 'foreign key WritebackScope(root) to WritebackRoot(root)';

COMMENT ON CONSTRAINT "__writeback_skipped_fk_by_3dxz35zl4d" ON "slice_slice_den"."writeback_skipped" IS 'foreign key WritebackSkipped(by) to WritebackRoot(root)';

COMMENT ON CONSTRAINT "__writeback_skipped_fk_scope_4nuhyyemgw" ON "slice_slice_den"."writeback_skipped" IS 'foreign key WritebackSkipped(scope) to WritebackRoot(root)';

COMMENT ON CONSTRAINT "__assign_assignment_input_fk_scope_tag_kind_646lzaw56q" ON "slice_slice_den"."__assign_assignment_input_jkityquzjz" IS 'foreign key AssignAssignmentInput(scope, tag AssignRoot.kind = Assignment) to AssignRoot(root, kind)';

COMMENT ON CONSTRAINT "__assign_assignment_input_exclude_fk_root_scope_xyfmadmy2x" ON "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" IS 'foreign key AssignAssignmentInputExclude(root where Logic.ge(ordinal, 1n), scope, pred(ordinal)) to AssignAssignmentInputExclude(root, scope, ordinal)';

COMMENT ON CONSTRAINT "__assign_assignment_input_near_fk_root_scope_pred_irjyvyphrh" ON "slice_slice_den"."__assign_assignment_input_near_6teditkssg" IS 'foreign key AssignAssignmentInputNear(root where Logic.ge(ordinal, 1n), scope, pred(ordinal)) to AssignAssignmentInputNear(root, scope, ordinal)';

COMMENT ON CONSTRAINT "__assign_decide_input_exclude_fk_root_step_pred_vc4il3cgp6" ON "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" IS 'foreign key AssignDecideInputExclude(root where Logic.ge(ordinal, 1n), step, pred(ordinal)) to AssignDecideInputExclude(root, step, ordinal)';

COMMENT ON CONSTRAINT "__assign_decide_output_weighed_fk_root_step_pred_ii5u7bfryh" ON "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" IS 'foreign key AssignDecideOutputWeighed(root where Logic.ge(ordinal, 1n), step, pred(ordinal)) to AssignDecideOutputWeighed(root, step, ordinal)';

COMMENT ON CONSTRAINT "__assign_decide_read_nearest_fk_digest_bpdnxpzp5m" ON "slice_slice_den"."__assign_decide_read_nearest_rpgjzn2izt" IS 'foreign key AssignDecideReadNearest(digest) to AssignDecideReadNearestRow(digest)';

COMMENT ON CONSTRAINT "__assign_decide_read_seen_fk_digest_zjwk3f7pfz" ON "slice_slice_den"."__assign_decide_read_seen_imbphpples" IS 'foreign key AssignDecideReadSeen(digest) to AssignDecideReadSeenRow(digest)';

COMMENT ON CONSTRAINT "__assign_embed_input_exclude_fk_root_step_pred_pcwizkmay4" ON "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" IS 'foreign key AssignEmbedInputExclude(root where Logic.ge(ordinal, 1n), step, pred(ordinal)) to AssignEmbedInputExclude(root, step, ordinal)';

COMMENT ON CONSTRAINT "__assign_embed_input_near_fk_root_step_pred_ordinal_tmq3bjkufn" ON "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" IS 'foreign key AssignEmbedInputNear(root where Logic.ge(ordinal, 1n), step, pred(ordinal)) to AssignEmbedInputNear(root, step, ordinal)';

COMMENT ON CONSTRAINT "__chain_chain_run_input_fk_scope_tag_kind_chain_run_5wb4haod5z" ON "slice_slice_den"."__chain_chain_run_input_bmdsmqbrk2" IS 'foreign key ChainChainRunInput(scope, tag ChainRoot.kind = ChainRun) to ChainRoot(root, kind)';

COMMENT ON CONSTRAINT "__chain_ordered_input_fk_scope_tag_kind_ordered_3oj5bnc73t" ON "slice_slice_den"."__chain_ordered_input_tlj4ihbubo" IS 'foreign key ChainOrderedInput(scope, tag ChainRoot.kind = Ordered) to ChainRoot(root, kind)';

COMMENT ON CONSTRAINT "__chain_page_read_earlier_fk_digest_draxd5jrld" ON "slice_slice_den"."__chain_page_read_earlier_33grnly7mg" IS 'foreign key ChainPageReadEarlier(digest) to ChainPageReadEarlierRow(digest)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_fk_digest_cz6fzlmtk4" ON "slice_slice_den"."__chain_page_read_tree_mt76djloc5" IS 'foreign key ChainPageReadTree(digest) to ChainPageReadTreeRow(digest)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_fk_digest_myuh5xjhli" ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'foreign key ChainPageReadTreeItems(digest) to ChainPageReadTreeRow(digest where Logic.gt(items, 0n))';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_fk_digest_at_pred_page_haxewfwuj2" ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'foreign key ChainPageReadTreeItems(digest, at, pred(page), pred(page)) to ChainPageReadTreeItemsPage(digest, at, at2, the successor of the family ChainPageReadTreeItems.page)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_fk_digest_pred_at_at_ezqrnfzxva" ON "slice_slice_den"."__chain_page_read_tree_items_57d6r2rrdd" IS 'foreign key ChainPageReadTreeItems(digest, pred(at), at) to ChainPageReadTreeItems(digest, at, the successor of the family ChainPageReadTreeRow.items)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_page_fk_digest_at_ew7yrdvugr" ON "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" IS 'foreign key ChainPageReadTreeItemsPage(digest, at) to ChainPageReadTreeItems(digest where Logic.gt(page, 0n), at)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_items_page_fk_digest_at_pred_cj4tbtytwd" ON "slice_slice_den"."__chain_page_read_tree_items_page_ilyr2jahfp" IS 'foreign key ChainPageReadTreeItemsPage(digest, at, pred(at2), at2) to ChainPageReadTreeItemsPage(digest, at, at2, the successor of the family ChainPageReadTreeItems.page)';

COMMENT ON CONSTRAINT "__chain_page_read_tree_row_fk_digest_pred_items_te532yfbhd" ON "slice_slice_den"."__chain_page_read_tree_nd6esoa3d3" IS 'foreign key ChainPageReadTreeRow(digest, pred(items), pred(items)) to ChainPageReadTreeItems(digest, at, the successor of the family ChainPageReadTreeRow.items)';

COMMENT ON CONSTRAINT "__chain_page_read_weights_fk_digest_73zfvhpwus" ON "slice_slice_den"."__chain_page_read_weights_fcely5x3ye" IS 'foreign key ChainPageReadWeights(digest) to ChainPageReadWeightsRow(digest)';

COMMENT ON CONSTRAINT "__clock_hourly_input_fk_scope_tag_kind_hourly_yqnjwt5yzr" ON "slice_slice_den"."__clock_hourly_input_nq4knj5mda" IS 'foreign key ClockHourlyInput(scope, tag ClockRoot.kind = Hourly) to ClockRoot(root, kind)';

COMMENT ON CONSTRAINT "__clock_rechime_input_fk_scope_tag_kind_rechime_4vcrpzgvzf" ON "slice_slice_den"."__clock_rechime_input_4apbico7xo" IS 'foreign key ClockRechimeInput(scope, tag ClockRoot.kind = Rechime) to ClockRoot(root, kind)';

COMMENT ON CONSTRAINT "__clock_sitting_input_fk_scope_tag_kind_sitting_v4ep6mjxje" ON "slice_slice_den"."__clock_sitting_input_rjgg4hnzuz" IS 'foreign key ClockSittingInput(scope, tag ClockRoot.kind = Sitting) to ClockRoot(root, kind)';

COMMENT ON CONSTRAINT "__fan_fan_run_input_fk_scope_tag_kind_fan_run_nkgxbb32ui" ON "slice_slice_den"."__fan_fan_run_input_lbk743wucv" IS 'foreign key FanFanRunInput(scope, tag FanRoot.kind = FanRun) to FanRoot(root, kind)';

COMMENT ON CONSTRAINT "__fan_square_read_weights_fk_digest_rnvv6wpz4y" ON "slice_slice_den"."__fan_square_read_weights_cklyqzyxuu" IS 'foreign key FanSquareReadWeights(digest) to FanSquareReadWeightsRow(digest)';

COMMENT ON CONSTRAINT "__fan_sweep_input_fk_scope_tag_kind_sweep_m67ubjgrsc" ON "slice_slice_den"."__fan_sweep_input_zh2fwcaxpj" IS 'foreign key FanSweepInput(scope, tag FanRoot.kind = Sweep) to FanRoot(root, kind)';

COMMENT ON CONSTRAINT "__fan_wanted_input_fk_scope_tag_kind_wanted_3573mr5njd" ON "slice_slice_den"."__fan_wanted_input_chczog66p4" IS 'foreign key FanWantedInput(scope, tag FanRoot.kind = Wanted) to FanRoot(root, kind)';

COMMENT ON CONSTRAINT "__retry_ladders_input_fk_scope_tag_kind_ladders_erl4knm7ui" ON "slice_slice_den"."__retry_ladders_input_kwlnpvmkji" IS 'foreign key RetryLaddersInput(scope, tag RetryRoot.kind = Ladders) to RetryRoot(root, kind)';

COMMENT ON CONSTRAINT "__retry_throttled_input_fk_scope_tag_kind_throttled_trbhgfiswb" ON "slice_slice_den"."__retry_throttled_input_khzxxl3wcp" IS 'foreign key RetryThrottledInput(scope, tag RetryRoot.kind = Throttled) to RetryRoot(root, kind)';

COMMENT ON CONSTRAINT "__retry_unhurried_input_fk_scope_tag_kind_unhurried_4hx7yzieur" ON "slice_slice_den"."__retry_unhurried_input_2o2io4czfn" IS 'foreign key RetryUnhurriedInput(scope, tag RetryRoot.kind = Unhurried) to RetryRoot(root, kind)';

COMMENT ON CONSTRAINT "__review_gather_input_sizes_fk_root_step_pred_oebvwidbtm" ON "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" IS 'foreign key ReviewGatherInputSizes(root where Logic.ge(ordinal, 1n), step, pred(ordinal)) to ReviewGatherInputSizes(root, step, ordinal)';

COMMENT ON CONSTRAINT "__review_review_run_input_fk_scope_tag_kind_review_mewu5adpnd" ON "slice_slice_den"."__review_review_run_input_jzp47telwo" IS 'foreign key ReviewReviewRunInput(scope, tag ReviewRoot.kind = ReviewRun) to ReviewRoot(root, kind)';

COMMENT ON CONSTRAINT "__review_review_run_input_sizes_fk_root_scope_pred_72aqqzv6rv" ON "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" IS 'foreign key ReviewReviewRunInputSizes(root where Logic.ge(ordinal, 1n), scope, pred(ordinal)) to ReviewReviewRunInputSizes(root, scope, ordinal)';

COMMENT ON CONSTRAINT "__sync_gold_input_fk_scope_tag_kind_gold_jrvjw7qlef" ON "slice_slice_den"."__sync_gold_input_3odt2l5j2i" IS 'foreign key SyncGoldInput(scope, tag SyncRoot.kind = Gold) to SyncRoot(root, kind)';

COMMENT ON CONSTRAINT "__sync_sync_run_input_fk_scope_tag_kind_sync_run_5ldve3xhyp" ON "slice_slice_den"."__sync_sync_run_input_qo4lf3kyiy" IS 'foreign key SyncSyncRunInput(scope, tag SyncRoot.kind = SyncRun) to SyncRoot(root, kind)';

COMMENT ON CONSTRAINT "__writeback_writeback_input_fk_scope_tag_kind_wy35jinrsh" ON "slice_slice_den"."__writeback_writeback_input_zalrrn5ggs" IS 'foreign key WritebackWritebackInput(scope, tag WritebackRoot.kind = Writeback) to WritebackRoot(root, kind)';

COMMENT ON TABLE "__grizzle_slice"."head_assign_claim_attempt_h744pvqs3v" IS 'head table of AssignClaim.attempt';

COMMENT ON CONSTRAINT "__head_assign_claim_attempt_pk_ukplhioyap" ON "__grizzle_slice"."head_assign_claim_attempt_h744pvqs3v" IS 'primary key of the head table of AssignClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_chain_claim_attempt_n5yg3h2b6a" IS 'head table of ChainClaim.attempt';

COMMENT ON CONSTRAINT "__head_chain_claim_attempt_pk_uil6dupsak" ON "__grizzle_slice"."head_chain_claim_attempt_n5yg3h2b6a" IS 'primary key of the head table of ChainClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_clock_claim_attempt_ddh5rjlfkk" IS 'head table of ClockClaim.attempt';

COMMENT ON CONSTRAINT "__head_clock_claim_attempt_pk_qk5yhk2dpe" ON "__grizzle_slice"."head_clock_claim_attempt_ddh5rjlfkk" IS 'primary key of the head table of ClockClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_fan_claim_attempt_u34lm72lgr" IS 'head table of FanClaim.attempt';

COMMENT ON CONSTRAINT "__head_fan_claim_attempt_pk_fxxlbksulz" ON "__grizzle_slice"."head_fan_claim_attempt_u34lm72lgr" IS 'primary key of the head table of FanClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_retry_claim_attempt_exbl6vgycp" IS 'head table of RetryClaim.attempt';

COMMENT ON CONSTRAINT "__head_retry_claim_attempt_pk_ejhdquayr7" ON "__grizzle_slice"."head_retry_claim_attempt_exbl6vgycp" IS 'primary key of the head table of RetryClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_review_claim_attempt_lsmvyy7ajm" IS 'head table of ReviewClaim.attempt';

COMMENT ON CONSTRAINT "__head_review_claim_attempt_pk_zws5xp3jki" ON "__grizzle_slice"."head_review_claim_attempt_lsmvyy7ajm" IS 'primary key of the head table of ReviewClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_sync_claim_attempt_dtv5nw4b3m" IS 'head table of SyncClaim.attempt';

COMMENT ON CONSTRAINT "__head_sync_claim_attempt_pk_xgyze7x7sx" ON "__grizzle_slice"."head_sync_claim_attempt_dtv5nw4b3m" IS 'primary key of the head table of SyncClaim.attempt';

COMMENT ON TABLE "__grizzle_slice"."head_writeback_claim_attempt_pk673p2jar" IS 'head table of WritebackClaim.attempt';

COMMENT ON CONSTRAINT "__head_writeback_claim_attempt_pk_iervt3geuj" ON "__grizzle_slice"."head_writeback_claim_attempt_pk673p2jar" IS 'primary key of the head table of WritebackClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_assign_claim_attempt_wafvnidpqp"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of AssignClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_chain_claim_attempt_fn4w5elo4b"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of ChainClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_clock_claim_attempt_ofrgvxuwnp"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of ClockClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_fan_claim_attempt_chhiwa5h36"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of FanClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_retry_claim_attempt_djs2c6uume"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of RetryClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_review_claim_attempt_xxo4vl3amg"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of ReviewClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_sync_claim_attempt_26b5li3j4v"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of SyncClaim.attempt';

COMMENT ON FUNCTION "__grizzle_slice"."stamp_writeback_claim_attempt_iasyjokmx7"("__grizzle_slice"."sha256"[], "__grizzle_slice"."sha256"[]) IS 'stamp function of WritebackClaim.attempt';
