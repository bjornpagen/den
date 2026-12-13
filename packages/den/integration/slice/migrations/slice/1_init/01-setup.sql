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

CREATE FUNCTION "slice"."__row_satmyic4tj"("p1" "pg_catalog"."text") RETURNS boolean
LANGUAGE plpgsql IMMUTABLE PARALLEL SAFE SET search_path = "pg_catalog", "pg_temp"
AS $$
BEGIN
  RETURN CASE WHEN "pg_catalog"."octet_length"($1::"pg_catalog"."text") > 178956971 THEN "pg_catalog"."octet_length"($1::"pg_catalog"."text") = "pg_catalog"."char_length"($1::"pg_catalog"."text") ELSE NOT $1::"pg_catalog"."text" ~ '[^\x01-\u02ff]'::"pg_catalog"."text" OR "pg_catalog"."is_normalized"($1::"pg_catalog"."text", 'NFC'::"pg_catalog"."text") END;
END
$$;

REVOKE ALL ON FUNCTION "slice"."__row_satmyic4tj"("pg_catalog"."text") FROM PUBLIC;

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

CREATE TYPE "slice"."__delta_news_assign_admitted_c4dfjbguc6" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_admitted_c4dfjbguc6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_admitted_lm63skbz6x" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_admitted_lm63skbz6x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_asked_c645onm26k" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_asked_c645onm26k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_finish_output_qkr55ymqdk" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_finish_output_qkr55ymqdk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_4gafpuyyut" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_4gafpuyyut" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_ng3bcupea2" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_ng3bcupea2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_exclude_d3gycweaxp" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_exclude_d3gycweaxp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_do4p427ph6" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_do4p427ph6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_y4eqwdfqwj" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_y4eqwdfqwj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_mode_within_dlnxnklzf6" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_mode_within_dlnxnklzf6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_4v5zyxs5ml" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_4v5zyxs5ml" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_assignment_input_near_rczjrmqsnn" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_assignment_input_near_rczjrmqsnn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_claim_4mfg4vcro2" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_claim_4mfg4vcro2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_claim_bewdxnnh57" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_claim_bewdxnnh57" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_ptmvaaesfg" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_ptmvaaesfg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_7znqxzmqf4" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_7znqxzmqf4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_exclude_44errrn7bc" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_exclude_44errrn7bc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_as25lqukqh" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_as25lqukqh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_dio5isol3j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_dio5isol3j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_input_mode_within_xywf5onjpj" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_input_mode_within_xywf5onjpj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_input_mode_within_6pzdyqmi7i" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_input_mode_within_6pzdyqmi7i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_fdbvpxynaj" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_fdbvpxynaj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_kem2iq44dr" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_kem2iq44dr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_stage_rest_ispsahsyis" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_stage_rest_ispsahsyis" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_ko5xrfb2rq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_ko5xrfb2rq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_stage_serve_3uxigpbsdh" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_stage_serve_3uxigpbsdh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_syugmp556y" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_syugmp556y" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_output_weighed_7eycipdwfa" AS ("distance" double precision, "ordinal" bigint, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "passed" boolean, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_output_weighed_7eycipdwfa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_read_nearest_66bffivq4w" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_read_nearest_66bffivq4w" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_decide_read_seen_ekbxqxg4en" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_decide_read_seen_ekbxqxg4en" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_done_iobd66ogd4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_done_iobd66ogd4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_done_ta5l7g32sy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_done_ta5l7g32sy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_kjo3vreaor" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_kjo3vreaor" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_n2nha75hix" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_n2nha75hix" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_exclude_h22roxhcso" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_exclude_h22roxhcso" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_l7x2djcgre" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_l7x2djcgre" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_mbogfb3anq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_mbogfb3anq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_mode_within_bwvk3hamp3" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_mode_within_bwvk3hamp3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_input_mode_within_cyfdytxfrp" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_input_mode_within_cyfdytxfrp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_input_near_yppjmrsezx" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_input_near_yppjmrsezx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_embed_output_f3t2j7ehad" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_embed_output_f3t2j7ehad" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_embed_output_xfsv5ix27r" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_embed_output_xfsv5ix27r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_ended_klfydv2hyb" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_ended_klfydv2hyb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_ended_gbi5jhk4cn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_ended_gbi5jhk4cn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_exhausted_xqw3iuqcce" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_exhausted_xqw3iuqcce" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_failed_ajdckhftez" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_failed_ajdckhftez" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_failed_cxayqgvdfr" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_failed_cxayqgvdfr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_fenced_rrx5wrxshl" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_fenced_rrx5wrxshl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_finish_cjxdj4zfay" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_finish_cjxdj4zfay" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_held_tky4wvqd75" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_held_tky4wvqd75" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_refusal_m4o6vs4cj3" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_refusal_m4o6vs4cj3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_result_edhd6g3nmp" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_result_edhd6g3nmp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_result_zmvar4vt2n" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_result_zmvar4vt2n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_retry_dyilsqasls" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_retry_dyilsqasls" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_root_t7j4u7ks5x" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_root_t7j4u7ks5x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_scope_bls2ognx3f" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_scope_bls2ognx3f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_skipped_n7j4hj56sh" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_skipped_n7j4hj56sh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_start_step_7njxhymvzm" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_start_step_7njxhymvzm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_assign_step_xwpamtba5j" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_assign_step_xwpamtba5j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_assign_step_frkkbbv6dv" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_assign_step_frkkbbv6dv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_audit_3wfru23jea" AS ("note" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_audit_3wfru23jea" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_admitted_rrvy5adwcn" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_admitted_rrvy5adwcn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_admitted_44xd2bcerx" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_admitted_44xd2bcerx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_chain_run_finish_output_u7bvczvgri" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_chain_run_finish_output_u7bvczvgri" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_chain_run_input_em2hbqmrjr" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_chain_run_input_em2hbqmrjr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_claim_pypnhig43m" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_claim_pypnhig43m" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_claim_c6jcbyj5dg" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_claim_c6jcbyj5dg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_done_dbnrjdp77v" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_done_dbnrjdp77v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_done_zrnlsszp2j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_done_zrnlsszp2j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ended_r3ztlw7bok" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ended_r3ztlw7bok" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_ended_jpsfzjvwh2" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_ended_jpsfzjvwh2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_exhausted_ngnvufy5un" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_exhausted_ngnvufy5un" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_failed_42oh3vglaw" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_failed_42oh3vglaw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_failed_slzbdgfs2v" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_failed_slzbdgfs2v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_fenced_rgnevukmjz" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_fenced_rgnevukmjz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_finish_phgv3gn2gq" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_finish_phgv3gn2gq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_held_tx5hqnithj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_held_tx5hqnithj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_next_hmlyomn7sw" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_next_hmlyomn7sw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ordered_finish_output_4ddfmeyx5q" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ordered_finish_output_4ddfmeyx5q" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_ordered_input_ewx63wtkrz" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_ordered_input_ewx63wtkrz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_m2muxx55yx" AS ("feed" smallint, "from" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_m2muxx55yx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_lj23ngt5mu" AS ("feed" smallint, "from" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_lj23ngt5mu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_from_after_vqljgqgheq" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_from_after_vqljgqgheq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_from_after_nxcxbol4sv" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_from_after_nxcxbol4sv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_input_from_start_fufib57loq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_input_from_start_fufib57loq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_input_from_start_cyww4ercnx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_input_from_start_cyww4ercnx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_4bdchrlwlw" AS ("earlier" bigint, "items" bigint, "next" smallint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_4bdchrlwlw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_ci3dlrynov" AS ("earlier" bigint, "items" bigint, "next" smallint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_ci3dlrynov" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_next_last_7eifiz63ku" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_next_last_7eifiz63ku" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_next_last_wrbklvigc4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_next_last_wrbklvigc4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_output_next_next_2uicmklhz6" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_output_next_next_2uicmklhz6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_page_output_next_next_bd4phdiu4n" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_page_output_next_next_bd4phdiu4n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_earlier_y6oiddgsej" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_earlier_y6oiddgsej" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_tree_ykoyyvoupa" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_tree_ykoyyvoupa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_page_read_weights_l5k6d2pjd3" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_page_read_weights_l5k6d2pjd3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_refusal_hi7gcvjylr" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_refusal_hi7gcvjylr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_result_luo6a2oihs" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_result_luo6a2oihs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_result_hkun33vhtd" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_result_hkun33vhtd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_retry_3abnx4v6fy" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_retry_3abnx4v6fy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_root_7bxbztsri7" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_root_7bxbztsri7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_scope_w2ilar4xwh" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_scope_w2ilar4xwh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_skipped_25ka42ff4z" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_skipped_25ka42ff4z" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_start_step_t57cjscj5g" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_start_step_t57cjscj5g" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_chain_step_2iylm7zq6s" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_chain_step_2iylm7zq6s" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_chain_step_i3idwxhkip" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_chain_step_i3idwxhkip" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_admitted_2hucbqqo42" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_admitted_2hucbqqo42" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_admitted_myk4zfngkn" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_admitted_myk4zfngkn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_chime_input_mzhimzpfq4" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_chime_input_mzhimzpfq4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_chime_input_3jainaxrre" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_chime_input_3jainaxrre" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_chime_output_opeq3fy4n5" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_chime_output_opeq3fy4n5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_claim_yvi4wbiibz" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_claim_yvi4wbiibz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_claim_ghvxhde7ka" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_claim_ghvxhde7ka" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_close_input_p6dnlyqgt5" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_close_input_p6dnlyqgt5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_close_input_ng5v2czq6c" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_close_input_ng5v2czq6c" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_close_output_z52hb7325f" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_close_output_z52hb7325f" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_done_up7psdvujq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_done_up7psdvujq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_done_75hjfguy7h" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_done_75hjfguy7h" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_ended_36soyku2nx" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_ended_36soyku2nx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_ended_2nu2vinsfr" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_ended_2nu2vinsfr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_exhausted_msoa7rpfxa" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_exhausted_msoa7rpfxa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_failed_v727qaqdw5" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_failed_v727qaqdw5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_failed_nz3p7llvdo" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_failed_nz3p7llvdo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_fenced_mh2vd5bt6i" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_fenced_mh2vd5bt6i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_finish_hvmykx4tbc" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_finish_hvmykx4tbc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_held_zpxxowbhme" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_held_zpxxowbhme" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_finish_output_x4intbhwze" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_finish_output_x4intbhwze" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_input_ljkpbzsrrf" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_input_ljkpbzsrrf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_hourly_key_j4kgcvhjzt" AS ("at" bigint, "member" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "member_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_hourly_key_j4kgcvhjzt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_rechime_finish_output_stjkiugwfr" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_rechime_finish_output_stjkiugwfr" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_rechime_input_oqw3sozx3d" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_rechime_input_oqw3sozx3d" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_rechime_key_enscrvz7uw" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "bell_digest" "pg_catalog"."bytea", "hour" bigint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_rechime_key_enscrvz7uw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_refusal_z2fe4v2am5" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_refusal_z2fe4v2am5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_result_bdnjdboefc" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_result_bdnjdboefc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_result_fjw6b4d4ew" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_result_fjw6b4d4ew" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_retry_q2jmwqgasc" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_retry_q2jmwqgasc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_root_oxdfa4i26p" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_root_oxdfa4i26p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_scope_st4vzlz6by" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_scope_st4vzlz6by" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_sitting_finish_output_3v4d2q6nak" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_sitting_finish_output_3v4d2q6nak" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_sitting_input_pgy4kduuio" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_sitting_input_pgy4kduuio" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_skipped_42khatdjvh" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_skipped_42khatdjvh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_start_step_r34n7fx2f6" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_start_step_r34n7fx2f6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_clock_step_4gwd7qmt72" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_clock_step_4gwd7qmt72" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_clock_step_zo66p52bei" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_clock_step_zo66p52bei" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_admitted_b4oaxnfjkm" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_admitted_b4oaxnfjkm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_admitted_uoh7zs74e2" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_admitted_uoh7zs74e2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_batch_finish_output_oew4yds76t" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_batch_finish_output_oew4yds76t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_batch_input_amto4opkis" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_batch_input_amto4opkis" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_claim_wr2kmji463" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_claim_wr2kmji463" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_claim_4wk6d35qnl" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_claim_4wk6d35qnl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_done_cseklf26r7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_done_cseklf26r7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_done_aqyi7prv2z" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_done_aqyi7prv2z" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_dust_input_bbiuev34by" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_dust_input_bbiuev34by" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_dust_input_ajrb5bbkys" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_dust_input_ajrb5bbkys" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_dust_output_j5oykp47am" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_dust_output_j5oykp47am" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_ended_zxz5ob4tl4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_ended_zxz5ob4tl4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_ended_zazf27zbgf" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_ended_zazf27zbgf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_exclusive_key_24eonf7g6b" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_exclusive_key_24eonf7g6b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_exhausted_6n2fraaxoi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_exhausted_6n2fraaxoi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_failed_nf5kqfs6xx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_failed_nf5kqfs6xx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_failed_rkmsffseri" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_failed_rkmsffseri" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fan_run_finish_output_myyhc2cf3u" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fan_run_finish_output_myyhc2cf3u" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fan_run_input_nekpkc6pu4" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fan_run_input_nekpkc6pu4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_fenced_hck6g2fnbu" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_fenced_hck6g2fnbu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_finish_nhzo7fva73" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_finish_nhzo7fva73" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_held_y6x2utozne" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_held_y6x2utozne" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_held_ldqeqgfeqk" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_held_ldqeqgfeqk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_hold_ou2zf2y6dp" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_hold_ou2zf2y6dp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_mop_input_tby6d2hetf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_mop_input_tby6d2hetf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_mop_input_arud5gbxrn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_mop_input_arud5gbxrn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_mop_output_rgrs6k4zd2" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_mop_output_rgrs6k4zd2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_refusal_pvhklks4r5" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_refusal_pvhklks4r5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_result_ez2o7fkb4s" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_result_ez2o7fkb4s" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_result_t34ao3277b" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_result_t34ao3277b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_retry_4etcnsjavn" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_retry_4etcnsjavn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_root_hqrwrud6si" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_root_hqrwrud6si" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_scope_wbhw5qqpmm" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_scope_wbhw5qqpmm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_skipped_ymis5x5ccy" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_skipped_ymis5x5ccy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_input_2aa5a5kprv" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_input_2aa5a5kprv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_square_input_qnn6a7dhsk" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_square_input_qnn6a7dhsk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_output_a256t27qxk" AS ("root" "pg_catalog"."bytea", "square" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_output_a256t27qxk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_square_read_weights_4z7eysv6zw" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_square_read_weights_4z7eysv6zw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_start_scope_hjnfmgauar" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_start_scope_hjnfmgauar" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_start_step_be6tz2q3le" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_start_step_be6tz2q3le" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_step_vuqxfgjgoj" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_step_vuqxfgjgoj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_step_4ot52pweyf" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_step_4ot52pweyf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_sweep_finish_output_edocobxy5j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_sweep_finish_output_edocobxy5j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_sweep_input_ll2fpfo7az" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_sweep_input_ll2fpfo7az" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_finish_output_fwil4ywdxs" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_finish_output_fwil4ywdxs" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_input_qemhc6c7pe" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_input_qemhc6c7pe" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_wanted_key_s6a2hngttj" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "batch_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_wanted_key_s6a2hngttj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_fan_within_sit22b5roc" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_fan_within_sit22b5roc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_fan_within_7bvx5a5hrz" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_fan_within_7bvx5a5hrz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_admitted_2r4qcre55d" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_admitted_2r4qcre55d" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_admitted_ydeo4ogmum" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_admitted_ydeo4ogmum" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_brittle_input_etcir7wy4x" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_brittle_input_etcir7wy4x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_brittle_input_owltylq2mv" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_brittle_input_owltylq2mv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_brittle_output_udyrko5qvg" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_brittle_output_udyrko5qvg" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_claim_vpijkrohl4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_claim_vpijkrohl4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_claim_54zkmygscc" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_claim_54zkmygscc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_done_ub6jzgrcbd" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_done_ub6jzgrcbd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_done_sjjuono3fx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_done_sjjuono3fx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ended_v4loaozvve" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ended_v4loaozvve" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_ended_ww75yxmm3g" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_ended_ww75yxmm3g" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_exhausted_mzjgpv7nh2" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_exhausted_mzjgpv7nh2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_failed_42oqwkbnik" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_failed_42oqwkbnik" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_failed_gfnxy4wnfz" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_failed_gfnxy4wnfz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_fenced_xx2xytqxan" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_fenced_xx2xytqxan" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_finish_iyuwrtundh" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_finish_iyuwrtundh" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_held_ena53ei5a5" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_held_ena53ei5a5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ladders_finish_output_xtpvycrz7t" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ladders_finish_output_xtpvycrz7t" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_ladders_input_5rh7oygug2" AS ("brittle" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "steadfast" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_ladders_input_5rh7oygug2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_patient_input_r25wh4j5yf" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_patient_input_r25wh4j5yf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_patient_input_q4wwpolkeo" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_patient_input_q4wwpolkeo" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_patient_output_2a3spofyxy" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_patient_output_2a3spofyxy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_polite_input_gr4v4r7oji" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_polite_input_gr4v4r7oji" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_polite_input_fcjlvvasri" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_polite_input_fcjlvvasri" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_polite_output_7estsh75lz" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_polite_output_7estsh75lz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_refusal_gwwa6kxyis" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_refusal_gwwa6kxyis" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_result_g3bpev7edm" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_result_g3bpev7edm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_result_vj34tv6pn5" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_result_vj34tv6pn5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_retry_wefjzthcsn" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_retry_wefjzthcsn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_root_ivv4rtjedt" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_root_ivv4rtjedt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_scope_fangwogss2" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_scope_fangwogss2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_skipped_knnk237cgd" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_skipped_knnk237cgd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_start_step_ri7ifw2tc6" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_start_step_ri7ifw2tc6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_steadfast_input_osqo4ui57j" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_steadfast_input_osqo4ui57j" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_steadfast_input_iz4dqdmu52" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_steadfast_input_iz4dqdmu52" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_steadfast_output_f2vklp7byn" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_steadfast_output_f2vklp7byn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_step_aso3flwbrc" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_step_aso3flwbrc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_retry_step_aicjqblq44" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_retry_step_aicjqblq44" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_throttled_finish_output_g22oiwwocx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_throttled_finish_output_g22oiwwocx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_throttled_input_uoxyftlqly" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_throttled_input_uoxyftlqly" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_unhurried_finish_output_ubzyopzodk" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_unhurried_finish_output_ubzyopzodk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_retry_unhurried_input_b5zkdolg3x" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_retry_unhurried_input_b5zkdolg3x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_admitted_lnz4kpmwhy" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_admitted_lnz4kpmwhy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_admitted_vx6hon673x" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_admitted_vx6hon673x" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_analyze_input_y7iav4g6qt" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_analyze_input_y7iav4g6qt" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_analyze_input_3jqyfydcyc" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_analyze_input_3jqyfydcyc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_analyze_output_qfhv7gfpom" AS ("root" "pg_catalog"."bytea", "score" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_analyze_output_qfhv7gfpom" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_claim_xjniu3blet" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_claim_xjniu3blet" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_claim_j3rdlhxaxx" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_claim_j3rdlhxaxx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_done_ffbthugaz6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_done_ffbthugaz6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_done_67gvljtlmi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_done_67gvljtlmi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_ended_l2jil5zluu" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_ended_l2jil5zluu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_ended_p5qy3cfc6r" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_ended_p5qy3cfc6r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_exhausted_gymtmxcvr4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_exhausted_gymtmxcvr4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_failed_fgtfyla64p" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_failed_fgtfyla64p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_failed_s6rsq4q67b" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_failed_s6rsq4q67b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_fenced_e3rp3zfe4p" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_fenced_e3rp3zfe4p" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_finish_l5owjx5swl" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_finish_l5owjx5swl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_input_4yfr4o56ps" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_input_4yfr4o56ps" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_gather_input_ce5jqrqu55" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_gather_input_ce5jqrqu55" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_input_sizes_cjqpak6ocv" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_input_sizes_cjqpak6ocv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_gather_output_qr7j55disw" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_gather_output_qr7j55disw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_gather_output_p6bryvwjta" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_gather_output_p6bryvwjta" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_held_7q2jz54zvl" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_held_7q2jz54zvl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_held_agk5g64kiw" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_held_agk5g64kiw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_hold_vk5ooam5jk" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_hold_vk5ooam5jk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_questions_finish_output_zu3f5tugok" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_questions_finish_output_zu3f5tugok" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_questions_finish_output_kxmx7pj4ps" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_questions_finish_output_kxmx7pj4ps" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_questions_input_6vy3ums2vj" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_questions_input_6vy3ums2vj" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_questions_input_tnowa7rpf2" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_questions_input_tnowa7rpf2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_refusal_bmnqrg644i" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_refusal_bmnqrg644i" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_result_4db6w24hno" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_result_4db6w24hno" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_result_ca2ulcf3cp" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_result_ca2ulcf3cp" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_retry_v4c7567cvz" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_retry_v4c7567cvz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_finish_output_y5o45vsi7u" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_finish_output_y5o45vsi7u" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_input_fxut5eicui" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_input_fxut5eicui" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_review_run_input_eo6mr6ndl7" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_review_run_input_eo6mr6ndl7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_review_run_input_sizes_sxziu7r2h6" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_review_run_input_sizes_sxziu7r2h6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_root_jiavh7jzk3" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_root_jiavh7jzk3" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_save_input_xwk6g3vaa5" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_save_input_xwk6g3vaa5" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_save_input_vvwgrmkqo4" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_review_save_input_vvwgrmkqo4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_save_output_3k7j3pefov" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_save_output_3k7j3pefov" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_saved_rkmjbooenw" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_saved_rkmjbooenw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_scope_hlfpz75gpw" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_scope_hlfpz75gpw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_skipped_ioyisl5qut" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_skipped_ioyisl5qut" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_split_37bdolj32k" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_split_37bdolj32k" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_start_scope_tod6ls453r" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_start_scope_tod6ls453r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_start_step_d4y4otd2kc" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_start_step_d4y4otd2kc" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_step_7jixsgxfhf" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_step_7jixsgxfhf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_step_k5t64jjvc7" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_step_k5t64jjvc7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_review_within_lee3ctuhph" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_review_within_lee3ctuhph" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_review_within_cqwcssdkff" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_review_within_cqwcssdkff" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_admitted_grcoqrbv75" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_admitted_grcoqrbv75" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_admitted_gs6wqk65om" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_admitted_gs6wqk65om" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_build_input_jktwwydjcl" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_build_input_jktwwydjcl" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_build_input_se34a4shyi" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_build_input_se34a4shyi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_build_output_yywac4ab7c" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_build_output_yywac4ab7c" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_claim_ywls4mvnjn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_claim_ywls4mvnjn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_claim_hfhsfn6muf" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_claim_hfhsfn6muf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_copy_input_juq7gm5bha" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_copy_input_juq7gm5bha" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_copy_input_zgx6v3eiuz" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_copy_input_zgx6v3eiuz" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_copy_output_t6qvw3amfe" AS ("root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_copy_output_t6qvw3amfe" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_done_d7gjjhgd4b" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_done_d7gjjhgd4b" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_done_wqmstlsjx6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_done_wqmstlsjx6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_ended_2nng7d2lwa" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_ended_2nng7d2lwa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_ended_ks6tnxk5va" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_ended_ks6tnxk5va" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_exclusive_key_qhos3pjkh7" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_exclusive_key_qhos3pjkh7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_exhausted_cptvfiljxx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_exhausted_cptvfiljxx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_failed_uttmsyw6wy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_failed_uttmsyw6wy" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_failed_eg5mxlvaza" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_failed_eg5mxlvaza" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_fenced_tmn2v7tvgn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_fenced_tmn2v7tvgn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_finish_ruuamsgfqa" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_finish_ruuamsgfqa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_gold_finish_output_zsmzwxbyal" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_gold_finish_output_zsmzwxbyal" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_gold_input_d4vbzh4t4q" AS ("build" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_gold_input_d4vbzh4t4q" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_held_v7lpmmksfu" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_held_v7lpmmksfu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_refusal_d2qznxxln7" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_refusal_d2qznxxln7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_result_43uktvzdyb" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_result_43uktvzdyb" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_result_5urmpup2ph" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_result_5urmpup2ph" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_retry_3yexdhv7bq" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_retry_3yexdhv7bq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_root_pjndnbdx5y" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_root_pjndnbdx5y" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_scope_n7rrhbzsx4" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_scope_n7rrhbzsx4" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_skipped_lok6apz3vi" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_skipped_lok6apz3vi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_start_step_p5tv7d6st2" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_start_step_p5tv7d6st2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_step_lb4wfwpy2h" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_step_lb4wfwpy2h" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_sync_step_cbthlm2naa" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_sync_step_cbthlm2naa" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_sync_run_finish_output_aop2fmik32" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_sync_run_finish_output_aop2fmik32" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_sync_sync_run_input_rhmqbyjo5r" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_sync_sync_run_input_rhmqbyjo5r" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_admitted_jrpg4nwjgi" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_admitted_jrpg4nwjgi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_admitted_dilblcfahm" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_admitted_dilblcfahm" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_claim_zoui2sjmit" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_claim_zoui2sjmit" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_claim_fs4k4bflde" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_claim_fs4k4bflde" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_deliver_input_p4etqddona" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_deliver_input_p4etqddona" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_deliver_input_fsfrofjpkd" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_deliver_input_fsfrofjpkd" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_deliver_output_3c2czidcxk" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_deliver_output_3c2czidcxk" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_done_wo56vzgmw6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_done_wo56vzgmw6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_done_wlulnr7324" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_done_wlulnr7324" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_ended_u3p66ea42n" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_ended_u3p66ea42n" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_ended_76xo5oaqok" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_ended_76xo5oaqok" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_exhausted_yhmwftxom7" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_exhausted_yhmwftxom7" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_failed_glqaeplued" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_failed_glqaeplued" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_failed_4neh4visql" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_failed_4neh4visql" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_fenced_d2woqkjrre" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_fenced_d2woqkjrre" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_finish_antcpsoui2" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_finish_antcpsoui2" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_held_w3nc7hd6ti" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_held_w3nc7hd6ti" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_refusal_t7jmcubep6" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_refusal_t7jmcubep6" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_result_7ks25m44bw" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_result_7ks25m44bw" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_result_grscblhhpq" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_result_grscblhhpq" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_retry_j5fyqzlr7v" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_retry_j5fyqzlr7v" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_root_vbopcoxkcv" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_root_vbopcoxkcv" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_scope_ltuoqtiwsn" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_scope_ltuoqtiwsn" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_skipped_7zw24yiuod" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_skipped_7zw24yiuod" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_start_step_3yc35pcxlu" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_start_step_3yc35pcxlu" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_step_25aayx75gf" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_step_25aayx75gf" FROM PUBLIC;

CREATE TYPE "slice"."__delta_olds_writeback_step_5rc52wudgi" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "slice"."__delta_olds_writeback_step_5rc52wudgi" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_writeback_finish_output_s6aexvbrdx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_writeback_finish_output_s6aexvbrdx" FROM PUBLIC;

CREATE TYPE "slice"."__delta_news_writeback_writeback_input_cwicfar7u7" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "slice"."__delta_news_writeback_writeback_input_cwicfar7u7" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_assign_root_i7oxhtnnvj" AS ("__delta_news_assign_root_t7j4u7ks5x" "slice"."__delta_news_assign_root_t7j4u7ks5x"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_assign_root_i7oxhtnnvj" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_chain_root_h7xyzydquu" AS ("__delta_news_chain_root_7bxbztsri7" "slice"."__delta_news_chain_root_7bxbztsri7"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_chain_root_h7xyzydquu" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_clock_hourly_key_kosjkqw5qc" AS ("__delta_news_clock_hourly_key_j4kgcvhjzt" "slice"."__delta_news_clock_hourly_key_j4kgcvhjzt"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_clock_hourly_key_kosjkqw5qc" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_clock_rechime_key_lt7gtnimm4" AS ("__delta_news_clock_rechime_key_enscrvz7uw" "slice"."__delta_news_clock_rechime_key_enscrvz7uw"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_clock_rechime_key_lt7gtnimm4" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_clock_root_xegwpye6h4" AS ("__delta_news_clock_root_oxdfa4i26p" "slice"."__delta_news_clock_root_oxdfa4i26p"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_clock_root_xegwpye6h4" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_claim_zoq6we2ibd" AS ("__delta_news_fan_claim_wr2kmji463" "slice"."__delta_news_fan_claim_wr2kmji463"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_claim_zoq6we2ibd" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_ended_mg7w7r6gtx" AS ("__delta_olds_fan_ended_zazf27zbgf" "slice"."__delta_olds_fan_ended_zazf27zbgf"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_ended_mg7w7r6gtx" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_held_dng7grobhr" AS ("__delta_olds_fan_held_ldqeqgfeqk" "slice"."__delta_olds_fan_held_ldqeqgfeqk"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_held_dng7grobhr" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_hold_cm44tf6r74" AS ("__delta_news_fan_hold_ou2zf2y6dp" "slice"."__delta_news_fan_hold_ou2zf2y6dp"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_hold_cm44tf6r74" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_root_4tk5k5ulb2" AS ("__delta_news_fan_root_hqrwrud6si" "slice"."__delta_news_fan_root_hqrwrud6si"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_root_4tk5k5ulb2" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_fan_wanted_key_2ud3k7prfe" AS ("__delta_news_fan_wanted_key_s6a2hngttj" "slice"."__delta_news_fan_wanted_key_s6a2hngttj"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_fan_wanted_key_2ud3k7prfe" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_retry_root_k2xb7xwq2c" AS ("__delta_news_retry_root_ivv4rtjedt" "slice"."__delta_news_retry_root_ivv4rtjedt"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_retry_root_k2xb7xwq2c" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_claim_igzs37fhw4" AS ("__delta_news_review_claim_xjniu3blet" "slice"."__delta_news_review_claim_xjniu3blet"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_claim_igzs37fhw4" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_ended_24f7jkr3nk" AS ("__delta_olds_review_ended_p5qy3cfc6r" "slice"."__delta_olds_review_ended_p5qy3cfc6r"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_ended_24f7jkr3nk" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_held_d7wlx4fdh5" AS ("__delta_olds_review_held_agk5g64kiw" "slice"."__delta_olds_review_held_agk5g64kiw"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_held_d7wlx4fdh5" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_hold_2jkx46b7ib" AS ("__delta_news_review_hold_vk5ooam5jk" "slice"."__delta_news_review_hold_vk5ooam5jk"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_hold_2jkx46b7ib" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_review_root_gcwdyabzrb" AS ("__delta_news_review_root_jiavh7jzk3" "slice"."__delta_news_review_root_jiavh7jzk3"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_review_root_gcwdyabzrb" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_sync_root_mbggjistsi" AS ("__delta_news_sync_root_pjndnbdx5y" "slice"."__delta_news_sync_root_pjndnbdx5y"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_sync_root_mbggjistsi" FROM PUBLIC;

CREATE TYPE "slice"."__judge_netted_writeback_root_my5dzmkspw" AS ("__delta_news_writeback_root_vbopcoxkcv" "slice"."__delta_news_writeback_root_vbopcoxkcv"[]);

REVOKE ALL ON TYPE "slice"."__judge_netted_writeback_root_my5dzmkspw" FROM PUBLIC;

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
  "taken" "pg_catalog"."text";
BEGIN
  FOR "at" IN 1 .. "pg_catalog"."cardinality"("ids") LOOP "taken" := CASE WHEN ("exclusive")["at"] THEN "pg_catalog"."pg_advisory_xact_lock"(("ids")["at"]) ELSE "pg_catalog"."pg_advisory_xact_lock_shared"(("ids")["at"]) END::"pg_catalog"."text"; END LOOP;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__borrow"(bigint[], boolean[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__borrow_escalating"("ids" bigint[], "exclusive" boolean[], "reserve" bigint, "bulk" bigint[]) RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'NO_GATHER(r4@r2) JOIN_ORDER(r8@r7 r9@r7) HASH_JOIN(r9@r7) NO_GATHER(r6) NO_GATHER(r7) NO_GATHER(r10)'
AS $$
DECLARE
  "taken_id" bigint;
  "taken_exclusive" boolean;
  "taken_ids" bigint[];
  "taken_modes" boolean[];
  "taken_place" bigint;
BEGIN
  "taken_ids" := '{}'::bigint[];
  "taken_modes" := '{}'::boolean[];
  FOR "taken_id", "taken_exclusive", "taken_place" IN WITH "r1"("c1", "c2", "c3", "c4") AS (SELECT ("ids")["r3"."c3"], ("exclusive")["r3"."c3"], "r3"."c3", ("ids")["r3"."c3"] & (-281474976710656)::bigint FROM "pg_catalog"."generate_subscripts"("ids", 1) AS "r3"("c3")), "r2"("c4", "c6", "c7", "c8") AS (SELECT "r4"."c4", "r4"."c6", "r4"."c7", ("r4"."c5" + 1::bigint) * "pg_catalog"."sum"(CASE WHEN "r4"."c7" THEN 1::bigint ELSE 0::bigint END) OVER () <= "pg_catalog"."current_setting"('max_locks_per_transaction'::"pg_catalog"."text")::integer - "reserve" - COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_held'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '0'::"pg_catalog"."text")::integer - "pg_catalog"."sum"(CASE WHEN "r4"."c7" THEN 0::bigint ELSE "r4"."c5" END) OVER () FROM (SELECT "r5"."c4", "pg_catalog"."count"(*), "pg_catalog"."min"("r5"."c3"), "r5"."c4" = ANY ("bulk") AND NOT "r5"."c4" = ANY (COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_shared_kinds'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '{}'::"pg_catalog"."text")::bigint[]) FROM "r1" AS "r5" GROUP BY "r5"."c4") AS "r4"("c4", "c5", "c6", "c7")) SELECT DISTINCT "r6"."c1", "r6"."c2", "r6"."c3" FROM (SELECT "r7"."c1", "r7"."c2", "r7"."c3" FROM (SELECT "r8"."c1", "r8"."c2", "r8"."c3" FROM "r1" AS "r8" JOIN "r2" AS "r9" ON "r9"."c4" = "r8"."c4" WHERE NOT "r9"."c7" OR "r9"."c8" OFFSET 0) AS "r7"("c1", "c2", "c3") UNION ALL SELECT "r10"."c1", "r10"."c2", "r10"."c3" FROM (SELECT "r11"."c4", NOT "r11"."c8", "r11"."c6" FROM "r2" AS "r11" WHERE "r11"."c7" OFFSET 0) AS "r10"("c1", "c2", "c3")) AS "r6"("c1", "c2", "c3") ORDER BY "r6"."c3", "r6"."c1" LOOP PERFORM CASE WHEN "taken_exclusive" THEN "pg_catalog"."pg_advisory_xact_lock"("taken_id") ELSE "pg_catalog"."pg_advisory_xact_lock_shared"("taken_id") END; "taken_ids" := "taken_ids" || "taken_id"; "taken_modes" := "taken_modes" || "taken_exclusive"; END LOOP;
  PERFORM "pg_catalog"."set_config"('grizzle.__borrow_held'::"pg_catalog"."text", (COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_held'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '0'::"pg_catalog"."text")::integer + "pg_catalog"."cardinality"("taken_ids"))::"pg_catalog"."text", true), "pg_catalog"."set_config"('grizzle.__borrow_shared_kinds'::"pg_catalog"."text", (COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_shared_kinds'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '{}'::"pg_catalog"."text")::bigint[] || ARRAY(SELECT ("taken_ids")["r12"."c1"] FROM "pg_catalog"."generate_subscripts"("taken_ids", 1) AS "r12"("c1") WHERE NOT ("taken_modes")["r12"."c1"] AND ("taken_ids")["r12"."c1"] = ("taken_ids")["r12"."c1"] & (-281474976710656)::bigint ORDER BY "r12"."c1"))::"pg_catalog"."text", true);
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__borrow_escalating"(bigint[], boolean[], bigint, bigint[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__snapshot_guard"("fingerprint" "pg_catalog"."text") RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'SEQ_SCAN(r2@r1) NO_GATHER(r2@r1)'
AS $$
DECLARE
  "verdict" "pg_catalog"."text";
BEGIN
  "verdict" := COALESCE((SELECT "r1"."c1" FROM (SELECT CASE WHEN NOT "r2"."complete" THEN 'migrating'::"pg_catalog"."text" WHEN "r2"."target" = "pg_catalog"."decode"("fingerprint", 'hex'::"pg_catalog"."text") THEN 'admitted'::"pg_catalog"."text" ELSE 'migrated'::"pg_catalog"."text" END FROM "slice"."__ledger_head" AS "r2" OFFSET 0) AS "r1"("c1")), 'migrated'::"pg_catalog"."text");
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
  IF NOT EXISTS (SELECT 1 FROM "pg_catalog"."pg_get_loaded_modules"() AS "r1"("c1", "c2", "c3") WHERE "r1"."c1" = 'pg_plan_advice'::"pg_catalog"."text") THEN RAISE EXCEPTION 'pg_plan_advice is not loaded in this session: a superuser loads it for the database (ALTER DATABASE ... SET session_preload_libraries = ''pg_plan_advice'') or for the server (shared_preload_libraries = ''pg_plan_advice'')' USING ERRCODE = '55Z04'::"pg_catalog"."text"; END IF;
  "begun" := (SELECT ("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "r2"."c11") * 1000000::numeric)::bigint FROM "pg_catalog"."pg_stat_get_activity"("pg_catalog"."pg_backend_pid"()) AS "r2"("c1", "c2", "c3", "c4", "c5", "c6", "c7", "c8", "c9", "c10", "c11"));
  INSERT INTO "slice"."__sessions" AS "r3" ("__pid", "__started", "__secret") VALUES ("pg_catalog"."pg_backend_pid"(), "begun", "pg_catalog"."gen_random_uuid"()) ON CONFLICT ("__pid") DO UPDATE SET "__started" = EXCLUDED."__started", "__secret" = EXCLUDED."__secret" WHERE "r3"."__started" <> EXCLUDED."__started" RETURNING "r3"."__secret" INTO "sealed";
  IF "pg_catalog"."num_nulls"("sealed") = 1 THEN RAISE EXCEPTION 'a session is sealed once: this one is sealed already' USING ERRCODE = '55Z05'::"pg_catalog"."text"; END IF;
  RETURN "sealed";
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__seal_session"() FROM PUBLIC;

CREATE OR REPLACE FUNCTION "slice"."__truncate_guard"() RETURNS "pg_catalog"."trigger"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
BEGIN
  RAISE EXCEPTION 'a TRUNCATE of a table removes its rows past every law and stored relation over them' USING ERRCODE = 'insufficient_privilege'::"pg_catalog"."text", CONSTRAINT = '__truncate'::"pg_catalog"."text", SCHEMA = TG_TABLE_SCHEMA, TABLE = TG_TABLE_NAME, HINT = 'delete its rows: a DELETE is judged'::"pg_catalog"."text";
  RETURN NEW;
END
$$;

REVOKE EXECUTE ON FUNCTION "slice"."__truncate_guard"() FROM PUBLIC;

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

COMMENT ON FUNCTION "slice"."__row_satmyic4tj"("pg_catalog"."text") IS 'row function 3785360d9321446eb88560a5fba1867c5f7c9ca8812f28da1bbd8a7cc9503ef5';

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

COMMENT ON TYPE "slice"."__delta_news_assign_admitted_c4dfjbguc6" IS 'delta of news of AssignAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_assign_admitted_lm63skbz6x" IS 'delta of olds of AssignAdmitted';

COMMENT ON TYPE "slice"."__delta_news_assign_asked_c645onm26k" IS 'delta of news of AssignAsked';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_finish_output_qkr55ymqdk" IS 'delta of news of AssignAssignmentFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_4gafpuyyut" IS 'delta of news of AssignAssignmentInput';

COMMENT ON TYPE "slice"."__delta_olds_assign_assignment_input_ng3bcupea2" IS 'delta of olds of AssignAssignmentInput';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_exclude_d3gycweaxp" IS 'delta of news of AssignAssignmentInputExclude';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_mode_nearest_do4p427ph6" IS 'delta of news of AssignAssignmentInputModeNearest';

COMMENT ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_nearest_y4eqwdfqwj" IS 'delta of olds of AssignAssignmentInputModeNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_mode_within_dlnxnklzf6" IS 'delta of news of AssignAssignmentInputModeWithin';

COMMENT ON TYPE "slice"."__delta_olds_assign_assignment_input_mode_within_4v5zyxs5ml" IS 'delta of olds of AssignAssignmentInputModeWithin';

COMMENT ON TYPE "slice"."__delta_news_assign_assignment_input_near_rczjrmqsnn" IS 'delta of news of AssignAssignmentInputNear';

COMMENT ON TYPE "slice"."__delta_news_assign_claim_4mfg4vcro2" IS 'delta of news of AssignClaim';

COMMENT ON TYPE "slice"."__delta_olds_assign_claim_bewdxnnh57" IS 'delta of olds of AssignClaim';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_ptmvaaesfg" IS 'delta of news of AssignDecideInput';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_input_7znqxzmqf4" IS 'delta of olds of AssignDecideInput';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_exclude_44errrn7bc" IS 'delta of news of AssignDecideInputExclude';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_mode_nearest_as25lqukqh" IS 'delta of news of AssignDecideInputModeNearest';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_input_mode_nearest_dio5isol3j" IS 'delta of olds of AssignDecideInputModeNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_input_mode_within_xywf5onjpj" IS 'delta of news of AssignDecideInputModeWithin';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_input_mode_within_6pzdyqmi7i" IS 'delta of olds of AssignDecideInputModeWithin';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_fdbvpxynaj" IS 'delta of news of AssignDecideOutput';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_output_kem2iq44dr" IS 'delta of olds of AssignDecideOutput';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_stage_rest_ispsahsyis" IS 'delta of news of AssignDecideOutputStageRest';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_output_stage_rest_ko5xrfb2rq" IS 'delta of olds of AssignDecideOutputStageRest';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_stage_serve_3uxigpbsdh" IS 'delta of news of AssignDecideOutputStageServe';

COMMENT ON TYPE "slice"."__delta_olds_assign_decide_output_stage_serve_syugmp556y" IS 'delta of olds of AssignDecideOutputStageServe';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_output_weighed_7eycipdwfa" IS 'delta of news of AssignDecideOutputWeighed';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_read_nearest_66bffivq4w" IS 'delta of news of AssignDecideReadNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_decide_read_seen_ekbxqxg4en" IS 'delta of news of AssignDecideReadSeen';

COMMENT ON TYPE "slice"."__delta_news_assign_done_iobd66ogd4" IS 'delta of news of AssignDone';

COMMENT ON TYPE "slice"."__delta_olds_assign_done_ta5l7g32sy" IS 'delta of olds of AssignDone';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_kjo3vreaor" IS 'delta of news of AssignEmbedInput';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_input_n2nha75hix" IS 'delta of olds of AssignEmbedInput';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_exclude_h22roxhcso" IS 'delta of news of AssignEmbedInputExclude';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_mode_nearest_l7x2djcgre" IS 'delta of news of AssignEmbedInputModeNearest';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_input_mode_nearest_mbogfb3anq" IS 'delta of olds of AssignEmbedInputModeNearest';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_mode_within_bwvk3hamp3" IS 'delta of news of AssignEmbedInputModeWithin';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_input_mode_within_cyfdytxfrp" IS 'delta of olds of AssignEmbedInputModeWithin';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_input_near_yppjmrsezx" IS 'delta of news of AssignEmbedInputNear';

COMMENT ON TYPE "slice"."__delta_news_assign_embed_output_f3t2j7ehad" IS 'delta of news of AssignEmbedOutput';

COMMENT ON TYPE "slice"."__delta_olds_assign_embed_output_xfsv5ix27r" IS 'delta of olds of AssignEmbedOutput';

COMMENT ON TYPE "slice"."__delta_news_assign_ended_klfydv2hyb" IS 'delta of news of AssignEnded';

COMMENT ON TYPE "slice"."__delta_olds_assign_ended_gbi5jhk4cn" IS 'delta of olds of AssignEnded';

COMMENT ON TYPE "slice"."__delta_news_assign_exhausted_xqw3iuqcce" IS 'delta of news of AssignExhausted';

COMMENT ON TYPE "slice"."__delta_news_assign_failed_ajdckhftez" IS 'delta of news of AssignFailed';

COMMENT ON TYPE "slice"."__delta_olds_assign_failed_cxayqgvdfr" IS 'delta of olds of AssignFailed';

COMMENT ON TYPE "slice"."__delta_news_assign_fenced_rrx5wrxshl" IS 'delta of news of AssignFenced';

COMMENT ON TYPE "slice"."__delta_news_assign_finish_cjxdj4zfay" IS 'delta of news of AssignFinish';

COMMENT ON TYPE "slice"."__delta_news_assign_held_tky4wvqd75" IS 'delta of news of AssignHeld';

COMMENT ON TYPE "slice"."__delta_news_assign_refusal_m4o6vs4cj3" IS 'delta of news of AssignRefusal';

COMMENT ON TYPE "slice"."__delta_news_assign_result_edhd6g3nmp" IS 'delta of news of AssignResult';

COMMENT ON TYPE "slice"."__delta_olds_assign_result_zmvar4vt2n" IS 'delta of olds of AssignResult';

COMMENT ON TYPE "slice"."__delta_news_assign_retry_dyilsqasls" IS 'delta of news of AssignRetry';

COMMENT ON TYPE "slice"."__delta_news_assign_root_t7j4u7ks5x" IS 'delta of news of AssignRoot';

COMMENT ON TYPE "slice"."__delta_olds_assign_scope_bls2ognx3f" IS 'delta of olds of AssignScope';

COMMENT ON TYPE "slice"."__delta_news_assign_skipped_n7j4hj56sh" IS 'delta of news of AssignSkipped';

COMMENT ON TYPE "slice"."__delta_news_assign_start_step_7njxhymvzm" IS 'delta of news of AssignStartStep';

COMMENT ON TYPE "slice"."__delta_news_assign_step_xwpamtba5j" IS 'delta of news of AssignStep';

COMMENT ON TYPE "slice"."__delta_olds_assign_step_frkkbbv6dv" IS 'delta of olds of AssignStep';

COMMENT ON TYPE "slice"."__delta_news_audit_3wfru23jea" IS 'delta of news of Audit';

COMMENT ON TYPE "slice"."__delta_news_chain_admitted_rrvy5adwcn" IS 'delta of news of ChainAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_chain_admitted_44xd2bcerx" IS 'delta of olds of ChainAdmitted';

COMMENT ON TYPE "slice"."__delta_news_chain_chain_run_finish_output_u7bvczvgri" IS 'delta of news of ChainChainRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_chain_chain_run_input_em2hbqmrjr" IS 'delta of news of ChainChainRunInput';

COMMENT ON TYPE "slice"."__delta_news_chain_claim_pypnhig43m" IS 'delta of news of ChainClaim';

COMMENT ON TYPE "slice"."__delta_olds_chain_claim_c6jcbyj5dg" IS 'delta of olds of ChainClaim';

COMMENT ON TYPE "slice"."__delta_news_chain_done_dbnrjdp77v" IS 'delta of news of ChainDone';

COMMENT ON TYPE "slice"."__delta_olds_chain_done_zrnlsszp2j" IS 'delta of olds of ChainDone';

COMMENT ON TYPE "slice"."__delta_news_chain_ended_r3ztlw7bok" IS 'delta of news of ChainEnded';

COMMENT ON TYPE "slice"."__delta_olds_chain_ended_jpsfzjvwh2" IS 'delta of olds of ChainEnded';

COMMENT ON TYPE "slice"."__delta_news_chain_exhausted_ngnvufy5un" IS 'delta of news of ChainExhausted';

COMMENT ON TYPE "slice"."__delta_news_chain_failed_42oh3vglaw" IS 'delta of news of ChainFailed';

COMMENT ON TYPE "slice"."__delta_olds_chain_failed_slzbdgfs2v" IS 'delta of olds of ChainFailed';

COMMENT ON TYPE "slice"."__delta_news_chain_fenced_rgnevukmjz" IS 'delta of news of ChainFenced';

COMMENT ON TYPE "slice"."__delta_news_chain_finish_phgv3gn2gq" IS 'delta of news of ChainFinish';

COMMENT ON TYPE "slice"."__delta_news_chain_held_tx5hqnithj" IS 'delta of news of ChainHeld';

COMMENT ON TYPE "slice"."__delta_news_chain_next_hmlyomn7sw" IS 'delta of news of ChainNext';

COMMENT ON TYPE "slice"."__delta_news_chain_ordered_finish_output_4ddfmeyx5q" IS 'delta of news of ChainOrderedFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_chain_ordered_input_ewx63wtkrz" IS 'delta of news of ChainOrderedInput';

COMMENT ON TYPE "slice"."__delta_news_chain_page_input_m2muxx55yx" IS 'delta of news of ChainPageInput';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_input_lj23ngt5mu" IS 'delta of olds of ChainPageInput';

COMMENT ON TYPE "slice"."__delta_news_chain_page_input_from_after_vqljgqgheq" IS 'delta of news of ChainPageInputFromAfter';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_input_from_after_nxcxbol4sv" IS 'delta of olds of ChainPageInputFromAfter';

COMMENT ON TYPE "slice"."__delta_news_chain_page_input_from_start_fufib57loq" IS 'delta of news of ChainPageInputFromStart';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_input_from_start_cyww4ercnx" IS 'delta of olds of ChainPageInputFromStart';

COMMENT ON TYPE "slice"."__delta_news_chain_page_output_4bdchrlwlw" IS 'delta of news of ChainPageOutput';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_output_ci3dlrynov" IS 'delta of olds of ChainPageOutput';

COMMENT ON TYPE "slice"."__delta_news_chain_page_output_next_last_7eifiz63ku" IS 'delta of news of ChainPageOutputNextLast';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_output_next_last_wrbklvigc4" IS 'delta of olds of ChainPageOutputNextLast';

COMMENT ON TYPE "slice"."__delta_news_chain_page_output_next_next_2uicmklhz6" IS 'delta of news of ChainPageOutputNextNext';

COMMENT ON TYPE "slice"."__delta_olds_chain_page_output_next_next_bd4phdiu4n" IS 'delta of olds of ChainPageOutputNextNext';

COMMENT ON TYPE "slice"."__delta_news_chain_page_read_earlier_y6oiddgsej" IS 'delta of news of ChainPageReadEarlier';

COMMENT ON TYPE "slice"."__delta_news_chain_page_read_tree_ykoyyvoupa" IS 'delta of news of ChainPageReadTree';

COMMENT ON TYPE "slice"."__delta_news_chain_page_read_weights_l5k6d2pjd3" IS 'delta of news of ChainPageReadWeights';

COMMENT ON TYPE "slice"."__delta_news_chain_refusal_hi7gcvjylr" IS 'delta of news of ChainRefusal';

COMMENT ON TYPE "slice"."__delta_news_chain_result_luo6a2oihs" IS 'delta of news of ChainResult';

COMMENT ON TYPE "slice"."__delta_olds_chain_result_hkun33vhtd" IS 'delta of olds of ChainResult';

COMMENT ON TYPE "slice"."__delta_news_chain_retry_3abnx4v6fy" IS 'delta of news of ChainRetry';

COMMENT ON TYPE "slice"."__delta_news_chain_root_7bxbztsri7" IS 'delta of news of ChainRoot';

COMMENT ON TYPE "slice"."__delta_olds_chain_scope_w2ilar4xwh" IS 'delta of olds of ChainScope';

COMMENT ON TYPE "slice"."__delta_news_chain_skipped_25ka42ff4z" IS 'delta of news of ChainSkipped';

COMMENT ON TYPE "slice"."__delta_news_chain_start_step_t57cjscj5g" IS 'delta of news of ChainStartStep';

COMMENT ON TYPE "slice"."__delta_news_chain_step_2iylm7zq6s" IS 'delta of news of ChainStep';

COMMENT ON TYPE "slice"."__delta_olds_chain_step_i3idwxhkip" IS 'delta of olds of ChainStep';

COMMENT ON TYPE "slice"."__delta_news_clock_admitted_2hucbqqo42" IS 'delta of news of ClockAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_clock_admitted_myk4zfngkn" IS 'delta of olds of ClockAdmitted';

COMMENT ON TYPE "slice"."__delta_news_clock_chime_input_mzhimzpfq4" IS 'delta of news of ClockChimeInput';

COMMENT ON TYPE "slice"."__delta_olds_clock_chime_input_3jainaxrre" IS 'delta of olds of ClockChimeInput';

COMMENT ON TYPE "slice"."__delta_news_clock_chime_output_opeq3fy4n5" IS 'delta of news of ClockChimeOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_claim_yvi4wbiibz" IS 'delta of news of ClockClaim';

COMMENT ON TYPE "slice"."__delta_olds_clock_claim_ghvxhde7ka" IS 'delta of olds of ClockClaim';

COMMENT ON TYPE "slice"."__delta_news_clock_close_input_p6dnlyqgt5" IS 'delta of news of ClockCloseInput';

COMMENT ON TYPE "slice"."__delta_olds_clock_close_input_ng5v2czq6c" IS 'delta of olds of ClockCloseInput';

COMMENT ON TYPE "slice"."__delta_news_clock_close_output_z52hb7325f" IS 'delta of news of ClockCloseOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_done_up7psdvujq" IS 'delta of news of ClockDone';

COMMENT ON TYPE "slice"."__delta_olds_clock_done_75hjfguy7h" IS 'delta of olds of ClockDone';

COMMENT ON TYPE "slice"."__delta_news_clock_ended_36soyku2nx" IS 'delta of news of ClockEnded';

COMMENT ON TYPE "slice"."__delta_olds_clock_ended_2nu2vinsfr" IS 'delta of olds of ClockEnded';

COMMENT ON TYPE "slice"."__delta_news_clock_exhausted_msoa7rpfxa" IS 'delta of news of ClockExhausted';

COMMENT ON TYPE "slice"."__delta_news_clock_failed_v727qaqdw5" IS 'delta of news of ClockFailed';

COMMENT ON TYPE "slice"."__delta_olds_clock_failed_nz3p7llvdo" IS 'delta of olds of ClockFailed';

COMMENT ON TYPE "slice"."__delta_news_clock_fenced_mh2vd5bt6i" IS 'delta of news of ClockFenced';

COMMENT ON TYPE "slice"."__delta_news_clock_finish_hvmykx4tbc" IS 'delta of news of ClockFinish';

COMMENT ON TYPE "slice"."__delta_news_clock_held_zpxxowbhme" IS 'delta of news of ClockHeld';

COMMENT ON TYPE "slice"."__delta_news_clock_hourly_finish_output_x4intbhwze" IS 'delta of news of ClockHourlyFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_hourly_input_ljkpbzsrrf" IS 'delta of news of ClockHourlyInput';

COMMENT ON TYPE "slice"."__delta_news_clock_hourly_key_j4kgcvhjzt" IS 'delta of news of ClockHourlyKey';

COMMENT ON TYPE "slice"."__delta_news_clock_rechime_finish_output_stjkiugwfr" IS 'delta of news of ClockRechimeFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_rechime_input_oqw3sozx3d" IS 'delta of news of ClockRechimeInput';

COMMENT ON TYPE "slice"."__delta_news_clock_rechime_key_enscrvz7uw" IS 'delta of news of ClockRechimeKey';

COMMENT ON TYPE "slice"."__delta_news_clock_refusal_z2fe4v2am5" IS 'delta of news of ClockRefusal';

COMMENT ON TYPE "slice"."__delta_news_clock_result_bdnjdboefc" IS 'delta of news of ClockResult';

COMMENT ON TYPE "slice"."__delta_olds_clock_result_fjw6b4d4ew" IS 'delta of olds of ClockResult';

COMMENT ON TYPE "slice"."__delta_news_clock_retry_q2jmwqgasc" IS 'delta of news of ClockRetry';

COMMENT ON TYPE "slice"."__delta_news_clock_root_oxdfa4i26p" IS 'delta of news of ClockRoot';

COMMENT ON TYPE "slice"."__delta_olds_clock_scope_st4vzlz6by" IS 'delta of olds of ClockScope';

COMMENT ON TYPE "slice"."__delta_news_clock_sitting_finish_output_3v4d2q6nak" IS 'delta of news of ClockSittingFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_clock_sitting_input_pgy4kduuio" IS 'delta of news of ClockSittingInput';

COMMENT ON TYPE "slice"."__delta_news_clock_skipped_42khatdjvh" IS 'delta of news of ClockSkipped';

COMMENT ON TYPE "slice"."__delta_news_clock_start_step_r34n7fx2f6" IS 'delta of news of ClockStartStep';

COMMENT ON TYPE "slice"."__delta_news_clock_step_4gwd7qmt72" IS 'delta of news of ClockStep';

COMMENT ON TYPE "slice"."__delta_olds_clock_step_zo66p52bei" IS 'delta of olds of ClockStep';

COMMENT ON TYPE "slice"."__delta_news_fan_admitted_b4oaxnfjkm" IS 'delta of news of FanAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_fan_admitted_uoh7zs74e2" IS 'delta of olds of FanAdmitted';

COMMENT ON TYPE "slice"."__delta_news_fan_batch_finish_output_oew4yds76t" IS 'delta of news of FanBatchFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_batch_input_amto4opkis" IS 'delta of news of FanBatchInput';

COMMENT ON TYPE "slice"."__delta_news_fan_claim_wr2kmji463" IS 'delta of news of FanClaim';

COMMENT ON TYPE "slice"."__delta_olds_fan_claim_4wk6d35qnl" IS 'delta of olds of FanClaim';

COMMENT ON TYPE "slice"."__delta_news_fan_done_cseklf26r7" IS 'delta of news of FanDone';

COMMENT ON TYPE "slice"."__delta_olds_fan_done_aqyi7prv2z" IS 'delta of olds of FanDone';

COMMENT ON TYPE "slice"."__delta_news_fan_dust_input_bbiuev34by" IS 'delta of news of FanDustInput';

COMMENT ON TYPE "slice"."__delta_olds_fan_dust_input_ajrb5bbkys" IS 'delta of olds of FanDustInput';

COMMENT ON TYPE "slice"."__delta_news_fan_dust_output_j5oykp47am" IS 'delta of news of FanDustOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_ended_zxz5ob4tl4" IS 'delta of news of FanEnded';

COMMENT ON TYPE "slice"."__delta_olds_fan_ended_zazf27zbgf" IS 'delta of olds of FanEnded';

COMMENT ON TYPE "slice"."__delta_news_fan_exclusive_key_24eonf7g6b" IS 'delta of news of FanExclusiveKey';

COMMENT ON TYPE "slice"."__delta_news_fan_exhausted_6n2fraaxoi" IS 'delta of news of FanExhausted';

COMMENT ON TYPE "slice"."__delta_news_fan_failed_nf5kqfs6xx" IS 'delta of news of FanFailed';

COMMENT ON TYPE "slice"."__delta_olds_fan_failed_rkmsffseri" IS 'delta of olds of FanFailed';

COMMENT ON TYPE "slice"."__delta_news_fan_fan_run_finish_output_myyhc2cf3u" IS 'delta of news of FanFanRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_fan_run_input_nekpkc6pu4" IS 'delta of news of FanFanRunInput';

COMMENT ON TYPE "slice"."__delta_news_fan_fenced_hck6g2fnbu" IS 'delta of news of FanFenced';

COMMENT ON TYPE "slice"."__delta_news_fan_finish_nhzo7fva73" IS 'delta of news of FanFinish';

COMMENT ON TYPE "slice"."__delta_news_fan_held_y6x2utozne" IS 'delta of news of FanHeld';

COMMENT ON TYPE "slice"."__delta_olds_fan_held_ldqeqgfeqk" IS 'delta of olds of FanHeld';

COMMENT ON TYPE "slice"."__delta_news_fan_hold_ou2zf2y6dp" IS 'delta of news of FanHold';

COMMENT ON TYPE "slice"."__delta_news_fan_mop_input_tby6d2hetf" IS 'delta of news of FanMopInput';

COMMENT ON TYPE "slice"."__delta_olds_fan_mop_input_arud5gbxrn" IS 'delta of olds of FanMopInput';

COMMENT ON TYPE "slice"."__delta_news_fan_mop_output_rgrs6k4zd2" IS 'delta of news of FanMopOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_refusal_pvhklks4r5" IS 'delta of news of FanRefusal';

COMMENT ON TYPE "slice"."__delta_news_fan_result_ez2o7fkb4s" IS 'delta of news of FanResult';

COMMENT ON TYPE "slice"."__delta_olds_fan_result_t34ao3277b" IS 'delta of olds of FanResult';

COMMENT ON TYPE "slice"."__delta_news_fan_retry_4etcnsjavn" IS 'delta of news of FanRetry';

COMMENT ON TYPE "slice"."__delta_news_fan_root_hqrwrud6si" IS 'delta of news of FanRoot';

COMMENT ON TYPE "slice"."__delta_olds_fan_scope_wbhw5qqpmm" IS 'delta of olds of FanScope';

COMMENT ON TYPE "slice"."__delta_news_fan_skipped_ymis5x5ccy" IS 'delta of news of FanSkipped';

COMMENT ON TYPE "slice"."__delta_news_fan_square_input_2aa5a5kprv" IS 'delta of news of FanSquareInput';

COMMENT ON TYPE "slice"."__delta_olds_fan_square_input_qnn6a7dhsk" IS 'delta of olds of FanSquareInput';

COMMENT ON TYPE "slice"."__delta_news_fan_square_output_a256t27qxk" IS 'delta of news of FanSquareOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_square_read_weights_4z7eysv6zw" IS 'delta of news of FanSquareReadWeights';

COMMENT ON TYPE "slice"."__delta_news_fan_start_scope_hjnfmgauar" IS 'delta of news of FanStartScope';

COMMENT ON TYPE "slice"."__delta_news_fan_start_step_be6tz2q3le" IS 'delta of news of FanStartStep';

COMMENT ON TYPE "slice"."__delta_news_fan_step_vuqxfgjgoj" IS 'delta of news of FanStep';

COMMENT ON TYPE "slice"."__delta_olds_fan_step_4ot52pweyf" IS 'delta of olds of FanStep';

COMMENT ON TYPE "slice"."__delta_news_fan_sweep_finish_output_edocobxy5j" IS 'delta of news of FanSweepFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_sweep_input_ll2fpfo7az" IS 'delta of news of FanSweepInput';

COMMENT ON TYPE "slice"."__delta_news_fan_wanted_finish_output_fwil4ywdxs" IS 'delta of news of FanWantedFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_fan_wanted_input_qemhc6c7pe" IS 'delta of news of FanWantedInput';

COMMENT ON TYPE "slice"."__delta_news_fan_wanted_key_s6a2hngttj" IS 'delta of news of FanWantedKey';

COMMENT ON TYPE "slice"."__delta_news_fan_within_sit22b5roc" IS 'delta of news of FanWithin';

COMMENT ON TYPE "slice"."__delta_olds_fan_within_7bvx5a5hrz" IS 'delta of olds of FanWithin';

COMMENT ON TYPE "slice"."__delta_news_retry_admitted_2r4qcre55d" IS 'delta of news of RetryAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_retry_admitted_ydeo4ogmum" IS 'delta of olds of RetryAdmitted';

COMMENT ON TYPE "slice"."__delta_news_retry_brittle_input_etcir7wy4x" IS 'delta of news of RetryBrittleInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_brittle_input_owltylq2mv" IS 'delta of olds of RetryBrittleInput';

COMMENT ON TYPE "slice"."__delta_news_retry_brittle_output_udyrko5qvg" IS 'delta of news of RetryBrittleOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_claim_vpijkrohl4" IS 'delta of news of RetryClaim';

COMMENT ON TYPE "slice"."__delta_olds_retry_claim_54zkmygscc" IS 'delta of olds of RetryClaim';

COMMENT ON TYPE "slice"."__delta_news_retry_done_ub6jzgrcbd" IS 'delta of news of RetryDone';

COMMENT ON TYPE "slice"."__delta_olds_retry_done_sjjuono3fx" IS 'delta of olds of RetryDone';

COMMENT ON TYPE "slice"."__delta_news_retry_ended_v4loaozvve" IS 'delta of news of RetryEnded';

COMMENT ON TYPE "slice"."__delta_olds_retry_ended_ww75yxmm3g" IS 'delta of olds of RetryEnded';

COMMENT ON TYPE "slice"."__delta_news_retry_exhausted_mzjgpv7nh2" IS 'delta of news of RetryExhausted';

COMMENT ON TYPE "slice"."__delta_news_retry_failed_42oqwkbnik" IS 'delta of news of RetryFailed';

COMMENT ON TYPE "slice"."__delta_olds_retry_failed_gfnxy4wnfz" IS 'delta of olds of RetryFailed';

COMMENT ON TYPE "slice"."__delta_news_retry_fenced_xx2xytqxan" IS 'delta of news of RetryFenced';

COMMENT ON TYPE "slice"."__delta_news_retry_finish_iyuwrtundh" IS 'delta of news of RetryFinish';

COMMENT ON TYPE "slice"."__delta_news_retry_held_ena53ei5a5" IS 'delta of news of RetryHeld';

COMMENT ON TYPE "slice"."__delta_news_retry_ladders_finish_output_xtpvycrz7t" IS 'delta of news of RetryLaddersFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_ladders_input_5rh7oygug2" IS 'delta of news of RetryLaddersInput';

COMMENT ON TYPE "slice"."__delta_news_retry_patient_input_r25wh4j5yf" IS 'delta of news of RetryPatientInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_patient_input_q4wwpolkeo" IS 'delta of olds of RetryPatientInput';

COMMENT ON TYPE "slice"."__delta_news_retry_patient_output_2a3spofyxy" IS 'delta of news of RetryPatientOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_polite_input_gr4v4r7oji" IS 'delta of news of RetryPoliteInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_polite_input_fcjlvvasri" IS 'delta of olds of RetryPoliteInput';

COMMENT ON TYPE "slice"."__delta_news_retry_polite_output_7estsh75lz" IS 'delta of news of RetryPoliteOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_refusal_gwwa6kxyis" IS 'delta of news of RetryRefusal';

COMMENT ON TYPE "slice"."__delta_news_retry_result_g3bpev7edm" IS 'delta of news of RetryResult';

COMMENT ON TYPE "slice"."__delta_olds_retry_result_vj34tv6pn5" IS 'delta of olds of RetryResult';

COMMENT ON TYPE "slice"."__delta_news_retry_retry_wefjzthcsn" IS 'delta of news of RetryRetry';

COMMENT ON TYPE "slice"."__delta_news_retry_root_ivv4rtjedt" IS 'delta of news of RetryRoot';

COMMENT ON TYPE "slice"."__delta_olds_retry_scope_fangwogss2" IS 'delta of olds of RetryScope';

COMMENT ON TYPE "slice"."__delta_news_retry_skipped_knnk237cgd" IS 'delta of news of RetrySkipped';

COMMENT ON TYPE "slice"."__delta_news_retry_start_step_ri7ifw2tc6" IS 'delta of news of RetryStartStep';

COMMENT ON TYPE "slice"."__delta_news_retry_steadfast_input_osqo4ui57j" IS 'delta of news of RetrySteadfastInput';

COMMENT ON TYPE "slice"."__delta_olds_retry_steadfast_input_iz4dqdmu52" IS 'delta of olds of RetrySteadfastInput';

COMMENT ON TYPE "slice"."__delta_news_retry_steadfast_output_f2vklp7byn" IS 'delta of news of RetrySteadfastOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_step_aso3flwbrc" IS 'delta of news of RetryStep';

COMMENT ON TYPE "slice"."__delta_olds_retry_step_aicjqblq44" IS 'delta of olds of RetryStep';

COMMENT ON TYPE "slice"."__delta_news_retry_throttled_finish_output_g22oiwwocx" IS 'delta of news of RetryThrottledFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_throttled_input_uoxyftlqly" IS 'delta of news of RetryThrottledInput';

COMMENT ON TYPE "slice"."__delta_news_retry_unhurried_finish_output_ubzyopzodk" IS 'delta of news of RetryUnhurriedFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_retry_unhurried_input_b5zkdolg3x" IS 'delta of news of RetryUnhurriedInput';

COMMENT ON TYPE "slice"."__delta_news_review_admitted_lnz4kpmwhy" IS 'delta of news of ReviewAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_review_admitted_vx6hon673x" IS 'delta of olds of ReviewAdmitted';

COMMENT ON TYPE "slice"."__delta_news_review_analyze_input_y7iav4g6qt" IS 'delta of news of ReviewAnalyzeInput';

COMMENT ON TYPE "slice"."__delta_olds_review_analyze_input_3jqyfydcyc" IS 'delta of olds of ReviewAnalyzeInput';

COMMENT ON TYPE "slice"."__delta_news_review_analyze_output_qfhv7gfpom" IS 'delta of news of ReviewAnalyzeOutput';

COMMENT ON TYPE "slice"."__delta_news_review_claim_xjniu3blet" IS 'delta of news of ReviewClaim';

COMMENT ON TYPE "slice"."__delta_olds_review_claim_j3rdlhxaxx" IS 'delta of olds of ReviewClaim';

COMMENT ON TYPE "slice"."__delta_news_review_done_ffbthugaz6" IS 'delta of news of ReviewDone';

COMMENT ON TYPE "slice"."__delta_olds_review_done_67gvljtlmi" IS 'delta of olds of ReviewDone';

COMMENT ON TYPE "slice"."__delta_news_review_ended_l2jil5zluu" IS 'delta of news of ReviewEnded';

COMMENT ON TYPE "slice"."__delta_olds_review_ended_p5qy3cfc6r" IS 'delta of olds of ReviewEnded';

COMMENT ON TYPE "slice"."__delta_news_review_exhausted_gymtmxcvr4" IS 'delta of news of ReviewExhausted';

COMMENT ON TYPE "slice"."__delta_news_review_failed_fgtfyla64p" IS 'delta of news of ReviewFailed';

COMMENT ON TYPE "slice"."__delta_olds_review_failed_s6rsq4q67b" IS 'delta of olds of ReviewFailed';

COMMENT ON TYPE "slice"."__delta_news_review_fenced_e3rp3zfe4p" IS 'delta of news of ReviewFenced';

COMMENT ON TYPE "slice"."__delta_news_review_finish_l5owjx5swl" IS 'delta of news of ReviewFinish';

COMMENT ON TYPE "slice"."__delta_news_review_gather_input_4yfr4o56ps" IS 'delta of news of ReviewGatherInput';

COMMENT ON TYPE "slice"."__delta_olds_review_gather_input_ce5jqrqu55" IS 'delta of olds of ReviewGatherInput';

COMMENT ON TYPE "slice"."__delta_news_review_gather_input_sizes_cjqpak6ocv" IS 'delta of news of ReviewGatherInputSizes';

COMMENT ON TYPE "slice"."__delta_news_review_gather_output_qr7j55disw" IS 'delta of news of ReviewGatherOutput';

COMMENT ON TYPE "slice"."__delta_olds_review_gather_output_p6bryvwjta" IS 'delta of olds of ReviewGatherOutput';

COMMENT ON TYPE "slice"."__delta_news_review_held_7q2jz54zvl" IS 'delta of news of ReviewHeld';

COMMENT ON TYPE "slice"."__delta_olds_review_held_agk5g64kiw" IS 'delta of olds of ReviewHeld';

COMMENT ON TYPE "slice"."__delta_news_review_hold_vk5ooam5jk" IS 'delta of news of ReviewHold';

COMMENT ON TYPE "slice"."__delta_news_review_questions_finish_output_zu3f5tugok" IS 'delta of news of ReviewQuestionsFinishOutput';

COMMENT ON TYPE "slice"."__delta_olds_review_questions_finish_output_kxmx7pj4ps" IS 'delta of olds of ReviewQuestionsFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_review_questions_input_6vy3ums2vj" IS 'delta of news of ReviewQuestionsInput';

COMMENT ON TYPE "slice"."__delta_olds_review_questions_input_tnowa7rpf2" IS 'delta of olds of ReviewQuestionsInput';

COMMENT ON TYPE "slice"."__delta_news_review_refusal_bmnqrg644i" IS 'delta of news of ReviewRefusal';

COMMENT ON TYPE "slice"."__delta_news_review_result_4db6w24hno" IS 'delta of news of ReviewResult';

COMMENT ON TYPE "slice"."__delta_olds_review_result_ca2ulcf3cp" IS 'delta of olds of ReviewResult';

COMMENT ON TYPE "slice"."__delta_news_review_retry_v4c7567cvz" IS 'delta of news of ReviewRetry';

COMMENT ON TYPE "slice"."__delta_news_review_review_run_finish_output_y5o45vsi7u" IS 'delta of news of ReviewReviewRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_review_review_run_input_fxut5eicui" IS 'delta of news of ReviewReviewRunInput';

COMMENT ON TYPE "slice"."__delta_olds_review_review_run_input_eo6mr6ndl7" IS 'delta of olds of ReviewReviewRunInput';

COMMENT ON TYPE "slice"."__delta_news_review_review_run_input_sizes_sxziu7r2h6" IS 'delta of news of ReviewReviewRunInputSizes';

COMMENT ON TYPE "slice"."__delta_news_review_root_jiavh7jzk3" IS 'delta of news of ReviewRoot';

COMMENT ON TYPE "slice"."__delta_news_review_save_input_xwk6g3vaa5" IS 'delta of news of ReviewSaveInput';

COMMENT ON TYPE "slice"."__delta_olds_review_save_input_vvwgrmkqo4" IS 'delta of olds of ReviewSaveInput';

COMMENT ON TYPE "slice"."__delta_news_review_save_output_3k7j3pefov" IS 'delta of news of ReviewSaveOutput';

COMMENT ON TYPE "slice"."__delta_news_review_saved_rkmjbooenw" IS 'delta of news of ReviewSaved';

COMMENT ON TYPE "slice"."__delta_olds_review_scope_hlfpz75gpw" IS 'delta of olds of ReviewScope';

COMMENT ON TYPE "slice"."__delta_news_review_skipped_ioyisl5qut" IS 'delta of news of ReviewSkipped';

COMMENT ON TYPE "slice"."__delta_news_review_split_37bdolj32k" IS 'delta of news of ReviewSplit';

COMMENT ON TYPE "slice"."__delta_news_review_start_scope_tod6ls453r" IS 'delta of news of ReviewStartScope';

COMMENT ON TYPE "slice"."__delta_news_review_start_step_d4y4otd2kc" IS 'delta of news of ReviewStartStep';

COMMENT ON TYPE "slice"."__delta_news_review_step_7jixsgxfhf" IS 'delta of news of ReviewStep';

COMMENT ON TYPE "slice"."__delta_olds_review_step_k5t64jjvc7" IS 'delta of olds of ReviewStep';

COMMENT ON TYPE "slice"."__delta_news_review_within_lee3ctuhph" IS 'delta of news of ReviewWithin';

COMMENT ON TYPE "slice"."__delta_olds_review_within_cqwcssdkff" IS 'delta of olds of ReviewWithin';

COMMENT ON TYPE "slice"."__delta_news_sync_admitted_grcoqrbv75" IS 'delta of news of SyncAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_sync_admitted_gs6wqk65om" IS 'delta of olds of SyncAdmitted';

COMMENT ON TYPE "slice"."__delta_news_sync_build_input_jktwwydjcl" IS 'delta of news of SyncBuildInput';

COMMENT ON TYPE "slice"."__delta_olds_sync_build_input_se34a4shyi" IS 'delta of olds of SyncBuildInput';

COMMENT ON TYPE "slice"."__delta_news_sync_build_output_yywac4ab7c" IS 'delta of news of SyncBuildOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_claim_ywls4mvnjn" IS 'delta of news of SyncClaim';

COMMENT ON TYPE "slice"."__delta_olds_sync_claim_hfhsfn6muf" IS 'delta of olds of SyncClaim';

COMMENT ON TYPE "slice"."__delta_news_sync_copy_input_juq7gm5bha" IS 'delta of news of SyncCopyInput';

COMMENT ON TYPE "slice"."__delta_olds_sync_copy_input_zgx6v3eiuz" IS 'delta of olds of SyncCopyInput';

COMMENT ON TYPE "slice"."__delta_news_sync_copy_output_t6qvw3amfe" IS 'delta of news of SyncCopyOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_done_d7gjjhgd4b" IS 'delta of news of SyncDone';

COMMENT ON TYPE "slice"."__delta_olds_sync_done_wqmstlsjx6" IS 'delta of olds of SyncDone';

COMMENT ON TYPE "slice"."__delta_news_sync_ended_2nng7d2lwa" IS 'delta of news of SyncEnded';

COMMENT ON TYPE "slice"."__delta_olds_sync_ended_ks6tnxk5va" IS 'delta of olds of SyncEnded';

COMMENT ON TYPE "slice"."__delta_news_sync_exclusive_key_qhos3pjkh7" IS 'delta of news of SyncExclusiveKey';

COMMENT ON TYPE "slice"."__delta_news_sync_exhausted_cptvfiljxx" IS 'delta of news of SyncExhausted';

COMMENT ON TYPE "slice"."__delta_news_sync_failed_uttmsyw6wy" IS 'delta of news of SyncFailed';

COMMENT ON TYPE "slice"."__delta_olds_sync_failed_eg5mxlvaza" IS 'delta of olds of SyncFailed';

COMMENT ON TYPE "slice"."__delta_news_sync_fenced_tmn2v7tvgn" IS 'delta of news of SyncFenced';

COMMENT ON TYPE "slice"."__delta_news_sync_finish_ruuamsgfqa" IS 'delta of news of SyncFinish';

COMMENT ON TYPE "slice"."__delta_news_sync_gold_finish_output_zsmzwxbyal" IS 'delta of news of SyncGoldFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_gold_input_d4vbzh4t4q" IS 'delta of news of SyncGoldInput';

COMMENT ON TYPE "slice"."__delta_news_sync_held_v7lpmmksfu" IS 'delta of news of SyncHeld';

COMMENT ON TYPE "slice"."__delta_news_sync_refusal_d2qznxxln7" IS 'delta of news of SyncRefusal';

COMMENT ON TYPE "slice"."__delta_news_sync_result_43uktvzdyb" IS 'delta of news of SyncResult';

COMMENT ON TYPE "slice"."__delta_olds_sync_result_5urmpup2ph" IS 'delta of olds of SyncResult';

COMMENT ON TYPE "slice"."__delta_news_sync_retry_3yexdhv7bq" IS 'delta of news of SyncRetry';

COMMENT ON TYPE "slice"."__delta_news_sync_root_pjndnbdx5y" IS 'delta of news of SyncRoot';

COMMENT ON TYPE "slice"."__delta_olds_sync_scope_n7rrhbzsx4" IS 'delta of olds of SyncScope';

COMMENT ON TYPE "slice"."__delta_news_sync_skipped_lok6apz3vi" IS 'delta of news of SyncSkipped';

COMMENT ON TYPE "slice"."__delta_news_sync_start_step_p5tv7d6st2" IS 'delta of news of SyncStartStep';

COMMENT ON TYPE "slice"."__delta_news_sync_step_lb4wfwpy2h" IS 'delta of news of SyncStep';

COMMENT ON TYPE "slice"."__delta_olds_sync_step_cbthlm2naa" IS 'delta of olds of SyncStep';

COMMENT ON TYPE "slice"."__delta_news_sync_sync_run_finish_output_aop2fmik32" IS 'delta of news of SyncSyncRunFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_sync_sync_run_input_rhmqbyjo5r" IS 'delta of news of SyncSyncRunInput';

COMMENT ON TYPE "slice"."__delta_news_writeback_admitted_jrpg4nwjgi" IS 'delta of news of WritebackAdmitted';

COMMENT ON TYPE "slice"."__delta_olds_writeback_admitted_dilblcfahm" IS 'delta of olds of WritebackAdmitted';

COMMENT ON TYPE "slice"."__delta_news_writeback_claim_zoui2sjmit" IS 'delta of news of WritebackClaim';

COMMENT ON TYPE "slice"."__delta_olds_writeback_claim_fs4k4bflde" IS 'delta of olds of WritebackClaim';

COMMENT ON TYPE "slice"."__delta_news_writeback_deliver_input_p4etqddona" IS 'delta of news of WritebackDeliverInput';

COMMENT ON TYPE "slice"."__delta_olds_writeback_deliver_input_fsfrofjpkd" IS 'delta of olds of WritebackDeliverInput';

COMMENT ON TYPE "slice"."__delta_news_writeback_deliver_output_3c2czidcxk" IS 'delta of news of WritebackDeliverOutput';

COMMENT ON TYPE "slice"."__delta_news_writeback_done_wo56vzgmw6" IS 'delta of news of WritebackDone';

COMMENT ON TYPE "slice"."__delta_olds_writeback_done_wlulnr7324" IS 'delta of olds of WritebackDone';

COMMENT ON TYPE "slice"."__delta_news_writeback_ended_u3p66ea42n" IS 'delta of news of WritebackEnded';

COMMENT ON TYPE "slice"."__delta_olds_writeback_ended_76xo5oaqok" IS 'delta of olds of WritebackEnded';

COMMENT ON TYPE "slice"."__delta_news_writeback_exhausted_yhmwftxom7" IS 'delta of news of WritebackExhausted';

COMMENT ON TYPE "slice"."__delta_news_writeback_failed_glqaeplued" IS 'delta of news of WritebackFailed';

COMMENT ON TYPE "slice"."__delta_olds_writeback_failed_4neh4visql" IS 'delta of olds of WritebackFailed';

COMMENT ON TYPE "slice"."__delta_news_writeback_fenced_d2woqkjrre" IS 'delta of news of WritebackFenced';

COMMENT ON TYPE "slice"."__delta_news_writeback_finish_antcpsoui2" IS 'delta of news of WritebackFinish';

COMMENT ON TYPE "slice"."__delta_news_writeback_held_w3nc7hd6ti" IS 'delta of news of WritebackHeld';

COMMENT ON TYPE "slice"."__delta_news_writeback_refusal_t7jmcubep6" IS 'delta of news of WritebackRefusal';

COMMENT ON TYPE "slice"."__delta_news_writeback_result_7ks25m44bw" IS 'delta of news of WritebackResult';

COMMENT ON TYPE "slice"."__delta_olds_writeback_result_grscblhhpq" IS 'delta of olds of WritebackResult';

COMMENT ON TYPE "slice"."__delta_news_writeback_retry_j5fyqzlr7v" IS 'delta of news of WritebackRetry';

COMMENT ON TYPE "slice"."__delta_news_writeback_root_vbopcoxkcv" IS 'delta of news of WritebackRoot';

COMMENT ON TYPE "slice"."__delta_olds_writeback_scope_ltuoqtiwsn" IS 'delta of olds of WritebackScope';

COMMENT ON TYPE "slice"."__delta_news_writeback_skipped_7zw24yiuod" IS 'delta of news of WritebackSkipped';

COMMENT ON TYPE "slice"."__delta_news_writeback_start_step_3yc35pcxlu" IS 'delta of news of WritebackStartStep';

COMMENT ON TYPE "slice"."__delta_news_writeback_step_25aayx75gf" IS 'delta of news of WritebackStep';

COMMENT ON TYPE "slice"."__delta_olds_writeback_step_5rc52wudgi" IS 'delta of olds of WritebackStep';

COMMENT ON TYPE "slice"."__delta_news_writeback_writeback_finish_output_s6aexvbrdx" IS 'delta of news of WritebackWritebackFinishOutput';

COMMENT ON TYPE "slice"."__delta_news_writeback_writeback_input_cwicfar7u7" IS 'delta of news of WritebackWritebackInput';

COMMENT ON TYPE "slice"."__judge_netted_assign_root_i7oxhtnnvj" IS 'the netted deltas of AssignRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_chain_root_h7xyzydquu" IS 'the netted deltas of ChainRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_clock_hourly_key_kosjkqw5qc" IS 'the netted deltas of ClockHourlyKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_clock_rechime_key_lt7gtnimm4" IS 'the netted deltas of ClockRechimeKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_clock_root_xegwpye6h4" IS 'the netted deltas of ClockRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_claim_zoq6we2ibd" IS 'the netted deltas of FanClaim its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_ended_mg7w7r6gtx" IS 'the netted deltas of FanEnded its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_held_dng7grobhr" IS 'the netted deltas of FanHeld its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_hold_cm44tf6r74" IS 'the netted deltas of FanHold its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_root_4tk5k5ulb2" IS 'the netted deltas of FanRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_fan_wanted_key_2ud3k7prfe" IS 'the netted deltas of FanWantedKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_retry_root_k2xb7xwq2c" IS 'the netted deltas of RetryRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_claim_igzs37fhw4" IS 'the netted deltas of ReviewClaim its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_ended_24f7jkr3nk" IS 'the netted deltas of ReviewEnded its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_held_d7wlx4fdh5" IS 'the netted deltas of ReviewHeld its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_hold_2jkx46b7ib" IS 'the netted deltas of ReviewHold its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_review_root_gcwdyabzrb" IS 'the netted deltas of ReviewRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_sync_root_mbggjistsi" IS 'the netted deltas of SyncRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "slice"."__judge_netted_writeback_root_my5dzmkspw" IS 'the netted deltas of WritebackRoot its netting returns to the one rule judge part that reads them';
