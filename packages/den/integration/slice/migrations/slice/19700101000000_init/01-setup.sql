CREATE SCHEMA "slice";

CREATE SCHEMA "slice_den";

CREATE SCHEMA "slice_seats";

SELECT "pg_catalog"."pg_advisory_xact_lock"(5448515225636816524::bigint);
CREATE EXTENSION IF NOT EXISTS "vector" SCHEMA "vector_ext";

CREATE FUNCTION "slice"."__constant_itgooamgwu"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'008000'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__constant_itgooamgwu"() FROM PUBLIC;

-- closed cells: 1 rows in 1 cells, content b24eeaa98f423c4c1d92f643c7554c1ce54596cc04a269d8fd1c350f7af5ff40
CREATE FUNCTION "slice"."__constant_eq577tindj"() RETURNS bigint[] LANGUAGE sql IMMUTABLE PARALLEL SAFE RETURN '{-1,0,1}'::bigint[];

REVOKE ALL ON FUNCTION "slice"."__constant_eq577tindj"() FROM PUBLIC;

CREATE FUNCTION "slice"."__constant_ejkw66w2je"() RETURNS bigint[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"2"}'::bigint[];

REVOKE ALL ON FUNCTION "slice"."__constant_ejkw66w2je"() FROM PUBLIC;

CREATE FUNCTION "slice"."__text_digest_2x5x4iwe4m"("text" "pg_catalog"."text") RETURNS "pg_catalog"."bytea"
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
RETURN "pg_catalog"."sha256"("pg_catalog"."convert_to"($1::"pg_catalog"."text", 'UTF8'::"pg_catalog"."text"));

REVOKE ALL ON FUNCTION "slice"."__text_digest_2x5x4iwe4m"("pg_catalog"."text") FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_assignment_input_mode_names_w3ldolcqbb"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Nearest","Within"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_assignment_input_mode_names_w3ldolcqbb"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_decide_input_mode_names_zoydpw665o"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Nearest","Within"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_decide_input_mode_names_zoydpw665o"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_decide_output_stage_names_ehhgk5bunv"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Rest","Serve"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_decide_output_stage_names_ehhgk5bunv"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_embed_input_mode_names_5jkwmsqq3r"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Nearest","Within"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_embed_input_mode_names_5jkwmsqq3r"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_kind_names_rtvscvwquk"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"AssignmentFinish","Decide","Embed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_kind_names_rtvscvwquk"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_outcome_names_2mccfiah6k"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_outcome_names_2mccfiah6k"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_pausable_names_r7pjdx7o42"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Assignment"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_pausable_names_r7pjdx7o42"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_retry_why_names_5ckzenntb2"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_retry_why_names_5ckzenntb2"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_root_kind_names_opbaefdfbo"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Assignment"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__assign_root_kind_names_opbaefdfbo"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_chain_run_input_feed_names_byxgsvzik7"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_chain_run_input_feed_names_byxgsvzik7"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_kind_names_oubqrwjyau"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ChainRunFinish","OrderedFinish","Page"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_kind_names_oubqrwjyau"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_ordered_input_feed_names_dwtixlgyrd"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_ordered_input_feed_names_dwtixlgyrd"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_outcome_names_vo4tgqx6qh"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_outcome_names_vo4tgqx6qh"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_page_input_feed_names_dxuyhzkiur"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_page_input_feed_names_dxuyhzkiur"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_pausable_names_vjdoymenyq"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ChainRun","Ordered"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_pausable_names_vjdoymenyq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_retry_why_names_zmog33hzfy"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_retry_why_names_zmog33hzfy"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_root_kind_names_ndmuh43zki"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ChainRun","Ordered"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_root_kind_names_ndmuh43zki"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_kind_names_7yqk67pwg5"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Chime","Close","HourlyFinish","SittingFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_kind_names_7yqk67pwg5"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_outcome_names_rqtqczot4q"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_outcome_names_rqtqczot4q"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_pausable_names_phjbr2fipl"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Hourly","Sitting"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_pausable_names_phjbr2fipl"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_retry_why_names_pjdgx4s6a4"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_retry_why_names_pjdgx4s6a4"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_root_kind_names_3kro23qfv4"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Hourly","Sitting"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_root_kind_names_3kro23qfv4"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_child_kind_names_i6k53d3e2e"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Batch"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_child_kind_names_i6k53d3e2e"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_kind_names_6jgkvuzg33"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"BatchFinish","Dust","FanRunFinish","Mop","Square","SweepFinish","WantedFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_kind_names_6jgkvuzg33"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_outcome_names_7pbhseigfj"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_outcome_names_7pbhseigfj"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_pausable_names_fpk6cvxfiv"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"FanRun","Pool","Sweep","Vendor","Wanted"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_pausable_names_fpk6cvxfiv"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_resource_names_tugc7yp6xo"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Pool"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_resource_names_tugc7yp6xo"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_retry_why_names_shpypqrqhk"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_retry_why_names_shpypqrqhk"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_root_kind_names_jqlbcidhe6"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"FanRun","Sweep","Wanted"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__fan_root_kind_names_jqlbcidhe6"() FROM PUBLIC;

