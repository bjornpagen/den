CREATE SCHEMA "slice";

CREATE SCHEMA "slice_den";

CREATE SCHEMA "slice_derived";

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

CREATE FUNCTION "slice"."__text_digest_t4dd2q37je"("text" "pg_catalog"."text") RETURNS "pg_catalog"."bytea"
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
RETURN "pg_catalog"."sha256"("pg_catalog"."convert_to"($1::"pg_catalog"."text", 'UTF8'::"pg_catalog"."text"));

REVOKE ALL ON FUNCTION "slice"."__text_digest_t4dd2q37je"("pg_catalog"."text") FROM PUBLIC;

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

CREATE FUNCTION "slice"."__chain_page_input_from_names_ku2qtoe6pd"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"After","Start"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_page_input_from_names_ku2qtoe6pd"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_page_output_next_names_3ixodf7sbn"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Last","Next"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__chain_page_output_next_names_3ixodf7sbn"() FROM PUBLIC;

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

CREATE FUNCTION "slice"."__clock_kind_names_lxfobcij5m"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Chime","Close","HourlyFinish","RechimeFinish","SittingFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_kind_names_lxfobcij5m"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_outcome_names_rqtqczot4q"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_outcome_names_rqtqczot4q"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_pausable_names_iyjmsksr2j"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Hourly","Rechime","Sitting"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_pausable_names_iyjmsksr2j"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_retry_why_names_pjdgx4s6a4"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_retry_why_names_pjdgx4s6a4"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_root_kind_names_fup7pv6wxg"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Hourly","Rechime","Sitting"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "slice"."__clock_root_kind_names_fup7pv6wxg"() FROM PUBLIC;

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

CREATE FUNCTION "slice"."__chain_page_input_from_live_r35s66wk4y"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_page_input_from_live_r35s66wk4y"() FROM PUBLIC;

CREATE FUNCTION "slice"."__chain_page_output_next_live_3bxlnze7vj"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__chain_page_output_next_live_3bxlnze7vj"() FROM PUBLIC;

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

CREATE FUNCTION "slice"."__clock_kind_live_g4iaspitem"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F8'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_kind_live_g4iaspitem"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_outcome_live_q7vjmi72sr"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_outcome_live_q7vjmi72sr"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_pausable_live_ls4ahapzxe"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_pausable_live_ls4ahapzxe"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_retry_why_live_auqnukeed5"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_retry_why_live_auqnukeed5"() FROM PUBLIC;

CREATE FUNCTION "slice"."__clock_root_kind_live_mujq3yqac3"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "slice"."__clock_root_kind_live_mujq3yqac3"() FROM PUBLIC;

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

CREATE DOMAIN "slice"."__sha256" AS "pg_catalog"."bytea" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR ("pg_catalog"."octet_length"(VALUE) = 32) IS TRUE);

CREATE DOMAIN "slice"."__ledger_file_name" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR ("pg_catalog"."octet_length"(VALUE) <= 255) IS TRUE);

CREATE TABLE "slice"."__ledger" (
  "folder" "slice"."__ledger_file_name" NOT NULL,
  "source" "slice"."__sha256" NOT NULL,
  "target" "slice"."__sha256" NOT NULL,
  "files" integer NOT NULL,
  "meta" "slice"."__sha256" NOT NULL,
  "started" integer NOT NULL,
  CONSTRAINT "__ledger_pk" PRIMARY KEY ("folder"),
  CONSTRAINT "__ledger_files_check" CHECK (("files" >= 0) IS TRUE),
  CONSTRAINT "__ledger_started_check" CHECK (("started" >= 0) IS TRUE)
);

REVOKE ALL ON TABLE "slice"."__ledger" FROM PUBLIC;

CREATE TABLE "slice"."__ledger_files" (
  "folder" "slice"."__ledger_file_name" NOT NULL,
  "ordinal" integer NOT NULL,
  "file" "slice"."__ledger_file_name" NOT NULL,
  "digest" "slice"."__sha256" NOT NULL,
  CONSTRAINT "__ledger_files_pk" PRIMARY KEY ("folder", "ordinal"),
  CONSTRAINT "__ledger_files_ordinal_check" CHECK (("ordinal" >= 1) IS TRUE)
);

ALTER TABLE "slice"."__ledger_files" ADD CONSTRAINT "__ledger_files_folder_fk" FOREIGN KEY ("folder") REFERENCES "slice"."__ledger" ("folder") MATCH SIMPLE;

REVOKE ALL ON TABLE "slice"."__ledger_files" FROM PUBLIC;

CREATE TABLE "slice"."__ledger_head" (
  "head" boolean NOT NULL,
  "folder" "slice"."__ledger_file_name" NOT NULL,
  "target" "slice"."__sha256" NOT NULL,
  "complete" boolean NOT NULL,
  CONSTRAINT "__ledger_head_pk" PRIMARY KEY ("head"),
  CONSTRAINT "__ledger_head_row_check" CHECK (("head") IS TRUE)
);

ALTER TABLE "slice"."__ledger_head" ADD CONSTRAINT "__ledger_head_folder_fk" FOREIGN KEY ("folder") REFERENCES "slice"."__ledger" ("folder") MATCH SIMPLE;

REVOKE ALL ON TABLE "slice"."__ledger_head" FROM PUBLIC;

CREATE TABLE "slice"."__drift_proofs" (
  "object" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "ddl" "slice"."__sha256" NOT NULL,
  "description" "slice"."__sha256" NOT NULL,
  CONSTRAINT "__drift_proofs_pk" PRIMARY KEY ("object")
);

REVOKE ALL ON TABLE "slice"."__drift_proofs" FROM PUBLIC;

CREATE DOMAIN "slice"."feed" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__feed_live_pfwkvulieq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice"."__domain_vqpea4vif6" AS bigint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE >= 0::bigint AND VALUE <= 9214147718838775808::bigint) IS TRUE);

CREATE DOMAIN "slice"."__domain_lcubkgychz" AS bigint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE BETWEEN 0::bigint AND 9223372036854775807::bigint) IS TRUE);

CREATE DOMAIN "slice"."__domain_4rhue24ldm" AS bigint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE >= 0::bigint) IS TRUE);

CREATE DOMAIN "slice"."__domain_l563s3hiz6" AS bigint;

