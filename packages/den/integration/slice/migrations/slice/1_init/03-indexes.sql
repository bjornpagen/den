CREATE INDEX "__passage_ix_embedding_ujugi77ft2" ON "slice_slice"."passage" USING hnsw ("embedding" "vector_ext"."vector_cosine_ops");

CREATE INDEX "__assign_assignment_input_exclude_ix_scope_pred_fkj5fuiwuy" ON "slice_slice_den"."__assign_assignment_input_exclude_wqrktw62ew" USING btree ("scope", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__assign_assignment_input_near_ix_scope_pred_bta37gplsn" ON "slice_slice_den"."__assign_assignment_input_near_6teditkssg" USING btree ("scope", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__assign_claim_ix_root_step_until_bengwfhtac" ON "slice_slice_den"."assign_claim" USING btree ("root", "step", "until");

CREATE INDEX "__assign_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_m6yuaw7627" ON "slice_slice_den"."assign_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__assign_decide_input_exclude_ix_step_pred_ordinal_jpvevw4qhx" ON "slice_slice_den"."__assign_decide_input_exclude_hsjt7zirht" USING btree ("step", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__assign_decide_output_weighed_ix_step_pred_ordinal_j6qawg5c6t" ON "slice_slice_den"."__assign_decide_output_weighed_3owmsgm56c" USING btree ("step", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__assign_embed_input_exclude_ix_step_pred_ordinal_e_g4pvuyld2j" ON "slice_slice_den"."__assign_embed_input_exclude_jck2tra3om" USING btree ("step", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__assign_embed_input_near_ix_step_pred_ordinal_e_zato3md6gx" ON "slice_slice_den"."__assign_embed_input_near_jmllazcmpe" USING btree ("step", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__assign_scope_ix_root_scope_e67syzhysz" ON "slice_slice_den"."assign_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__assign_skipped_ix_root_scope_mqo6o5mx7w" ON "slice_slice_den"."assign_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__assign_step_ix_root_scope_kind_drsz5mwtr4" ON "slice_slice_den"."assign_step" USING btree ("root", "scope", "kind");

CREATE INDEX "__chain_claim_ix_root_step_until_3ztxtou3r3" ON "slice_slice_den"."chain_claim" USING btree ("root", "step", "until");

CREATE INDEX "__chain_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_sic5xhruts" ON "slice_slice_den"."chain_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__chain_result_ix_step_4lfojblc4o" ON "slice_slice_den"."chain_result" USING btree ("step");

CREATE INDEX "__chain_scope_ix_root_scope_hy2iuhuw3c" ON "slice_slice_den"."chain_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__chain_skipped_ix_root_scope_ceklml4cxe" ON "slice_slice_den"."chain_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__chain_step_ix_root_scope_kind_7y3wfct5o4" ON "slice_slice_den"."chain_step" USING btree ("root", "scope", "kind");

CREATE INDEX "__clock_claim_ix_root_step_until_vgh4hs4hyb" ON "slice_slice_den"."clock_claim" USING btree ("root", "step", "until");

CREATE INDEX "__clock_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_76aawvjtpr" ON "slice_slice_den"."clock_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__clock_scope_ix_root_scope_xxdhvtihfu" ON "slice_slice_den"."clock_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__clock_skipped_ix_root_scope_c5q7kkevwz" ON "slice_slice_den"."clock_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__clock_step_ix_root_scope_xautpoatwk" ON "slice_slice_den"."clock_step" USING btree ("root", "scope");

CREATE INDEX "__fan_claim_ix_root_step_until_eoimsdmnc3" ON "slice_slice_den"."fan_claim" USING btree ("root", "step", "until");

CREATE INDEX "__fan_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_eihagatfae" ON "slice_slice_den"."fan_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__fan_exclusive_key_ix_id_at_root_azx3yej4ya" ON "slice_slice_den"."fan_exclusive_key" USING btree ("id", "at", "root") WHERE "scope" = "root";

CREATE INDEX "__fan_hold_ix_resource_seat_s7bnw22355" ON "slice_slice_den"."fan_hold" USING btree ("resource", "seat");

CREATE INDEX "__fan_result_ix_step_n47cclxm64" ON "slice_slice_den"."fan_result" USING btree ("step");

CREATE INDEX "__fan_scope_ix_root_scope_lk5v3qcxka" ON "slice_slice_den"."fan_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__fan_skipped_ix_root_scope_bgfwvp6ad2" ON "slice_slice_den"."fan_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__fan_step_ix_root_scope_kind_u5r7xvxvzl" ON "slice_slice_den"."fan_step" USING btree ("root", "scope", "kind");

CREATE INDEX "__fan_within_ix_root_parent_kind_3fui4hg5uo" ON "slice_slice_den"."fan_within" USING btree ("root", "parent", "kind");

CREATE INDEX "__retry_claim_ix_root_step_until_g7grjg6are" ON "slice_slice_den"."retry_claim" USING btree ("root", "step", "until");

CREATE INDEX "__retry_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_66l375ycrl" ON "slice_slice_den"."retry_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__retry_scope_ix_root_scope_7lxk7ugjla" ON "slice_slice_den"."retry_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__retry_skipped_ix_root_scope_vqawz2gbcx" ON "slice_slice_den"."retry_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__retry_step_ix_root_scope_kind_2fjaoxcf4e" ON "slice_slice_den"."retry_step" USING btree ("root", "scope", "kind");

CREATE INDEX "__review_claim_ix_root_step_until_i35ihac4eg" ON "slice_slice_den"."review_claim" USING btree ("root", "step", "until");

CREATE INDEX "__review_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_guo6f4ktdf" ON "slice_slice_den"."review_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__review_gather_input_sizes_ix_step_pred_ordinal_e_7dlth35tuv" ON "slice_slice_den"."__review_gather_input_sizes_bcltwv6ebr" USING btree ("step", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__review_hold_ix_resource_seat_3p66dnxzad" ON "slice_slice_den"."review_hold" USING btree ("resource", "seat");

CREATE INDEX "__review_result_ix_step_epvfaz7rh3" ON "slice_slice_den"."review_result" USING btree ("step");

CREATE INDEX "__review_review_run_input_sizes_ix_scope_pred_pgudijocqy" ON "slice_slice_den"."__review_review_run_input_sizes_cuh2lwogrl" USING btree ("scope", "__pred_ordinal_e545zctcav", "__root_yjobx7uyrd");

CREATE INDEX "__review_scope_ix_root_scope_vpdi66nngp" ON "slice_slice_den"."review_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__review_skipped_ix_root_scope_a3pmxlabtn" ON "slice_slice_den"."review_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__review_step_ix_root_scope_kind_y6rly7sw5c" ON "slice_slice_den"."review_step" USING btree ("root", "scope", "kind");

CREATE INDEX "__review_within_ix_root_parent_kind_olszbr3xpq" ON "slice_slice_den"."review_within" USING btree ("root", "parent", "kind");

CREATE INDEX "__sync_claim_ix_root_step_until_dyjqsqcxg7" ON "slice_slice_den"."sync_claim" USING btree ("root", "step", "until");

CREATE INDEX "__sync_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_2krihntk52" ON "slice_slice_den"."sync_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__sync_exclusive_key_ix_id_at_root_rbhnsgkwbt" ON "slice_slice_den"."sync_exclusive_key" USING btree ("id", "at", "root") WHERE "scope" = "root";

CREATE INDEX "__sync_result_ix_step_g4pu37wr72" ON "slice_slice_den"."sync_result" USING btree ("step");

CREATE INDEX "__sync_scope_ix_root_scope_giurmlcgtu" ON "slice_slice_den"."sync_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__sync_skipped_ix_root_scope_linuqdzglq" ON "slice_slice_den"."sync_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__sync_step_ix_root_scope_l4sfn7gzd3" ON "slice_slice_den"."sync_step" USING btree ("root", "scope");

CREATE INDEX "__writeback_claim_ix_root_step_until_zqzgmv43ml" ON "slice_slice_den"."writeback_claim" USING btree ("root", "step", "until");

CREATE INDEX "__writeback_claim_ix_step_pred_attempt_oey_4_tm_5_6cvrydc2i4" ON "slice_slice_den"."writeback_claim" USING btree ("step", "__pred_attempt_oey4tm5xyl", "__root_yewsvvtcyz");

CREATE INDEX "__writeback_scope_ix_root_scope_ddh2o2soil" ON "slice_slice_den"."writeback_scope" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__writeback_skipped_ix_root_scope_yhyrk7ywis" ON "slice_slice_den"."writeback_skipped" USING btree ("root", "scope") WHERE "root" = "scope";

CREATE INDEX "__writeback_step_ix_root_scope_oebhktgfcr" ON "slice_slice_den"."writeback_step" USING btree ("root", "scope");

COMMENT ON INDEX "slice_slice"."__passage_ix_embedding_ujugi77ft2" IS 'hnsw index Passage(embedding vectorCosine)';

COMMENT ON INDEX "slice_slice_den"."__assign_assignment_input_exclude_ix_scope_pred_fkj5fuiwuy" IS 'btree index AssignAssignmentInputExclude(scope, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__assign_assignment_input_near_ix_scope_pred_bta37gplsn" IS 'btree index AssignAssignmentInputNear(scope, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__assign_claim_ix_root_step_until_bengwfhtac" IS 'btree index AssignClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__assign_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_m6yuaw7627" IS 'btree index AssignClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__assign_decide_input_exclude_ix_step_pred_ordinal_jpvevw4qhx" IS 'btree index AssignDecideInputExclude(step, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__assign_decide_output_weighed_ix_step_pred_ordinal_j6qawg5c6t" IS 'btree index AssignDecideOutputWeighed(step, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__assign_embed_input_exclude_ix_step_pred_ordinal_e_g4pvuyld2j" IS 'btree index AssignEmbedInputExclude(step, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__assign_embed_input_near_ix_step_pred_ordinal_e_zato3md6gx" IS 'btree index AssignEmbedInputNear(step, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__assign_scope_ix_root_scope_e67syzhysz" IS 'btree index AssignScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__assign_skipped_ix_root_scope_mqo6o5mx7w" IS 'btree index AssignSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__assign_step_ix_root_scope_kind_drsz5mwtr4" IS 'btree index AssignStep(root, scope, kind)';

COMMENT ON INDEX "slice_slice_den"."__chain_claim_ix_root_step_until_3ztxtou3r3" IS 'btree index ChainClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__chain_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_sic5xhruts" IS 'btree index ChainClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__chain_result_ix_step_4lfojblc4o" IS 'btree index ChainResult(step)';

COMMENT ON INDEX "slice_slice_den"."__chain_scope_ix_root_scope_hy2iuhuw3c" IS 'btree index ChainScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__chain_skipped_ix_root_scope_ceklml4cxe" IS 'btree index ChainSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__chain_step_ix_root_scope_kind_7y3wfct5o4" IS 'btree index ChainStep(root, scope, kind)';

COMMENT ON INDEX "slice_slice_den"."__clock_claim_ix_root_step_until_vgh4hs4hyb" IS 'btree index ClockClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__clock_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_76aawvjtpr" IS 'btree index ClockClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__clock_scope_ix_root_scope_xxdhvtihfu" IS 'btree index ClockScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__clock_skipped_ix_root_scope_c5q7kkevwz" IS 'btree index ClockSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__clock_step_ix_root_scope_xautpoatwk" IS 'btree index ClockStep(root, scope)';

COMMENT ON INDEX "slice_slice_den"."__fan_claim_ix_root_step_until_eoimsdmnc3" IS 'btree index FanClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__fan_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_eihagatfae" IS 'btree index FanClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__fan_exclusive_key_ix_id_at_root_azx3yej4ya" IS 'btree index FanExclusiveKey(id, at, root) where "scope" = "root"';

COMMENT ON INDEX "slice_slice_den"."__fan_hold_ix_resource_seat_s7bnw22355" IS 'btree index FanHold(resource, seat)';

COMMENT ON INDEX "slice_slice_den"."__fan_result_ix_step_n47cclxm64" IS 'btree index FanResult(step)';

COMMENT ON INDEX "slice_slice_den"."__fan_scope_ix_root_scope_lk5v3qcxka" IS 'btree index FanScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__fan_skipped_ix_root_scope_bgfwvp6ad2" IS 'btree index FanSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__fan_step_ix_root_scope_kind_u5r7xvxvzl" IS 'btree index FanStep(root, scope, kind)';

COMMENT ON INDEX "slice_slice_den"."__fan_within_ix_root_parent_kind_3fui4hg5uo" IS 'btree index FanWithin(root, parent, kind)';

COMMENT ON INDEX "slice_slice_den"."__retry_claim_ix_root_step_until_g7grjg6are" IS 'btree index RetryClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__retry_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_66l375ycrl" IS 'btree index RetryClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__retry_scope_ix_root_scope_7lxk7ugjla" IS 'btree index RetryScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__retry_skipped_ix_root_scope_vqawz2gbcx" IS 'btree index RetrySkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__retry_step_ix_root_scope_kind_2fjaoxcf4e" IS 'btree index RetryStep(root, scope, kind)';

COMMENT ON INDEX "slice_slice_den"."__review_claim_ix_root_step_until_i35ihac4eg" IS 'btree index ReviewClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__review_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_guo6f4ktdf" IS 'btree index ReviewClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__review_gather_input_sizes_ix_step_pred_ordinal_e_7dlth35tuv" IS 'btree index ReviewGatherInputSizes(step, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__review_hold_ix_resource_seat_3p66dnxzad" IS 'btree index ReviewHold(resource, seat)';

COMMENT ON INDEX "slice_slice_den"."__review_result_ix_step_epvfaz7rh3" IS 'btree index ReviewResult(step)';

COMMENT ON INDEX "slice_slice_den"."__review_review_run_input_sizes_ix_scope_pred_pgudijocqy" IS 'btree index ReviewReviewRunInputSizes(scope, __pred_ordinal_e545zctcav, __root_yjobx7uyrd)';

COMMENT ON INDEX "slice_slice_den"."__review_scope_ix_root_scope_vpdi66nngp" IS 'btree index ReviewScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__review_skipped_ix_root_scope_a3pmxlabtn" IS 'btree index ReviewSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__review_step_ix_root_scope_kind_y6rly7sw5c" IS 'btree index ReviewStep(root, scope, kind)';

COMMENT ON INDEX "slice_slice_den"."__review_within_ix_root_parent_kind_olszbr3xpq" IS 'btree index ReviewWithin(root, parent, kind)';

COMMENT ON INDEX "slice_slice_den"."__sync_claim_ix_root_step_until_dyjqsqcxg7" IS 'btree index SyncClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__sync_claim_ix_step_pred_attempt_oey_4_tm_5_xyl_2krihntk52" IS 'btree index SyncClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__sync_exclusive_key_ix_id_at_root_rbhnsgkwbt" IS 'btree index SyncExclusiveKey(id, at, root) where "scope" = "root"';

COMMENT ON INDEX "slice_slice_den"."__sync_result_ix_step_g4pu37wr72" IS 'btree index SyncResult(step)';

COMMENT ON INDEX "slice_slice_den"."__sync_scope_ix_root_scope_giurmlcgtu" IS 'btree index SyncScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__sync_skipped_ix_root_scope_linuqdzglq" IS 'btree index SyncSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__sync_step_ix_root_scope_l4sfn7gzd3" IS 'btree index SyncStep(root, scope)';

COMMENT ON INDEX "slice_slice_den"."__writeback_claim_ix_root_step_until_zqzgmv43ml" IS 'btree index WritebackClaim(root, step, until)';

COMMENT ON INDEX "slice_slice_den"."__writeback_claim_ix_step_pred_attempt_oey_4_tm_5_6cvrydc2i4" IS 'btree index WritebackClaim(step, __pred_attempt_oey4tm5xyl, __root_yewsvvtcyz)';

COMMENT ON INDEX "slice_slice_den"."__writeback_scope_ix_root_scope_ddh2o2soil" IS 'btree index WritebackScope(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__writeback_skipped_ix_root_scope_yhyrk7ywis" IS 'btree index WritebackSkipped(root, scope) where "root" = "scope"';

COMMENT ON INDEX "slice_slice_den"."__writeback_step_ix_root_scope_oebhktgfcr" IS 'btree index WritebackStep(root, scope)';