CREATE FUNCTION "slice"."__feed_names_azjbqebc6i"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__feed_names_azjbqebc6i"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_kind_names_yg2tu5rejg"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Brittle","LaddersFinish","Patient","Polite","Steadfast","ThrottledFinish","UnhurriedFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__retry_kind_names_yg2tu5rejg"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_outcome_names_zzz2kawwsa"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__retry_outcome_names_zzz2kawwsa"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_pausable_names_hen5ycf77m"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Ladders","Throttled","Unhurried"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__retry_pausable_names_hen5ycf77m"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_retry_why_names_pwmdyzqghs"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__retry_retry_why_names_pwmdyzqghs"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_root_kind_names_bhf4onc7wq"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Ladders","Throttled","Unhurried"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__retry_root_kind_names_bhf4onc7wq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_child_kind_names_jn3iwx7yal"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Questions"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_child_kind_names_jn3iwx7yal"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_kind_names_j4pukr2klj"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Analyze","Gather","QuestionsFinish","ReviewRunFinish","Save"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_kind_names_j4pukr2klj"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_outcome_names_nlfaf7zb7f"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_outcome_names_nlfaf7zb7f"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_pausable_names_uhujnxcsz6"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Anthropic","ReviewRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_pausable_names_uhujnxcsz6"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_resource_names_ixi3gnpcnp"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Anthropic"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_resource_names_ixi3gnpcnp"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_retry_why_names_4ux5dj2mh3"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_retry_why_names_4ux5dj2mh3"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_root_kind_names_uvxmjcavxb"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ReviewRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__review_root_kind_names_uvxmjcavxb"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_kind_names_oq6b66cstu"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Build","Copy","GoldFinish","SyncRunFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__sync_kind_names_oq6b66cstu"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_outcome_names_xzb4y4xgki"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__sync_outcome_names_xzb4y4xgki"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_pausable_names_3hzpsqgfjl"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Gold","SyncRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__sync_pausable_names_3hzpsqgfjl"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_retry_why_names_o3uvvn3247"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__sync_retry_why_names_o3uvvn3247"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_root_kind_names_drp422srbk"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Gold","SyncRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__sync_root_kind_names_drp422srbk"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_kind_names_dbe6fofbjq"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Deliver","WritebackFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__writeback_kind_names_dbe6fofbjq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_outcome_names_oq43xsnmec"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__writeback_outcome_names_oq43xsnmec"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_pausable_names_mqzeerbulh"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Writeback"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__writeback_pausable_names_mqzeerbulh"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_retry_why_names_7a7eowjbic"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__writeback_retry_why_names_7a7eowjbic"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_root_kind_names_bz7cmi256x"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Writeback"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__writeback_root_kind_names_bz7cmi256x"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_assignment_input_mode_live_nvlduwhvfs"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_assignment_input_mode_live_nvlduwhvfs"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_decide_input_mode_live_bpk4ps2tf3"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_decide_input_mode_live_bpk4ps2tf3"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_decide_output_stage_live_j54g2pdkhy"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_decide_output_stage_live_j54g2pdkhy"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_embed_input_mode_live_r26iyj4yp6"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_embed_input_mode_live_r26iyj4yp6"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_kind_live_epoonlekfm"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_kind_live_epoonlekfm"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_outcome_live_3t7oirgwzl"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_outcome_live_3t7oirgwzl"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_pausable_live_spku342qp6"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_pausable_live_spku342qp6"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_retry_why_live_qfzksuyq3m"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_retry_why_live_qfzksuyq3m"() FROM PUBLIC;

CREATE FUNCTION "slice"."__assign_root_kind_live_nccqmed4lq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__assign_root_kind_live_nccqmed4lq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_chain_run_input_feed_live_iopwed3csj"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_chain_run_input_feed_live_iopwed3csj"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_kind_live_4t2tj7pchx"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_kind_live_4t2tj7pchx"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_ordered_input_feed_live_4rmnc5y7hz"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_ordered_input_feed_live_4rmnc5y7hz"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_outcome_live_azc7nb42gy"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_outcome_live_azc7nb42gy"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_page_input_feed_live_zxgp5dub6j"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_page_input_feed_live_zxgp5dub6j"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_pausable_live_ozpbw3gnsu"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_pausable_live_ozpbw3gnsu"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_retry_why_live_m5qnitynhz"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_retry_why_live_m5qnitynhz"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_root_kind_live_mnlnztwbz2"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_root_kind_live_mnlnztwbz2"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_kind_live_kem5uxahz7"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_kind_live_kem5uxahz7"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_outcome_live_q7vjmi72sr"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_outcome_live_q7vjmi72sr"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_pausable_live_waldzggn7s"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_pausable_live_waldzggn7s"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_retry_why_live_auqnukeed5"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_retry_why_live_auqnukeed5"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_root_kind_live_dkya2k5nqw"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_root_kind_live_dkya2k5nqw"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_child_kind_live_lzght2aqpn"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_child_kind_live_lzght2aqpn"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_kind_live_wcuqzqhqwl"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'FE'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_kind_live_wcuqzqhqwl"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_outcome_live_nos3iqln54"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_outcome_live_nos3iqln54"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_pausable_live_m2rf37xwjt"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F8'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_pausable_live_m2rf37xwjt"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_resource_live_yqyw4ee5fp"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_resource_live_yqyw4ee5fp"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_retry_why_live_yom5egfb4x"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_retry_why_live_yom5egfb4x"() FROM PUBLIC;

CREATE FUNCTION "slice"."__fan_root_kind_live_zwogjm2ro3"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__fan_root_kind_live_zwogjm2ro3"() FROM PUBLIC;

CREATE FUNCTION "slice"."__feed_live_pfwkvulieq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__feed_live_pfwkvulieq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_kind_live_lujs5xc25d"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'FE'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__retry_kind_live_lujs5xc25d"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_outcome_live_fdo5qezp4f"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__retry_outcome_live_fdo5qezp4f"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_pausable_live_buioe34fit"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__retry_pausable_live_buioe34fit"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_retry_why_live_p4et7ysqjo"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__retry_retry_why_live_p4et7ysqjo"() FROM PUBLIC;

CREATE FUNCTION "slice"."__retry_root_kind_live_euautuyuhd"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__retry_root_kind_live_euautuyuhd"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_child_kind_live_xb5v52t6gq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_child_kind_live_xb5v52t6gq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_kind_live_3egbkjww5a"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F8'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_kind_live_3egbkjww5a"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_outcome_live_svq4irpcsp"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_outcome_live_svq4irpcsp"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_pausable_live_at7bdrj2is"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_pausable_live_at7bdrj2is"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_resource_live_bbskolaran"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_resource_live_bbskolaran"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_retry_why_live_sp7od4pwim"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_retry_why_live_sp7od4pwim"() FROM PUBLIC;