CREATE DOMAIN "slice"."__domain_k4n2uujlth" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE ~ '\A[\-\.0-9A-Z\_a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "slice"."__domain_lgpvakza3v" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE ~ '\A[\-0-9A-Z\_a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "slice"."__text_o4zkxhedpj" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE ~ '\A[\-0-9a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "slice"."__param_nearest_topic_7dmsf5vwkw" AS "slice"."__text_o4zkxhedpj";

CREATE DOMAIN "slice"."__param_seen_learner_4y4v65tt7q" AS "slice"."__text_o4zkxhedpj";

CREATE DOMAIN "slice_den"."assign_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_kind_live_epoonlekfm"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_outcome_live_3t7oirgwzl"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_pausable_live_spku342qp6"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_retry_why_live_qfzksuyq3m"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."assign_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_root_kind_live_nccqmed4lq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_kind_live_4t2tj7pchx"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_outcome_live_azc7nb42gy"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_pausable_live_ozpbw3gnsu"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_retry_why_live_m5qnitynhz"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."chain_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_root_kind_live_mnlnztwbz2"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_kind_live_g4iaspitem"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_outcome_live_q7vjmi72sr"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_pausable_live_ls4ahapzxe"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_retry_why_live_auqnukeed5"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."clock_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__clock_root_kind_live_mujq3yqac3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_child_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_child_kind_live_lzght2aqpn"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_kind_live_wcuqzqhqwl"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_outcome_live_nos3iqln54"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_pausable_live_m2rf37xwjt"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_resource" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_resource_live_yqyw4ee5fp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_retry_why_live_yom5egfb4x"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."fan_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__fan_root_kind_live_zwogjm2ro3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_kind_live_lujs5xc25d"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_outcome_live_fdo5qezp4f"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_pausable_live_buioe34fit"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_retry_why_live_p4et7ysqjo"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."retry_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__retry_root_kind_live_euautuyuhd"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_child_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_child_kind_live_xb5v52t6gq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_kind_live_3egbkjww5a"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_outcome_live_svq4irpcsp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_pausable_live_at7bdrj2is"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_resource" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_resource_live_bbskolaran"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_retry_why_live_sp7od4pwim"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."review_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__review_root_kind_live_vkjzjpusnp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_kind_live_mrzzgu2rqf"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_outcome_live_7gndrvrenw"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_pausable_live_7gx4kdgs6e"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_retry_why_live_t6r5ysh2pa"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."sync_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__sync_root_kind_live_vi4cdymudd"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_kind_live_gxqp25qbem"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_outcome_live_haxkgy2wa4"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_pausable_live_rwjxemvunq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_retry_why_live_6vffrr6k2o"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."writeback_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__writeback_root_kind_live_ifibfl2f7i"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_assignment_input_mode_qgsuyzj2rf" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_assignment_input_mode_live_nvlduwhvfs"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_decide_input_mode_uc225m6nfx" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_decide_input_mode_live_bpk4ps2tf3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_decide_output_stage_h6m76hjspn" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_decide_output_stage_live_j54g2pdkhy"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__assign_embed_input_mode_kmqv2n54cy" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__assign_embed_input_mode_live_r26iyj4yp6"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_chain_run_input_feed_tu7p4zezp4" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_chain_run_input_feed_live_iopwed3csj"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_ordered_input_feed_mnwz7hkicc" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_ordered_input_feed_live_4rmnc5y7hz"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_page_input_feed_3lfpnabckm" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_page_input_feed_live_zxgp5dub6j"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_page_input_from_ljl7e7xtn7" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_page_input_from_live_r35s66wk4y"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_den"."__chain_page_output_next_xyyqk634nh" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("slice"."__chain_page_output_next_live_3bxlnze7vj"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE TYPE "slice"."__delta_news_assign_admitted_yt2tyqblsh" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_admitted_yt2tyqblsh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_admitted_kvkvfulkd5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_admitted_kvkvfulkd5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_asked_c544frviea" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_asked_c544frviea" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_finish_output_3bflmoxv6j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_finish_output_3bflmoxv6j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_5fa3g3jm4h" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_5fa3g3jm4h" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_tdjdqy5yuj" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_tdjdqy5yuj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_exclude_ojhq3rpft3" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_exclude_ojhq3rpft3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_lr52hmix4f" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_lr52hmix4f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_sfroisaxri" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_sfroisaxri" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_mode_within_npy3642yh7" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_mode_within_npy3642yh7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_y6t6lv354a" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_y6t6lv354a" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_near_oezrmiugal" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_near_oezrmiugal" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_claim_bt3g2v66u2" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_claim_bt3g2v66u2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_claim_4pgjodpks3" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_claim_4pgjodpks3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_nbxu4us2ca" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_nbxu4us2ca" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_wwrbuzsl5o" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_wwrbuzsl5o" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_exclude_7ogtaupadm" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_exclude_7ogtaupadm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_4hxhubkvfo" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_4hxhubkvfo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_ico35dohs4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_ico35dohs4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_mode_within_mvgrmfzed2" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_mode_within_mvgrmfzed2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_mode_within_dyvo2j6su7" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_mode_within_dyvo2j6su7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_ddtojqjcnv" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_ddtojqjcnv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_bbno44q3sq" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_bbno44q3sq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_stage_rest_j5am4nojsx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_stage_rest_j5am4nojsx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_eego36qjlj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_eego36qjlj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_stage_serve_6tdoghkgji" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_stage_serve_6tdoghkgji" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_kx5jkvl4bs" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_kx5jkvl4bs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_weighed_noajjbzt2v" AS ("distance" double precision, "ordinal" bigint, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "passed" boolean, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_weighed_noajjbzt2v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_read_nearest_gnsugeopyy" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_read_nearest_gnsugeopyy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_read_seen_x6j47cwwzs" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_read_seen_x6j47cwwzs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_done_u6nmondqsi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_done_u6nmondqsi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_done_2eyeiio44w" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_done_2eyeiio44w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_j3kqwhszy5" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_j3kqwhszy5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_hyr232lw4x" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_hyr232lw4x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_exclude_5s2wzz3xhs" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_exclude_5s2wzz3xhs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_7wntdyrslp" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_7wntdyrslp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_lbs77lt6lk" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_lbs77lt6lk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_mode_within_2ghmvjp7fl" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_mode_within_2ghmvjp7fl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_mode_within_jdk2nedf5k" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_mode_within_jdk2nedf5k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_near_jfzqyxzfqh" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_near_jfzqyxzfqh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_output_wlljlqniui" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_output_wlljlqniui" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_output_mrelsxhtxw" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_output_mrelsxhtxw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_ended_uf4xugw7jj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_ended_uf4xugw7jj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_ended_hqjwlv3qft" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_ended_hqjwlv3qft" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_exhausted_aozbck4lfe" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_exhausted_aozbck4lfe" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_failed_s564rvc4th" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_failed_s564rvc4th" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_failed_fnmk2yu44d" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_failed_fnmk2yu44d" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_fenced_btkwc6i7ct" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_fenced_btkwc6i7ct" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_finish_o5tbgmsu75" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_finish_o5tbgmsu75" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_held_m4dmascy3w" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_held_m4dmascy3w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_refusal_4pwiockpdu" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_refusal_4pwiockpdu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_result_5dvrxr4gvr" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_result_5dvrxr4gvr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_result_yz7oeef7ic" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_result_yz7oeef7ic" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_retry_faczmfk5t6" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_retry_faczmfk5t6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_root_ngdfv2jhlh" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_root_ngdfv2jhlh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_scope_skauzhwa2r" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_scope_skauzhwa2r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_skipped_coikxmoaui" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_skipped_coikxmoaui" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_start_step_4wrtp7onm5" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_start_step_4wrtp7onm5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_step_sdzxd4gofi" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_step_sdzxd4gofi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_step_bfrspcpyly" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_step_bfrspcpyly" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_audit_j3lbavyqpv" AS ("note" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_audit_j3lbavyqpv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_admitted_cximosn3bu" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_admitted_cximosn3bu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_admitted_luztjr2jvf" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_admitted_luztjr2jvf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_chain_run_finish_output_ocyagnqs35" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_chain_run_finish_output_ocyagnqs35" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_chain_run_input_53cugezr2g" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_chain_run_input_53cugezr2g" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_claim_g36xoqbcw4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_claim_g36xoqbcw4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_claim_lqiicvcctn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_claim_lqiicvcctn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_done_5uf4476m5l" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_done_5uf4476m5l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_done_egvn4xcu5n" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_done_egvn4xcu5n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ended_qktloefi4r" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ended_qktloefi4r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_ended_fbzqrh7rq5" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_ended_fbzqrh7rq5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_exhausted_iesq273sir" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_exhausted_iesq273sir" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_failed_vtcbrv4gtc" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_failed_vtcbrv4gtc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_failed_5a5fb7g7wt" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_failed_5a5fb7g7wt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_fenced_uvm2q63e3r" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_fenced_uvm2q63e3r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_finish_mrtwpoujes" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_finish_mrtwpoujes" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_held_bgnu4kffmy" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_held_bgnu4kffmy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_next_bvplejpezq" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_next_bvplejpezq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ordered_finish_output_af5xpix4hx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ordered_finish_output_af5xpix4hx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ordered_input_odyipw3aoy" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ordered_input_odyipw3aoy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_v6msttmp6h" AS ("feed" smallint, "from" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_v6msttmp6h" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_dngkjozqx5" AS ("feed" smallint, "from" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_dngkjozqx5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_from_after_tvi33xqt2w" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_from_after_tvi33xqt2w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_from_after_xmwaxarn6z" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_from_after_xmwaxarn6z" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_from_start_cgmbizmgjx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_from_start_cgmbizmgjx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_from_start_eh755bjz6b" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_from_start_eh755bjz6b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_h4tlykzdjf" AS ("earlier" bigint, "items" bigint, "next" smallint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_h4tlykzdjf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_eyguwfmoaq" AS ("earlier" bigint, "items" bigint, "next" smallint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_eyguwfmoaq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_next_last_t2ap7qvtzu" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_next_last_t2ap7qvtzu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_next_last_m6hn75emre" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_next_last_m6hn75emre" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_next_next_yyocs54gmi" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_next_next_yyocs54gmi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_next_next_6zdoyv4acy" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_next_next_6zdoyv4acy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_earlier_edwnweedca" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_earlier_edwnweedca" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_tree_vd3qxdl27o" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_tree_vd3qxdl27o" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_weights_7moz2b5jlx" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_weights_7moz2b5jlx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_refusal_7upc447zmm" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_refusal_7upc447zmm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_result_g7ykuocfav" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_result_g7ykuocfav" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_result_sonwow6evc" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_result_sonwow6evc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_retry_5vi6plq6mu" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_retry_5vi6plq6mu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_root_3ewygjzpes" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_root_3ewygjzpes" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_scope_mlvbjo2rg7" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_scope_mlvbjo2rg7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_skipped_eqy4tb2oxv" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_skipped_eqy4tb2oxv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_start_step_wohok2vj5k" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_start_step_wohok2vj5k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_step_bippkw4dla" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_step_bippkw4dla" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_step_e3zpzwhwwg" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_step_e3zpzwhwwg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_admitted_ubadcefygp" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_admitted_ubadcefygp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_admitted_vehgbotd2f" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_admitted_vehgbotd2f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_chime_input_psq6bb3pid" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_chime_input_psq6bb3pid" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_chime_input_k24ky4apti" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_chime_input_k24ky4apti" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_chime_output_x4ml5hgzse" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_chime_output_x4ml5hgzse" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_claim_phi6e2buhz" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_claim_phi6e2buhz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_claim_syqx3y7ev5" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_claim_syqx3y7ev5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_close_input_enkvysze2z" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_close_input_enkvysze2z" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_close_input_gkql2myrbl" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_close_input_gkql2myrbl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_close_output_tetlxga2yc" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_close_output_tetlxga2yc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_done_e2te27b5la" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_done_e2te27b5la" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_done_rznncczf3u" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_done_rznncczf3u" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_ended_6kmvyx5hxt" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_ended_6kmvyx5hxt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_ended_gkgxjpni4y" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_ended_gkgxjpni4y" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_exhausted_slpbkons6c" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_exhausted_slpbkons6c" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_failed_rz5f5rbjho" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_failed_rz5f5rbjho" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_failed_72hqqwh2re" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_failed_72hqqwh2re" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_fenced_rb3j3xrbmo" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_fenced_rb3j3xrbmo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_finish_l3d4fhcie5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_finish_l3d4fhcie5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_held_as2iht7vax" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_held_as2iht7vax" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_finish_output_qzgumggcik" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_finish_output_qzgumggcik" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_input_zg4zf3xewt" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_input_zg4zf3xewt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_key_nwdhfxlhjl" AS ("at" bigint, "member" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "member_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_key_nwdhfxlhjl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_rechime_finish_output_rssg2yxys5" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_rechime_finish_output_rssg2yxys5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_rechime_input_thxkkd4rcn" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_rechime_input_thxkkd4rcn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_rechime_key_2qsmekmsxu" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "bell_digest" "pg_catalog"."bytea", "hour" bigint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_rechime_key_2qsmekmsxu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_refusal_ftc7g2cfma" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_refusal_ftc7g2cfma" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_result_dqf5lredmq" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_result_dqf5lredmq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_result_upjoetlma7" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_result_upjoetlma7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_retry_mtz53ivmue" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_retry_mtz53ivmue" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_root_ydsssgtjkw" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_root_ydsssgtjkw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_scope_ma2qbyapwa" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_scope_ma2qbyapwa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_sitting_finish_output_5bdhpwkbnq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_sitting_finish_output_5bdhpwkbnq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_sitting_input_roz2u6szbr" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_sitting_input_roz2u6szbr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_skipped_tpva5qt7at" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_skipped_tpva5qt7at" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_start_step_lqta5knr6b" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_start_step_lqta5knr6b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_step_quq55mdykm" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_step_quq55mdykm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_step_btgejzjss6" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_step_btgejzjss6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_admitted_5tysawsfxs" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_admitted_5tysawsfxs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_admitted_y5exbtajt3" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_admitted_y5exbtajt3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_batch_finish_output_cui454k3pg" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_batch_finish_output_cui454k3pg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_batch_input_77hhaartfn" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_batch_input_77hhaartfn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_claim_ktpdxveage" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_claim_ktpdxveage" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_claim_vvrp427iri" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_claim_vvrp427iri" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_done_2bz7dobqm4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_done_2bz7dobqm4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_done_a4h6ng7bzo" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_done_a4h6ng7bzo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_dust_input_hpzya72poe" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_dust_input_hpzya72poe" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_dust_input_pby7r74oye" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_dust_input_pby7r74oye" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_dust_output_d3jf2w7znh" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_dust_output_d3jf2w7znh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_ended_jyshel5iiy" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_ended_jyshel5iiy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_ended_cceed6fape" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_ended_cceed6fape" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_exclusive_key_rf7t6riokp" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_exclusive_key_rf7t6riokp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_exhausted_kyxjl3d3zy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_exhausted_kyxjl3d3zy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_failed_hrx5jlyqd6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_failed_hrx5jlyqd6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_failed_uurfy4pfec" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_failed_uurfy4pfec" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fan_run_finish_output_nnrvkhwqg3" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fan_run_finish_output_nnrvkhwqg3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fan_run_input_xpswhwlmhi" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fan_run_input_xpswhwlmhi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fenced_xjxiossv6t" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fenced_xjxiossv6t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_finish_yjhjjb3ken" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_finish_yjhjjb3ken" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_held_qiyjvxkssn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_held_qiyjvxkssn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_held_5e4t3bfhar" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_held_5e4t3bfhar" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_hold_3dfibkyse5" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_hold_3dfibkyse5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_mop_input_v5byxjrjkd" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_mop_input_v5byxjrjkd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_mop_input_4tfqxjqd5l" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_mop_input_4tfqxjqd5l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_mop_output_t4nwljzbmt" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_mop_output_t4nwljzbmt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_refusal_hrrowazzxy" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_refusal_hrrowazzxy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_result_dzr6qqjytf" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_result_dzr6qqjytf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_result_7l2wmkvbzv" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_result_7l2wmkvbzv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_retry_lpgchweh6g" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_retry_lpgchweh6g" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_root_5ff5unmdca" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_root_5ff5unmdca" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_scope_dpi2m2v7c5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_scope_dpi2m2v7c5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_skipped_6b2zfg5msk" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_skipped_6b2zfg5msk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_input_w4cnlifkgm" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_input_w4cnlifkgm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_square_input_d5j4jqmepg" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_square_input_d5j4jqmepg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_output_y3z7s6mjzu" AS ("root" "pg_catalog"."bytea", "square" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_output_y3z7s6mjzu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_start_scope_l2wecbln6g" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_start_scope_l2wecbln6g" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_start_step_a3m57wlkky" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_start_step_a3m57wlkky" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_step_7l42dpipig" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_step_7l42dpipig" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_step_khiej5he7n" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_step_khiej5he7n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_sweep_finish_output_knkd53vurv" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_sweep_finish_output_knkd53vurv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_sweep_input_zdaxbgy4dd" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_sweep_input_zdaxbgy4dd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_finish_output_bljuzrarcc" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_finish_output_bljuzrarcc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_input_4f4womxuy6" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_input_4f4womxuy6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_key_qwd77k2tti" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "batch_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_key_qwd77k2tti" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_within_d7fj2vcimf" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_within_d7fj2vcimf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_within_bmkvlc5hnv" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_within_bmkvlc5hnv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_admitted_iro2tud4n4" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_admitted_iro2tud4n4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_admitted_od76mjrhqu" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_admitted_od76mjrhqu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_brittle_input_iucd6tme65" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_brittle_input_iucd6tme65" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_brittle_input_4hslohfyji" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_brittle_input_4hslohfyji" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_brittle_output_tzzjdekfdq" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_brittle_output_tzzjdekfdq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_claim_ym4uefe4nq" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_claim_ym4uefe4nq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_claim_slzfps7cli" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_claim_slzfps7cli" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_done_7f63ha5cwl" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_done_7f63ha5cwl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_done_btm3ekwr5j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_done_btm3ekwr5j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ended_ob2hst466e" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ended_ob2hst466e" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_ended_roemhi67hk" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_ended_roemhi67hk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_exhausted_zxtfnsevg2" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_exhausted_zxtfnsevg2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_failed_2txwjq4fr4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_failed_2txwjq4fr4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_failed_tmbctbdvdh" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_failed_tmbctbdvdh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_fenced_el2slmmaqc" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_fenced_el2slmmaqc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_finish_tb3omu7oeo" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_finish_tb3omu7oeo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_held_x2oelrekvh" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_held_x2oelrekvh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ladders_finish_output_bifo4il7dw" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ladders_finish_output_bifo4il7dw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ladders_input_bjaseluh7d" AS ("brittle" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "steadfast" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ladders_input_bjaseluh7d" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_patient_input_qey5osk6an" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_patient_input_qey5osk6an" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_patient_input_cjpqzjs4oe" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_patient_input_cjpqzjs4oe" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_patient_output_xhuoo7uasu" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_patient_output_xhuoo7uasu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_polite_input_4dfowgps7a" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_polite_input_4dfowgps7a" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_polite_input_2owywurl5p" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_polite_input_2owywurl5p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_polite_output_zd7rea3kmg" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_polite_output_zd7rea3kmg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_refusal_wxh2z7bfd3" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_refusal_wxh2z7bfd3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_result_fb5kmjbjoj" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_result_fb5kmjbjoj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_result_e2ulmeeh43" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_result_e2ulmeeh43" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_retry_te7isrsxax" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_retry_te7isrsxax" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_root_qn4q35cs73" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_root_qn4q35cs73" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_scope_bl372atuxo" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_scope_bl372atuxo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_skipped_enkg3okapb" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_skipped_enkg3okapb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_start_step_u4xlpnicv3" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_start_step_u4xlpnicv3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_steadfast_input_7ed3iecpx2" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_steadfast_input_7ed3iecpx2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_steadfast_input_ao6dpx62iu" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_steadfast_input_ao6dpx62iu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_steadfast_output_cgjgwjtcev" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_steadfast_output_cgjgwjtcev" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_step_l25a7zaxhx" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_step_l25a7zaxhx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_step_u5hpuxz3xd" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_step_u5hpuxz3xd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_throttled_finish_output_p6rciduign" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_throttled_finish_output_p6rciduign" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_throttled_input_kuesubyfek" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_throttled_input_kuesubyfek" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_unhurried_finish_output_sxsiey2tq6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_unhurried_finish_output_sxsiey2tq6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_unhurried_input_lhxbjhagpx" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_unhurried_input_lhxbjhagpx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_admitted_6qnyvuqsla" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_admitted_6qnyvuqsla" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_admitted_yvofsukxgr" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_admitted_yvofsukxgr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_analyze_input_jcn3au6uvx" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_analyze_input_jcn3au6uvx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_analyze_input_7hh6dgytuw" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_analyze_input_7hh6dgytuw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_analyze_output_n7eolyvykk" AS ("root" "pg_catalog"."bytea", "score" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_analyze_output_n7eolyvykk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_claim_xy3drspi3a" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_claim_xy3drspi3a" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_claim_mugkt7wz5n" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_claim_mugkt7wz5n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_done_bmsqyhrf4b" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_done_bmsqyhrf4b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_done_aiftrnmoin" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_done_aiftrnmoin" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_ended_xsmx6vfizo" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_ended_xsmx6vfizo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_ended_cdoms36tue" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_ended_cdoms36tue" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_exhausted_qp4ejm2kz4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_exhausted_qp4ejm2kz4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_failed_ugq26d2bjo" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_failed_ugq26d2bjo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_failed_n23qgthmsy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_failed_n23qgthmsy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_fenced_f2kdkszqnd" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_fenced_f2kdkszqnd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_finish_4n2trevjme" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_finish_4n2trevjme" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_input_gtfm7nztqx" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_input_gtfm7nztqx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_gather_input_wjlehop6b2" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_gather_input_wjlehop6b2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_input_sizes_vimmliiy2j" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_input_sizes_vimmliiy2j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_output_65awdbe736" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_output_65awdbe736" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_gather_output_jhiu7raqlc" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_gather_output_jhiu7raqlc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_held_nbloahnpds" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_held_nbloahnpds" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_held_n2dmf7vlrr" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_held_n2dmf7vlrr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_hold_2m62tnphbr" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_hold_2m62tnphbr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_questions_finish_output_6ohy4pigig" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_questions_finish_output_6ohy4pigig" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_questions_finish_output_7ko2etx2hw" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_questions_finish_output_7ko2etx2hw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_questions_input_qz5xjqgz3l" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_questions_input_qz5xjqgz3l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_questions_input_ya4oczh2nb" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_questions_input_ya4oczh2nb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_refusal_s5dlb45yvu" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_refusal_s5dlb45yvu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_result_m4ppykzypt" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_result_m4ppykzypt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_result_h4umv2nvgg" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_result_h4umv2nvgg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_retry_cor5rhdy7m" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_retry_cor5rhdy7m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_finish_output_pqz4fcc3v3" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_finish_output_pqz4fcc3v3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_input_25mz4jsnl6" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_input_25mz4jsnl6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_review_run_input_r7lwozdoju" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_review_run_input_r7lwozdoju" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_input_sizes_fmzmis7ina" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_input_sizes_fmzmis7ina" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_root_c3pk3ohrf6" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_root_c3pk3ohrf6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_save_input_zgy4caunbk" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_save_input_zgy4caunbk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_save_input_3fniwbhphm" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_save_input_3fniwbhphm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_save_output_7xyk6cjwei" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_save_output_7xyk6cjwei" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_saved_mxbo3c3kb5" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_saved_mxbo3c3kb5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_scope_dd32cv7psk" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_scope_dd32cv7psk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_skipped_22ilo3cm7m" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_skipped_22ilo3cm7m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_split_qltjylzzbn" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_split_qltjylzzbn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_start_scope_6w7lxj5zkj" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_start_scope_6w7lxj5zkj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_start_step_2akcf3bypn" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_start_step_2akcf3bypn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_step_lqc2puosyf" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_step_lqc2puosyf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_step_jduqkczjy5" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_step_jduqkczjy5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_within_pdgn2qawez" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_within_pdgn2qawez" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_within_jmjyz7dfbk" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_within_jmjyz7dfbk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_admitted_clnzw4i4lg" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_admitted_clnzw4i4lg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_admitted_jur4gmczmt" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_admitted_jur4gmczmt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_build_input_iu6hwdwr57" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_build_input_iu6hwdwr57" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_build_input_67n6jn4igd" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_build_input_67n6jn4igd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_build_output_qsowmodo2m" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_build_output_qsowmodo2m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_claim_pic4dyg55f" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_claim_pic4dyg55f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_claim_cfupt455xf" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_claim_cfupt455xf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_copy_input_2raotoujvf" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_copy_input_2raotoujvf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_copy_input_imec4uuyda" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_copy_input_imec4uuyda" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_copy_output_odaoznwefz" AS ("root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_copy_output_odaoznwefz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_done_yif2ripblh" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_done_yif2ripblh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_done_5v724d465t" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_done_5v724d465t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_ended_sd2sl4spn2" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_ended_sd2sl4spn2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_ended_yan22qfglp" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_ended_yan22qfglp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_exclusive_key_wrjtuuz7cr" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_exclusive_key_wrjtuuz7cr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_exhausted_2tte5k4mkw" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_exhausted_2tte5k4mkw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_failed_uu6apy5wym" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_failed_uu6apy5wym" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_failed_64zycaaapi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_failed_64zycaaapi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_fenced_tuop67kueh" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_fenced_tuop67kueh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_finish_sa2m2l2ygs" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_finish_sa2m2l2ygs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_gold_finish_output_lay6ygzpsf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_gold_finish_output_lay6ygzpsf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_gold_input_3zlomfgb36" AS ("build" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_gold_input_3zlomfgb36" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_held_yhqi3dntdd" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_held_yhqi3dntdd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_refusal_rfksmdj64l" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_refusal_rfksmdj64l" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_result_4v2kvle7ex" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_result_4v2kvle7ex" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_result_c4xdixzuvp" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_result_c4xdixzuvp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_retry_7dvfm4vsa3" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_retry_7dvfm4vsa3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_root_yujxnfaoaj" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_root_yujxnfaoaj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_scope_pubv6zmopj" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_scope_pubv6zmopj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_skipped_564htcf26i" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_skipped_564htcf26i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_start_step_7xfycv3khs" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_start_step_7xfycv3khs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_step_kevnsohsa3" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_step_kevnsohsa3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_step_w2yz7vhnjf" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_step_w2yz7vhnjf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_sync_run_finish_output_tam24bygfd" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_sync_run_finish_output_tam24bygfd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_sync_run_input_nizjgz5ccu" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_sync_run_input_nizjgz5ccu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_admitted_lit7s4ymij" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_admitted_lit7s4ymij" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_admitted_2gktbvjdk5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_admitted_2gktbvjdk5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_claim_54hyzaihrn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_claim_54hyzaihrn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_claim_auav33bs2u" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_claim_auav33bs2u" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_deliver_input_k6gwy234dr" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_deliver_input_k6gwy234dr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_deliver_input_shsgxnsqfl" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_deliver_input_shsgxnsqfl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_deliver_output_zvz3gdrcdv" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_deliver_output_zvz3gdrcdv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_done_cbrynurqwz" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_done_cbrynurqwz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_done_2wd3wjorui" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_done_2wd3wjorui" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_ended_dsasyexcor" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_ended_dsasyexcor" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_ended_kjwq4hdx46" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_ended_kjwq4hdx46" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_exhausted_socugxyiac" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_exhausted_socugxyiac" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_failed_vwwr5uwg52" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_failed_vwwr5uwg52" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_failed_aeaveovcbd" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_failed_aeaveovcbd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_fenced_tb7xb4u2xg" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_fenced_tb7xb4u2xg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_finish_65isa2oypw" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_finish_65isa2oypw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_held_peez7ed4bk" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_held_peez7ed4bk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_refusal_pruoehgosw" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_refusal_pruoehgosw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_result_weziux3r2a" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_result_weziux3r2a" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_result_gyenmxwulq" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_result_gyenmxwulq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_retry_phmkw6akfr" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_retry_phmkw6akfr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_root_q5trquwimo" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_root_q5trquwimo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_scope_lgrzaxw547" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_scope_lgrzaxw547" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_skipped_4dsceriehf" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_skipped_4dsceriehf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_start_step_buyhgpiwjj" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_start_step_buyhgpiwjj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_step_rk7tj65z3t" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_step_rk7tj65z3t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_step_n63zhd23gr" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_step_n63zhd23gr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_writeback_finish_output_d2oybs7jx2" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_writeback_finish_output_d2oybs7jx2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_writeback_input_st5334ndnn" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_writeback_input_st5334ndnn" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_assign_root_bnx5ng6je2" AS ("__delta_news_assign_root_ngdfv2jhlh" "slice"."__delta_news_assign_root_ngdfv2jhlh"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_assign_root_bnx5ng6je2" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_chain_root_pvet3gjevp" AS ("__delta_news_chain_root_3ewygjzpes" "slice"."__delta_news_chain_root_3ewygjzpes"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_chain_root_pvet3gjevp" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_clock_hourly_key_4mykzj67qr" AS ("__delta_news_clock_hourly_key_nwdhfxlhjl" "slice"."__delta_news_clock_hourly_key_nwdhfxlhjl"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_clock_hourly_key_4mykzj67qr" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_clock_rechime_key_v3it7ga3hg" AS ("__delta_news_clock_rechime_key_2qsmekmsxu" "slice"."__delta_news_clock_rechime_key_2qsmekmsxu"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_clock_rechime_key_v3it7ga3hg" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_clock_root_ublvn7gadp" AS ("__delta_news_clock_root_ydsssgtjkw" "slice"."__delta_news_clock_root_ydsssgtjkw"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_clock_root_ublvn7gadp" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_claim_2brjshtvgv" AS ("__delta_news_fan_claim_ktpdxveage" "slice"."__delta_news_fan_claim_ktpdxveage"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_claim_2brjshtvgv" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_ended_dsiwdpmskf" AS ("__delta_olds_fan_ended_cceed6fape" "slice"."__delta_olds_fan_ended_cceed6fape"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_ended_dsiwdpmskf" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_held_fgdmqoh3fh" AS ("__delta_olds_fan_held_5e4t3bfhar" "slice"."__delta_olds_fan_held_5e4t3bfhar"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_held_fgdmqoh3fh" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_hold_nhfjq43kmi" AS ("__delta_news_fan_hold_3dfibkyse5" "slice"."__delta_news_fan_hold_3dfibkyse5"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_hold_nhfjq43kmi" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_root_hke7x76a3y" AS ("__delta_news_fan_root_5ff5unmdca" "slice"."__delta_news_fan_root_5ff5unmdca"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_root_hke7x76a3y" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_wanted_key_2sc6z5ckk5" AS ("__delta_news_fan_wanted_key_qwd77k2tti" "slice"."__delta_news_fan_wanted_key_qwd77k2tti"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_wanted_key_2sc6z5ckk5" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_retry_root_x6kkgwxtra" AS ("__delta_news_retry_root_qn4q35cs73" "slice"."__delta_news_retry_root_qn4q35cs73"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_retry_root_x6kkgwxtra" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_claim_246kodphka" AS ("__delta_news_review_claim_xy3drspi3a" "slice"."__delta_news_review_claim_xy3drspi3a"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_claim_246kodphka" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_ended_oxtch3d7cg" AS ("__delta_olds_review_ended_cdoms36tue" "slice"."__delta_olds_review_ended_cdoms36tue"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_ended_oxtch3d7cg" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_held_gnlmft65h6" AS ("__delta_olds_review_held_n2dmf7vlrr" "slice"."__delta_olds_review_held_n2dmf7vlrr"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_held_gnlmft65h6" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_hold_sp3dcnfi63" AS ("__delta_news_review_hold_2m62tnphbr" "slice"."__delta_news_review_hold_2m62tnphbr"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_hold_sp3dcnfi63" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_root_dtwbc33hcr" AS ("__delta_news_review_root_c3pk3ohrf6" "slice"."__delta_news_review_root_c3pk3ohrf6"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_root_dtwbc33hcr" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_sync_root_cmubhdzdl7" AS ("__delta_news_sync_root_yujxnfaoaj" "slice"."__delta_news_sync_root_yujxnfaoaj"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_sync_root_cmubhdzdl7" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_writeback_root_fgaezjjh4v" AS ("__delta_news_writeback_root_q5trquwimo" "slice"."__delta_news_writeback_root_q5trquwimo"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_writeback_root_fgaezjjh4v" FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__refuse"("state" "pg_catalog"."text", "constraint_name" "pg_catalog"."text", "detail" "pg_catalog"."text") RETURNS boolean
LANGUAGE plpgsql VOLATILE PARALLEL SAFE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
BEGIN
  RAISE EXCEPTION 'grizzle refused the statement' USING ERRCODE = "state", CONSTRAINT = "constraint_name", DETAIL = "detail";
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__refuse"("pg_catalog"."text", "pg_catalog"."text", "pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__borrow"("ids" bigint[], "exclusive" boolean[]) RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
DECLARE
  "at" integer;
BEGIN
  FOR "at" IN SELECT DISTINCT "r1"."c1" FROM "pg_catalog"."generate_subscripts"("ids", 1) AS "r1"("c1") ORDER BY "r1"."c1" LOOP PERFORM CASE WHEN ("exclusive")["at"] THEN "pg_catalog"."pg_advisory_xact_lock"(("ids")["at"]) ELSE "pg_catalog"."pg_advisory_xact_lock_shared"(("ids")["at"]) END; END LOOP;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__borrow"(bigint[], boolean[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__snapshot_guard"("fingerprint" "pg_catalog"."text") RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'SEQ_SCAN(r3@r2) NO_GATHER(r3@r2)'
AS $$
DECLARE
  "verdict" "pg_catalog"."text";
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "pg_catalog"."pg_get_loaded_modules"() AS "r1"("c1", "c2", "c3") WHERE "r1"."c1" = 'pg_plan_advice'::"pg_catalog"."text") THEN RAISE EXCEPTION 'pg_plan_advice is not loaded in this session: a superuser loads it for the database (ALTER DATABASE ... SET session_preload_libraries = ''pg_plan_advice'') or for the server (shared_preload_libraries = ''pg_plan_advice'')' USING ERRCODE = '55Z04'::"pg_catalog"."text"; END IF;
  "verdict" := COALESCE((SELECT "r2"."c1" FROM (SELECT CASE WHEN NOT "r3"."complete" THEN 'migrating'::"pg_catalog"."text" WHEN "r3"."target" = "pg_catalog"."decode"("fingerprint", 'hex'::"pg_catalog"."text") THEN 'admitted'::"pg_catalog"."text" ELSE 'migrated'::"pg_catalog"."text" END FROM "slice"."__ledger_head" AS "r3" OFFSET 0) AS "r2"("c1")), 'migrated'::"pg_catalog"."text");
  IF "verdict" = 'migrating'::"pg_catalog"."text" THEN RAISE EXCEPTION 'a grizzle migration of this schema is running or stopped part-way' USING ERRCODE = '55Z02'::"pg_catalog"."text"; ELSIF "verdict" <> 'admitted'::"pg_catalog"."text" THEN RAISE EXCEPTION 'the latest grizzle migration of this schema is not the snapshot of this Db' USING ERRCODE = '55Z01'::"pg_catalog"."text"; END IF;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__snapshot_guard"("pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__claims"() RETURNS "pg_catalog"."text"
LANGUAGE plpgsql VOLATILE PARALLEL RESTRICTED SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_SCAN(r2@r1 slice.__sessions_pk) NO_GATHER(r2@r1)'
AS $$
BEGIN
  RETURN (SELECT "r1"."c1" FROM (SELECT CASE WHEN "pg_catalog"."left"(COALESCE("pg_catalog"."current_setting"('grizzle.claims'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), 64) = "pg_catalog"."encode"("pg_catalog"."sha256"("pg_catalog"."uuid_send"("r2"."__secret") || "pg_catalog"."sha256"("pg_catalog"."convert_to"((("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "pg_catalog"."transaction_timestamp"()) * 1000000::numeric)::bigint)::"pg_catalog"."text" || ':'::"pg_catalog"."text" || "pg_catalog"."substring"(COALESCE("pg_catalog"."current_setting"('grizzle.claims'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), 65), 'UTF8'::"pg_catalog"."text"))), 'hex'::"pg_catalog"."text") THEN "pg_catalog"."substring"(COALESCE("pg_catalog"."current_setting"('grizzle.claims'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), 65) ELSE ''::"pg_catalog"."text" END FROM "slice"."__sessions" AS "r2" WHERE "r2"."__pid" = "pg_catalog"."pg_backend_pid"() OFFSET 0) AS "r1"("c1"));
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__claims"() FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__enter_claims"("key" "pg_catalog"."uuid", "document" "pg_catalog"."text") RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_SCAN(r2@r1 slice.__sessions_pk) NO_GATHER(r2@r1)'
AS $$
BEGIN
  IF NOT COALESCE((SELECT "r1"."c1" FROM (SELECT "r2"."__secret" = "key" FROM "slice"."__sessions" AS "r2" WHERE "r2"."__pid" = "pg_catalog"."pg_backend_pid"() OFFSET 0) AS "r1"("c1")), false) THEN RAISE EXCEPTION 'these claims are refused: the key is not this session''s secret, or no seal sealed it' USING ERRCODE = '28Z01'::"pg_catalog"."text"; END IF;
  PERFORM "pg_catalog"."set_config"('grizzle.claims'::"pg_catalog"."text", "pg_catalog"."encode"("pg_catalog"."sha256"("pg_catalog"."uuid_send"("key") || "pg_catalog"."sha256"("pg_catalog"."convert_to"((("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "pg_catalog"."transaction_timestamp"()) * 1000000::numeric)::bigint)::"pg_catalog"."text" || ':'::"pg_catalog"."text" || "document", 'UTF8'::"pg_catalog"."text"))), 'hex'::"pg_catalog"."text") || "document", true);
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__enter_claims"("pg_catalog"."uuid", "pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__seal_session"() RETURNS "pg_catalog"."uuid"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
DECLARE
  "begun" bigint;
  "sealed" "pg_catalog"."uuid";
BEGIN
  "begun" := (SELECT ("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "r1"."c11") * 1000000::numeric)::bigint FROM "pg_catalog"."pg_stat_get_activity"("pg_catalog"."pg_backend_pid"()) AS "r1"("c1", "c2", "c3", "c4", "c5", "c6", "c7", "c8", "c9", "c10", "c11"));
  INSERT INTO "slice"."__sessions" AS "r2" ("__pid", "__started", "__secret") VALUES ("pg_catalog"."pg_backend_pid"(), "begun", "pg_catalog"."gen_random_uuid"()) ON CONFLICT ("__pid") DO UPDATE SET "__started" = EXCLUDED."__started", "__secret" = EXCLUDED."__secret" WHERE "r2"."__started" <> EXCLUDED."__started" RETURNING "r2"."__secret" INTO "sealed";
  IF "pg_catalog"."num_nulls"("sealed") = 1 THEN RAISE EXCEPTION 'a session is sealed once: this one is sealed already' USING ERRCODE = '55Z05'::"pg_catalog"."text"; END IF;
  RETURN "sealed";
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__seal_session"() FROM PUBLIC;

COMMENT ON FUNCTION "slice"."__constant_itgooamgwu"() IS 'closed constant 2326bf7f52edd7b5c7523408d445aa1e96f2741e2c7395824b11bbca739cd639';

COMMENT ON FUNCTION "slice"."__constant_eq577tindj"() IS 'closed constant b24eeaa98f423c4c1d92f643c7554c1ce54596cc04a269d8fd1c350f7af5ff40';

COMMENT ON FUNCTION "slice"."__constant_ejkw66w2je"() IS 'closed constant c0425c74dfc7eff7c10920bb9b085c2f0b3353baca0710384369fe1232e405b8';

COMMENT ON FUNCTION "slice"."__text_digest_t4dd2q37je"("pg_catalog"."text") IS 'library function textDigest (5b799d45e1e1dfe16d79af784d61db69c85462f75c00d450340f92fd5f14b049)';

COMMENT ON FUNCTION "slice"."__assign_assignment_input_mode_names_w3ldolcqbb"() IS 'names of roster AssignAssignmentInputMode (da179d771441245bb5c445fd5357c17c06fadf9a10df8441f8c4ee2d73601612)';

COMMENT ON FUNCTION "slice"."__assign_decide_input_mode_names_zoydpw665o"() IS 'names of roster AssignDecideInputMode (da179d771441245bb5c445fd5357c17c06fadf9a10df8441f8c4ee2d73601612)';

COMMENT ON FUNCTION "slice"."__assign_decide_output_stage_names_ehhgk5bunv"() IS 'names of roster AssignDecideOutputStage (339c465d1efa6f01b66b7f28251a710c6ef4b703c2ae24784db44b69786c3ad6)';

COMMENT ON FUNCTION "slice"."__assign_embed_input_mode_names_5jkwmsqq3r"() IS 'names of roster AssignEmbedInputMode (da179d771441245bb5c445fd5357c17c06fadf9a10df8441f8c4ee2d73601612)';

COMMENT ON FUNCTION "slice"."__assign_kind_names_rtvscvwquk"() IS 'names of roster AssignKind (89a3cbff0adc5997cf87a5c997d0ac5c2f0e099c2743f1579471dc5d45703b53)';

COMMENT ON FUNCTION "slice"."__assign_outcome_names_2mccfiah6k"() IS 'names of roster AssignOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__assign_pausable_names_r7pjdx7o42"() IS 'names of roster AssignPausable (1c3fe9c5114875213e61eef4023fbb27b30c5ca204b84f617d53b3a1262d2815)';

COMMENT ON FUNCTION "slice"."__assign_retry_why_names_5ckzenntb2"() IS 'names of roster AssignRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__assign_root_kind_names_opbaefdfbo"() IS 'names of roster AssignRootKind (1c3fe9c5114875213e61eef4023fbb27b30c5ca204b84f617d53b3a1262d2815)';

COMMENT ON FUNCTION "slice"."__chain_chain_run_input_feed_names_byxgsvzik7"() IS 'names of roster ChainChainRunInputFeed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "slice"."__chain_kind_names_oubqrwjyau"() IS 'names of roster ChainKind (e7bcf98ec63bf066e30e455f58e78f32232c8dc01b1a10cba9914a6fa99d1e74)';

COMMENT ON FUNCTION "slice"."__chain_ordered_input_feed_names_dwtixlgyrd"() IS 'names of roster ChainOrderedInputFeed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "slice"."__chain_outcome_names_vo4tgqx6qh"() IS 'names of roster ChainOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__chain_page_input_feed_names_dxuyhzkiur"() IS 'names of roster ChainPageInputFeed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "slice"."__chain_page_input_from_names_ku2qtoe6pd"() IS 'names of roster ChainPageInputFrom (a0b7075bf3ef413315610399f265840b88d55a314f62c0a2783665602d3efce8)';

COMMENT ON FUNCTION "slice"."__chain_page_output_next_names_3ixodf7sbn"() IS 'names of roster ChainPageOutputNext (533ed7b8c412f0b3c3848570ab94f5ff3677da5a7bd571f000b2612d0e03552d)';

COMMENT ON FUNCTION "slice"."__chain_pausable_names_vjdoymenyq"() IS 'names of roster ChainPausable (841dc700e92bf9c4635d6a6a2b0640acdab5fd7c3bcd500bbb711741ab48d7eb)';

COMMENT ON FUNCTION "slice"."__chain_retry_why_names_zmog33hzfy"() IS 'names of roster ChainRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__chain_root_kind_names_ndmuh43zki"() IS 'names of roster ChainRootKind (841dc700e92bf9c4635d6a6a2b0640acdab5fd7c3bcd500bbb711741ab48d7eb)';

COMMENT ON FUNCTION "slice"."__clock_kind_names_lxfobcij5m"() IS 'names of roster ClockKind (69ec22830b5eb175a223c3b67a51c3f573ed470776030f7125e7aca08ba88935)';

COMMENT ON FUNCTION "slice"."__clock_outcome_names_rqtqczot4q"() IS 'names of roster ClockOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__clock_pausable_names_iyjmsksr2j"() IS 'names of roster ClockPausable (a0a674b39e48bca9bd8761142e8c576770b92d7706d8ae486e8a7195168ed685)';

COMMENT ON FUNCTION "slice"."__clock_retry_why_names_pjdgx4s6a4"() IS 'names of roster ClockRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__clock_root_kind_names_fup7pv6wxg"() IS 'names of roster ClockRootKind (a0a674b39e48bca9bd8761142e8c576770b92d7706d8ae486e8a7195168ed685)';

COMMENT ON FUNCTION "slice"."__fan_child_kind_names_i6k53d3e2e"() IS 'names of roster FanChildKind (8ded20e9870697347aad8af4862ccc68f6964e6f66ab9fd021269b219a0d455a)';

COMMENT ON FUNCTION "slice"."__fan_kind_names_6jgkvuzg33"() IS 'names of roster FanKind (f0b7414eff40e4de2ddd8656d69b20e0a311df5847900584e11891d869c9169c)';

COMMENT ON FUNCTION "slice"."__fan_outcome_names_7pbhseigfj"() IS 'names of roster FanOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__fan_pausable_names_fpk6cvxfiv"() IS 'names of roster FanPausable (cb358d730ebdebd3a9c3a57e1163016923372f8895e0dde2377cbc07aa22f3b4)';

COMMENT ON FUNCTION "slice"."__fan_resource_names_tugc7yp6xo"() IS 'names of roster FanResource (5bea949a8ab6e8182609b54fd43410c2c13a5abe4a43bb2905848fd3ad333c76)';

COMMENT ON FUNCTION "slice"."__fan_retry_why_names_shpypqrqhk"() IS 'names of roster FanRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__fan_root_kind_names_jqlbcidhe6"() IS 'names of roster FanRootKind (e3fe543965aa8ef0f48182f18100dd7512f09c57343e7fde5cda628087d096ed)';

COMMENT ON FUNCTION "slice"."__feed_names_azjbqebc6i"() IS 'names of roster Feed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "slice"."__retry_kind_names_yg2tu5rejg"() IS 'names of roster RetryKind (52d1641ee7becdce043e47817f26bcd0053f8104ccc945dc8eee1631d285632a)';

COMMENT ON FUNCTION "slice"."__retry_outcome_names_zzz2kawwsa"() IS 'names of roster RetryOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__retry_pausable_names_hen5ycf77m"() IS 'names of roster RetryPausable (5afc5b4d0dc688a8cb761da4f852c480fcc608475687c142d6abd7f05faf8f28)';

COMMENT ON FUNCTION "slice"."__retry_retry_why_names_pwmdyzqghs"() IS 'names of roster RetryRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__retry_root_kind_names_bhf4onc7wq"() IS 'names of roster RetryRootKind (5afc5b4d0dc688a8cb761da4f852c480fcc608475687c142d6abd7f05faf8f28)';

COMMENT ON FUNCTION "slice"."__review_child_kind_names_jn3iwx7yal"() IS 'names of roster ReviewChildKind (e585af7cda5f761a356c3a25337e96da40d454ae758150759a49577600d2f0b2)';

COMMENT ON FUNCTION "slice"."__review_kind_names_j4pukr2klj"() IS 'names of roster ReviewKind (0c55b46af9d21a92397a045d5a98b91cd92ae1cee79a210d6d92ca722f50c804)';

COMMENT ON FUNCTION "slice"."__review_outcome_names_nlfaf7zb7f"() IS 'names of roster ReviewOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__review_pausable_names_uhujnxcsz6"() IS 'names of roster ReviewPausable (7ff6017ce866d4117f5ca1a9bc062a167944c3de157f8bf04e9be7ead037b00b)';

COMMENT ON FUNCTION "slice"."__review_resource_names_ixi3gnpcnp"() IS 'names of roster ReviewResource (833b456ce4c6de0e144d62ab9a919da80622a598640450650574ef374bf96815)';

COMMENT ON FUNCTION "slice"."__review_retry_why_names_4ux5dj2mh3"() IS 'names of roster ReviewRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__review_root_kind_names_uvxmjcavxb"() IS 'names of roster ReviewRootKind (56ff295fd83dd6bed36ee892223241caf26f3ada4b800c3c1ae54b28b7ad608e)';

COMMENT ON FUNCTION "slice"."__sync_kind_names_oq6b66cstu"() IS 'names of roster SyncKind (1db7074a36145942b21817905eb40c653b0824cd2fa05fe9b9549907562b977c)';

COMMENT ON FUNCTION "slice"."__sync_outcome_names_xzb4y4xgki"() IS 'names of roster SyncOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__sync_pausable_names_3hzpsqgfjl"() IS 'names of roster SyncPausable (5599aacd43f74e79063c3306c8bd73db92d44f3dcabfcb5d022a7900cfa5c56a)';

COMMENT ON FUNCTION "slice"."__sync_retry_why_names_o3uvvn3247"() IS 'names of roster SyncRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__sync_root_kind_names_drp422srbk"() IS 'names of roster SyncRootKind (5599aacd43f74e79063c3306c8bd73db92d44f3dcabfcb5d022a7900cfa5c56a)';

COMMENT ON FUNCTION "slice"."__writeback_kind_names_dbe6fofbjq"() IS 'names of roster WritebackKind (54a3dcd1be7f6066502214901f3047974d0f174a6228e1bc4f2d0ecb861e3a57)';

COMMENT ON FUNCTION "slice"."__writeback_outcome_names_oq43xsnmec"() IS 'names of roster WritebackOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "slice"."__writeback_pausable_names_mqzeerbulh"() IS 'names of roster WritebackPausable (f92156d78e6d6b3d8acddabc8c25f812877811ffa6d2b4a84de1d6ef10fc80c2)';

COMMENT ON FUNCTION "slice"."__writeback_retry_why_names_7a7eowjbic"() IS 'names of roster WritebackRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "slice"."__writeback_root_kind_names_bz7cmi256x"() IS 'names of roster WritebackRootKind (f92156d78e6d6b3d8acddabc8c25f812877811ffa6d2b4a84de1d6ef10fc80c2)';

COMMENT ON FUNCTION "slice"."__assign_assignment_input_mode_live_nvlduwhvfs"() IS 'live codes of roster AssignAssignmentInputMode (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__assign_decide_input_mode_live_bpk4ps2tf3"() IS 'live codes of roster AssignDecideInputMode (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__assign_decide_output_stage_live_j54g2pdkhy"() IS 'live codes of roster AssignDecideOutputStage (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__assign_embed_input_mode_live_r26iyj4yp6"() IS 'live codes of roster AssignEmbedInputMode (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__assign_kind_live_epoonlekfm"() IS 'live codes of roster AssignKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__assign_outcome_live_3t7oirgwzl"() IS 'live codes of roster AssignOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__assign_pausable_live_spku342qp6"() IS 'live codes of roster AssignPausable (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__assign_retry_why_live_qfzksuyq3m"() IS 'live codes of roster AssignRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__assign_root_kind_live_nccqmed4lq"() IS 'live codes of roster AssignRootKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__chain_chain_run_input_feed_live_iopwed3csj"() IS 'live codes of roster ChainChainRunInputFeed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_kind_live_4t2tj7pchx"() IS 'live codes of roster ChainKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__chain_ordered_input_feed_live_4rmnc5y7hz"() IS 'live codes of roster ChainOrderedInputFeed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_outcome_live_azc7nb42gy"() IS 'live codes of roster ChainOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_page_input_feed_live_zxgp5dub6j"() IS 'live codes of roster ChainPageInputFeed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_page_input_from_live_r35s66wk4y"() IS 'live codes of roster ChainPageInputFrom (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_page_output_next_live_3bxlnze7vj"() IS 'live codes of roster ChainPageOutputNext (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_pausable_live_ozpbw3gnsu"() IS 'live codes of roster ChainPausable (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__chain_retry_why_live_m5qnitynhz"() IS 'live codes of roster ChainRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__chain_root_kind_live_mnlnztwbz2"() IS 'live codes of roster ChainRootKind (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__clock_kind_live_g4iaspitem"() IS 'live codes of roster ClockKind (591ae590686ec68aa03e699030fe62fdeae06b893d263428aab7d66397d0f1fe)';

COMMENT ON FUNCTION "slice"."__clock_outcome_live_q7vjmi72sr"() IS 'live codes of roster ClockOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__clock_pausable_live_ls4ahapzxe"() IS 'live codes of roster ClockPausable (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__clock_retry_why_live_auqnukeed5"() IS 'live codes of roster ClockRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__clock_root_kind_live_mujq3yqac3"() IS 'live codes of roster ClockRootKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__fan_child_kind_live_lzght2aqpn"() IS 'live codes of roster FanChildKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__fan_kind_live_wcuqzqhqwl"() IS 'live codes of roster FanKind (81c5f5fc8ba40698944d57540929dee29893d3bf66a84aacfe8dc2be09d996e3)';

COMMENT ON FUNCTION "slice"."__fan_outcome_live_nos3iqln54"() IS 'live codes of roster FanOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__fan_pausable_live_m2rf37xwjt"() IS 'live codes of roster FanPausable (591ae590686ec68aa03e699030fe62fdeae06b893d263428aab7d66397d0f1fe)';

COMMENT ON FUNCTION "slice"."__fan_resource_live_yqyw4ee5fp"() IS 'live codes of roster FanResource (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__fan_retry_why_live_yom5egfb4x"() IS 'live codes of roster FanRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__fan_root_kind_live_zwogjm2ro3"() IS 'live codes of roster FanRootKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__feed_live_pfwkvulieq"() IS 'live codes of roster Feed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__retry_kind_live_lujs5xc25d"() IS 'live codes of roster RetryKind (81c5f5fc8ba40698944d57540929dee29893d3bf66a84aacfe8dc2be09d996e3)';

COMMENT ON FUNCTION "slice"."__retry_outcome_live_fdo5qezp4f"() IS 'live codes of roster RetryOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__retry_pausable_live_buioe34fit"() IS 'live codes of roster RetryPausable (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__retry_retry_why_live_p4et7ysqjo"() IS 'live codes of roster RetryRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__retry_root_kind_live_euautuyuhd"() IS 'live codes of roster RetryRootKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__review_child_kind_live_xb5v52t6gq"() IS 'live codes of roster ReviewChildKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__review_kind_live_3egbkjww5a"() IS 'live codes of roster ReviewKind (591ae590686ec68aa03e699030fe62fdeae06b893d263428aab7d66397d0f1fe)';

COMMENT ON FUNCTION "slice"."__review_outcome_live_svq4irpcsp"() IS 'live codes of roster ReviewOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__review_pausable_live_at7bdrj2is"() IS 'live codes of roster ReviewPausable (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__review_resource_live_bbskolaran"() IS 'live codes of roster ReviewResource (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__review_retry_why_live_sp7od4pwim"() IS 'live codes of roster ReviewRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__review_root_kind_live_vkjzjpusnp"() IS 'live codes of roster ReviewRootKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__sync_kind_live_mrzzgu2rqf"() IS 'live codes of roster SyncKind (b74579d3b64ecff081cab2731adb2464f839e99b2eed45d65b3c1547c74f2de1)';

COMMENT ON FUNCTION "slice"."__sync_outcome_live_7gndrvrenw"() IS 'live codes of roster SyncOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__sync_pausable_live_7gx4kdgs6e"() IS 'live codes of roster SyncPausable (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__sync_retry_why_live_t6r5ysh2pa"() IS 'live codes of roster SyncRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__sync_root_kind_live_vi4cdymudd"() IS 'live codes of roster SyncRootKind (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__writeback_kind_live_gxqp25qbem"() IS 'live codes of roster WritebackKind (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__writeback_outcome_live_haxkgy2wa4"() IS 'live codes of roster WritebackOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "slice"."__writeback_pausable_live_rwjxemvunq"() IS 'live codes of roster WritebackPausable (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "slice"."__writeback_retry_why_live_6vffrr6k2o"() IS 'live codes of roster WritebackRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "slice"."__writeback_root_kind_live_ifibfl2f7i"() IS 'live codes of roster WritebackRootKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON DOMAIN "slice"."__domain_vqpea4vif6" IS 'domain of definition 5090eaad4630876ceec14e387905c02c6c4e13ab608279af5d92e9768b82b3fa';

COMMENT ON DOMAIN "slice"."__domain_lcubkgychz" IS 'domain of definition 534b0f4210de076dc7b5630cf506ada65542c148f72f3566ce168a3c91f8b485';

COMMENT ON DOMAIN "slice"."__domain_4rhue24ldm" IS 'domain of definition 61283aac928bbb8d77b28ebcd8f7209b7bcd7ae09df73f712c3056eb0104d4dd';

COMMENT ON DOMAIN "slice"."__domain_l563s3hiz6" IS 'domain of definition 6ef55d9cedf170f93d76bee3ffafd4069bbfbca3c80b2a302ad11aee07ddd6a9';

COMMENT ON DOMAIN "slice"."__domain_k4n2uujlth" IS 'domain of definition 9c46bda996986f3f0057352b90eee7aa41d37cc4e2b3e8b198d7285b28c25746';

COMMENT ON DOMAIN "slice"."__domain_lgpvakza3v" IS 'domain of definition af3476971228ab8cc02d333832e2950fdb6be7763c3b6555181dda4229574c2b';

COMMENT ON DOMAIN "slice"."__text_o4zkxhedpj" IS 'text domain of definition c135b07609d23e41fcd62ac494cbafb78b95690f0bbcfd17b8c254e066453db2';

COMMENT ON DOMAIN "slice"."__param_nearest_topic_7dmsf5vwkw" IS 'pattern domain of parameter nearest.topic of definition e5a737fbf5a18e2d7a317a0e17b2e727f3b80431e147e29e2cf856b964c0f1d6';

COMMENT ON DOMAIN "slice"."__param_seen_learner_4y4v65tt7q" IS 'pattern domain of parameter seen.learner of definition e5a737fbf5a18e2d7a317a0e17b2e727f3b80431e147e29e2cf856b964c0f1d6';

COMMENT ON DOMAIN "slice_den"."__assign_assignment_input_mode_qgsuyzj2rf" IS 'roster AssignAssignmentInputMode';

COMMENT ON DOMAIN "slice_den"."__assign_decide_input_mode_uc225m6nfx" IS 'roster AssignDecideInputMode';

COMMENT ON DOMAIN "slice_den"."__assign_decide_output_stage_h6m76hjspn" IS 'roster AssignDecideOutputStage';

COMMENT ON DOMAIN "slice_den"."__assign_embed_input_mode_kmqv2n54cy" IS 'roster AssignEmbedInputMode';

COMMENT ON DOMAIN "slice_den"."__chain_chain_run_input_feed_tu7p4zezp4" IS 'roster ChainChainRunInputFeed';

COMMENT ON DOMAIN "slice_den"."__chain_ordered_input_feed_mnwz7hkicc" IS 'roster ChainOrderedInputFeed';

COMMENT ON DOMAIN "slice_den"."__chain_page_input_feed_3lfpnabckm" IS 'roster ChainPageInputFeed';

COMMENT ON DOMAIN "slice_den"."__chain_page_input_from_ljl7e7xtn7" IS 'roster ChainPageInputFrom';

COMMENT ON DOMAIN "slice_den"."__chain_page_output_next_xyyqk634nh" IS 'roster ChainPageOutputNext';

COMMENT ON TYPE "slice"."__delta_news_assign_admitted_yt2tyqblsh" IS 'delta of news of AssignAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_assign_admitted_kvkvfulkd5" IS 'delta of olds of AssignAdmitted';

COMMENT ON TYPE "slice"."__delta_news_assign_asked_c544frviea" IS 'delta of news of AssignAsked';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_finish_output_3bflmoxv6j" IS 'delta of news of AssignAssignmentFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_5fa3g3jm4h" IS 'delta of news of AssignAssignmentInput';

COMMENT ON TYPE "slice"."__delta_olds_assign_assignment_input_tdjdqy5yuj" IS 'delta of olds of AssignAssignmentInput';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_exclude_ojhq3rpft3" IS 'delta of news of AssignAssignmentInputExclude';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_lr52hmix4f" IS 'delta of news of AssignAssignmentInputModeNearest';

COMMENT ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_sfroisaxri" IS 'delta of olds of AssignAssignmentInputModeNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_mode_within_npy3642yh7" IS 'delta of news of AssignAssignmentInputModeWithin';

COMMENT ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_y6t6lv354a" IS 'delta of olds of AssignAssignmentInputModeWithin';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_near_oezrmiugal" IS 'delta of news of AssignAssignmentInputNear';

COMMENT ON TYPE "slice"."__delta_news_assign_claim_bt3g2v66u2" IS 'delta of news of AssignClaim';

COMMENT ON TYPE "slice"."__delta_olds_assign_claim_4pgjodpks3" IS 'delta of olds of AssignClaim';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_nbxu4us2ca" IS 'delta of news of AssignDecideInput';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_input_wwrbuzsl5o" IS 'delta of olds of AssignDecideInput';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_exclude_7ogtaupadm" IS 'delta of news of AssignDecideInputExclude';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_4hxhubkvfo" IS 'delta of news of AssignDecideInputModeNearest';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_ico35dohs4" IS 'delta of olds of AssignDecideInputModeNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_mode_within_mvgrmfzed2" IS 'delta of news of AssignDecideInputModeWithin';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_input_mode_within_dyvo2j6su7" IS 'delta of olds of AssignDecideInputModeWithin';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_ddtojqjcnv" IS 'delta of news of AssignDecideOutput';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_output_bbno44q3sq" IS 'delta of olds of AssignDecideOutput';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_stage_rest_j5am4nojsx" IS 'delta of news of AssignDecideOutputStageRest';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_eego36qjlj" IS 'delta of olds of AssignDecideOutputStageRest';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_stage_serve_6tdoghkgji" IS 'delta of news of AssignDecideOutputStageServe';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_kx5jkvl4bs" IS 'delta of olds of AssignDecideOutputStageServe';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_weighed_noajjbzt2v" IS 'delta of news of AssignDecideOutputWeighed';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_read_nearest_gnsugeopyy" IS 'delta of news of AssignDecideReadNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_read_seen_x6j47cwwzs" IS 'delta of news of AssignDecideReadSeen';

COMMENT ON TYPE "slice"."__delta_news_assign_done_u6nmondqsi" IS 'delta of news of AssignDone';

COMMENT ON TYPE "slice"."__delta_olds_assign_done_2eyeiio44w" IS 'delta of olds of AssignDone';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_j3kqwhszy5" IS 'delta of news of AssignEmbedInput';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_input_hyr232lw4x" IS 'delta of olds of AssignEmbedInput';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_exclude_5s2wzz3xhs" IS 'delta of news of AssignEmbedInputExclude';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_7wntdyrslp" IS 'delta of news of AssignEmbedInputModeNearest';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_lbs77lt6lk" IS 'delta of olds of AssignEmbedInputModeNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_mode_within_2ghmvjp7fl" IS 'delta of news of AssignEmbedInputModeWithin';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_input_mode_within_jdk2nedf5k" IS 'delta of olds of AssignEmbedInputModeWithin';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_near_jfzqyxzfqh" IS 'delta of news of AssignEmbedInputNear';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_output_wlljlqniui" IS 'delta of news of AssignEmbedOutput';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_output_mrelsxhtxw" IS 'delta of olds of AssignEmbedOutput';

COMMENT ON TYPE "slice"."__delta_news_assign_ended_uf4xugw7jj" IS 'delta of news of AssignEnded';

COMMENT ON TYPE "slice"."__delta_olds_assign_ended_hqjwlv3qft" IS 'delta of olds of AssignEnded';

COMMENT ON TYPE "slice"."__delta_news_assign_exhausted_aozbck4lfe" IS 'delta of news of AssignExhausted';

COMMENT ON TYPE "slice"."__delta_news_assign_failed_s564rvc4th" IS 'delta of news of AssignFailed';

COMMENT ON TYPE "slice"."__delta_olds_assign_failed_fnmk2yu44d" IS 'delta of olds of AssignFailed';

COMMENT ON TYPE "slice"."__delta_news_assign_fenced_btkwc6i7ct" IS 'delta of news of AssignFenced';

COMMENT ON TYPE "slice"."__delta_news_assign_finish_o5tbgmsu75" IS 'delta of news of AssignFinish';

COMMENT ON TYPE "slice"."__delta_news_assign_held_m4dmascy3w" IS 'delta of news of AssignHeld';

COMMENT ON TYPE "slice"."__delta_news_assign_refusal_4pwiockpdu" IS 'delta of news of AssignRefusal';

COMMENT ON TYPE "slice"."__delta_news_assign_result_5dvrxr4gvr" IS 'delta of news of AssignResult';

COMMENT ON TYPE "slice"."__delta_olds_assign_result_yz7oeef7ic" IS 'delta of olds of AssignResult';

COMMENT ON TYPE "slice"."__delta_news_assign_retry_faczmfk5t6" IS 'delta of news of AssignRetry';

COMMENT ON TYPE "slice"."__delta_news_assign_root_ngdfv2jhlh" IS 'delta of news of AssignRoot';

COMMENT ON TYPE "slice"."__delta_olds_assign_scope_skauzhwa2r" IS 'delta of olds of AssignScope';

COMMENT ON TYPE "slice"."__delta_news_assign_skipped_coikxmoaui" IS 'delta of news of AssignSkipped';

COMMENT ON TYPE "slice"."__delta_news_assign_start_step_4wrtp7onm5" IS 'delta of news of AssignStartStep';

COMMENT ON TYPE "slice"."__delta_news_assign_step_sdzxd4gofi" IS 'delta of news of AssignStep';

COMMENT ON TYPE "slice"."__delta_olds_assign_step_bfrspcpyly" IS 'delta of olds of AssignStep';

COMMENT ON TYPE "slice"."__delta_news_audit_j3lbavyqpv" IS 'delta of news of Audit';

COMMENT ON TYPE "slice"."__delta_news_chain_admitted_cximosn3bu" IS 'delta of news of ChainAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_chain_admitted_luztjr2jvf" IS 'delta of olds of ChainAdmitted';

COMMENT ON TYPE "slice"."__delta_news_chain_chain_run_finish_output_ocyagnqs35" IS 'delta of news of ChainChainRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_chain_chain_run_input_53cugezr2g" IS 'delta of news of ChainChainRunInput';

COMMENT ON TYPE "slice"."__delta_news_chain_claim_g36xoqbcw4" IS 'delta of news of ChainClaim';

COMMENT ON TYPE "slice"."__delta_olds_chain_claim_lqiicvcctn" IS 'delta of olds of ChainClaim';

COMMENT ON TYPE "slice"."__delta_news_chain_done_5uf4476m5l" IS 'delta of news of ChainDone';

COMMENT ON TYPE "slice"."__delta_olds_chain_done_egvn4xcu5n" IS 'delta of olds of ChainDone';

COMMENT ON TYPE "slice"."__delta_news_chain_ended_qktloefi4r" IS 'delta of news of ChainEnded';

COMMENT ON TYPE "slice"."__delta_olds_chain_ended_fbzqrh7rq5" IS 'delta of olds of ChainEnded';

COMMENT ON TYPE "slice"."__delta_news_chain_exhausted_iesq273sir" IS 'delta of news of ChainExhausted';

COMMENT ON TYPE "slice"."__delta_news_chain_failed_vtcbrv4gtc" IS 'delta of news of ChainFailed';

COMMENT ON TYPE "slice"."__delta_olds_chain_failed_5a5fb7g7wt" IS 'delta of olds of ChainFailed';

COMMENT ON TYPE "slice"."__delta_news_chain_fenced_uvm2q63e3r" IS 'delta of news of ChainFenced';

COMMENT ON TYPE "slice"."__delta_news_chain_finish_mrtwpoujes" IS 'delta of news of ChainFinish';

COMMENT ON TYPE "slice"."__delta_news_chain_held_bgnu4kffmy" IS 'delta of news of ChainHeld';

COMMENT ON TYPE "slice"."__delta_news_chain_next_bvplejpezq" IS 'delta of news of ChainNext';

COMMENT ON TYPE "slice"."__delta_news_chain_ordered_finish_output_af5xpix4hx" IS 'delta of news of ChainOrderedFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_chain_ordered_input_odyipw3aoy" IS 'delta of news of ChainOrderedInput';

COMMENT ON TYPE "slice"."__delta_news_chain_page_input_v6msttmp6h" IS 'delta of news of ChainPageInput';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_input_dngkjozqx5" IS 'delta of olds of ChainPageInput';

COMMENT ON TYPE "slice"."__delta_news_chain_page_input_from_after_tvi33xqt2w" IS 'delta of news of ChainPageInputFromAfter';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_input_from_after_xmwaxarn6z" IS 'delta of olds of ChainPageInputFromAfter';

COMMENT ON TYPE "slice"."__delta_news_chain_page_input_from_start_cgmbizmgjx" IS 'delta of news of ChainPageInputFromStart';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_input_from_start_eh755bjz6b" IS 'delta of olds of ChainPageInputFromStart';

COMMENT ON TYPE "slice"."__delta_news_chain_page_output_h4tlykzdjf" IS 'delta of news of ChainPageOutput';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_output_eyguwfmoaq" IS 'delta of olds of ChainPageOutput';

COMMENT ON TYPE "slice"."__delta_news_chain_page_output_next_last_t2ap7qvtzu" IS 'delta of news of ChainPageOutputNextLast';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_output_next_last_m6hn75emre" IS 'delta of olds of ChainPageOutputNextLast';

COMMENT ON TYPE "slice"."__delta_news_chain_page_output_next_next_yyocs54gmi" IS 'delta of news of ChainPageOutputNextNext';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_output_next_next_6zdoyv4acy" IS 'delta of olds of ChainPageOutputNextNext';

COMMENT ON TYPE "slice"."__delta_news_chain_page_read_earlier_edwnweedca" IS 'delta of news of ChainPageReadEarlier';

COMMENT ON TYPE "slice"."__delta_news_chain_page_read_tree_vd3qxdl27o" IS 'delta of news of ChainPageReadTree';

COMMENT ON TYPE "slice"."__delta_news_chain_page_read_weights_7moz2b5jlx" IS 'delta of news of ChainPageReadWeights';

COMMENT ON TYPE "slice"."__delta_news_chain_refusal_7upc447zmm" IS 'delta of news of ChainRefusal';

COMMENT ON TYPE "slice"."__delta_news_chain_result_g7ykuocfav" IS 'delta of news of ChainResult';

COMMENT ON TYPE "slice"."__delta_olds_chain_result_sonwow6evc" IS 'delta of olds of ChainResult';

COMMENT ON TYPE "slice"."__delta_news_chain_retry_5vi6plq6mu" IS 'delta of news of ChainRetry';

COMMENT ON TYPE "slice"."__delta_news_chain_root_3ewygjzpes" IS 'delta of news of ChainRoot';

COMMENT ON TYPE "slice"."__delta_olds_chain_scope_mlvbjo2rg7" IS 'delta of olds of ChainScope';

COMMENT ON TYPE "slice"."__delta_news_chain_skipped_eqy4tb2oxv" IS 'delta of news of ChainSkipped';

COMMENT ON TYPE "slice"."__delta_news_chain_start_step_wohok2vj5k" IS 'delta of news of ChainStartStep';

COMMENT ON TYPE "slice"."__delta_news_chain_step_bippkw4dla" IS 'delta of news of ChainStep';

COMMENT ON TYPE "slice"."__delta_olds_chain_step_e3zpzwhwwg" IS 'delta of olds of ChainStep';

COMMENT ON TYPE "slice"."__delta_news_clock_admitted_ubadcefygp" IS 'delta of news of ClockAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_clock_admitted_vehgbotd2f" IS 'delta of olds of ClockAdmitted';

COMMENT ON TYPE "slice"."__delta_news_clock_chime_input_psq6bb3pid" IS 'delta of news of ClockChimeInput';

COMMENT ON TYPE "slice"."__delta_olds_clock_chime_input_k24ky4apti" IS 'delta of olds of ClockChimeInput';

COMMENT ON TYPE "slice"."__delta_news_clock_chime_output_x4ml5hgzse" IS 'delta of news of ClockChimeOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_claim_phi6e2buhz" IS 'delta of news of ClockClaim';

COMMENT ON TYPE "slice"."__delta_olds_clock_claim_syqx3y7ev5" IS 'delta of olds of ClockClaim';

COMMENT ON TYPE "slice"."__delta_news_clock_close_input_enkvysze2z" IS 'delta of news of ClockCloseInput';

COMMENT ON TYPE "slice"."__delta_olds_clock_close_input_gkql2myrbl" IS 'delta of olds of ClockCloseInput';

COMMENT ON TYPE "slice"."__delta_news_clock_close_output_tetlxga2yc" IS 'delta of news of ClockCloseOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_done_e2te27b5la" IS 'delta of news of ClockDone';

COMMENT ON TYPE "slice"."__delta_olds_clock_done_rznncczf3u" IS 'delta of olds of ClockDone';

COMMENT ON TYPE "slice"."__delta_news_clock_ended_6kmvyx5hxt" IS 'delta of news of ClockEnded';

COMMENT ON TYPE "slice"."__delta_olds_clock_ended_gkgxjpni4y" IS 'delta of olds of ClockEnded';

COMMENT ON TYPE "slice"."__delta_news_clock_exhausted_slpbkons6c" IS 'delta of news of ClockExhausted';

COMMENT ON TYPE "slice"."__delta_news_clock_failed_rz5f5rbjho" IS 'delta of news of ClockFailed';

COMMENT ON TYPE "slice"."__delta_olds_clock_failed_72hqqwh2re" IS 'delta of olds of ClockFailed';

COMMENT ON TYPE "slice"."__delta_news_clock_fenced_rb3j3xrbmo" IS 'delta of news of ClockFenced';

COMMENT ON TYPE "slice"."__delta_news_clock_finish_l3d4fhcie5" IS 'delta of news of ClockFinish';

COMMENT ON TYPE "slice"."__delta_news_clock_held_as2iht7vax" IS 'delta of news of ClockHeld';

COMMENT ON TYPE "slice"."__delta_news_clock_hourly_finish_output_qzgumggcik" IS 'delta of news of ClockHourlyFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_hourly_input_zg4zf3xewt" IS 'delta of news of ClockHourlyInput';

COMMENT ON TYPE "slice"."__delta_news_clock_hourly_key_nwdhfxlhjl" IS 'delta of news of ClockHourlyKey';

COMMENT ON TYPE "slice"."__delta_news_clock_rechime_finish_output_rssg2yxys5" IS 'delta of news of ClockRechimeFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_rechime_input_thxkkd4rcn" IS 'delta of news of ClockRechimeInput';

COMMENT ON TYPE "slice"."__delta_news_clock_rechime_key_2qsmekmsxu" IS 'delta of news of ClockRechimeKey';

COMMENT ON TYPE "slice"."__delta_news_clock_refusal_ftc7g2cfma" IS 'delta of news of ClockRefusal';

COMMENT ON TYPE "slice"."__delta_news_clock_result_dqf5lredmq" IS 'delta of news of ClockResult';

COMMENT ON TYPE "slice"."__delta_olds_clock_result_upjoetlma7" IS 'delta of olds of ClockResult';

COMMENT ON TYPE "slice"."__delta_news_clock_retry_mtz53ivmue" IS 'delta of news of ClockRetry';

COMMENT ON TYPE "slice"."__delta_news_clock_root_ydsssgtjkw" IS 'delta of news of ClockRoot';

COMMENT ON TYPE "slice"."__delta_olds_clock_scope_ma2qbyapwa" IS 'delta of olds of ClockScope';

COMMENT ON TYPE "slice"."__delta_news_clock_sitting_finish_output_5bdhpwkbnq" IS 'delta of news of ClockSittingFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_sitting_input_roz2u6szbr" IS 'delta of news of ClockSittingInput';

COMMENT ON TYPE "slice"."__delta_news_clock_skipped_tpva5qt7at" IS 'delta of news of ClockSkipped';

COMMENT ON TYPE "slice"."__delta_news_clock_start_step_lqta5knr6b" IS 'delta of news of ClockStartStep';

COMMENT ON TYPE "slice"."__delta_news_clock_step_quq55mdykm" IS 'delta of news of ClockStep';

COMMENT ON TYPE "slice"."__delta_olds_clock_step_btgejzjss6" IS 'delta of olds of ClockStep';

COMMENT ON TYPE "slice"."__delta_news_fan_admitted_5tysawsfxs" IS 'delta of news of FanAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_fan_admitted_y5exbtajt3" IS 'delta of olds of FanAdmitted';

COMMENT ON TYPE "slice"."__delta_news_fan_batch_finish_output_cui454k3pg" IS 'delta of news of FanBatchFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_batch_input_77hhaartfn" IS 'delta of news of FanBatchInput';

COMMENT ON TYPE "slice"."__delta_news_fan_claim_ktpdxveage" IS 'delta of news of FanClaim';

COMMENT ON TYPE "slice"."__delta_olds_fan_claim_vvrp427iri" IS 'delta of olds of FanClaim';

COMMENT ON TYPE "slice"."__delta_news_fan_done_2bz7dobqm4" IS 'delta of news of FanDone';

COMMENT ON TYPE "slice"."__delta_olds_fan_done_a4h6ng7bzo" IS 'delta of olds of FanDone';

COMMENT ON TYPE "slice"."__delta_news_fan_dust_input_hpzya72poe" IS 'delta of news of FanDustInput';

COMMENT ON TYPE "slice"."__delta_olds_fan_dust_input_pby7r74oye" IS 'delta of olds of FanDustInput';

COMMENT ON TYPE "slice"."__delta_news_fan_dust_output_d3jf2w7znh" IS 'delta of news of FanDustOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_ended_jyshel5iiy" IS 'delta of news of FanEnded';

COMMENT ON TYPE "slice"."__delta_olds_fan_ended_cceed6fape" IS 'delta of olds of FanEnded';

COMMENT ON TYPE "slice"."__delta_news_fan_exclusive_key_rf7t6riokp" IS 'delta of news of FanExclusiveKey';

COMMENT ON TYPE "slice"."__delta_news_fan_exhausted_kyxjl3d3zy" IS 'delta of news of FanExhausted';

COMMENT ON TYPE "slice"."__delta_news_fan_failed_hrx5jlyqd6" IS 'delta of news of FanFailed';

COMMENT ON TYPE "slice"."__delta_olds_fan_failed_uurfy4pfec" IS 'delta of olds of FanFailed';

COMMENT ON TYPE "slice"."__delta_news_fan_fan_run_finish_output_nnrvkhwqg3" IS 'delta of news of FanFanRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_fan_run_input_xpswhwlmhi" IS 'delta of news of FanFanRunInput';

COMMENT ON TYPE "slice"."__delta_news_fan_fenced_xjxiossv6t" IS 'delta of news of FanFenced';

COMMENT ON TYPE "slice"."__delta_news_fan_finish_yjhjjb3ken" IS 'delta of news of FanFinish';

COMMENT ON TYPE "slice"."__delta_news_fan_held_qiyjvxkssn" IS 'delta of news of FanHeld';

COMMENT ON TYPE "slice"."__delta_olds_fan_held_5e4t3bfhar" IS 'delta of olds of FanHeld';

COMMENT ON TYPE "slice"."__delta_news_fan_hold_3dfibkyse5" IS 'delta of news of FanHold';

COMMENT ON TYPE "slice"."__delta_news_fan_mop_input_v5byxjrjkd" IS 'delta of news of FanMopInput';

COMMENT ON TYPE "slice"."__delta_olds_fan_mop_input_4tfqxjqd5l" IS 'delta of olds of FanMopInput';

COMMENT ON TYPE "slice"."__delta_news_fan_mop_output_t4nwljzbmt" IS 'delta of news of FanMopOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_refusal_hrrowazzxy" IS 'delta of news of FanRefusal';

COMMENT ON TYPE "slice"."__delta_news_fan_result_dzr6qqjytf" IS 'delta of news of FanResult';

COMMENT ON TYPE "slice"."__delta_olds_fan_result_7l2wmkvbzv" IS 'delta of olds of FanResult';

COMMENT ON TYPE "slice"."__delta_news_fan_retry_lpgchweh6g" IS 'delta of news of FanRetry';

COMMENT ON TYPE "slice"."__delta_news_fan_root_5ff5unmdca" IS 'delta of news of FanRoot';

COMMENT ON TYPE "slice"."__delta_olds_fan_scope_dpi2m2v7c5" IS 'delta of olds of FanScope';

COMMENT ON TYPE "slice"."__delta_news_fan_skipped_6b2zfg5msk" IS 'delta of news of FanSkipped';

COMMENT ON TYPE "slice"."__delta_news_fan_square_input_w4cnlifkgm" IS 'delta of news of FanSquareInput';

COMMENT ON TYPE "slice"."__delta_olds_fan_square_input_d5j4jqmepg" IS 'delta of olds of FanSquareInput';

COMMENT ON TYPE "slice"."__delta_news_fan_square_output_y3z7s6mjzu" IS 'delta of news of FanSquareOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_start_scope_l2wecbln6g" IS 'delta of news of FanStartScope';

COMMENT ON TYPE "slice"."__delta_news_fan_start_step_a3m57wlkky" IS 'delta of news of FanStartStep';

COMMENT ON TYPE "slice"."__delta_news_fan_step_7l42dpipig" IS 'delta of news of FanStep';

COMMENT ON TYPE "slice"."__delta_olds_fan_step_khiej5he7n" IS 'delta of olds of FanStep';

COMMENT ON TYPE "slice"."__delta_news_fan_sweep_finish_output_knkd53vurv" IS 'delta of news of FanSweepFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_sweep_input_zdaxbgy4dd" IS 'delta of news of FanSweepInput';

COMMENT ON TYPE "slice"."__delta_news_fan_wanted_finish_output_bljuzrarcc" IS 'delta of news of FanWantedFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_wanted_input_4f4womxuy6" IS 'delta of news of FanWantedInput';

COMMENT ON TYPE "slice"."__delta_news_fan_wanted_key_qwd77k2tti" IS 'delta of news of FanWantedKey';

COMMENT ON TYPE "slice"."__delta_news_fan_within_d7fj2vcimf" IS 'delta of news of FanWithin';

COMMENT ON TYPE "slice"."__delta_olds_fan_within_bmkvlc5hnv" IS 'delta of olds of FanWithin';

COMMENT ON TYPE "slice"."__delta_news_retry_admitted_iro2tud4n4" IS 'delta of news of RetryAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_retry_admitted_od76mjrhqu" IS 'delta of olds of RetryAdmitted';

COMMENT ON TYPE "slice"."__delta_news_retry_brittle_input_iucd6tme65" IS 'delta of news of RetryBrittleInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_brittle_input_4hslohfyji" IS 'delta of olds of RetryBrittleInput';

COMMENT ON TYPE "slice"."__delta_news_retry_brittle_output_tzzjdekfdq" IS 'delta of news of RetryBrittleOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_claim_ym4uefe4nq" IS 'delta of news of RetryClaim';

COMMENT ON TYPE "slice"."__delta_olds_retry_claim_slzfps7cli" IS 'delta of olds of RetryClaim';

COMMENT ON TYPE "slice"."__delta_news_retry_done_7f63ha5cwl" IS 'delta of news of RetryDone';

COMMENT ON TYPE "slice"."__delta_olds_retry_done_btm3ekwr5j" IS 'delta of olds of RetryDone';

COMMENT ON TYPE "slice"."__delta_news_retry_ended_ob2hst466e" IS 'delta of news of RetryEnded';

COMMENT ON TYPE "slice"."__delta_olds_retry_ended_roemhi67hk" IS 'delta of olds of RetryEnded';

COMMENT ON TYPE "slice"."__delta_news_retry_exhausted_zxtfnsevg2" IS 'delta of news of RetryExhausted';

COMMENT ON TYPE "slice"."__delta_news_retry_failed_2txwjq4fr4" IS 'delta of news of RetryFailed';

COMMENT ON TYPE "slice"."__delta_olds_retry_failed_tmbctbdvdh" IS 'delta of olds of RetryFailed';

COMMENT ON TYPE "slice"."__delta_news_retry_fenced_el2slmmaqc" IS 'delta of news of RetryFenced';

COMMENT ON TYPE "slice"."__delta_news_retry_finish_tb3omu7oeo" IS 'delta of news of RetryFinish';

COMMENT ON TYPE "slice"."__delta_news_retry_held_x2oelrekvh" IS 'delta of news of RetryHeld';

COMMENT ON TYPE "slice"."__delta_news_retry_ladders_finish_output_bifo4il7dw" IS 'delta of news of RetryLaddersFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_ladders_input_bjaseluh7d" IS 'delta of news of RetryLaddersInput';

COMMENT ON TYPE "slice"."__delta_news_retry_patient_input_qey5osk6an" IS 'delta of news of RetryPatientInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_patient_input_cjpqzjs4oe" IS 'delta of olds of RetryPatientInput';

COMMENT ON TYPE "slice"."__delta_news_retry_patient_output_xhuoo7uasu" IS 'delta of news of RetryPatientOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_polite_input_4dfowgps7a" IS 'delta of news of RetryPoliteInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_polite_input_2owywurl5p" IS 'delta of olds of RetryPoliteInput';

COMMENT ON TYPE "slice"."__delta_news_retry_polite_output_zd7rea3kmg" IS 'delta of news of RetryPoliteOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_refusal_wxh2z7bfd3" IS 'delta of news of RetryRefusal';

COMMENT ON TYPE "slice"."__delta_news_retry_result_fb5kmjbjoj" IS 'delta of news of RetryResult';

COMMENT ON TYPE "slice"."__delta_olds_retry_result_e2ulmeeh43" IS 'delta of olds of RetryResult';

COMMENT ON TYPE "slice"."__delta_news_retry_retry_te7isrsxax" IS 'delta of news of RetryRetry';

COMMENT ON TYPE "slice"."__delta_news_retry_root_qn4q35cs73" IS 'delta of news of RetryRoot';

COMMENT ON TYPE "slice"."__delta_olds_retry_scope_bl372atuxo" IS 'delta of olds of RetryScope';

COMMENT ON TYPE "slice"."__delta_news_retry_skipped_enkg3okapb" IS 'delta of news of RetrySkipped';

COMMENT ON TYPE "slice"."__delta_news_retry_start_step_u4xlpnicv3" IS 'delta of news of RetryStartStep';

COMMENT ON TYPE "slice"."__delta_news_retry_steadfast_input_7ed3iecpx2" IS 'delta of news of RetrySteadfastInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_steadfast_input_ao6dpx62iu" IS 'delta of olds of RetrySteadfastInput';

COMMENT ON TYPE "slice"."__delta_news_retry_steadfast_output_cgjgwjtcev" IS 'delta of news of RetrySteadfastOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_step_l25a7zaxhx" IS 'delta of news of RetryStep';

COMMENT ON TYPE "slice"."__delta_olds_retry_step_u5hpuxz3xd" IS 'delta of olds of RetryStep';

COMMENT ON TYPE "slice"."__delta_news_retry_throttled_finish_output_p6rciduign" IS 'delta of news of RetryThrottledFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_throttled_input_kuesubyfek" IS 'delta of news of RetryThrottledInput';

COMMENT ON TYPE "slice"."__delta_news_retry_unhurried_finish_output_sxsiey2tq6" IS 'delta of news of RetryUnhurriedFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_unhurried_input_lhxbjhagpx" IS 'delta of news of RetryUnhurriedInput';

COMMENT ON TYPE "slice"."__delta_news_review_admitted_6qnyvuqsla" IS 'delta of news of ReviewAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_review_admitted_yvofsukxgr" IS 'delta of olds of ReviewAdmitted';

COMMENT ON TYPE "slice"."__delta_news_review_analyze_input_jcn3au6uvx" IS 'delta of news of ReviewAnalyzeInput';

COMMENT ON TYPE "slice"."__delta_olds_review_analyze_input_7hh6dgytuw" IS 'delta of olds of ReviewAnalyzeInput';

COMMENT ON TYPE "slice"."__delta_news_review_analyze_output_n7eolyvykk" IS 'delta of news of ReviewAnalyzeOutput';

COMMENT ON TYPE "slice"."__delta_news_review_claim_xy3drspi3a" IS 'delta of news of ReviewClaim';

COMMENT ON TYPE "slice"."__delta_olds_review_claim_mugkt7wz5n" IS 'delta of olds of ReviewClaim';

COMMENT ON TYPE "slice"."__delta_news_review_done_bmsqyhrf4b" IS 'delta of news of ReviewDone';

COMMENT ON TYPE "slice"."__delta_olds_review_done_aiftrnmoin" IS 'delta of olds of ReviewDone';

COMMENT ON TYPE "slice"."__delta_news_review_ended_xsmx6vfizo" IS 'delta of news of ReviewEnded';

COMMENT ON TYPE "slice"."__delta_olds_review_ended_cdoms36tue" IS 'delta of olds of ReviewEnded';

COMMENT ON TYPE "slice"."__delta_news_review_exhausted_qp4ejm2kz4" IS 'delta of news of ReviewExhausted';

COMMENT ON TYPE "slice"."__delta_news_review_failed_ugq26d2bjo" IS 'delta of news of ReviewFailed';

COMMENT ON TYPE "slice"."__delta_olds_review_failed_n23qgthmsy" IS 'delta of olds of ReviewFailed';

COMMENT ON TYPE "slice"."__delta_news_review_fenced_f2kdkszqnd" IS 'delta of news of ReviewFenced';

COMMENT ON TYPE "slice"."__delta_news_review_finish_4n2trevjme" IS 'delta of news of ReviewFinish';

COMMENT ON TYPE "slice"."__delta_news_review_gather_input_gtfm7nztqx" IS 'delta of news of ReviewGatherInput';

COMMENT ON TYPE "slice"."__delta_olds_review_gather_input_wjlehop6b2" IS 'delta of olds of ReviewGatherInput';

COMMENT ON TYPE "slice"."__delta_news_review_gather_input_sizes_vimmliiy2j" IS 'delta of news of ReviewGatherInputSizes';

COMMENT ON TYPE "slice"."__delta_news_review_gather_output_65awdbe736" IS 'delta of news of ReviewGatherOutput';

COMMENT ON TYPE "slice"."__delta_olds_review_gather_output_jhiu7raqlc" IS 'delta of olds of ReviewGatherOutput';

COMMENT ON TYPE "slice"."__delta_news_review_held_nbloahnpds" IS 'delta of news of ReviewHeld';

COMMENT ON TYPE "slice"."__delta_olds_review_held_n2dmf7vlrr" IS 'delta of olds of ReviewHeld';

COMMENT ON TYPE "slice"."__delta_news_review_hold_2m62tnphbr" IS 'delta of news of ReviewHold';

COMMENT ON TYPE "slice"."__delta_news_review_questions_finish_output_6ohy4pigig" IS 'delta of news of ReviewQuestionsFinishOutput';

COMMENT ON TYPE "slice"."__delta_olds_review_questions_finish_output_7ko2etx2hw" IS 'delta of olds of ReviewQuestionsFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_review_questions_input_qz5xjqgz3l" IS 'delta of news of ReviewQuestionsInput';

COMMENT ON TYPE "slice"."__delta_olds_review_questions_input_ya4oczh2nb" IS 'delta of olds of ReviewQuestionsInput';

COMMENT ON TYPE "slice"."__delta_news_review_refusal_s5dlb45yvu" IS 'delta of news of ReviewRefusal';

COMMENT ON TYPE "slice"."__delta_news_review_result_m4ppykzypt" IS 'delta of news of ReviewResult';

COMMENT ON TYPE "slice"."__delta_olds_review_result_h4umv2nvgg" IS 'delta of olds of ReviewResult';

COMMENT ON TYPE "slice"."__delta_news_review_retry_cor5rhdy7m" IS 'delta of news of ReviewRetry';

COMMENT ON TYPE "slice"."__delta_news_review_review_run_finish_output_pqz4fcc3v3" IS 'delta of news of ReviewReviewRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_review_review_run_input_25mz4jsnl6" IS 'delta of news of ReviewReviewRunInput';

COMMENT ON TYPE "slice"."__delta_olds_review_review_run_input_r7lwozdoju" IS 'delta of olds of ReviewReviewRunInput';

COMMENT ON TYPE "slice"."__delta_news_review_review_run_input_sizes_fmzmis7ina" IS 'delta of news of ReviewReviewRunInputSizes';

COMMENT ON TYPE "slice"."__delta_news_review_root_c3pk3ohrf6" IS 'delta of news of ReviewRoot';

COMMENT ON TYPE "slice"."__delta_news_review_save_input_zgy4caunbk" IS 'delta of news of ReviewSaveInput';

COMMENT ON TYPE "slice"."__delta_olds_review_save_input_3fniwbhphm" IS 'delta of olds of ReviewSaveInput';

COMMENT ON TYPE "slice"."__delta_news_review_save_output_7xyk6cjwei" IS 'delta of news of ReviewSaveOutput';

COMMENT ON TYPE "slice"."__delta_news_review_saved_mxbo3c3kb5" IS 'delta of news of ReviewSaved';

COMMENT ON TYPE "slice"."__delta_olds_review_scope_dd32cv7psk" IS 'delta of olds of ReviewScope';

COMMENT ON TYPE "slice"."__delta_news_review_skipped_22ilo3cm7m" IS 'delta of news of ReviewSkipped';

COMMENT ON TYPE "slice"."__delta_news_review_split_qltjylzzbn" IS 'delta of news of ReviewSplit';

COMMENT ON TYPE "slice"."__delta_news_review_start_scope_6w7lxj5zkj" IS 'delta of news of ReviewStartScope';

COMMENT ON TYPE "slice"."__delta_news_review_start_step_2akcf3bypn" IS 'delta of news of ReviewStartStep';

COMMENT ON TYPE "slice"."__delta_news_review_step_lqc2puosyf" IS 'delta of news of ReviewStep';

COMMENT ON TYPE "slice"."__delta_olds_review_step_jduqkczjy5" IS 'delta of olds of ReviewStep';

COMMENT ON TYPE "slice"."__delta_news_review_within_pdgn2qawez" IS 'delta of news of ReviewWithin';

COMMENT ON TYPE "slice"."__delta_olds_review_within_jmjyz7dfbk" IS 'delta of olds of ReviewWithin';

COMMENT ON TYPE "slice"."__delta_news_sync_admitted_clnzw4i4lg" IS 'delta of news of SyncAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_sync_admitted_jur4gmczmt" IS 'delta of olds of SyncAdmitted';

COMMENT ON TYPE "slice"."__delta_news_sync_build_input_iu6hwdwr57" IS 'delta of news of SyncBuildInput';

COMMENT ON TYPE "slice"."__delta_olds_sync_build_input_67n6jn4igd" IS 'delta of olds of SyncBuildInput';

COMMENT ON TYPE "slice"."__delta_news_sync_build_output_qsowmodo2m" IS 'delta of news of SyncBuildOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_claim_pic4dyg55f" IS 'delta of news of SyncClaim';

COMMENT ON TYPE "slice"."__delta_olds_sync_claim_cfupt455xf" IS 'delta of olds of SyncClaim';

COMMENT ON TYPE "slice"."__delta_news_sync_copy_input_2raotoujvf" IS 'delta of news of SyncCopyInput';

COMMENT ON TYPE "slice"."__delta_olds_sync_copy_input_imec4uuyda" IS 'delta of olds of SyncCopyInput';

COMMENT ON TYPE "slice"."__delta_news_sync_copy_output_odaoznwefz" IS 'delta of news of SyncCopyOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_done_yif2ripblh" IS 'delta of news of SyncDone';

COMMENT ON TYPE "slice"."__delta_olds_sync_done_5v724d465t" IS 'delta of olds of SyncDone';

COMMENT ON TYPE "slice"."__delta_news_sync_ended_sd2sl4spn2" IS 'delta of news of SyncEnded';

COMMENT ON TYPE "slice"."__delta_olds_sync_ended_yan22qfglp" IS 'delta of olds of SyncEnded';

COMMENT ON TYPE "slice"."__delta_news_sync_exclusive_key_wrjtuuz7cr" IS 'delta of news of SyncExclusiveKey';

COMMENT ON TYPE "slice"."__delta_news_sync_exhausted_2tte5k4mkw" IS 'delta of news of SyncExhausted';

COMMENT ON TYPE "slice"."__delta_news_sync_failed_uu6apy5wym" IS 'delta of news of SyncFailed';

COMMENT ON TYPE "slice"."__delta_olds_sync_failed_64zycaaapi" IS 'delta of olds of SyncFailed';

COMMENT ON TYPE "slice"."__delta_news_sync_fenced_tuop67kueh" IS 'delta of news of SyncFenced';

COMMENT ON TYPE "slice"."__delta_news_sync_finish_sa2m2l2ygs" IS 'delta of news of SyncFinish';

COMMENT ON TYPE "slice"."__delta_news_sync_gold_finish_output_lay6ygzpsf" IS 'delta of news of SyncGoldFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_gold_input_3zlomfgb36" IS 'delta of news of SyncGoldInput';

COMMENT ON TYPE "slice"."__delta_news_sync_held_yhqi3dntdd" IS 'delta of news of SyncHeld';

COMMENT ON TYPE "slice"."__delta_news_sync_refusal_rfksmdj64l" IS 'delta of news of SyncRefusal';

COMMENT ON TYPE "slice"."__delta_news_sync_result_4v2kvle7ex" IS 'delta of news of SyncResult';

COMMENT ON TYPE "slice"."__delta_olds_sync_result_c4xdixzuvp" IS 'delta of olds of SyncResult';

COMMENT ON TYPE "slice"."__delta_news_sync_retry_7dvfm4vsa3" IS 'delta of news of SyncRetry';

COMMENT ON TYPE "slice"."__delta_news_sync_root_yujxnfaoaj" IS 'delta of news of SyncRoot';

COMMENT ON TYPE "slice"."__delta_olds_sync_scope_pubv6zmopj" IS 'delta of olds of SyncScope';

COMMENT ON TYPE "slice"."__delta_news_sync_skipped_564htcf26i" IS 'delta of news of SyncSkipped';

COMMENT ON TYPE "slice"."__delta_news_sync_start_step_7xfycv3khs" IS 'delta of news of SyncStartStep';

COMMENT ON TYPE "slice"."__delta_news_sync_step_kevnsohsa3" IS 'delta of news of SyncStep';

COMMENT ON TYPE "slice"."__delta_olds_sync_step_w2yz7vhnjf" IS 'delta of olds of SyncStep';

COMMENT ON TYPE "slice"."__delta_news_sync_sync_run_finish_output_tam24bygfd" IS 'delta of news of SyncSyncRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_sync_run_input_nizjgz5ccu" IS 'delta of news of SyncSyncRunInput';

COMMENT ON TYPE "slice"."__delta_news_writeback_admitted_lit7s4ymij" IS 'delta of news of WritebackAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_writeback_admitted_2gktbvjdk5" IS 'delta of olds of WritebackAdmitted';

COMMENT ON TYPE "slice"."__delta_news_writeback_claim_54hyzaihrn" IS 'delta of news of WritebackClaim';

COMMENT ON TYPE "slice"."__delta_olds_writeback_claim_auav33bs2u" IS 'delta of olds of WritebackClaim';

COMMENT ON TYPE "slice"."__delta_news_writeback_deliver_input_k6gwy234dr" IS 'delta of news of WritebackDeliverInput';

COMMENT ON TYPE "slice"."__delta_olds_writeback_deliver_input_shsgxnsqfl" IS 'delta of olds of WritebackDeliverInput';

COMMENT ON TYPE "slice"."__delta_news_writeback_deliver_output_zvz3gdrcdv" IS 'delta of news of WritebackDeliverOutput';

COMMENT ON TYPE "slice"."__delta_news_writeback_done_cbrynurqwz" IS 'delta of news of WritebackDone';

COMMENT ON TYPE "slice"."__delta_olds_writeback_done_2wd3wjorui" IS 'delta of olds of WritebackDone';

COMMENT ON TYPE "slice"."__delta_news_writeback_ended_dsasyexcor" IS 'delta of news of WritebackEnded';

COMMENT ON TYPE "slice"."__delta_olds_writeback_ended_kjwq4hdx46" IS 'delta of olds of WritebackEnded';

COMMENT ON TYPE "slice"."__delta_news_writeback_exhausted_socugxyiac" IS 'delta of news of WritebackExhausted';

COMMENT ON TYPE "slice"."__delta_news_writeback_failed_vwwr5uwg52" IS 'delta of news of WritebackFailed';

COMMENT ON TYPE "slice"."__delta_olds_writeback_failed_aeaveovcbd" IS 'delta of olds of WritebackFailed';

COMMENT ON TYPE "slice"."__delta_news_writeback_fenced_tb7xb4u2xg" IS 'delta of news of WritebackFenced';

COMMENT ON TYPE "slice"."__delta_news_writeback_finish_65isa2oypw" IS 'delta of news of WritebackFinish';

COMMENT ON TYPE "slice"."__delta_news_writeback_held_peez7ed4bk" IS 'delta of news of WritebackHeld';

COMMENT ON TYPE "slice"."__delta_news_writeback_refusal_pruoehgosw" IS 'delta of news of WritebackRefusal';

COMMENT ON TYPE "slice"."__delta_news_writeback_result_weziux3r2a" IS 'delta of news of WritebackResult';

COMMENT ON TYPE "slice"."__delta_olds_writeback_result_gyenmxwulq" IS 'delta of olds of WritebackResult';

COMMENT ON TYPE "slice"."__delta_news_writeback_retry_phmkw6akfr" IS 'delta of news of WritebackRetry';

COMMENT ON TYPE "slice"."__delta_news_writeback_root_q5trquwimo" IS 'delta of news of WritebackRoot';

COMMENT ON TYPE "slice"."__delta_olds_writeback_scope_lgrzaxw547" IS 'delta of olds of WritebackScope';

COMMENT ON TYPE "slice"."__delta_news_writeback_skipped_4dsceriehf" IS 'delta of news of WritebackSkipped';

COMMENT ON TYPE "slice"."__delta_news_writeback_start_step_buyhgpiwjj" IS 'delta of news of WritebackStartStep';

COMMENT ON TYPE "slice"."__delta_news_writeback_step_rk7tj65z3t" IS 'delta of news of WritebackStep';

COMMENT ON TYPE "slice"."__delta_olds_writeback_step_n63zhd23gr" IS 'delta of olds of WritebackStep';

COMMENT ON TYPE "slice"."__delta_news_writeback_writeback_finish_output_d2oybs7jx2" IS 'delta of news of WritebackWritebackFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_writeback_writeback_input_st5334ndnn" IS 'delta of news of WritebackWritebackInput';

COMMENT ON TYPE "slice"."__judge_netted_assign_root_bnx5ng6je2" IS 'the netted deltas of AssignRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_chain_root_pvet3gjevp" IS 'the netted deltas of ChainRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_clock_hourly_key_4mykzj67qr" IS 'the netted deltas of ClockHourlyKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_clock_rechime_key_v3it7ga3hg" IS 'the netted deltas of ClockRechimeKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_clock_root_ublvn7gadp" IS 'the netted deltas of ClockRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_claim_2brjshtvgv" IS 'the netted deltas of FanClaim its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_ended_dsiwdpmskf" IS 'the netted deltas of FanEnded its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_held_fgdmqoh3fh" IS 'the netted deltas of FanHeld its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_hold_nhfjq43kmi" IS 'the netted deltas of FanHold its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_root_hke7x76a3y" IS 'the netted deltas of FanRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_wanted_key_2sc6z5ckk5" IS 'the netted deltas of FanWantedKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_retry_root_x6kkgwxtra" IS 'the netted deltas of RetryRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_claim_246kodphka" IS 'the netted deltas of ReviewClaim its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_ended_oxtch3d7cg" IS 'the netted deltas of ReviewEnded its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_held_gnlmft65h6" IS 'the netted deltas of ReviewHeld its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_hold_sp3dcnfi63" IS 'the netted deltas of ReviewHold its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_root_dtwbc33hcr" IS 'the netted deltas of ReviewRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_sync_root_cmubhdzdl7" IS 'the netted deltas of SyncRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_writeback_root_fgaezjjh4v" IS 'the netted deltas of WritebackRoot its netting returns to the one rule judge part that reads them';