CREATE FUNCTION "slice"."__review_root_kind_live_vkjzjpusnp"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__review_root_kind_live_vkjzjpusnp"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_kind_live_mrzzgu2rqf"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__sync_kind_live_mrzzgu2rqf"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_outcome_live_7gndrvrenw"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__sync_outcome_live_7gndrvrenw"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_pausable_live_7gx4kdgs6e"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__sync_pausable_live_7gx4kdgs6e"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_retry_why_live_t6r5ysh2pa"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__sync_retry_why_live_t6r5ysh2pa"() FROM PUBLIC;

CREATE FUNCTION "slice"."__sync_root_kind_live_vi4cdymudd"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__sync_root_kind_live_vi4cdymudd"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_kind_live_gxqp25qbem"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__writeback_kind_live_gxqp25qbem"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_outcome_live_haxkgy2wa4"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__writeback_outcome_live_haxkgy2wa4"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_pausable_live_rwjxemvunq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__writeback_pausable_live_rwjxemvunq"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_retry_why_live_6vffrr6k2o"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__writeback_retry_why_live_6vffrr6k2o"() FROM PUBLIC;

CREATE FUNCTION "slice"."__writeback_root_kind_live_ifibfl2f7i"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__writeback_root_kind_live_ifibfl2f7i"() FROM PUBLIC;

CREATE DOMAIN "slice"."__sha256" AS "pg_catalog"."bytea" CONSTRAINT "check" CHECK (VALUE IS NULL OR ("pg_catalog"."octet_length"(VALUE) = 32) IS TRUE);

CREATE DOMAIN "slice"."feed" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__feed_live_pfwkvulieq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice"."__domain_ejq7cmialv" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NULL OR (VALUE ~ '\A[\-0-9A-Z\_a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "slice"."__domain_azhscbpabj" AS bigint CONSTRAINT "check" CHECK (VALUE IS NULL OR (VALUE >= 0::bigint) IS TRUE);

CREATE DOMAIN "slice"."__domain_kcvkiq2rj3" AS bigint CONSTRAINT "check" CHECK (VALUE IS NULL OR (VALUE BETWEEN 0::bigint AND 9223372036854775807::bigint) IS TRUE);

CREATE DOMAIN "slice"."__domain_gb3yxhowih" AS bigint;

CREATE DOMAIN "slice"."__domain_y5d2qkqlff" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NULL OR (VALUE ~ '\A[\-\.0-9A-Z\_a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "slice"."__domain_5aweaxq4ni" AS bigint CONSTRAINT "check" CHECK (VALUE IS NULL OR (VALUE >= 0::bigint AND VALUE <= 9214147718838775808::bigint) IS TRUE);

CREATE DOMAIN "slice"."__text_t4rwovzmqj" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NULL OR (VALUE ~ '\A[\-0-9a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "slice"."__param_nearest_topic_4eruqlfauv" AS "slice"."__text_t4rwovzmqj";

CREATE DOMAIN "slice"."__param_seen_learner_exdgowkpja" AS "slice"."__text_t4rwovzmqj";

CREATE DOMAIN "slice_den"."assign_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_kind_live_epoonlekfm"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_outcome_live_3t7oirgwzl"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_pausable_live_spku342qp6"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_retry_why_live_qfzksuyq3m"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_root_kind_live_nccqmed4lq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_kind_live_4t2tj7pchx"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_outcome_live_azc7nb42gy"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_pausable_live_ozpbw3gnsu"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_retry_why_live_m5qnitynhz"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_root_kind_live_mnlnztwbz2"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_kind_live_kem5uxahz7"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_outcome_live_q7vjmi72sr"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_pausable_live_waldzggn7s"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_retry_why_live_auqnukeed5"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_root_kind_live_dkya2k5nqw"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_child_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_child_kind_live_lzght2aqpn"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_kind_live_wcuqzqhqwl"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_outcome_live_nos3iqln54"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_pausable_live_m2rf37xwjt"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_resource" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_resource_live_yqyw4ee5fp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_retry_why_live_yom5egfb4x"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_root_kind_live_zwogjm2ro3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_kind_live_lujs5xc25d"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_outcome_live_fdo5qezp4f"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_pausable_live_buioe34fit"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_retry_why_live_p4et7ysqjo"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_root_kind_live_euautuyuhd"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_child_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_child_kind_live_xb5v52t6gq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_kind_live_3egbkjww5a"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_outcome_live_svq4irpcsp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_pausable_live_at7bdrj2is"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_resource" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_resource_live_bbskolaran"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_retry_why_live_sp7od4pwim"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_root_kind_live_vkjzjpusnp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_kind_live_mrzzgu2rqf"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_outcome_live_7gndrvrenw"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_pausable_live_7gx4kdgs6e"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_retry_why_live_t6r5ysh2pa"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_root_kind_live_vi4cdymudd"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_kind_live_gxqp25qbem"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_outcome_live_haxkgy2wa4"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_pausable_live_rwjxemvunq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_retry_why_live_6vffrr6k2o"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_root_kind_live_ifibfl2f7i"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_assignment_input_mode_qgsuyzj2rf" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_assignment_input_mode_live_nvlduwhvfs"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_decide_input_mode_uc225m6nfx" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_decide_input_mode_live_bpk4ps2tf3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_decide_output_stage_h6m76hjspn" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_decide_output_stage_live_j54g2pdkhy"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_embed_input_mode_kmqv2n54cy" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_embed_input_mode_live_r26iyj4yp6"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_chain_run_input_feed_tu7p4zezp4" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_chain_run_input_feed_live_iopwed3csj"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_ordered_input_feed_mnwz7hkicc" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_ordered_input_feed_live_4rmnc5y7hz"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_page_input_feed_3lfpnabckm" AS smallint CONSTRAINT "check" CHECK (VALUE IS NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_page_input_feed_live_zxgp5dub6j"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE TYPE "slice"."__delta_news_assign_admitted_f7n5gxctmf" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_admitted_f7n5gxctmf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_admitted_s7p4nctvin" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_admitted_s7p4nctvin" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_asked_ntophsjull" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_asked_ntophsjull" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_finish_output_rorqu2iers" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_finish_output_rorqu2iers" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_ygnhvqewxu" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_ygnhvqewxu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_j6bpslocbl" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_j6bpslocbl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_exclude_cjupug6mex" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_exclude_cjupug6mex" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_222ouzrr6m" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_222ouzrr6m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_mpkwruylrr" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_mpkwruylrr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_mode_within_dp7gguljme" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_mode_within_dp7gguljme" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_vjraiix3dm" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_vjraiix3dm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_near_zf2nzgtnvs" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_near_zf2nzgtnvs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_claim_kxsrz43cxw" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_claim_kxsrz43cxw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_claim_d66uk457yj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_claim_d66uk457yj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_jfl5ysmwsy" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_jfl5ysmwsy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_bwguu4gncv" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_bwguu4gncv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_exclude_5tmlolhggi" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_exclude_5tmlolhggi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_hbq5ebmzm7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_hbq5ebmzm7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_opbi3ubof4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_opbi3ubof4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_mode_within_5serdc7z7y" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_mode_within_5serdc7z7y" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_mode_within_swtn3ffz4v" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_mode_within_swtn3ffz4v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_3ac6vlflix" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_3ac6vlflix" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_hry5fplupx" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_hry5fplupx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_stage_rest_64yda3fhlj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_stage_rest_64yda3fhlj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_wdhpmli5l2" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_wdhpmli5l2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_stage_serve_srpacrfigs" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_stage_serve_srpacrfigs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_bak2tw2piy" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_bak2tw2piy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_weighed_5ah7ccscya" AS ("distance" double precision, "ordinal" bigint, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "passed" boolean, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_weighed_5ah7ccscya" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_read_nearest_gkko5cbxf6" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_read_nearest_gkko5cbxf6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_read_seen_kxbhdhcukm" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_read_seen_kxbhdhcukm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_done_4jyjm5vsyi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_done_4jyjm5vsyi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_done_u6w3nrby4e" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_done_u6w3nrby4e" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_zmdovgoj33" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_zmdovgoj33" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_f5ve3ejiir" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_f5ve3ejiir" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_exclude_7kd7mhfqlc" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_exclude_7kd7mhfqlc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_cdfjwsvhka" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_cdfjwsvhka" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_ajulpavw4t" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_ajulpavw4t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_mode_within_t6ykk53tkb" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_mode_within_t6ykk53tkb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_mode_within_mj4usjhefl" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_mode_within_mj4usjhefl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_near_usltiml7bi" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_near_usltiml7bi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_output_bmb353y5lf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_output_bmb353y5lf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_output_ayfffr5y36" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_output_ayfffr5y36" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_ended_q5vcxzyrtp" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_ended_q5vcxzyrtp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_ended_4fzzgwz366" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_ended_4fzzgwz366" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_exhausted_wgkwzddy3l" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_exhausted_wgkwzddy3l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_failed_syt7inbxn7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_failed_syt7inbxn7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_failed_nwbugkhp43" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_failed_nwbugkhp43" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_fenced_bjwonnru74" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_fenced_bjwonnru74" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_finish_2jtmbnrgyu" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_finish_2jtmbnrgyu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_held_2i5ti6ux3f" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_held_2i5ti6ux3f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_refusal_zw74v6etsm" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_refusal_zw74v6etsm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_result_7ispl3zkui" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_result_7ispl3zkui" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_result_xxr4tvfqbc" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_result_xxr4tvfqbc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_retry_a3s5j2h4xf" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_retry_a3s5j2h4xf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_root_n3e573yuho" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_root_n3e573yuho" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_scope_lwangvjhno" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_scope_lwangvjhno" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_skipped_36eaxs5xee" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_skipped_36eaxs5xee" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_start_step_hvvolttexl" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_start_step_hvvolttexl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_step_blvc2cz4wt" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_step_blvc2cz4wt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_step_dw2t2wqhtv" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_step_dw2t2wqhtv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_audit_ssqmk45qin" AS ("note" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_audit_ssqmk45qin" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_admitted_tvj3ml2nyg" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_admitted_tvj3ml2nyg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_admitted_qpafk2u7m5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_admitted_qpafk2u7m5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_chain_run_finish_output_oeosxyvrqb" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_chain_run_finish_output_oeosxyvrqb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_chain_run_input_u4p2343dz7" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_chain_run_input_u4p2343dz7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_claim_kfumnjqufd" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_claim_kfumnjqufd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_claim_cdrbtomb2o" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_claim_cdrbtomb2o" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_done_h2rwbjw5s6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_done_h2rwbjw5s6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_done_tnpm2mtelu" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_done_tnpm2mtelu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ended_yknbmtitk6" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ended_yknbmtitk6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_ended_q4ebew37hh" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_ended_q4ebew37hh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_exhausted_sf64i7j53k" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_exhausted_sf64i7j53k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_failed_qd3opuak3m" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_failed_qd3opuak3m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_failed_ot3zi2fqhk" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_failed_ot3zi2fqhk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_fenced_2al55bv3or" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_fenced_2al55bv3or" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_finish_4rzxevmrwr" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_finish_4rzxevmrwr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_held_bkgst256m2" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_held_bkgst256m2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_next_evrg5lomr3" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_next_evrg5lomr3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ordered_finish_output_kx6sklvoio" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ordered_finish_output_kx6sklvoio" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ordered_input_5d67vi3oc5" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ordered_input_5d67vi3oc5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_asn3qao3vx" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_asn3qao3vx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_ee43nbljzz" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_ee43nbljzz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_after_pkat2zzsdp" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_after_pkat2zzsdp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_npknkddggw" AS ("earlier" bigint, "items" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_npknkddggw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_25oij2m2js" AS ("earlier" bigint, "items" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_25oij2m2js" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_next_qhby5skeh6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_next_qhby5skeh6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_earlier_kvo3lxtyvo" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_earlier_kvo3lxtyvo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_tree_rog7avsyka" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_tree_rog7avsyka" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_weights_u365mhzrmz" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_weights_u365mhzrmz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_refusal_xiwarrxgno" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_refusal_xiwarrxgno" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_result_g65yjwycz5" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_result_g65yjwycz5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_result_hsvvk6io2f" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_result_hsvvk6io2f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_retry_6djzdyrhlr" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_retry_6djzdyrhlr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_root_qgd7zuqnft" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_root_qgd7zuqnft" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_scope_pybaok37kx" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_scope_pybaok37kx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_skipped_5ec2voyuc3" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_skipped_5ec2voyuc3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_start_step_atkhgl77mv" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_start_step_atkhgl77mv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_step_36gpl3wris" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_step_36gpl3wris" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_step_dv23izheod" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_step_dv23izheod" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_admitted_cic3bbhfof" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_admitted_cic3bbhfof" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_admitted_nmpqy3qigo" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_admitted_nmpqy3qigo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_chime_input_cj2pmaeqnw" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_chime_input_cj2pmaeqnw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_chime_input_mum3lkrars" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_chime_input_mum3lkrars" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_chime_output_fh6k47cki6" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_chime_output_fh6k47cki6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_claim_ipdtub4uyy" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_claim_ipdtub4uyy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_claim_ntd4s2lakw" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_claim_ntd4s2lakw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_close_input_dxs6jckwgz" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_close_input_dxs6jckwgz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_close_input_ywixc3ey3e" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_close_input_ywixc3ey3e" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_close_output_jajaksb64j" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_close_output_jajaksb64j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_done_dteey6qagz" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_done_dteey6qagz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_done_mifrlmcvou" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_done_mifrlmcvou" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_ended_gu54iyxalw" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_ended_gu54iyxalw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_ended_3s74yplnjn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_ended_3s74yplnjn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_exhausted_mkcr2dowae" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_exhausted_mkcr2dowae" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_failed_nmp5du74hb" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_failed_nmp5du74hb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_failed_dkyuuyawx7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_failed_dkyuuyawx7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_fenced_reipwbtk64" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_fenced_reipwbtk64" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_finish_7ptycnntih" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_finish_7ptycnntih" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_held_wm47aiavlj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_held_wm47aiavlj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_finish_output_trt725zn4i" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_finish_output_trt725zn4i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_input_asfbgwg7az" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_input_asfbgwg7az" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_key_5ltiorkpp5" AS ("at" bigint, "member" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "member_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_key_5ltiorkpp5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_refusal_moxiix6zfc" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_refusal_moxiix6zfc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_result_ftpdxywtem" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_result_ftpdxywtem" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_result_rmzu3jtfxn" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_result_rmzu3jtfxn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_retry_y6syhh62hs" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_retry_y6syhh62hs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_root_ph4g3ulltv" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_root_ph4g3ulltv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_scope_xime2syqwo" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_scope_xime2syqwo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_sitting_finish_output_57thgncm4y" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_sitting_finish_output_57thgncm4y" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_sitting_input_mbxgr4dina" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_sitting_input_mbxgr4dina" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_skipped_44qndooade" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_skipped_44qndooade" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_start_step_osq7ugaujm" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_start_step_osq7ugaujm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_step_wipy6lyxqm" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_step_wipy6lyxqm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_step_tvgthtoae7" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_step_tvgthtoae7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_admitted_oqjze5trsh" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_admitted_oqjze5trsh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_admitted_rfjwqhfsjk" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_admitted_rfjwqhfsjk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_batch_finish_output_gvh3rmotij" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_batch_finish_output_gvh3rmotij" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_batch_input_xjl4ee6vcj" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_batch_input_xjl4ee6vcj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_claim_t5q4supubm" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_claim_t5q4supubm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_claim_i63l26zylp" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_claim_i63l26zylp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_done_7ceojovz3x" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_done_7ceojovz3x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_done_kjxylfurdr" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_done_kjxylfurdr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_dust_input_b5utugp46z" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_dust_input_b5utugp46z" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_dust_input_cub6t4f5ep" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_dust_input_cub6t4f5ep" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_dust_output_ibpljiwag7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_dust_output_ibpljiwag7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_ended_4yqc7gkrhg" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_ended_4yqc7gkrhg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_ended_43ljvcgfjg" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_ended_43ljvcgfjg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_exclusive_key_wbubt52egc" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_exclusive_key_wbubt52egc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_exhausted_xzqhlpqv43" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_exhausted_xzqhlpqv43" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_failed_jx6nkel2hf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_failed_jx6nkel2hf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_failed_5nifgbgtzv" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_failed_5nifgbgtzv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fan_run_finish_output_lwgwaze3hg" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fan_run_finish_output_lwgwaze3hg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fan_run_input_rr2vhrfk7o" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fan_run_input_rr2vhrfk7o" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fenced_e37gj5n3yp" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fenced_e37gj5n3yp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_finish_zctzh6t5of" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_finish_zctzh6t5of" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_held_lnoruotpj3" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_held_lnoruotpj3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_held_o7bjksce5l" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_held_o7bjksce5l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_hold_dkrbgb234w" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_hold_dkrbgb234w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_mop_input_p56rkq2zzm" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_mop_input_p56rkq2zzm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_mop_input_k7xz6gyqur" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_mop_input_k7xz6gyqur" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_mop_output_7wjfst2n2j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_mop_output_7wjfst2n2j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_refusal_n7etwhkhx7" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_refusal_n7etwhkhx7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_result_zolntgj2gt" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_result_zolntgj2gt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_result_az3luw73vx" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_result_az3luw73vx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_retry_376qcecmgl" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_retry_376qcecmgl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_root_huyxhfzerb" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_root_huyxhfzerb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_scope_y6ategky5x" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_scope_y6ategky5x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_skipped_3a6cgddsvu" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_skipped_3a6cgddsvu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_input_hcz3x475s5" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_input_hcz3x475s5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_square_input_wpykpdxgzs" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_square_input_wpykpdxgzs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_output_e7uxcxs5z2" AS ("root" "pg_catalog"."bytea", "square" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_output_e7uxcxs5z2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_start_scope_43pko26h5w" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_start_scope_43pko26h5w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_start_step_i5jdeaxpqf" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_start_step_i5jdeaxpqf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_step_4gjwku3ynh" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_step_4gjwku3ynh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_step_hfsu7elc3c" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_step_hfsu7elc3c" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_sweep_finish_output_73n27plrdi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_sweep_finish_output_73n27plrdi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_sweep_input_zzutyplzlw" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_sweep_input_zzutyplzlw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_finish_output_ibyrc7yeum" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_finish_output_ibyrc7yeum" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_input_5k7kyly57s" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_input_5k7kyly57s" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_key_ej5sixx6sb" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "batch_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_key_ej5sixx6sb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_within_aqwx6wlvgt" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_within_aqwx6wlvgt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_within_3bi3ex3oid" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_within_3bi3ex3oid" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_admitted_phbkkidaz6" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_admitted_phbkkidaz6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_admitted_ca64so6klr" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_admitted_ca64so6klr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_brittle_input_bu3us45qwc" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_brittle_input_bu3us45qwc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_brittle_input_bsvx7tuxgk" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_brittle_input_bsvx7tuxgk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_brittle_output_7dn5gejlsy" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_brittle_output_7dn5gejlsy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_claim_eifznxljjs" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_claim_eifznxljjs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_claim_oh5niul3k5" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_claim_oh5niul3k5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_done_6p5rgadurk" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_done_6p5rgadurk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_done_siwtfqzh7e" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_done_siwtfqzh7e" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ended_eq4argubnl" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ended_eq4argubnl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_ended_wweep65amj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_ended_wweep65amj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_exhausted_xceagov5gu" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_exhausted_xceagov5gu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_failed_fg24jstmmn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_failed_fg24jstmmn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_failed_x6mc63koxj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_failed_x6mc63koxj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_fenced_loqsifiyt5" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_fenced_loqsifiyt5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_finish_wb7hfehpuc" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_finish_wb7hfehpuc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_held_sjpqb26x7i" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_held_sjpqb26x7i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ladders_finish_output_rz53oz6nnl" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ladders_finish_output_rz53oz6nnl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ladders_input_ebwgfflhwv" AS ("brittle" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "steadfast" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ladders_input_ebwgfflhwv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_patient_input_qjh5q7yr6r" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_patient_input_qjh5q7yr6r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_patient_input_7xs55p6tuu" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_patient_input_7xs55p6tuu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_patient_output_sxtgz36y7j" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_patient_output_sxtgz36y7j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_polite_input_la2wessehu" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_polite_input_la2wessehu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_polite_input_dq6hbuczhu" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_polite_input_dq6hbuczhu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_polite_output_lxn52lqk7q" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_polite_output_lxn52lqk7q" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_refusal_mmm72splik" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_refusal_mmm72splik" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_result_vfugt5yt6p" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_result_vfugt5yt6p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_result_mrab6zb5av" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_result_mrab6zb5av" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_retry_vtqycucbsx" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_retry_vtqycucbsx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_root_imqbne2vnh" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_root_imqbne2vnh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_scope_xy5dpk5mae" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_scope_xy5dpk5mae" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_skipped_24frlayoyy" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_skipped_24frlayoyy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_start_step_2vlaa6kuwo" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_start_step_2vlaa6kuwo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_steadfast_input_q5r4gph4gf" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_steadfast_input_q5r4gph4gf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_steadfast_input_ny37im75po" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_steadfast_input_ny37im75po" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_steadfast_output_wlvdgrwc2p" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_steadfast_output_wlvdgrwc2p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_step_mycxdfp3vl" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_step_mycxdfp3vl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_step_debu2zit5q" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_step_debu2zit5q" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_throttled_finish_output_5ebofzkol6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_throttled_finish_output_5ebofzkol6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_throttled_input_fn7a4zsv4o" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_throttled_input_fn7a4zsv4o" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_unhurried_finish_output_yd4xz4g6xy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_unhurried_finish_output_yd4xz4g6xy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_unhurried_input_rigmm564al" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_unhurried_input_rigmm564al" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_admitted_plnzwgovcb" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_admitted_plnzwgovcb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_admitted_3zka4qsbop" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_admitted_3zka4qsbop" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_analyze_input_iosstcyu4k" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_analyze_input_iosstcyu4k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_analyze_input_g3vtm2ujir" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_analyze_input_g3vtm2ujir" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_analyze_output_pfzrmhz3ct" AS ("root" "pg_catalog"."bytea", "score" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_analyze_output_pfzrmhz3ct" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_claim_um2kgybpli" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_claim_um2kgybpli" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_claim_k3mr6uxfaj" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_claim_k3mr6uxfaj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_done_blesqrzd4q" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_done_blesqrzd4q" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_done_d3wae662r6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_done_d3wae662r6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_ended_wba437kgfv" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_ended_wba437kgfv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_ended_xkcklzn5p4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_ended_xkcklzn5p4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_exhausted_knbjo7lvwt" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_exhausted_knbjo7lvwt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_failed_rxnwx25da4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_failed_rxnwx25da4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_failed_b2xxeampkd" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_failed_b2xxeampkd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_fenced_lhfmc5yycx" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_fenced_lhfmc5yycx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_finish_72hp7jak4w" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_finish_72hp7jak4w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_input_v7hjuahx5v" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_input_v7hjuahx5v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_gather_input_wudufguhed" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_gather_input_wudufguhed" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_input_sizes_gw6aayxcvj" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_input_sizes_gw6aayxcvj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_output_qxifx7zll2" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_output_qxifx7zll2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_gather_output_6hrkpnea4h" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_gather_output_6hrkpnea4h" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_held_6d2is342ao" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_held_6d2is342ao" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_held_hyjlqphj5e" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_held_hyjlqphj5e" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_hold_ui5fpfekfn" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_hold_ui5fpfekfn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_questions_finish_output_d6hsxjexzz" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_questions_finish_output_d6hsxjexzz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_questions_finish_output_mrsfyjbrk3" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_questions_finish_output_mrsfyjbrk3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_questions_input_k2edcuthcf" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_questions_input_k2edcuthcf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_questions_input_3abkbmfzqn" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_questions_input_3abkbmfzqn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_refusal_bzbcbyfqmk" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_refusal_bzbcbyfqmk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_result_7taxqzmrxs" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_result_7taxqzmrxs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_result_2ph262c37o" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_result_2ph262c37o" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_retry_kimdf4v6u2" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_retry_kimdf4v6u2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_finish_output_bhbtjrdjzk" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_finish_output_bhbtjrdjzk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_input_rprudsbb4m" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_input_rprudsbb4m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_review_run_input_4sdvrslmpa" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_review_run_input_4sdvrslmpa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_input_sizes_awwgnqjy26" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_input_sizes_awwgnqjy26" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_root_iwdy5aju6i" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_root_iwdy5aju6i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_save_input_e3m6d7oh7g" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_save_input_e3m6d7oh7g" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_save_input_dhvzl76lkl" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_save_input_dhvzl76lkl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_save_output_uesurm2ycw" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_save_output_uesurm2ycw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_saved_twoog3ljgw" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_saved_twoog3ljgw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_scope_3pgzubitiv" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_scope_3pgzubitiv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_skipped_a4ewwn6iaz" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_skipped_a4ewwn6iaz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_split_sopioujcor" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_split_sopioujcor" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_start_scope_vggm3n7xna" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_start_scope_vggm3n7xna" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_start_step_sdkvhem2pc" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_start_step_sdkvhem2pc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_step_s463qkvvuu" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_step_s463qkvvuu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_step_lh3csopksr" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_step_lh3csopksr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_within_tgucgg424m" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_within_tgucgg424m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_within_btoalxjcwi" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_within_btoalxjcwi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_admitted_g65tyfhpjb" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_admitted_g65tyfhpjb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_admitted_dmxcq4y32t" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_admitted_dmxcq4y32t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_build_input_dchfnojkw3" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_build_input_dchfnojkw3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_build_input_tnnttqz4zg" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_build_input_tnnttqz4zg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_build_output_ipcnt5vghb" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_build_output_ipcnt5vghb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_claim_fxgrkkev5f" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_claim_fxgrkkev5f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_claim_mngtwtyh2v" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_claim_mngtwtyh2v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_copy_input_gb73i54bd2" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_copy_input_gb73i54bd2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_copy_input_hcefjfhi7p" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_copy_input_hcefjfhi7p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_copy_output_imfipw6eqk" AS ("root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_copy_output_imfipw6eqk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_done_bzfotc3ioa" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_done_bzfotc3ioa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_done_z3yuopnv5f" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_done_z3yuopnv5f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_ended_k65tyajmzs" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_ended_k65tyajmzs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_ended_rghto3vli4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_ended_rghto3vli4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_exclusive_key_7u5neb4r7n" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_exclusive_key_7u5neb4r7n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_exhausted_et7f36qois" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_exhausted_et7f36qois" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_failed_ktwjp7vbbg" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_failed_ktwjp7vbbg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_failed_tgvpigjujj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_failed_tgvpigjujj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_fenced_sso4lf23ui" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_fenced_sso4lf23ui" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_finish_cyy57ornwi" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_finish_cyy57ornwi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_gold_finish_output_sl7vqqn6z7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_gold_finish_output_sl7vqqn6z7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_gold_input_aooexp73co" AS ("build" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_gold_input_aooexp73co" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_held_bxb7wczo2t" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_held_bxb7wczo2t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_refusal_qhxuadzllu" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_refusal_qhxuadzllu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_result_zejlhbylie" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_result_zejlhbylie" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_result_u3qghclc2w" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_result_u3qghclc2w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_retry_6i7t4so3w2" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_retry_6i7t4so3w2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_root_vthg7tzqs2" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_root_vthg7tzqs2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_scope_tgror7smcr" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_scope_tgror7smcr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_skipped_46k3xqktwm" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_skipped_46k3xqktwm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_start_step_xg5k5fsvrk" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_start_step_xg5k5fsvrk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_step_lea267drgz" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_step_lea267drgz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_step_twjvhg26h5" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_step_twjvhg26h5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_sync_run_finish_output_52xji53mif" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_sync_run_finish_output_52xji53mif" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_sync_run_input_kcexe6pkhl" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_sync_run_input_kcexe6pkhl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_admitted_x4cdvrp3r5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_admitted_x4cdvrp3r5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_admitted_6oliosdnad" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_admitted_6oliosdnad" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_claim_gudhcj2zk4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_claim_gudhcj2zk4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_claim_isja72ldjh" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_claim_isja72ldjh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_deliver_input_mu32g7dkd2" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_deliver_input_mu32g7dkd2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_deliver_input_t74jbsusqm" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_deliver_input_t74jbsusqm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_deliver_output_pdrausng56" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_deliver_output_pdrausng56" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_done_4uaxjmf775" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_done_4uaxjmf775" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_done_nrw5tliwvb" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_done_nrw5tliwvb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_ended_jpokkduuxc" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_ended_jpokkduuxc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_ended_4l4z5xhc4l" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_ended_4l4z5xhc4l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_exhausted_jly2fdfipi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_exhausted_jly2fdfipi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_failed_jw6wzdvqfr" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_failed_jw6wzdvqfr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_failed_tn7h264mje" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_failed_tn7h264mje" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_fenced_33b743tfcq" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_fenced_33b743tfcq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_finish_lhlomg7veu" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_finish_lhlomg7veu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_held_j6n5mm7w6v" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_held_j6n5mm7w6v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_refusal_djbon22su4" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_refusal_djbon22su4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_result_erhltoq2we" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_result_erhltoq2we" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_result_xuzqnbgixz" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_result_xuzqnbgixz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_retry_wh4y4go7td" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_retry_wh4y4go7td" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_root_eyums3lvxg" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_root_eyums3lvxg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_scope_zy6d5nsd6k" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_scope_zy6d5nsd6k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_skipped_gg56bnruf4" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_skipped_gg56bnruf4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_start_step_3wd5gg6ebp" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_start_step_3wd5gg6ebp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_step_cp4uv7462j" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_step_cp4uv7462j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_step_wqsmfpf45b" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_step_wqsmfpf45b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_writeback_finish_output_cmcemidwba" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_writeback_finish_output_cmcemidwba" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_writeback_input_gxb2tjig6t" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_writeback_input_gxb2tjig6t" FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__refuse"("state" "pg_catalog"."text", "constraint_name" "pg_catalog"."text", "detail" "pg_catalog"."text") RETURNS boolean
LANGUAGE plpgsql VOLATILE PARALLEL SAFE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
BEGIN
  RAISE EXCEPTION 'grizzle refused the statement' USING ERRCODE = "state", CONSTRAINT = "constraint_name", DETAIL = "detail";
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__refuse"("pg_catalog"."text", "pg_catalog"."text", "pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__borrow"("ids" bigint[], "exclusive" boolean[]) RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'NO_GATHER(r1)'
AS $$
DECLARE
  "at" integer;
BEGIN
  FOR "at" IN SELECT DISTINCT "r1"."c1" FROM "pg_catalog"."generate_subscripts"("ids", 1) AS "r1"("c1") ORDER BY "r1"."c1" LOOP IF ("exclusive")["at"] THEN PERFORM "pg_catalog"."pg_advisory_xact_lock"(("ids")["at"]); ELSE PERFORM "pg_catalog"."pg_advisory_xact_lock_shared"(("ids")["at"]); END IF; END LOOP;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__borrow"(bigint[], boolean[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__require_serializable"() RETURNS "pg_catalog"."trigger"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
BEGIN
  IF "pg_catalog"."current_setting"('transaction_isolation'::"pg_catalog"."text") <> 'serializable'::"pg_catalog"."text" THEN RAISE EXCEPTION 'a write to a grizzle table requires SERIALIZABLE' USING ERRCODE = 'invalid_transaction_state'::"pg_catalog"."text", SCHEMA = TG_TABLE_SCHEMA, TABLE = TG_TABLE_NAME, HINT = 'write at SERIALIZABLE'::"pg_catalog"."text"; END IF;
  RETURN NEW;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__require_serializable"() FROM PUBLIC;

CREATE TABLE "slice"."__ledger" (
  "folder" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "ordinal" integer NOT NULL,
  "file" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "source" "slice"."__sha256" NOT NULL,
  "target" "slice"."__sha256" NOT NULL,
  "files" integer NOT NULL,
  "digest" "slice"."__sha256" NOT NULL,
  CONSTRAINT "__ledger_pk" PRIMARY KEY ("folder", "ordinal"),
  CONSTRAINT "__ledger_ordinal_check" CHECK (("ordinal" >= 0) IS TRUE),
  CONSTRAINT "__ledger_files_check" CHECK (("files" >= 0) IS TRUE)
);

REVOKE ALL ON TABLE "slice"."__ledger" FROM PUBLIC;

CREATE TRIGGER "__isolation"
  BEFORE INSERT OR UPDATE OR DELETE OR TRUNCATE ON "slice"."__ledger"
  FOR EACH STATEMENT EXECUTE FUNCTION "slice"."__require_serializable"();

CREATE TABLE "slice"."__ledger_head" (
  "head" boolean NOT NULL,
  "folder" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "target" "slice"."__sha256" NOT NULL,
  "complete" boolean NOT NULL,
  CONSTRAINT "__ledger_head_pk" PRIMARY KEY ("head"),
  CONSTRAINT "__ledger_head_row_check" CHECK (("head") IS TRUE)
);

REVOKE ALL ON TABLE "slice"."__ledger_head" FROM PUBLIC;

CREATE TRIGGER "__isolation"
  BEFORE INSERT OR UPDATE OR DELETE OR TRUNCATE ON "slice"."__ledger_head"
  FOR EACH STATEMENT EXECUTE FUNCTION "slice"."__require_serializable"();

CREATE TABLE "slice"."__drift_proofs" (
  "object" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "ddl" "slice"."__sha256" NOT NULL,
  "description" "slice"."__sha256" NOT NULL,
  CONSTRAINT "__drift_proofs_pk" PRIMARY KEY ("object")
);

REVOKE ALL ON TABLE "slice"."__drift_proofs" FROM PUBLIC;

CREATE TRIGGER "__isolation"
  BEFORE INSERT OR UPDATE OR DELETE OR TRUNCATE ON "slice"."__drift_proofs"
  FOR EACH STATEMENT EXECUTE FUNCTION "slice"."__require_serializable"();

CREATE OR REPLACE FUNCTION "slice"."__snapshot_guard"("fingerprint" "pg_catalog"."text") RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'SEQ_SCAN(r3@r2) NO_GATHER(r3@r2)'
AS $$
DECLARE
  "verdict" "pg_catalog"."text";
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "pg_catalog"."pg_get_loaded_modules"() AS "r1"("c1", "c2", "c3") WHERE "r1"."c1" = 'pg_plan_advice'::"pg_catalog"."text") THEN RAISE EXCEPTION 'pg_plan_advice is not loaded in this session: a superuser loads it for the database (ALTER DATABASE ... SET session_preload_libraries = ''pg_plan_advice'') or for the server (shared_preload_libraries = ''pg_plan_advice'')' USING ERRCODE = '55Z04'::"pg_catalog"."text"; END IF;
  "verdict" := COALESCE((SELECT "r2"."c1" FROM (SELECT CASE WHEN NOT "r3"."complete" THEN 'migrating'::"pg_catalog"."text" WHEN "r3"."target" = "pg_catalog"."decode"("fingerprint", 'hex'::"pg_catalog"."text") THEN 'admitted'::"pg_catalog"."text" ELSE 'migrated'::"pg_catalog"."text" END FROM "slice"."__ledger_head" AS "r3" OFFSET 0::bigint) AS "r2"("c1")), 'migrated'::"pg_catalog"."text");
  IF "verdict" = 'migrating'::"pg_catalog"."text" THEN RAISE EXCEPTION 'a grizzle migration of this schema is running or stopped part-way' USING ERRCODE = '55Z02'::"pg_catalog"."text"; ELSIF "verdict" <> 'admitted'::"pg_catalog"."text" THEN RAISE EXCEPTION 'the latest grizzle migration of this schema is not the snapshot of this Db' USING ERRCODE = '55Z01'::"pg_catalog"."text"; END IF;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__snapshot_guard"("pg_catalog"."text") FROM PUBLIC;
