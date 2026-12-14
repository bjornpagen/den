CREATE SCHEMA "__grizzle_slice";

CREATE SCHEMA "slice_slice";

CREATE SCHEMA "slice_slice_den";

CREATE SCHEMA "slice_slice_derived";

CREATE SCHEMA "slice_slice_seats";

SELECT "pg_catalog"."pg_advisory_xact_lock"(5448515225636816524::bigint);
CREATE EXTENSION IF NOT EXISTS "vector" SCHEMA "vector_ext";

CREATE FUNCTION "__grizzle_slice"."constant_itgooamgwu"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'008000'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."constant_itgooamgwu"() FROM PUBLIC;

-- closed cells: 1 rows in 1 cells, content b24eeaa98f423c4c1d92f643c7554c1ce54596cc04a269d8fd1c350f7af5ff40
CREATE FUNCTION "__grizzle_slice"."constant_eq577tindj"() RETURNS bigint[] LANGUAGE sql IMMUTABLE PARALLEL SAFE RETURN '{-1,0,1}'::bigint[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."constant_eq577tindj"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."constant_ejkw66w2je"() RETURNS bigint[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"2"}'::bigint[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."constant_ejkw66w2je"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."text_digest_t4dd2q37je"("text" "pg_catalog"."text") RETURNS "pg_catalog"."bytea"
LANGUAGE sql IMMUTABLE STRICT PARALLEL SAFE
RETURN "pg_catalog"."sha256"("pg_catalog"."convert_to"($1::"pg_catalog"."text", 'UTF8'::"pg_catalog"."text"));

REVOKE ALL ON FUNCTION "__grizzle_slice"."text_digest_t4dd2q37je"("pg_catalog"."text") FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_assignment_input_mode_names_w3ldolcqbb"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Nearest","Within"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_assignment_input_mode_names_w3ldolcqbb"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_decide_input_mode_names_zoydpw665o"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Nearest","Within"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_decide_input_mode_names_zoydpw665o"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_decide_output_stage_names_ehhgk5bunv"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Rest","Serve"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_decide_output_stage_names_ehhgk5bunv"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_embed_input_mode_names_5jkwmsqq3r"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Nearest","Within"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_embed_input_mode_names_5jkwmsqq3r"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_kind_names_rtvscvwquk"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"AssignmentFinish","Decide","Embed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_kind_names_rtvscvwquk"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_outcome_names_2mccfiah6k"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_outcome_names_2mccfiah6k"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_pausable_names_r7pjdx7o42"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Assignment"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_pausable_names_r7pjdx7o42"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_retry_why_names_5ckzenntb2"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_retry_why_names_5ckzenntb2"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_root_kind_names_opbaefdfbo"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Assignment"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_root_kind_names_opbaefdfbo"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_chain_run_input_feed_names_byxgsvzik7"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_chain_run_input_feed_names_byxgsvzik7"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_kind_names_oubqrwjyau"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ChainRunFinish","OrderedFinish","Page"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_kind_names_oubqrwjyau"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_ordered_input_feed_names_dwtixlgyrd"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_ordered_input_feed_names_dwtixlgyrd"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_outcome_names_vo4tgqx6qh"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_outcome_names_vo4tgqx6qh"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_page_input_feed_names_dxuyhzkiur"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_page_input_feed_names_dxuyhzkiur"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_page_input_from_names_ku2qtoe6pd"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"After","Start"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_page_input_from_names_ku2qtoe6pd"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_page_output_next_names_3ixodf7sbn"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Last","Next"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_page_output_next_names_3ixodf7sbn"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_pausable_names_vjdoymenyq"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ChainRun","Ordered"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_pausable_names_vjdoymenyq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_retry_why_names_zmog33hzfy"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_retry_why_names_zmog33hzfy"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_root_kind_names_ndmuh43zki"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ChainRun","Ordered"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_root_kind_names_ndmuh43zki"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_kind_names_lxfobcij5m"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Chime","Close","HourlyFinish","RechimeFinish","SittingFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_kind_names_lxfobcij5m"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_outcome_names_rqtqczot4q"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_outcome_names_rqtqczot4q"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_pausable_names_iyjmsksr2j"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Hourly","Rechime","Sitting"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_pausable_names_iyjmsksr2j"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_retry_why_names_pjdgx4s6a4"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_retry_why_names_pjdgx4s6a4"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_root_kind_names_fup7pv6wxg"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Hourly","Rechime","Sitting"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_root_kind_names_fup7pv6wxg"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_child_kind_names_i6k53d3e2e"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Batch"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_child_kind_names_i6k53d3e2e"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_kind_names_6jgkvuzg33"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"BatchFinish","Dust","FanRunFinish","Mop","Square","SweepFinish","WantedFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_kind_names_6jgkvuzg33"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_outcome_names_7pbhseigfj"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_outcome_names_7pbhseigfj"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_pausable_names_fpk6cvxfiv"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"FanRun","Pool","Sweep","Vendor","Wanted"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_pausable_names_fpk6cvxfiv"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_resource_names_tugc7yp6xo"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Pool"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_resource_names_tugc7yp6xo"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_retry_why_names_shpypqrqhk"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_retry_why_names_shpypqrqhk"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_root_kind_names_jqlbcidhe6"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"FanRun","Sweep","Wanted"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_root_kind_names_jqlbcidhe6"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."feed_names_azjbqebc6i"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"news","sport"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."feed_names_azjbqebc6i"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_kind_names_yg2tu5rejg"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Brittle","LaddersFinish","Patient","Polite","Steadfast","ThrottledFinish","UnhurriedFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_kind_names_yg2tu5rejg"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_outcome_names_zzz2kawwsa"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_outcome_names_zzz2kawwsa"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_pausable_names_hen5ycf77m"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Ladders","Throttled","Unhurried"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_pausable_names_hen5ycf77m"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_retry_why_names_pwmdyzqghs"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_retry_why_names_pwmdyzqghs"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_root_kind_names_bhf4onc7wq"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Ladders","Throttled","Unhurried"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_root_kind_names_bhf4onc7wq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_child_kind_names_jn3iwx7yal"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Questions"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_child_kind_names_jn3iwx7yal"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_kind_names_j4pukr2klj"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Analyze","Gather","QuestionsFinish","ReviewRunFinish","Save"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_kind_names_j4pukr2klj"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_outcome_names_nlfaf7zb7f"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_outcome_names_nlfaf7zb7f"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_pausable_names_uhujnxcsz6"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Anthropic","ReviewRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_pausable_names_uhujnxcsz6"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_resource_names_ixi3gnpcnp"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Anthropic"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_resource_names_ixi3gnpcnp"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_retry_why_names_4ux5dj2mh3"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_retry_why_names_4ux5dj2mh3"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_root_kind_names_uvxmjcavxb"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"ReviewRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_root_kind_names_uvxmjcavxb"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_kind_names_oq6b66cstu"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Build","Copy","GoldFinish","SyncRunFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_kind_names_oq6b66cstu"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_outcome_names_xzb4y4xgki"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_outcome_names_xzb4y4xgki"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_pausable_names_3hzpsqgfjl"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Gold","SyncRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_pausable_names_3hzpsqgfjl"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_retry_why_names_o3uvvn3247"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_retry_why_names_o3uvvn3247"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_root_kind_names_drp422srbk"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Gold","SyncRun"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_root_kind_names_drp422srbk"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_kind_names_dbe6fofbjq"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Deliver","WritebackFinish"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_kind_names_dbe6fofbjq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_outcome_names_oq43xsnmec"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"done","failed"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_outcome_names_oq43xsnmec"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_pausable_names_mqzeerbulh"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Writeback"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_pausable_names_mqzeerbulh"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_retry_why_names_7a7eowjbic"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"later","spent","transient"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_retry_why_names_7a7eowjbic"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_root_kind_names_bz7cmi256x"() RETURNS "pg_catalog"."name"[]
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN '{"Writeback"}'::"pg_catalog"."name"[];

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_root_kind_names_bz7cmi256x"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_assignment_input_mode_live_nvlduwhvfs"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_assignment_input_mode_live_nvlduwhvfs"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_decide_input_mode_live_bpk4ps2tf3"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_decide_input_mode_live_bpk4ps2tf3"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_decide_output_stage_live_j54g2pdkhy"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_decide_output_stage_live_j54g2pdkhy"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_embed_input_mode_live_r26iyj4yp6"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_embed_input_mode_live_r26iyj4yp6"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_kind_live_epoonlekfm"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_kind_live_epoonlekfm"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_outcome_live_3t7oirgwzl"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_outcome_live_3t7oirgwzl"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_pausable_live_spku342qp6"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_pausable_live_spku342qp6"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_retry_why_live_qfzksuyq3m"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_retry_why_live_qfzksuyq3m"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."assign_root_kind_live_nccqmed4lq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."assign_root_kind_live_nccqmed4lq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_chain_run_input_feed_live_iopwed3csj"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_chain_run_input_feed_live_iopwed3csj"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_kind_live_4t2tj7pchx"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_kind_live_4t2tj7pchx"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_ordered_input_feed_live_4rmnc5y7hz"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_ordered_input_feed_live_4rmnc5y7hz"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_outcome_live_azc7nb42gy"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_outcome_live_azc7nb42gy"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_page_input_feed_live_zxgp5dub6j"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_page_input_feed_live_zxgp5dub6j"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_page_input_from_live_r35s66wk4y"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_page_input_from_live_r35s66wk4y"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_page_output_next_live_3bxlnze7vj"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_page_output_next_live_3bxlnze7vj"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_pausable_live_ozpbw3gnsu"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_pausable_live_ozpbw3gnsu"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_retry_why_live_m5qnitynhz"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_retry_why_live_m5qnitynhz"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."chain_root_kind_live_mnlnztwbz2"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."chain_root_kind_live_mnlnztwbz2"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_kind_live_g4iaspitem"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F8'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_kind_live_g4iaspitem"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_outcome_live_q7vjmi72sr"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_outcome_live_q7vjmi72sr"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_pausable_live_ls4ahapzxe"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_pausable_live_ls4ahapzxe"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_retry_why_live_auqnukeed5"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_retry_why_live_auqnukeed5"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."clock_root_kind_live_mujq3yqac3"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."clock_root_kind_live_mujq3yqac3"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_child_kind_live_lzght2aqpn"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_child_kind_live_lzght2aqpn"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_kind_live_wcuqzqhqwl"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'FE'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_kind_live_wcuqzqhqwl"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_outcome_live_nos3iqln54"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_outcome_live_nos3iqln54"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_pausable_live_m2rf37xwjt"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F8'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_pausable_live_m2rf37xwjt"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_resource_live_yqyw4ee5fp"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_resource_live_yqyw4ee5fp"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_retry_why_live_yom5egfb4x"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_retry_why_live_yom5egfb4x"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."fan_root_kind_live_zwogjm2ro3"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."fan_root_kind_live_zwogjm2ro3"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."feed_live_pfwkvulieq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."feed_live_pfwkvulieq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_kind_live_lujs5xc25d"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'FE'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_kind_live_lujs5xc25d"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_outcome_live_fdo5qezp4f"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_outcome_live_fdo5qezp4f"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_pausable_live_buioe34fit"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_pausable_live_buioe34fit"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_retry_why_live_p4et7ysqjo"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_retry_why_live_p4et7ysqjo"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."retry_root_kind_live_euautuyuhd"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."retry_root_kind_live_euautuyuhd"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_child_kind_live_xb5v52t6gq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_child_kind_live_xb5v52t6gq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_kind_live_3egbkjww5a"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F8'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_kind_live_3egbkjww5a"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_outcome_live_svq4irpcsp"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_outcome_live_svq4irpcsp"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_pausable_live_at7bdrj2is"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_pausable_live_at7bdrj2is"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_resource_live_bbskolaran"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_resource_live_bbskolaran"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_retry_why_live_sp7od4pwim"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_retry_why_live_sp7od4pwim"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."review_root_kind_live_vkjzjpusnp"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."review_root_kind_live_vkjzjpusnp"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_kind_live_mrzzgu2rqf"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'F0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_kind_live_mrzzgu2rqf"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_outcome_live_7gndrvrenw"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_outcome_live_7gndrvrenw"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_pausable_live_7gx4kdgs6e"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_pausable_live_7gx4kdgs6e"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_retry_why_live_t6r5ysh2pa"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_retry_why_live_t6r5ysh2pa"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."sync_root_kind_live_vi4cdymudd"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."sync_root_kind_live_vi4cdymudd"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_kind_live_gxqp25qbem"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_kind_live_gxqp25qbem"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_outcome_live_haxkgy2wa4"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'C0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_outcome_live_haxkgy2wa4"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_pausable_live_rwjxemvunq"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_pausable_live_rwjxemvunq"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_retry_why_live_6vffrr6k2o"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'E0'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_retry_why_live_6vffrr6k2o"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."writeback_root_kind_live_ifibfl2f7i"() RETURNS bit varying
LANGUAGE sql IMMUTABLE PARALLEL SAFE
RETURN X'80'::bit varying;

REVOKE ALL ON FUNCTION "__grizzle_slice"."writeback_root_kind_live_ifibfl2f7i"() FROM PUBLIC;

CREATE FUNCTION "__grizzle_slice"."row_satmyic4tj"("p1" "pg_catalog"."text") RETURNS boolean
LANGUAGE plpgsql IMMUTABLE PARALLEL SAFE SET search_path = "pg_catalog", "pg_temp"
AS $$
BEGIN
  RETURN CASE WHEN "pg_catalog"."octet_length"($1::"pg_catalog"."text") > 178956971 THEN "pg_catalog"."octet_length"($1::"pg_catalog"."text") = "pg_catalog"."char_length"($1::"pg_catalog"."text") ELSE NOT $1::"pg_catalog"."text" ~ '[^\x01-\u02ff]'::"pg_catalog"."text" OR "pg_catalog"."is_normalized"($1::"pg_catalog"."text", 'NFC'::"pg_catalog"."text") END;
END
$$;

REVOKE ALL ON FUNCTION "__grizzle_slice"."row_satmyic4tj"("pg_catalog"."text") FROM PUBLIC;

CREATE DOMAIN "__grizzle_slice"."sha256" AS "pg_catalog"."bytea" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR ("pg_catalog"."octet_length"(VALUE) = 32) IS TRUE);

CREATE DOMAIN "__grizzle_slice"."ledger_file_name" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR ("pg_catalog"."octet_length"(VALUE) <= 255) IS TRUE);

CREATE TABLE "__grizzle_slice"."ledger" (
  "folder" "__grizzle_slice"."ledger_file_name" NOT NULL,
  "source" "__grizzle_slice"."sha256" NOT NULL,
  "target" "__grizzle_slice"."sha256" NOT NULL,
  "files" integer NOT NULL,
  "meta" "__grizzle_slice"."sha256" NOT NULL,
  "started" integer NOT NULL,
  CONSTRAINT "__ledger_pk" PRIMARY KEY ("folder"),
  CONSTRAINT "__ledger_files_check" CHECK (("files" >= 0) IS TRUE),
  CONSTRAINT "__ledger_started_check" CHECK (("started" >= 0) IS TRUE)
);

REVOKE ALL ON TABLE "__grizzle_slice"."ledger" FROM PUBLIC;

CREATE TABLE "__grizzle_slice"."ledger_files" (
  "folder" "__grizzle_slice"."ledger_file_name" NOT NULL,
  "ordinal" integer NOT NULL,
  "file" "__grizzle_slice"."ledger_file_name" NOT NULL,
  "digest" "__grizzle_slice"."sha256" NOT NULL,
  CONSTRAINT "__ledger_files_pk" PRIMARY KEY ("folder", "ordinal"),
  CONSTRAINT "__ledger_files_ordinal_check" CHECK (("ordinal" >= 1) IS TRUE)
);

ALTER TABLE "__grizzle_slice"."ledger_files" ADD CONSTRAINT "__ledger_files_folder_fk" FOREIGN KEY ("folder") REFERENCES "__grizzle_slice"."ledger" ("folder") MATCH SIMPLE;

REVOKE ALL ON TABLE "__grizzle_slice"."ledger_files" FROM PUBLIC;

CREATE TABLE "__grizzle_slice"."ledger_head" (
  "head" boolean NOT NULL,
  "folder" "__grizzle_slice"."ledger_file_name" NOT NULL,
  "target" "__grizzle_slice"."sha256" NOT NULL,
  "complete" boolean NOT NULL,
  CONSTRAINT "__ledger_head_pk" PRIMARY KEY ("head"),
  CONSTRAINT "__ledger_head_row_check" CHECK (("head") IS TRUE)
);

ALTER TABLE "__grizzle_slice"."ledger_head" ADD CONSTRAINT "__ledger_head_folder_fk" FOREIGN KEY ("folder") REFERENCES "__grizzle_slice"."ledger" ("folder") MATCH SIMPLE;

REVOKE ALL ON TABLE "__grizzle_slice"."ledger_head" FROM PUBLIC;

CREATE TABLE "__grizzle_slice"."drift_proofs" (
  "object" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" NOT NULL,
  "ddl" "__grizzle_slice"."sha256" NOT NULL,
  "description" "__grizzle_slice"."sha256" NOT NULL,
  CONSTRAINT "__drift_proofs_pk" PRIMARY KEY ("object")
);

REVOKE ALL ON TABLE "__grizzle_slice"."drift_proofs" FROM PUBLIC;

CREATE DOMAIN "__grizzle_slice"."domain_vqpea4vif6" AS bigint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE >= 0::bigint AND VALUE <= 9214147718838775808::bigint) IS TRUE);

CREATE DOMAIN "__grizzle_slice"."domain_lcubkgychz" AS bigint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE BETWEEN 0::bigint AND 9223372036854775807::bigint) IS TRUE);

CREATE DOMAIN "__grizzle_slice"."domain_4rhue24ldm" AS bigint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE >= 0::bigint) IS TRUE);

CREATE DOMAIN "__grizzle_slice"."domain_l563s3hiz6" AS bigint;

CREATE DOMAIN "__grizzle_slice"."domain_k4n2uujlth" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE ~ '\A[\-\.0-9A-Z\_a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "__grizzle_slice"."domain_lgpvakza3v" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE ~ '\A[\-0-9A-Z\_a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "__grizzle_slice"."text_o4zkxhedpj" AS "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8" CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (VALUE ~ '\A[\-0-9a-z]{1,64}\Z'::"pg_catalog"."text") IS TRUE);

CREATE DOMAIN "__grizzle_slice"."param_nearest_topic_7dmsf5vwkw" AS "__grizzle_slice"."text_o4zkxhedpj";

CREATE DOMAIN "__grizzle_slice"."param_seen_learner_4y4v65tt7q" AS "__grizzle_slice"."text_o4zkxhedpj";

CREATE DOMAIN "slice_slice"."feed" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."feed_live_pfwkvulieq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."assign_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_kind_live_epoonlekfm"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."assign_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_outcome_live_3t7oirgwzl"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."assign_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_pausable_live_spku342qp6"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."assign_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_retry_why_live_qfzksuyq3m"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."assign_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_root_kind_live_nccqmed4lq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."chain_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_kind_live_4t2tj7pchx"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."chain_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_outcome_live_azc7nb42gy"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."chain_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_pausable_live_ozpbw3gnsu"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."chain_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_retry_why_live_m5qnitynhz"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."chain_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_root_kind_live_mnlnztwbz2"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."clock_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."clock_kind_live_g4iaspitem"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."clock_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."clock_outcome_live_q7vjmi72sr"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."clock_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."clock_pausable_live_ls4ahapzxe"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."clock_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."clock_retry_why_live_auqnukeed5"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."clock_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."clock_root_kind_live_mujq3yqac3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_child_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_child_kind_live_lzght2aqpn"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_kind_live_wcuqzqhqwl"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_outcome_live_nos3iqln54"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_pausable_live_m2rf37xwjt"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_resource" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_resource_live_yqyw4ee5fp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_retry_why_live_yom5egfb4x"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."fan_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."fan_root_kind_live_zwogjm2ro3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."retry_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."retry_kind_live_lujs5xc25d"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."retry_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."retry_outcome_live_fdo5qezp4f"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."retry_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."retry_pausable_live_buioe34fit"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."retry_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."retry_retry_why_live_p4et7ysqjo"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."retry_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."retry_root_kind_live_euautuyuhd"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_child_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_child_kind_live_xb5v52t6gq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_kind_live_3egbkjww5a"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_outcome_live_svq4irpcsp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_pausable_live_at7bdrj2is"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_resource" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_resource_live_bbskolaran"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_retry_why_live_sp7od4pwim"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."review_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."review_root_kind_live_vkjzjpusnp"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."sync_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."sync_kind_live_mrzzgu2rqf"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."sync_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."sync_outcome_live_7gndrvrenw"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."sync_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."sync_pausable_live_7gx4kdgs6e"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."sync_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."sync_retry_why_live_t6r5ysh2pa"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."sync_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."sync_root_kind_live_vi4cdymudd"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."writeback_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."writeback_kind_live_gxqp25qbem"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."writeback_outcome" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."writeback_outcome_live_haxkgy2wa4"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."writeback_pausable" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."writeback_pausable_live_rwjxemvunq"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."writeback_retry_why" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."writeback_retry_why_live_6vffrr6k2o"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."writeback_root_kind" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."writeback_root_kind_live_ifibfl2f7i"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__assign_assignment_input_mode_qgsuyzj2rf" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_assignment_input_mode_live_nvlduwhvfs"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__assign_decide_input_mode_uc225m6nfx" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_decide_input_mode_live_bpk4ps2tf3"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__assign_decide_output_stage_h6m76hjspn" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_decide_output_stage_live_j54g2pdkhy"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__assign_embed_input_mode_kmqv2n54cy" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."assign_embed_input_mode_live_r26iyj4yp6"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__chain_chain_run_input_feed_tu7p4zezp4" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_chain_run_input_feed_live_iopwed3csj"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__chain_ordered_input_feed_mnwz7hkicc" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_ordered_input_feed_live_4rmnc5y7hz"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__chain_page_input_feed_3lfpnabckm" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_page_input_feed_live_zxgp5dub6j"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__chain_page_input_from_ljl7e7xtn7" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_page_input_from_live_r35s66wk4y"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE DOMAIN "slice_slice_den"."__chain_page_output_next_xyyqk634nh" AS smallint CONSTRAINT "check" CHECK (VALUE IS NOT DISTINCT FROM NULL OR (CASE WHEN VALUE >= 0 AND VALUE < 8 THEN "pg_catalog"."get_bit"("__grizzle_slice"."chain_page_output_next_live_3bxlnze7vj"(), VALUE::integer) = 1 ELSE false END) IS TRUE);

CREATE TYPE "__grizzle_slice"."delta_news_assign_admitted_smo7hs5yek" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_admitted_smo7hs5yek" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_admitted_wmcvkb6e4e" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_admitted_wmcvkb6e4e" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_asked_4eajwmnsge" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_asked_4eajwmnsge" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_assignment_finish_output_yobfd5fdjj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_assignment_finish_output_yobfd5fdjj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_assignment_input_7y2tsbe2wd" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_7y2tsbe2wd" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_xm5c73tmue" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_xm5c73tmue" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_assignment_input_exclude_weotqkmci6" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_exclude_weotqkmci6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_assignment_input_mode_nearest_3xcc57m3yj" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_mode_nearest_3xcc57m3yj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_mode_nearest_zyxighpzr7" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_mode_nearest_zyxighpzr7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_assignment_input_mode_within_tjb5gb23fu" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_mode_within_tjb5gb23fu" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_mode_within_l5fc52le2d" AS ("radius" double precision, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_mode_within_l5fc52le2d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_assignment_input_near_e2zi7sxh3w" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_near_e2zi7sxh3w" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_claim_yxpqvu52rn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_claim_yxpqvu52rn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_claim_zkjfpkrru3" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_claim_zkjfpkrru3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_input_6oiggnl26m" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_6oiggnl26m" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_decide_input_qnzqyjmswa" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_decide_input_qnzqyjmswa" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_input_exclude_5rnek25djm" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_exclude_5rnek25djm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_input_mode_nearest_zukie3fjmq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_mode_nearest_zukie3fjmq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_decide_input_mode_nearest_mbisxelbnu" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_decide_input_mode_nearest_mbisxelbnu" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_input_mode_within_pmhhvymx6p" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_mode_within_pmhhvymx6p" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_decide_input_mode_within_4m46zhuyq6" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_decide_input_mode_within_4m46zhuyq6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_output_bifyzqmkoh" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_bifyzqmkoh" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_decide_output_xlweivoz7d" AS ("confidence" double precision, "root" "pg_catalog"."bytea", "stage" smallint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_decide_output_xlweivoz7d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_output_stage_rest_yujs7islmz" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_stage_rest_yujs7islmz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_decide_output_stage_rest_xx4po65rta" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_decide_output_stage_rest_xx4po65rta" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_output_stage_serve_lw55ds2ulc" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_stage_serve_lw55ds2ulc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_decide_output_stage_serve_zpyfqlrgf7" AS ("distance" double precision, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_decide_output_stage_serve_zpyfqlrgf7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_output_weighed_frkfk2ydmp" AS ("distance" double precision, "ordinal" bigint, "passage" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "passed" boolean, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_weighed_frkfk2ydmp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_read_nearest_7v2kyrbapz" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_read_nearest_7v2kyrbapz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_decide_read_seen_aues63brye" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_decide_read_seen_aues63brye" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_done_stp7bhpxgh" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_done_stp7bhpxgh" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_done_nmqnttey4w" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_done_nmqnttey4w" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_embed_input_a2fkzxjwdp" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_a2fkzxjwdp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_embed_input_sgppkqimao" AS ("learner" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "mode" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "topic" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_embed_input_sgppkqimao" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_embed_input_exclude_kl3hwuewii" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_exclude_kl3hwuewii" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_embed_input_mode_nearest_xgzrbtywbh" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_mode_nearest_xgzrbtywbh" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_embed_input_mode_nearest_cmcng6acbb" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_embed_input_mode_nearest_cmcng6acbb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_embed_input_mode_within_b54dko4nq4" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_mode_within_b54dko4nq4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_embed_input_mode_within_2z43e3prlf" AS ("radius" double precision, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_embed_input_mode_within_2z43e3prlf" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_embed_input_near_lssi2x7f2d" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" double precision, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_near_lssi2x7f2d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_embed_output_3dm6wonzx4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4), "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_embed_output_3dm6wonzx4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_embed_output_jlgg44o364" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "vector" "vector_ext"."vector"(4));

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_embed_output_jlgg44o364" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_ended_c5izfgbkkb" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_ended_c5izfgbkkb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_ended_b2zs4xnwcd" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_ended_b2zs4xnwcd" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_exhausted_rnqwwvthli" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_exhausted_rnqwwvthli" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_failed_grakzm7k3k" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_failed_grakzm7k3k" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_failed_tuf4b4nfya" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_failed_tuf4b4nfya" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_fenced_3gc42szg33" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_fenced_3gc42szg33" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_finish_pd42qmy6ty" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_finish_pd42qmy6ty" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_held_cay2qfcdbr" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_held_cay2qfcdbr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_refusal_qe7smj66wt" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_refusal_qe7smj66wt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_result_nenkxuarao" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_result_nenkxuarao" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_result_d3mukvlohr" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_result_d3mukvlohr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_retry_hpe3l2mr4g" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_retry_hpe3l2mr4g" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_root_jpwrudh7et" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_root_jpwrudh7et" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_scope_xu7fc4yxew" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_scope_xu7fc4yxew" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_skipped_o2pvilvivt" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_skipped_o2pvilvivt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_start_step_fkxxfau5q7" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_start_step_fkxxfau5q7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_assign_step_mtcrmlocru" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_assign_step_mtcrmlocru" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_assign_step_tpjbwmq7xs" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_assign_step_tpjbwmq7xs" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_audit_avn4mq237e" AS ("note" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_audit_avn4mq237e" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_admitted_ixtkbncnwj" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_admitted_ixtkbncnwj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_admitted_gzmrh25u46" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_admitted_gzmrh25u46" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_chain_run_finish_output_5yefccuk3f" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_chain_run_finish_output_5yefccuk3f" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_chain_run_input_kmfhavbja5" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_chain_run_input_kmfhavbja5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_claim_mql2is6znk" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_claim_mql2is6znk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_claim_62s3ekamz4" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_claim_62s3ekamz4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_done_nbloq73uy4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_done_nbloq73uy4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_done_y3diqot3tn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_done_y3diqot3tn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_ended_pcy5mno2tc" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_ended_pcy5mno2tc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_ended_g34ljd56jl" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_ended_g34ljd56jl" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_exhausted_q5ghvm5w3j" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_exhausted_q5ghvm5w3j" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_failed_wsmpmwmekn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_failed_wsmpmwmekn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_failed_j3m4a2sgz4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_failed_j3m4a2sgz4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_fenced_36pl3s2rxc" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_fenced_36pl3s2rxc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_finish_y77xat4pxm" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_finish_y77xat4pxm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_held_gysxqwpv5n" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_held_gysxqwpv5n" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_next_k4zhirl3za" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_next_k4zhirl3za" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_ordered_finish_output_eorsgytpjy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_ordered_finish_output_eorsgytpjy" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_ordered_input_xqpsljhn7d" AS ("feed" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_ordered_input_xqpsljhn7d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_input_q7hcfhpqdc" AS ("feed" smallint, "from" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_input_q7hcfhpqdc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_page_input_mvbfhxieib" AS ("feed" smallint, "from" smallint, "pages" bigint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_page_input_mvbfhxieib" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_input_from_after_rngqgybpks" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_input_from_after_rngqgybpks" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_page_input_from_after_c2tdwu2pdj" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_page_input_from_after_c2tdwu2pdj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_input_from_start_lw4arzfxq3" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_input_from_start_lw4arzfxq3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_page_input_from_start_xwlzvygxw2" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_page_input_from_start_xwlzvygxw2" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_output_qfxx2ah5ro" AS ("earlier" bigint, "items" bigint, "next" smallint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_output_qfxx2ah5ro" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_page_output_pvfjffi7l7" AS ("earlier" bigint, "items" bigint, "next" smallint, "root" "pg_catalog"."bytea", "seq" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_page_output_pvfjffi7l7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_output_next_last_supp3puslo" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_output_next_last_supp3puslo" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_page_output_next_last_muh5g2mjpt" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_page_output_next_last_muh5g2mjpt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_output_next_next_2vjrmgwnyk" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_output_next_next_2vjrmgwnyk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_page_output_next_next_nr4z2eyh4p" AS ("cursor" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_page_output_next_next_nr4z2eyh4p" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_read_earlier_drpyikrgnr" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_read_earlier_drpyikrgnr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_read_tree_ctywcdrxs5" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_read_tree_ctywcdrxs5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_page_read_weights_a2c7mpsbib" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_page_read_weights_a2c7mpsbib" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_refusal_d6dpgkjox6" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_refusal_d6dpgkjox6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_result_5cgvm76apu" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_result_5cgvm76apu" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_result_hkxt4lbuwz" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_result_hkxt4lbuwz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_retry_x4u5hiwth6" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_retry_x4u5hiwth6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_root_caitkfja5x" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_root_caitkfja5x" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_scope_jr6q5yg33j" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_scope_jr6q5yg33j" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_skipped_cxgtx6lphz" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_skipped_cxgtx6lphz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_start_step_75wqa42z3d" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_start_step_75wqa42z3d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_chain_step_cyrb2e6sga" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_chain_step_cyrb2e6sga" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_chain_step_pz3xox7jeb" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_chain_step_pz3xox7jeb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_admitted_6vqdo5bsqt" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_admitted_6vqdo5bsqt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_admitted_hkpieznten" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_admitted_hkpieznten" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_chime_input_sg677fyol3" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_chime_input_sg677fyol3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_chime_input_gwi47qloev" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_chime_input_gwi47qloev" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_chime_output_fcdtjhf7wp" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_chime_output_fcdtjhf7wp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_claim_3sgweuztdp" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_claim_3sgweuztdp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_claim_b4i4lzmc7a" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_claim_b4i4lzmc7a" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_close_input_l3733ijwad" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_close_input_l3733ijwad" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_close_input_zwdwhoumfn" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_close_input_zwdwhoumfn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_close_output_5z4bd47som" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_close_output_5z4bd47som" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_done_zj2527dwpq" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_done_zj2527dwpq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_done_msgehboz2b" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_done_msgehboz2b" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_ended_x447hwww6k" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_ended_x447hwww6k" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_ended_loxxvpbx5y" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_ended_loxxvpbx5y" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_exhausted_pldhnxpvba" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_exhausted_pldhnxpvba" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_failed_frwwmmvhlf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_failed_frwwmmvhlf" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_failed_ygxanyhjei" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_failed_ygxanyhjei" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_fenced_nb2dvi2usj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_fenced_nb2dvi2usj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_finish_t6xb73vrjq" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_finish_t6xb73vrjq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_held_hv2jwuo2e6" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_held_hv2jwuo2e6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_hourly_finish_output_vtw3kvg3gi" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_hourly_finish_output_vtw3kvg3gi" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_hourly_input_utl4urdv3j" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_hourly_input_utl4urdv3j" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_hourly_key_4zmfu4ovut" AS ("at" bigint, "member" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "member_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_hourly_key_4zmfu4ovut" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_rechime_finish_output_itkcochuzt" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_rechime_finish_output_itkcochuzt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_rechime_input_wzlypfn2si" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "hour" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_rechime_input_wzlypfn2si" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_rechime_key_wkt7pfvu4s" AS ("bell" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "bell_digest" "pg_catalog"."bytea", "hour" bigint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_rechime_key_wkt7pfvu4s" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_refusal_7fospbkd7z" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_refusal_7fospbkd7z" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_result_45jb5vgqux" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_result_45jb5vgqux" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_result_w5ifh6a36d" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_result_w5ifh6a36d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_retry_z2cx74uuqy" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_retry_z2cx74uuqy" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_root_uvx6zrhsln" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_root_uvx6zrhsln" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_scope_syuwkxjvw4" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_scope_syuwkxjvw4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_sitting_finish_output_o3yqdzbb3o" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_sitting_finish_output_o3yqdzbb3o" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_sitting_input_elh76dfcm5" AS ("deadline" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sitting" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_sitting_input_elh76dfcm5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_skipped_va2vsktul2" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_skipped_va2vsktul2" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_start_step_dn3exa4m5a" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_start_step_dn3exa4m5a" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_clock_step_tesoe64h7z" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_clock_step_tesoe64h7z" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_clock_step_4su3hldvq6" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_clock_step_4su3hldvq6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_admitted_wserbyqgah" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_admitted_wserbyqgah" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_admitted_ywk3zbi57r" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_admitted_ywk3zbi57r" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_batch_finish_output_dudvud3r6d" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_batch_finish_output_dudvud3r6d" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_batch_input_eoney4fnso" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_batch_input_eoney4fnso" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_claim_zsj3o3urs6" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_claim_zsj3o3urs6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_claim_oho7bryry4" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_claim_oho7bryry4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_done_mkqknrlenj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_done_mkqknrlenj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_done_2e2uue4dzm" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_done_2e2uue4dzm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_dust_input_j7e6cfzxa6" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_dust_input_j7e6cfzxa6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_dust_input_brmi57nhgw" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_dust_input_brmi57nhgw" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_dust_output_4f72cyde2g" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_dust_output_4f72cyde2g" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_ended_dkfqqyjetl" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_ended_dkfqqyjetl" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_ended_tjmqbfdtfk" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_ended_tjmqbfdtfk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_exclusive_key_oqmcgybfxw" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_exclusive_key_oqmcgybfxw" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_exhausted_nbclhkowrr" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_exhausted_nbclhkowrr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_failed_2rx2ri4qns" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_failed_2rx2ri4qns" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_failed_seab7saulj" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_failed_seab7saulj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_fan_run_finish_output_drcqndbomc" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_fan_run_finish_output_drcqndbomc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_fan_run_input_jqg4zqrmfm" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_fan_run_input_jqg4zqrmfm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_fenced_tik3zkzdfm" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_fenced_tik3zkzdfm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_finish_4qmm3oi7fz" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_finish_4qmm3oi7fz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_held_mgdhhftvjt" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_held_mgdhhftvjt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_held_475pn7x3qd" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_held_475pn7x3qd" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_hold_2p3dmwxdbz" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_hold_2p3dmwxdbz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_mop_input_7hvgmq3thc" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_mop_input_7hvgmq3thc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_mop_input_5uglvrqw6m" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_mop_input_5uglvrqw6m" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_mop_output_4uvkt6twoe" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_mop_output_4uvkt6twoe" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_refusal_dddsshkjy5" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_refusal_dddsshkjy5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_result_jer6lz7zef" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_result_jer6lz7zef" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_result_ai3lex2xjx" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_result_ai3lex2xjx" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_retry_bgu3cv7fsu" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_retry_bgu3cv7fsu" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_root_plxqrxvmkc" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_root_plxqrxvmkc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_scope_spkyghauhj" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_scope_spkyghauhj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_skipped_mmjras5jz6" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_skipped_mmjras5jz6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_square_input_yf5z7lgugn" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_square_input_yf5z7lgugn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_square_input_rpzipzp65h" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "n" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_square_input_rpzipzp65h" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_square_output_qryab4dsah" AS ("root" "pg_catalog"."bytea", "square" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_square_output_qryab4dsah" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_square_read_weights_4qfxob5oix" AS ("digest" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_square_read_weights_4qfxob5oix" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_start_scope_q25up4u42p" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_start_scope_q25up4u42p" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_start_step_7tpzbmsflv" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_start_step_7tpzbmsflv" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_step_ntlohvrxgt" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_step_ntlohvrxgt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_step_clodcvjawm" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_step_clodcvjawm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_sweep_finish_output_lmk444uvot" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_sweep_finish_output_lmk444uvot" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_sweep_input_7oxzdh3dgz" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "sweep" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_sweep_input_7oxzdh3dgz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_wanted_finish_output_7exkwk6s62" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_wanted_finish_output_7exkwk6s62" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_wanted_input_eihd4ffwia" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_wanted_input_eihd4ffwia" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_wanted_key_vztcyuqygi" AS ("batch" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "batch_digest" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_wanted_key_vztcyuqygi" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_fan_within_whktiw5epu" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_fan_within_whktiw5epu" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_fan_within_zx6763o5dm" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_fan_within_zx6763o5dm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_admitted_eviyiruyji" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_admitted_eviyiruyji" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_admitted_qlyipqcrw3" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_admitted_qlyipqcrw3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_brittle_input_5usdn3f3eq" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_brittle_input_5usdn3f3eq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_brittle_input_hahkxrlwvz" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_brittle_input_hahkxrlwvz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_brittle_output_wol2cz5vxa" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_brittle_output_wol2cz5vxa" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_claim_77up2rp5my" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_claim_77up2rp5my" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_claim_byarr6scmc" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_claim_byarr6scmc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_done_dqucdcvoog" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_done_dqucdcvoog" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_done_tumgufkjrf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_done_tumgufkjrf" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_ended_by3cocxftr" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_ended_by3cocxftr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_ended_a66bbhnw2r" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_ended_a66bbhnw2r" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_exhausted_rtrmwiicuf" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_exhausted_rtrmwiicuf" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_failed_6s5lxydbgx" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_failed_6s5lxydbgx" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_failed_jyrhgimgsz" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_failed_jyrhgimgsz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_fenced_nh2rersdfg" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_fenced_nh2rersdfg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_finish_eiv6irvq4b" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_finish_eiv6irvq4b" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_held_yl7btjbd43" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_held_yl7btjbd43" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_ladders_finish_output_2mrv4zekck" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_ladders_finish_output_2mrv4zekck" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_ladders_input_qohvgyfp5m" AS ("brittle" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "steadfast" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_ladders_input_qohvgyfp5m" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_patient_input_6hp2brefxr" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_patient_input_6hp2brefxr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_patient_input_mhpes5vhmz" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_patient_input_mhpes5vhmz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_patient_output_r643app6mq" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_patient_output_r643app6mq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_polite_input_v7oey5qc4l" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_polite_input_v7oey5qc4l" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_polite_input_mh5xkex7eq" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_polite_input_mh5xkex7eq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_polite_output_cxjj53jxce" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_polite_output_cxjj53jxce" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_refusal_4photxvewn" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_refusal_4photxvewn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_result_g2lveo4qmo" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_result_g2lveo4qmo" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_result_c2cfjwdrst" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_result_c2cfjwdrst" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_retry_2zqc3wknhg" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_retry_2zqc3wknhg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_root_cazfzq63kx" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_root_cazfzq63kx" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_scope_ztl5xpnkm4" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_scope_ztl5xpnkm4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_skipped_yk3aehobyi" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_skipped_yk3aehobyi" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_start_step_uf6c4cguea" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_start_step_uf6c4cguea" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_steadfast_input_2doi5gv5hg" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_steadfast_input_2doi5gv5hg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_steadfast_input_mw37wek3bh" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_steadfast_input_mw37wek3bh" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_steadfast_output_6sjkq2vnbb" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_steadfast_output_6sjkq2vnbb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_step_ufjogzv4tt" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_step_ufjogzv4tt" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_retry_step_uuyb7n7upg" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_retry_step_uuyb7n7upg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_throttled_finish_output_utxfmshqz4" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_throttled_finish_output_utxfmshqz4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_throttled_input_vhoifhdcjg" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_throttled_input_vhoifhdcjg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_unhurried_finish_output_ix4pvigon3" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_unhurried_finish_output_ix4pvigon3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_retry_unhurried_input_koz2ls2ztk" AS ("key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_retry_unhurried_input_koz2ls2ztk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_admitted_c3hirbaluu" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_admitted_c3hirbaluu" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_admitted_e7cno6ofbe" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_admitted_e7cno6ofbe" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_analyze_input_2urxkogumg" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_analyze_input_2urxkogumg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_analyze_input_nrkgark6ok" AS ("group" bigint, "question" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_analyze_input_nrkgark6ok" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_analyze_output_mdow4s2mnb" AS ("root" "pg_catalog"."bytea", "score" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_analyze_output_mdow4s2mnb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_claim_i5hl6qvsef" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_claim_i5hl6qvsef" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_claim_6ihuuj2dv6" AS ("attempt" bigint, "holds" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_claim_6ihuuj2dv6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_done_7gttbw3l4c" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_done_7gttbw3l4c" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_done_3hu2oegbsl" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_done_3hu2oegbsl" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_ended_vch5h5f7df" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_ended_vch5h5f7df" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_ended_bn5pvmokhd" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_ended_bn5pvmokhd" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_exhausted_k7mtwv5xhp" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_exhausted_k7mtwv5xhp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_failed_bn2ype6eiy" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_failed_bn2ype6eiy" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_failed_hiao7tvflm" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_failed_hiao7tvflm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_fenced_awmejwwvmh" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_fenced_awmejwwvmh" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_finish_4rofizun76" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_finish_4rofizun76" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_gather_input_ol2hqay56n" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_gather_input_ol2hqay56n" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_gather_input_74vrosmj63" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_gather_input_74vrosmj63" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_gather_input_sizes_a5axzedmvk" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_gather_input_sizes_a5axzedmvk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_gather_output_cb574pg6fg" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_gather_output_cb574pg6fg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_gather_output_r5pg6cbcup" AS ("groups" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_gather_output_r5pg6cbcup" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_held_v56x6i3gzq" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_held_v56x6i3gzq" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_held_e3ehuz7pwb" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_held_e3ehuz7pwb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_hold_ljgnqs2466" AS ("at" bigint, "attempt" bigint, "resource" smallint, "root" "pg_catalog"."bytea", "seat" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_hold_ljgnqs2466" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_questions_finish_output_7twlv5eg7y" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_questions_finish_output_7twlv5eg7y" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_questions_finish_output_ek472wcinn" AS ("count" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_questions_finish_output_ek472wcinn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_questions_input_ngxd76fxk3" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_questions_input_ngxd76fxk3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_questions_input_yxhf65vljk" AS ("group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "size" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_questions_input_yxhf65vljk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_refusal_5hvqtkectk" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_refusal_5hvqtkectk" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_result_f7dkusd2yn" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_result_f7dkusd2yn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_result_6pj74vzbfb" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_result_6pj74vzbfb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_retry_ozh5unbf4r" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_retry_ozh5unbf4r" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_review_run_finish_output_57wqj45zzp" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_review_run_finish_output_57wqj45zzp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_review_run_input_os2keht2n4" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_review_run_input_os2keht2n4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_review_run_input_qmvlwqy6ub" AS ("review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_review_run_input_qmvlwqy6ub" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_review_run_input_sizes_rcaswva5wz" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "value" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_review_run_input_sizes_rcaswva5wz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_root_2l5i5rqfjb" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_root_2l5i5rqfjb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_save_input_3yglvp3tdj" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_save_input_3yglvp3tdj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_save_input_6n4cqi5rc4" AS ("count" bigint, "group" bigint, "review" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_save_input_6n4cqi5rc4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_save_output_jiiuynsw6g" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "total" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_save_output_jiiuynsw6g" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_saved_wti2nzinoc" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_saved_wti2nzinoc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_scope_bg7degyc4f" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_scope_bg7degyc4f" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_skipped_pur5avac6z" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_skipped_pur5avac6z" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_split_lqxazovcs7" AS ("from" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "to" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_split_lqxazovcs7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_start_scope_vdvlpofhz4" AS ("child" "pg_catalog"."bytea", "ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_start_scope_vdvlpofhz4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_start_step_vkbvnce7w6" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_start_step_vkbvnce7w6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_step_6s3e5ptty3" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_step_6s3e5ptty3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_step_sasn7ttdur" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_step_sasn7ttdur" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_review_within_rdffnysypo" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_review_within_rdffnysypo" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_review_within_th5fratfoz" AS ("kind" smallint, "parent" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_review_within_th5fratfoz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_admitted_yqpytfa2e5" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_admitted_yqpytfa2e5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_admitted_htpddxyqoj" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_admitted_htpddxyqoj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_build_input_xkgpac6jga" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_build_input_xkgpac6jga" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_build_input_pe66y74e7k" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_build_input_pe66y74e7k" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_build_output_wdqbwmozrz" AS ("build" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_build_output_wdqbwmozrz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_claim_jquumcvmus" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_claim_jquumcvmus" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_claim_6bqyosb5wb" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_claim_6bqyosb5wb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_copy_input_sue36bsf46" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_copy_input_sue36bsf46" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_copy_input_y2itpravgy" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_copy_input_y2itpravgy" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_copy_output_3xazrswaf6" AS ("root" "pg_catalog"."bytea", "run" bigint, "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_copy_output_3xazrswaf6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_done_medfxh6w7u" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_done_medfxh6w7u" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_done_fbsr4j5vvm" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_done_fbsr4j5vvm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_ended_5ghs5o6n4b" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_ended_5ghs5o6n4b" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_ended_46ovf4nsvs" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_ended_46ovf4nsvs" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_exclusive_key_wzowa767ta" AS ("at" bigint, "id" "pg_catalog"."bytea", "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_exclusive_key_wzowa767ta" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_exhausted_b7vw3kr3ga" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_exhausted_b7vw3kr3ga" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_failed_whle4q3tfz" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_failed_whle4q3tfz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_failed_xgisrf6j6c" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_failed_xgisrf6j6c" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_fenced_az3wgw7wqn" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_fenced_az3wgw7wqn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_finish_ogg5pos45m" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_finish_ogg5pos45m" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_gold_finish_output_4i7orhsobc" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_gold_finish_output_4i7orhsobc" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_gold_input_sn6z2q6ewg" AS ("build" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_gold_input_sn6z2q6ewg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_held_beqinxcm4u" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_held_beqinxcm4u" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_refusal_vrfvt7mta6" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_refusal_vrfvt7mta6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_result_ywi6nlfip5" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_result_ywi6nlfip5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_result_kv2qoi5bnb" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_result_kv2qoi5bnb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_retry_jc63sun2tg" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_retry_jc63sun2tg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_root_2xupu7cqd5" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_root_2xupu7cqd5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_scope_bqdt3mvvbe" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_scope_bqdt3mvvbe" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_skipped_b42j2w7xg7" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_skipped_b42j2w7xg7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_start_step_vmavbwndfe" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_start_step_vmavbwndfe" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_step_7tihteh2pr" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_step_7tihteh2pr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_sync_step_m6ct4fzeyp" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_sync_step_m6ct4fzeyp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_sync_run_finish_output_g6f2d63t5m" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_sync_run_finish_output_g6f2d63t5m" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_sync_sync_run_input_p7zdr2mx6u" AS ("relation" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "run" bigint, "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_sync_sync_run_input_p7zdr2mx6u" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_admitted_2olpq3ijhh" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_admitted_2olpq3ijhh" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_admitted_w3c7v3pa72" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_admitted_w3c7v3pa72" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_claim_i3uhdmkbxb" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_claim_i3uhdmkbxb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_claim_dhuggrwo23" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "until" bigint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_claim_dhuggrwo23" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_deliver_input_vgdxtcrlyr" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_deliver_input_vgdxtcrlyr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_deliver_input_j777a6bjlr" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_deliver_input_j777a6bjlr" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_deliver_output_mq4mgxg6si" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_deliver_output_mq4mgxg6si" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_done_y4syizacty" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_done_y4syizacty" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_done_lkxzz4ly5f" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_done_lkxzz4ly5f" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_ended_rvk77rl2nz" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_ended_rvk77rl2nz" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_ended_bzioabh4qp" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_ended_bzioabh4qp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_exhausted_2ncjnd77kn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_exhausted_2ncjnd77kn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_failed_nfsptfwxmn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_failed_nfsptfwxmn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_failed_c2yl76nmvn" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_failed_c2yl76nmvn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_fenced_hzkorh56h3" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_fenced_hzkorh56h3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_finish_3nmfqdiok4" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_finish_3nmfqdiok4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_held_flxiek3vjj" AS ("attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_held_flxiek3vjj" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_refusal_j3mr74xgsn" AS ("law" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_refusal_j3mr74xgsn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_result_u3kimkch34" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_result_u3kimkch34" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_result_abfz5u3ekm" AS ("outcome" smallint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_result_abfz5u3ekm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_retry_e3axqoejnw" AS ("at" bigint, "attempt" bigint, "root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "why" smallint, "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_retry_e3axqoejnw" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_root_335pazrom4" AS ("at" bigint, "key" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "kind" smallint, "root" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_root_335pazrom4" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_scope_hbw6tsozx3" AS ("root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_scope_hbw6tsozx3" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_skipped_enduplp2sb" AS ("by" "pg_catalog"."bytea", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_skipped_enduplp2sb" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_start_step_uqxspftyjp" AS ("ordinal" bigint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_start_step_uqxspftyjp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_step_vfohsjuo44" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_step_vfohsjuo44" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_olds_writeback_step_7i7j5wikk5" AS ("due" bigint, "kind" smallint, "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "step" "pg_catalog"."bytea");

REVOKE ALL ON TYPE "__grizzle_slice"."delta_olds_writeback_step_7i7j5wikk5" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_writeback_finish_output_w6kimhtucp" AS ("root" "pg_catalog"."bytea", "step" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_writeback_finish_output_w6kimhtucp" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."delta_news_writeback_writeback_input_f2nhoh67hl" AS ("attempt" "pg_catalog"."text" COLLATE "pg_catalog"."pg_c_utf8", "root" "pg_catalog"."bytea", "scope" "pg_catalog"."bytea", "__count" smallint);

REVOKE ALL ON TYPE "__grizzle_slice"."delta_news_writeback_writeback_input_f2nhoh67hl" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_assign_root_4pvrpth5fl" AS ("__delta_news_assign_root_jpwrudh7et" "__grizzle_slice"."delta_news_assign_root_jpwrudh7et"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_assign_root_4pvrpth5fl" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_chain_root_qx7iufxwpl" AS ("__delta_news_chain_root_caitkfja5x" "__grizzle_slice"."delta_news_chain_root_caitkfja5x"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_chain_root_qx7iufxwpl" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_clock_hourly_key_ydvipbg7tv" AS ("__delta_news_clock_hourly_key_4zmfu4ovut" "__grizzle_slice"."delta_news_clock_hourly_key_4zmfu4ovut"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_clock_hourly_key_ydvipbg7tv" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_clock_rechime_key_sasdq5plqx" AS ("__delta_news_clock_rechime_key_wkt7pfvu4s" "__grizzle_slice"."delta_news_clock_rechime_key_wkt7pfvu4s"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_clock_rechime_key_sasdq5plqx" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_clock_root_q4palebdno" AS ("__delta_news_clock_root_uvx6zrhsln" "__grizzle_slice"."delta_news_clock_root_uvx6zrhsln"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_clock_root_q4palebdno" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_fan_claim_ym5hc4llzo" AS ("__delta_news_fan_claim_zsj3o3urs6" "__grizzle_slice"."delta_news_fan_claim_zsj3o3urs6"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_fan_claim_ym5hc4llzo" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_fan_ended_ice4xhghgy" AS ("__delta_olds_fan_ended_tjmqbfdtfk" "__grizzle_slice"."delta_olds_fan_ended_tjmqbfdtfk"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_fan_ended_ice4xhghgy" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_fan_held_yw46rmh74b" AS ("__delta_olds_fan_held_475pn7x3qd" "__grizzle_slice"."delta_olds_fan_held_475pn7x3qd"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_fan_held_yw46rmh74b" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_fan_hold_jetlhkoz22" AS ("__delta_news_fan_hold_2p3dmwxdbz" "__grizzle_slice"."delta_news_fan_hold_2p3dmwxdbz"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_fan_hold_jetlhkoz22" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_fan_root_sfr5dg62tg" AS ("__delta_news_fan_root_plxqrxvmkc" "__grizzle_slice"."delta_news_fan_root_plxqrxvmkc"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_fan_root_sfr5dg62tg" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_fan_wanted_key_hrh3wcnhxm" AS ("__delta_news_fan_wanted_key_vztcyuqygi" "__grizzle_slice"."delta_news_fan_wanted_key_vztcyuqygi"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_fan_wanted_key_hrh3wcnhxm" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_retry_root_owqbahthw6" AS ("__delta_news_retry_root_cazfzq63kx" "__grizzle_slice"."delta_news_retry_root_cazfzq63kx"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_retry_root_owqbahthw6" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_review_claim_glv5vx3da2" AS ("__delta_news_review_claim_i5hl6qvsef" "__grizzle_slice"."delta_news_review_claim_i5hl6qvsef"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_review_claim_glv5vx3da2" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_review_ended_jbmgpebaar" AS ("__delta_olds_review_ended_bn5pvmokhd" "__grizzle_slice"."delta_olds_review_ended_bn5pvmokhd"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_review_ended_jbmgpebaar" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_review_held_4ail55mm7j" AS ("__delta_olds_review_held_e3ehuz7pwb" "__grizzle_slice"."delta_olds_review_held_e3ehuz7pwb"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_review_held_4ail55mm7j" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_review_hold_bfeubepxdn" AS ("__delta_news_review_hold_ljgnqs2466" "__grizzle_slice"."delta_news_review_hold_ljgnqs2466"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_review_hold_bfeubepxdn" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_review_root_ipvkra6gx2" AS ("__delta_news_review_root_2l5i5rqfjb" "__grizzle_slice"."delta_news_review_root_2l5i5rqfjb"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_review_root_ipvkra6gx2" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_sync_root_3t6xlnbra7" AS ("__delta_news_sync_root_2xupu7cqd5" "__grizzle_slice"."delta_news_sync_root_2xupu7cqd5"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_sync_root_3t6xlnbra7" FROM PUBLIC;

CREATE TYPE "__grizzle_slice"."judge_netted_writeback_root_ryktmkcct2" AS ("__delta_news_writeback_root_335pazrom4" "__grizzle_slice"."delta_news_writeback_root_335pazrom4"[]);

REVOKE ALL ON TYPE "__grizzle_slice"."judge_netted_writeback_root_ryktmkcct2" FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."refuse"("state" "pg_catalog"."text", "constraint_name" "pg_catalog"."text", "detail" "pg_catalog"."text") RETURNS boolean
LANGUAGE plpgsql VOLATILE PARALLEL SAFE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
BEGIN
  RAISE EXCEPTION 'grizzle refused the statement' USING ERRCODE = "state", CONSTRAINT = "constraint_name", DETAIL = "detail";
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."refuse"("pg_catalog"."text", "pg_catalog"."text", "pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."borrow"("ids" bigint[], "exclusive" boolean[]) RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
DECLARE
  "taken" "pg_catalog"."text";
BEGIN
  FOR "at" IN 1 .. "pg_catalog"."cardinality"("ids") LOOP "taken" := CASE WHEN ("exclusive")["at"] THEN "pg_catalog"."pg_advisory_xact_lock"(("ids")["at"]) ELSE "pg_catalog"."pg_advisory_xact_lock_shared"(("ids")["at"]) END::"pg_catalog"."text"; END LOOP;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."borrow"(bigint[], boolean[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."borrow_escalating"("ids" bigint[], "exclusive" boolean[], "reserve" bigint, "bulk" bigint[]) RETURNS "pg_catalog"."void"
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
  FOR "taken_id", "taken_exclusive", "taken_place" IN WITH "r1"("c1", "c2", "c3", "c4") AS (SELECT ("ids")["r3"."c3"], ("exclusive")["r3"."c3"], "r3"."c3", ("ids")["r3"."c3"] & (-281474976710656)::bigint FROM "pg_catalog"."generate_subscripts"("ids", 1) AS "r3"("c3")), "r2"("c4", "c6", "c7", "c8") AS (SELECT "r4"."c4", "r4"."c6", "r4"."c7", ("r4"."c5" + 1::bigint) * "pg_catalog"."sum"(CASE WHEN "r4"."c7" THEN 1::bigint ELSE 0::bigint END) OVER () <= "pg_catalog"."current_setting"('max_locks_per_transaction'::"pg_catalog"."text")::integer - "reserve" - COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_held'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '0'::"pg_catalog"."text")::integer - "pg_catalog"."sum"(CASE WHEN "r4"."c7" THEN 0::bigint ELSE "r4"."c5" END) OVER () FROM (SELECT "r5"."c4", "pg_catalog"."count"(*), "pg_catalog"."min"("r5"."c3"), "r5"."c4" = ANY ("bulk") AND NOT "r5"."c4" = ANY (COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_shared_kinds'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '{}'::"pg_catalog"."text")::bigint[]) FROM "r1" AS "r5" GROUP BY "r5"."c4") AS "r4"("c4", "c5", "c6", "c7")) SELECT DISTINCT "r6"."c1", "r6"."c2", "r6"."c3" FROM (SELECT "r7"."c1", "r7"."c2", "r7"."c3" FROM (SELECT "r8"."c1", "r8"."c2", "r8"."c3" FROM "r1" AS "r8" JOIN "r2" AS "r9" ON "r9"."c4" = "r8"."c4" WHERE NOT "r9"."c7" OR "r9"."c8" OFFSET 0) AS "r7"("c1", "c2", "c3") UNION ALL SELECT "r10"."c1", "r10"."c2", "r10"."c3" FROM (SELECT "r11"."c4", NOT "r11"."c8", "r11"."c6" FROM "r2" AS "r11" WHERE "r11"."c7" OFFSET 0) AS "r10"("c1", "c2", "c3")) AS "r6"("c1", "c2", "c3") ORDER BY "r6"."c3", "r6"."c1" LOOP PERFORM CASE WHEN "taken_id" = "taken_id" & (-281474976710656)::bigint THEN CASE WHEN "taken_exclusive" THEN "pg_catalog"."pg_advisory_xact_lock"(('"__grizzle_slice"."ledger_head"'::"pg_catalog"."regclass")::integer, ("taken_id" >> 48 & 65535::bigint)::integer) ELSE "pg_catalog"."pg_advisory_xact_lock_shared"(('"__grizzle_slice"."ledger_head"'::"pg_catalog"."regclass")::integer, ("taken_id" >> 48 & 65535::bigint)::integer) END ELSE CASE WHEN "taken_exclusive" THEN "pg_catalog"."pg_advisory_xact_lock"("taken_id") ELSE "pg_catalog"."pg_advisory_xact_lock_shared"("taken_id") END END; "taken_ids" := "taken_ids" || "taken_id"; "taken_modes" := "taken_modes" || "taken_exclusive"; END LOOP;
  PERFORM "pg_catalog"."set_config"('grizzle.__borrow_held'::"pg_catalog"."text", (COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_held'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '0'::"pg_catalog"."text")::integer + "pg_catalog"."cardinality"("taken_ids"))::"pg_catalog"."text", true), "pg_catalog"."set_config"('grizzle.__borrow_shared_kinds'::"pg_catalog"."text", (COALESCE(NULLIF("pg_catalog"."current_setting"('grizzle.__borrow_shared_kinds'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), '{}'::"pg_catalog"."text")::bigint[] || ARRAY(SELECT ("taken_ids")["r12"."c1"] FROM "pg_catalog"."generate_subscripts"("taken_ids", 1) AS "r12"("c1") WHERE NOT ("taken_modes")["r12"."c1"] AND ("taken_ids")["r12"."c1"] = ("taken_ids")["r12"."c1"] & (-281474976710656)::bigint ORDER BY "r12"."c1"))::"pg_catalog"."text", true);
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."borrow_escalating"(bigint[], boolean[], bigint, bigint[]) FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."lock_protocol"() RETURNS "pg_catalog"."text"
LANGUAGE sql IMMUTABLE PARALLEL SAFE SECURITY INVOKER
RETURN 'a4f650ff4a7e0a6660f23b5f65dd69799f2c6168aed286423c17243e33e14bfd'::"pg_catalog"."text";

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."lock_protocol"() FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."snapshot_guard"("fingerprint" "pg_catalog"."text") RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'SEQ_SCAN(r2@r1) NO_GATHER(r2@r1) INDEX_ONLY_SCAN(r4@r3 __grizzle_slice.__ledger_run_pk) NO_GATHER(r4@r3)'
AS $$
DECLARE
  "verdict" "pg_catalog"."text";
BEGIN
  "verdict" := COALESCE((SELECT "r1"."c1" FROM (SELECT CASE WHEN NOT "r2"."complete" THEN 'migrating'::"pg_catalog"."text" WHEN "r2"."target" = "pg_catalog"."decode"("fingerprint", 'hex'::"pg_catalog"."text") THEN 'admitted'::"pg_catalog"."text" ELSE 'migrated'::"pg_catalog"."text" END FROM "__grizzle_slice"."ledger_head" AS "r2" OFFSET 0) AS "r1"("c1")), 'migrated'::"pg_catalog"."text");
  IF "verdict" = 'admitted'::"pg_catalog"."text" THEN ELSE IF EXISTS (SELECT "r3"."c1" FROM (SELECT true FROM "__grizzle_slice"."ledger_run" AS "r4" WHERE "r4"."__target" = "pg_catalog"."decode"("fingerprint", 'hex'::"pg_catalog"."text") OFFSET 0) AS "r3"("c1")) THEN "verdict" := 'admitted'::"pg_catalog"."text"; END IF; END IF;
  IF "verdict" = 'migrating'::"pg_catalog"."text" THEN RAISE EXCEPTION 'a grizzle migration of this schema is running or stopped part-way' USING ERRCODE = '55Z02'::"pg_catalog"."text"; ELSIF "verdict" <> 'admitted'::"pg_catalog"."text" THEN RAISE EXCEPTION 'the latest grizzle migration of this schema is not the snapshot of this Db' USING ERRCODE = '55Z01'::"pg_catalog"."text"; END IF;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."snapshot_guard"("pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."claims"() RETURNS "pg_catalog"."text"
LANGUAGE plpgsql VOLATILE PARALLEL RESTRICTED SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_SCAN(r2@r1 __grizzle_slice.__sessions_pk) NO_GATHER(r2@r1)'
AS $$
BEGIN
  RETURN (SELECT "r1"."c1" FROM (SELECT CASE WHEN "pg_catalog"."left"(COALESCE("pg_catalog"."current_setting"('grizzle.claims'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), 64) = "pg_catalog"."encode"("pg_catalog"."sha256"("pg_catalog"."uuid_send"("r2"."__secret") || "pg_catalog"."sha256"("pg_catalog"."convert_to"((("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "pg_catalog"."transaction_timestamp"()) * 1000000::numeric)::bigint)::"pg_catalog"."text" || ':'::"pg_catalog"."text" || "pg_catalog"."substring"(COALESCE("pg_catalog"."current_setting"('grizzle.claims'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), 65), 'UTF8'::"pg_catalog"."text"))), 'hex'::"pg_catalog"."text") THEN "pg_catalog"."substring"(COALESCE("pg_catalog"."current_setting"('grizzle.claims'::"pg_catalog"."text", true), ''::"pg_catalog"."text"), 65) ELSE ''::"pg_catalog"."text" END FROM "__grizzle_slice"."sessions" AS "r2" WHERE "r2"."__pid" = "pg_catalog"."pg_backend_pid"() OFFSET 0) AS "r1"("c1"));
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."claims"() FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."enter_claims"("key" "pg_catalog"."uuid", "document" "pg_catalog"."text") RETURNS "pg_catalog"."void"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = 'INDEX_SCAN(r2@r1 __grizzle_slice.__sessions_pk) NO_GATHER(r2@r1)'
AS $$
BEGIN
  IF NOT COALESCE((SELECT "r1"."c1" FROM (SELECT "r2"."__secret" = "key" FROM "__grizzle_slice"."sessions" AS "r2" WHERE "r2"."__pid" = "pg_catalog"."pg_backend_pid"() OFFSET 0) AS "r1"("c1")), false) THEN RAISE EXCEPTION 'these claims are refused: the key is not this session''s secret, or no seal sealed it' USING ERRCODE = '28Z01'::"pg_catalog"."text"; END IF;
  PERFORM "pg_catalog"."set_config"('grizzle.claims'::"pg_catalog"."text", "pg_catalog"."encode"("pg_catalog"."sha256"("pg_catalog"."uuid_send"("key") || "pg_catalog"."sha256"("pg_catalog"."convert_to"((("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "pg_catalog"."transaction_timestamp"()) * 1000000::numeric)::bigint)::"pg_catalog"."text" || ':'::"pg_catalog"."text" || "document", 'UTF8'::"pg_catalog"."text"))), 'hex'::"pg_catalog"."text") || "document", true);
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."enter_claims"("pg_catalog"."uuid", "pg_catalog"."text") FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."seal_session"() RETURNS "pg_catalog"."uuid"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
DECLARE
  "begun" bigint;
  "sealed" "pg_catalog"."uuid";
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "pg_catalog"."pg_get_loaded_modules"() AS "r1"("c1", "c2", "c3") WHERE "r1"."c1" = 'pg_plan_advice'::"pg_catalog"."text") THEN RAISE EXCEPTION 'pg_plan_advice is not loaded in this session: a superuser loads it for the database (ALTER DATABASE ... SET session_preload_libraries = ''pg_plan_advice'') or for the server (shared_preload_libraries = ''pg_plan_advice'')' USING ERRCODE = '55Z04'::"pg_catalog"."text"; END IF;
  "begun" := (SELECT ("pg_catalog"."extract"('epoch'::"pg_catalog"."text", "r2"."c11") * 1000000::numeric)::bigint FROM "pg_catalog"."pg_stat_get_activity"("pg_catalog"."pg_backend_pid"()) AS "r2"("c1", "c2", "c3", "c4", "c5", "c6", "c7", "c8", "c9", "c10", "c11"));
  INSERT INTO "__grizzle_slice"."sessions" AS "r3" ("__pid", "__started", "__secret") VALUES ("pg_catalog"."pg_backend_pid"(), "begun", "pg_catalog"."gen_random_uuid"()) ON CONFLICT ("__pid") DO UPDATE SET "__started" = EXCLUDED."__started", "__secret" = EXCLUDED."__secret" WHERE "r3"."__started" <> EXCLUDED."__started" RETURNING "r3"."__secret" INTO "sealed";
  IF "pg_catalog"."num_nulls"("sealed") = 1 THEN RAISE EXCEPTION 'a session is sealed once: this one is sealed already' USING ERRCODE = '55Z05'::"pg_catalog"."text"; END IF;
  RETURN "sealed";
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."seal_session"() FROM PUBLIC;

CREATE OR REPLACE FUNCTION "__grizzle_slice"."truncate_guard"() RETURNS "pg_catalog"."trigger"
LANGUAGE plpgsql VOLATILE SECURITY DEFINER SET search_path = "pg_catalog", "pg_temp" SET pg_plan_advice.advice = ''
AS $$
BEGIN
  RAISE EXCEPTION 'a TRUNCATE of a table removes its rows past every law and stored relation over them' USING ERRCODE = 'insufficient_privilege'::"pg_catalog"."text", CONSTRAINT = '__truncate'::"pg_catalog"."text", SCHEMA = TG_TABLE_SCHEMA, TABLE = TG_TABLE_NAME, HINT = 'delete its rows: a DELETE is judged'::"pg_catalog"."text";
  RETURN NEW;
END
$$;

REVOKE EXECUTE ON FUNCTION "__grizzle_slice"."truncate_guard"() FROM PUBLIC;

CREATE TABLE "__grizzle_slice"."ledger_run" (
  "__target" "__grizzle_slice"."sha256" NOT NULL,
  CONSTRAINT "__ledger_run_pk" PRIMARY KEY ("__target")
);

REVOKE ALL ON TABLE "__grizzle_slice"."ledger_run" FROM PUBLIC;

COMMENT ON FUNCTION "__grizzle_slice"."constant_itgooamgwu"() IS 'closed constant 2326bf7f52edd7b5c7523408d445aa1e96f2741e2c7395824b11bbca739cd639';

COMMENT ON FUNCTION "__grizzle_slice"."constant_eq577tindj"() IS 'closed constant b24eeaa98f423c4c1d92f643c7554c1ce54596cc04a269d8fd1c350f7af5ff40';

COMMENT ON FUNCTION "__grizzle_slice"."constant_ejkw66w2je"() IS 'closed constant c0425c74dfc7eff7c10920bb9b085c2f0b3353baca0710384369fe1232e405b8';

COMMENT ON FUNCTION "__grizzle_slice"."text_digest_t4dd2q37je"("pg_catalog"."text") IS 'library function textDigest (5b799d45e1e1dfe16d79af784d61db69c85462f75c00d450340f92fd5f14b049)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_assignment_input_mode_names_w3ldolcqbb"() IS 'names of roster AssignAssignmentInputMode (da179d771441245bb5c445fd5357c17c06fadf9a10df8441f8c4ee2d73601612)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_decide_input_mode_names_zoydpw665o"() IS 'names of roster AssignDecideInputMode (da179d771441245bb5c445fd5357c17c06fadf9a10df8441f8c4ee2d73601612)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_decide_output_stage_names_ehhgk5bunv"() IS 'names of roster AssignDecideOutputStage (339c465d1efa6f01b66b7f28251a710c6ef4b703c2ae24784db44b69786c3ad6)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_embed_input_mode_names_5jkwmsqq3r"() IS 'names of roster AssignEmbedInputMode (da179d771441245bb5c445fd5357c17c06fadf9a10df8441f8c4ee2d73601612)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_kind_names_rtvscvwquk"() IS 'names of roster AssignKind (89a3cbff0adc5997cf87a5c997d0ac5c2f0e099c2743f1579471dc5d45703b53)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_outcome_names_2mccfiah6k"() IS 'names of roster AssignOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_pausable_names_r7pjdx7o42"() IS 'names of roster AssignPausable (1c3fe9c5114875213e61eef4023fbb27b30c5ca204b84f617d53b3a1262d2815)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_retry_why_names_5ckzenntb2"() IS 'names of roster AssignRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_root_kind_names_opbaefdfbo"() IS 'names of roster AssignRootKind (1c3fe9c5114875213e61eef4023fbb27b30c5ca204b84f617d53b3a1262d2815)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_chain_run_input_feed_names_byxgsvzik7"() IS 'names of roster ChainChainRunInputFeed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_kind_names_oubqrwjyau"() IS 'names of roster ChainKind (e7bcf98ec63bf066e30e455f58e78f32232c8dc01b1a10cba9914a6fa99d1e74)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_ordered_input_feed_names_dwtixlgyrd"() IS 'names of roster ChainOrderedInputFeed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_outcome_names_vo4tgqx6qh"() IS 'names of roster ChainOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_page_input_feed_names_dxuyhzkiur"() IS 'names of roster ChainPageInputFeed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_page_input_from_names_ku2qtoe6pd"() IS 'names of roster ChainPageInputFrom (a0b7075bf3ef413315610399f265840b88d55a314f62c0a2783665602d3efce8)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_page_output_next_names_3ixodf7sbn"() IS 'names of roster ChainPageOutputNext (533ed7b8c412f0b3c3848570ab94f5ff3677da5a7bd571f000b2612d0e03552d)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_pausable_names_vjdoymenyq"() IS 'names of roster ChainPausable (841dc700e92bf9c4635d6a6a2b0640acdab5fd7c3bcd500bbb711741ab48d7eb)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_retry_why_names_zmog33hzfy"() IS 'names of roster ChainRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_root_kind_names_ndmuh43zki"() IS 'names of roster ChainRootKind (841dc700e92bf9c4635d6a6a2b0640acdab5fd7c3bcd500bbb711741ab48d7eb)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_kind_names_lxfobcij5m"() IS 'names of roster ClockKind (69ec22830b5eb175a223c3b67a51c3f573ed470776030f7125e7aca08ba88935)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_outcome_names_rqtqczot4q"() IS 'names of roster ClockOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_pausable_names_iyjmsksr2j"() IS 'names of roster ClockPausable (a0a674b39e48bca9bd8761142e8c576770b92d7706d8ae486e8a7195168ed685)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_retry_why_names_pjdgx4s6a4"() IS 'names of roster ClockRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_root_kind_names_fup7pv6wxg"() IS 'names of roster ClockRootKind (a0a674b39e48bca9bd8761142e8c576770b92d7706d8ae486e8a7195168ed685)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_child_kind_names_i6k53d3e2e"() IS 'names of roster FanChildKind (8ded20e9870697347aad8af4862ccc68f6964e6f66ab9fd021269b219a0d455a)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_kind_names_6jgkvuzg33"() IS 'names of roster FanKind (f0b7414eff40e4de2ddd8656d69b20e0a311df5847900584e11891d869c9169c)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_outcome_names_7pbhseigfj"() IS 'names of roster FanOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_pausable_names_fpk6cvxfiv"() IS 'names of roster FanPausable (cb358d730ebdebd3a9c3a57e1163016923372f8895e0dde2377cbc07aa22f3b4)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_resource_names_tugc7yp6xo"() IS 'names of roster FanResource (5bea949a8ab6e8182609b54fd43410c2c13a5abe4a43bb2905848fd3ad333c76)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_retry_why_names_shpypqrqhk"() IS 'names of roster FanRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_root_kind_names_jqlbcidhe6"() IS 'names of roster FanRootKind (e3fe543965aa8ef0f48182f18100dd7512f09c57343e7fde5cda628087d096ed)';

COMMENT ON FUNCTION "__grizzle_slice"."feed_names_azjbqebc6i"() IS 'names of roster Feed (680decfc5f7c5dce0a8514706351fe286818e7840b3167b02f53f9918a3f7e66)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_kind_names_yg2tu5rejg"() IS 'names of roster RetryKind (52d1641ee7becdce043e47817f26bcd0053f8104ccc945dc8eee1631d285632a)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_outcome_names_zzz2kawwsa"() IS 'names of roster RetryOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_pausable_names_hen5ycf77m"() IS 'names of roster RetryPausable (5afc5b4d0dc688a8cb761da4f852c480fcc608475687c142d6abd7f05faf8f28)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_retry_why_names_pwmdyzqghs"() IS 'names of roster RetryRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_root_kind_names_bhf4onc7wq"() IS 'names of roster RetryRootKind (5afc5b4d0dc688a8cb761da4f852c480fcc608475687c142d6abd7f05faf8f28)';

COMMENT ON FUNCTION "__grizzle_slice"."review_child_kind_names_jn3iwx7yal"() IS 'names of roster ReviewChildKind (e585af7cda5f761a356c3a25337e96da40d454ae758150759a49577600d2f0b2)';

COMMENT ON FUNCTION "__grizzle_slice"."review_kind_names_j4pukr2klj"() IS 'names of roster ReviewKind (0c55b46af9d21a92397a045d5a98b91cd92ae1cee79a210d6d92ca722f50c804)';

COMMENT ON FUNCTION "__grizzle_slice"."review_outcome_names_nlfaf7zb7f"() IS 'names of roster ReviewOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."review_pausable_names_uhujnxcsz6"() IS 'names of roster ReviewPausable (7ff6017ce866d4117f5ca1a9bc062a167944c3de157f8bf04e9be7ead037b00b)';

COMMENT ON FUNCTION "__grizzle_slice"."review_resource_names_ixi3gnpcnp"() IS 'names of roster ReviewResource (833b456ce4c6de0e144d62ab9a919da80622a598640450650574ef374bf96815)';

COMMENT ON FUNCTION "__grizzle_slice"."review_retry_why_names_4ux5dj2mh3"() IS 'names of roster ReviewRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."review_root_kind_names_uvxmjcavxb"() IS 'names of roster ReviewRootKind (56ff295fd83dd6bed36ee892223241caf26f3ada4b800c3c1ae54b28b7ad608e)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_kind_names_oq6b66cstu"() IS 'names of roster SyncKind (1db7074a36145942b21817905eb40c653b0824cd2fa05fe9b9549907562b977c)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_outcome_names_xzb4y4xgki"() IS 'names of roster SyncOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_pausable_names_3hzpsqgfjl"() IS 'names of roster SyncPausable (5599aacd43f74e79063c3306c8bd73db92d44f3dcabfcb5d022a7900cfa5c56a)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_retry_why_names_o3uvvn3247"() IS 'names of roster SyncRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_root_kind_names_drp422srbk"() IS 'names of roster SyncRootKind (5599aacd43f74e79063c3306c8bd73db92d44f3dcabfcb5d022a7900cfa5c56a)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_kind_names_dbe6fofbjq"() IS 'names of roster WritebackKind (54a3dcd1be7f6066502214901f3047974d0f174a6228e1bc4f2d0ecb861e3a57)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_outcome_names_oq43xsnmec"() IS 'names of roster WritebackOutcome (82a110e4a67b9eb26002a0d95cd17a2a11bb93419b6bbcf77b61d96796e4106a)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_pausable_names_mqzeerbulh"() IS 'names of roster WritebackPausable (f92156d78e6d6b3d8acddabc8c25f812877811ffa6d2b4a84de1d6ef10fc80c2)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_retry_why_names_7a7eowjbic"() IS 'names of roster WritebackRetryWhy (c7fd48b2222fc91d61fd8e434aa866d10c4717f9518054518655246cdaba35af)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_root_kind_names_bz7cmi256x"() IS 'names of roster WritebackRootKind (f92156d78e6d6b3d8acddabc8c25f812877811ffa6d2b4a84de1d6ef10fc80c2)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_assignment_input_mode_live_nvlduwhvfs"() IS 'live codes of roster AssignAssignmentInputMode (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_decide_input_mode_live_bpk4ps2tf3"() IS 'live codes of roster AssignDecideInputMode (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_decide_output_stage_live_j54g2pdkhy"() IS 'live codes of roster AssignDecideOutputStage (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_embed_input_mode_live_r26iyj4yp6"() IS 'live codes of roster AssignEmbedInputMode (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_kind_live_epoonlekfm"() IS 'live codes of roster AssignKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_outcome_live_3t7oirgwzl"() IS 'live codes of roster AssignOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_pausable_live_spku342qp6"() IS 'live codes of roster AssignPausable (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_retry_why_live_qfzksuyq3m"() IS 'live codes of roster AssignRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."assign_root_kind_live_nccqmed4lq"() IS 'live codes of roster AssignRootKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_chain_run_input_feed_live_iopwed3csj"() IS 'live codes of roster ChainChainRunInputFeed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_kind_live_4t2tj7pchx"() IS 'live codes of roster ChainKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_ordered_input_feed_live_4rmnc5y7hz"() IS 'live codes of roster ChainOrderedInputFeed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_outcome_live_azc7nb42gy"() IS 'live codes of roster ChainOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_page_input_feed_live_zxgp5dub6j"() IS 'live codes of roster ChainPageInputFeed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_page_input_from_live_r35s66wk4y"() IS 'live codes of roster ChainPageInputFrom (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_page_output_next_live_3bxlnze7vj"() IS 'live codes of roster ChainPageOutputNext (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_pausable_live_ozpbw3gnsu"() IS 'live codes of roster ChainPausable (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_retry_why_live_m5qnitynhz"() IS 'live codes of roster ChainRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."chain_root_kind_live_mnlnztwbz2"() IS 'live codes of roster ChainRootKind (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_kind_live_g4iaspitem"() IS 'live codes of roster ClockKind (591ae590686ec68aa03e699030fe62fdeae06b893d263428aab7d66397d0f1fe)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_outcome_live_q7vjmi72sr"() IS 'live codes of roster ClockOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_pausable_live_ls4ahapzxe"() IS 'live codes of roster ClockPausable (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_retry_why_live_auqnukeed5"() IS 'live codes of roster ClockRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."clock_root_kind_live_mujq3yqac3"() IS 'live codes of roster ClockRootKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_child_kind_live_lzght2aqpn"() IS 'live codes of roster FanChildKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_kind_live_wcuqzqhqwl"() IS 'live codes of roster FanKind (81c5f5fc8ba40698944d57540929dee29893d3bf66a84aacfe8dc2be09d996e3)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_outcome_live_nos3iqln54"() IS 'live codes of roster FanOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_pausable_live_m2rf37xwjt"() IS 'live codes of roster FanPausable (591ae590686ec68aa03e699030fe62fdeae06b893d263428aab7d66397d0f1fe)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_resource_live_yqyw4ee5fp"() IS 'live codes of roster FanResource (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_retry_why_live_yom5egfb4x"() IS 'live codes of roster FanRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."fan_root_kind_live_zwogjm2ro3"() IS 'live codes of roster FanRootKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."feed_live_pfwkvulieq"() IS 'live codes of roster Feed (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_kind_live_lujs5xc25d"() IS 'live codes of roster RetryKind (81c5f5fc8ba40698944d57540929dee29893d3bf66a84aacfe8dc2be09d996e3)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_outcome_live_fdo5qezp4f"() IS 'live codes of roster RetryOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_pausable_live_buioe34fit"() IS 'live codes of roster RetryPausable (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_retry_why_live_p4et7ysqjo"() IS 'live codes of roster RetryRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."retry_root_kind_live_euautuyuhd"() IS 'live codes of roster RetryRootKind (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."review_child_kind_live_xb5v52t6gq"() IS 'live codes of roster ReviewChildKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."review_kind_live_3egbkjww5a"() IS 'live codes of roster ReviewKind (591ae590686ec68aa03e699030fe62fdeae06b893d263428aab7d66397d0f1fe)';

COMMENT ON FUNCTION "__grizzle_slice"."review_outcome_live_svq4irpcsp"() IS 'live codes of roster ReviewOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."review_pausable_live_at7bdrj2is"() IS 'live codes of roster ReviewPausable (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."review_resource_live_bbskolaran"() IS 'live codes of roster ReviewResource (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."review_retry_why_live_sp7od4pwim"() IS 'live codes of roster ReviewRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."review_root_kind_live_vkjzjpusnp"() IS 'live codes of roster ReviewRootKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_kind_live_mrzzgu2rqf"() IS 'live codes of roster SyncKind (b74579d3b64ecff081cab2731adb2464f839e99b2eed45d65b3c1547c74f2de1)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_outcome_live_7gndrvrenw"() IS 'live codes of roster SyncOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_pausable_live_7gx4kdgs6e"() IS 'live codes of roster SyncPausable (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_retry_why_live_t6r5ysh2pa"() IS 'live codes of roster SyncRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."sync_root_kind_live_vi4cdymudd"() IS 'live codes of roster SyncRootKind (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_kind_live_gxqp25qbem"() IS 'live codes of roster WritebackKind (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_outcome_live_haxkgy2wa4"() IS 'live codes of roster WritebackOutcome (f80b6953419f9aa8ea93323a6d5e3f06182c57018d537842383ceca681622491)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_pausable_live_rwjxemvunq"() IS 'live codes of roster WritebackPausable (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_retry_why_live_6vffrr6k2o"() IS 'live codes of roster WritebackRetryWhy (172efd8b2eef24193d3dce248edca3d8416daad89c20bd6348c3a5d0e86d4d5b)';

COMMENT ON FUNCTION "__grizzle_slice"."writeback_root_kind_live_ifibfl2f7i"() IS 'live codes of roster WritebackRootKind (d7a5edc3955cc1a7992fa761c9cc9bd7d80a48366065a6306e8b39e1ca3932ab)';

COMMENT ON FUNCTION "__grizzle_slice"."row_satmyic4tj"("pg_catalog"."text") IS 'row function 3785360d9321446eb88560a5fba1867c5f7c9ca8812f28da1bbd8a7cc9503ef5';

COMMENT ON DOMAIN "__grizzle_slice"."domain_vqpea4vif6" IS 'domain of definition 5090eaad4630876ceec14e387905c02c6c4e13ab608279af5d92e9768b82b3fa';

COMMENT ON DOMAIN "__grizzle_slice"."domain_lcubkgychz" IS 'domain of definition 534b0f4210de076dc7b5630cf506ada65542c148f72f3566ce168a3c91f8b485';

COMMENT ON DOMAIN "__grizzle_slice"."domain_4rhue24ldm" IS 'domain of definition 61283aac928bbb8d77b28ebcd8f7209b7bcd7ae09df73f712c3056eb0104d4dd';

COMMENT ON DOMAIN "__grizzle_slice"."domain_l563s3hiz6" IS 'domain of definition 6ef55d9cedf170f93d76bee3ffafd4069bbfbca3c80b2a302ad11aee07ddd6a9';

COMMENT ON DOMAIN "__grizzle_slice"."domain_k4n2uujlth" IS 'domain of definition 9c46bda996986f3f0057352b90eee7aa41d37cc4e2b3e8b198d7285b28c25746';

COMMENT ON DOMAIN "__grizzle_slice"."domain_lgpvakza3v" IS 'domain of definition af3476971228ab8cc02d333832e2950fdb6be7763c3b6555181dda4229574c2b';

COMMENT ON DOMAIN "__grizzle_slice"."text_o4zkxhedpj" IS 'text domain of definition c135b07609d23e41fcd62ac494cbafb78b95690f0bbcfd17b8c254e066453db2';

COMMENT ON DOMAIN "__grizzle_slice"."param_nearest_topic_7dmsf5vwkw" IS 'pattern domain of parameter nearest.topic of definition e5a737fbf5a18e2d7a317a0e17b2e727f3b80431e147e29e2cf856b964c0f1d6';

COMMENT ON DOMAIN "__grizzle_slice"."param_seen_learner_4y4v65tt7q" IS 'pattern domain of parameter seen.learner of definition e5a737fbf5a18e2d7a317a0e17b2e727f3b80431e147e29e2cf856b964c0f1d6';

COMMENT ON DOMAIN "slice_slice_den"."__assign_assignment_input_mode_qgsuyzj2rf" IS 'roster AssignAssignmentInputMode';

COMMENT ON DOMAIN "slice_slice_den"."__assign_decide_input_mode_uc225m6nfx" IS 'roster AssignDecideInputMode';

COMMENT ON DOMAIN "slice_slice_den"."__assign_decide_output_stage_h6m76hjspn" IS 'roster AssignDecideOutputStage';

COMMENT ON DOMAIN "slice_slice_den"."__assign_embed_input_mode_kmqv2n54cy" IS 'roster AssignEmbedInputMode';

COMMENT ON DOMAIN "slice_slice_den"."__chain_chain_run_input_feed_tu7p4zezp4" IS 'roster ChainChainRunInputFeed';

COMMENT ON DOMAIN "slice_slice_den"."__chain_ordered_input_feed_mnwz7hkicc" IS 'roster ChainOrderedInputFeed';

COMMENT ON DOMAIN "slice_slice_den"."__chain_page_input_feed_3lfpnabckm" IS 'roster ChainPageInputFeed';

COMMENT ON DOMAIN "slice_slice_den"."__chain_page_input_from_ljl7e7xtn7" IS 'roster ChainPageInputFrom';

COMMENT ON DOMAIN "slice_slice_den"."__chain_page_output_next_xyyqk634nh" IS 'roster ChainPageOutputNext';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_admitted_smo7hs5yek" IS 'delta of news of AssignAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_admitted_wmcvkb6e4e" IS 'delta of olds of AssignAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_asked_4eajwmnsge" IS 'delta of news of AssignAsked';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_assignment_finish_output_yobfd5fdjj" IS 'delta of news of AssignAssignmentFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_7y2tsbe2wd" IS 'delta of news of AssignAssignmentInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_xm5c73tmue" IS 'delta of olds of AssignAssignmentInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_exclude_weotqkmci6" IS 'delta of news of AssignAssignmentInputExclude';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_mode_nearest_3xcc57m3yj" IS 'delta of news of AssignAssignmentInputModeNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_mode_nearest_zyxighpzr7" IS 'delta of olds of AssignAssignmentInputModeNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_mode_within_tjb5gb23fu" IS 'delta of news of AssignAssignmentInputModeWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_assignment_input_mode_within_l5fc52le2d" IS 'delta of olds of AssignAssignmentInputModeWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_assignment_input_near_e2zi7sxh3w" IS 'delta of news of AssignAssignmentInputNear';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_claim_yxpqvu52rn" IS 'delta of news of AssignClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_claim_zkjfpkrru3" IS 'delta of olds of AssignClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_6oiggnl26m" IS 'delta of news of AssignDecideInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_decide_input_qnzqyjmswa" IS 'delta of olds of AssignDecideInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_exclude_5rnek25djm" IS 'delta of news of AssignDecideInputExclude';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_mode_nearest_zukie3fjmq" IS 'delta of news of AssignDecideInputModeNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_decide_input_mode_nearest_mbisxelbnu" IS 'delta of olds of AssignDecideInputModeNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_input_mode_within_pmhhvymx6p" IS 'delta of news of AssignDecideInputModeWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_decide_input_mode_within_4m46zhuyq6" IS 'delta of olds of AssignDecideInputModeWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_bifyzqmkoh" IS 'delta of news of AssignDecideOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_decide_output_xlweivoz7d" IS 'delta of olds of AssignDecideOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_stage_rest_yujs7islmz" IS 'delta of news of AssignDecideOutputStageRest';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_decide_output_stage_rest_xx4po65rta" IS 'delta of olds of AssignDecideOutputStageRest';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_stage_serve_lw55ds2ulc" IS 'delta of news of AssignDecideOutputStageServe';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_decide_output_stage_serve_zpyfqlrgf7" IS 'delta of olds of AssignDecideOutputStageServe';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_output_weighed_frkfk2ydmp" IS 'delta of news of AssignDecideOutputWeighed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_read_nearest_7v2kyrbapz" IS 'delta of news of AssignDecideReadNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_decide_read_seen_aues63brye" IS 'delta of news of AssignDecideReadSeen';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_done_stp7bhpxgh" IS 'delta of news of AssignDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_done_nmqnttey4w" IS 'delta of olds of AssignDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_a2fkzxjwdp" IS 'delta of news of AssignEmbedInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_embed_input_sgppkqimao" IS 'delta of olds of AssignEmbedInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_exclude_kl3hwuewii" IS 'delta of news of AssignEmbedInputExclude';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_mode_nearest_xgzrbtywbh" IS 'delta of news of AssignEmbedInputModeNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_embed_input_mode_nearest_cmcng6acbb" IS 'delta of olds of AssignEmbedInputModeNearest';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_mode_within_b54dko4nq4" IS 'delta of news of AssignEmbedInputModeWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_embed_input_mode_within_2z43e3prlf" IS 'delta of olds of AssignEmbedInputModeWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_embed_input_near_lssi2x7f2d" IS 'delta of news of AssignEmbedInputNear';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_embed_output_3dm6wonzx4" IS 'delta of news of AssignEmbedOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_embed_output_jlgg44o364" IS 'delta of olds of AssignEmbedOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_ended_c5izfgbkkb" IS 'delta of news of AssignEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_ended_b2zs4xnwcd" IS 'delta of olds of AssignEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_exhausted_rnqwwvthli" IS 'delta of news of AssignExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_failed_grakzm7k3k" IS 'delta of news of AssignFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_failed_tuf4b4nfya" IS 'delta of olds of AssignFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_fenced_3gc42szg33" IS 'delta of news of AssignFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_finish_pd42qmy6ty" IS 'delta of news of AssignFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_held_cay2qfcdbr" IS 'delta of news of AssignHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_refusal_qe7smj66wt" IS 'delta of news of AssignRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_result_nenkxuarao" IS 'delta of news of AssignResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_result_d3mukvlohr" IS 'delta of olds of AssignResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_retry_hpe3l2mr4g" IS 'delta of news of AssignRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_root_jpwrudh7et" IS 'delta of news of AssignRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_scope_xu7fc4yxew" IS 'delta of olds of AssignScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_skipped_o2pvilvivt" IS 'delta of news of AssignSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_start_step_fkxxfau5q7" IS 'delta of news of AssignStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_assign_step_mtcrmlocru" IS 'delta of news of AssignStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_assign_step_tpjbwmq7xs" IS 'delta of olds of AssignStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_audit_avn4mq237e" IS 'delta of news of Audit';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_admitted_ixtkbncnwj" IS 'delta of news of ChainAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_admitted_gzmrh25u46" IS 'delta of olds of ChainAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_chain_run_finish_output_5yefccuk3f" IS 'delta of news of ChainChainRunFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_chain_run_input_kmfhavbja5" IS 'delta of news of ChainChainRunInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_claim_mql2is6znk" IS 'delta of news of ChainClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_claim_62s3ekamz4" IS 'delta of olds of ChainClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_done_nbloq73uy4" IS 'delta of news of ChainDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_done_y3diqot3tn" IS 'delta of olds of ChainDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_ended_pcy5mno2tc" IS 'delta of news of ChainEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_ended_g34ljd56jl" IS 'delta of olds of ChainEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_exhausted_q5ghvm5w3j" IS 'delta of news of ChainExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_failed_wsmpmwmekn" IS 'delta of news of ChainFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_failed_j3m4a2sgz4" IS 'delta of olds of ChainFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_fenced_36pl3s2rxc" IS 'delta of news of ChainFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_finish_y77xat4pxm" IS 'delta of news of ChainFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_held_gysxqwpv5n" IS 'delta of news of ChainHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_next_k4zhirl3za" IS 'delta of news of ChainNext';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_ordered_finish_output_eorsgytpjy" IS 'delta of news of ChainOrderedFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_ordered_input_xqpsljhn7d" IS 'delta of news of ChainOrderedInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_input_q7hcfhpqdc" IS 'delta of news of ChainPageInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_page_input_mvbfhxieib" IS 'delta of olds of ChainPageInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_input_from_after_rngqgybpks" IS 'delta of news of ChainPageInputFromAfter';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_page_input_from_after_c2tdwu2pdj" IS 'delta of olds of ChainPageInputFromAfter';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_input_from_start_lw4arzfxq3" IS 'delta of news of ChainPageInputFromStart';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_page_input_from_start_xwlzvygxw2" IS 'delta of olds of ChainPageInputFromStart';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_output_qfxx2ah5ro" IS 'delta of news of ChainPageOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_page_output_pvfjffi7l7" IS 'delta of olds of ChainPageOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_output_next_last_supp3puslo" IS 'delta of news of ChainPageOutputNextLast';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_page_output_next_last_muh5g2mjpt" IS 'delta of olds of ChainPageOutputNextLast';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_output_next_next_2vjrmgwnyk" IS 'delta of news of ChainPageOutputNextNext';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_page_output_next_next_nr4z2eyh4p" IS 'delta of olds of ChainPageOutputNextNext';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_read_earlier_drpyikrgnr" IS 'delta of news of ChainPageReadEarlier';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_read_tree_ctywcdrxs5" IS 'delta of news of ChainPageReadTree';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_page_read_weights_a2c7mpsbib" IS 'delta of news of ChainPageReadWeights';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_refusal_d6dpgkjox6" IS 'delta of news of ChainRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_result_5cgvm76apu" IS 'delta of news of ChainResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_result_hkxt4lbuwz" IS 'delta of olds of ChainResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_retry_x4u5hiwth6" IS 'delta of news of ChainRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_root_caitkfja5x" IS 'delta of news of ChainRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_scope_jr6q5yg33j" IS 'delta of olds of ChainScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_skipped_cxgtx6lphz" IS 'delta of news of ChainSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_start_step_75wqa42z3d" IS 'delta of news of ChainStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_chain_step_cyrb2e6sga" IS 'delta of news of ChainStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_chain_step_pz3xox7jeb" IS 'delta of olds of ChainStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_admitted_6vqdo5bsqt" IS 'delta of news of ClockAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_admitted_hkpieznten" IS 'delta of olds of ClockAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_chime_input_sg677fyol3" IS 'delta of news of ClockChimeInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_chime_input_gwi47qloev" IS 'delta of olds of ClockChimeInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_chime_output_fcdtjhf7wp" IS 'delta of news of ClockChimeOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_claim_3sgweuztdp" IS 'delta of news of ClockClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_claim_b4i4lzmc7a" IS 'delta of olds of ClockClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_close_input_l3733ijwad" IS 'delta of news of ClockCloseInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_close_input_zwdwhoumfn" IS 'delta of olds of ClockCloseInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_close_output_5z4bd47som" IS 'delta of news of ClockCloseOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_done_zj2527dwpq" IS 'delta of news of ClockDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_done_msgehboz2b" IS 'delta of olds of ClockDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_ended_x447hwww6k" IS 'delta of news of ClockEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_ended_loxxvpbx5y" IS 'delta of olds of ClockEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_exhausted_pldhnxpvba" IS 'delta of news of ClockExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_failed_frwwmmvhlf" IS 'delta of news of ClockFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_failed_ygxanyhjei" IS 'delta of olds of ClockFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_fenced_nb2dvi2usj" IS 'delta of news of ClockFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_finish_t6xb73vrjq" IS 'delta of news of ClockFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_held_hv2jwuo2e6" IS 'delta of news of ClockHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_hourly_finish_output_vtw3kvg3gi" IS 'delta of news of ClockHourlyFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_hourly_input_utl4urdv3j" IS 'delta of news of ClockHourlyInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_hourly_key_4zmfu4ovut" IS 'delta of news of ClockHourlyKey';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_rechime_finish_output_itkcochuzt" IS 'delta of news of ClockRechimeFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_rechime_input_wzlypfn2si" IS 'delta of news of ClockRechimeInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_rechime_key_wkt7pfvu4s" IS 'delta of news of ClockRechimeKey';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_refusal_7fospbkd7z" IS 'delta of news of ClockRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_result_45jb5vgqux" IS 'delta of news of ClockResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_result_w5ifh6a36d" IS 'delta of olds of ClockResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_retry_z2cx74uuqy" IS 'delta of news of ClockRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_root_uvx6zrhsln" IS 'delta of news of ClockRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_scope_syuwkxjvw4" IS 'delta of olds of ClockScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_sitting_finish_output_o3yqdzbb3o" IS 'delta of news of ClockSittingFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_sitting_input_elh76dfcm5" IS 'delta of news of ClockSittingInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_skipped_va2vsktul2" IS 'delta of news of ClockSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_start_step_dn3exa4m5a" IS 'delta of news of ClockStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_clock_step_tesoe64h7z" IS 'delta of news of ClockStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_clock_step_4su3hldvq6" IS 'delta of olds of ClockStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_admitted_wserbyqgah" IS 'delta of news of FanAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_admitted_ywk3zbi57r" IS 'delta of olds of FanAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_batch_finish_output_dudvud3r6d" IS 'delta of news of FanBatchFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_batch_input_eoney4fnso" IS 'delta of news of FanBatchInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_claim_zsj3o3urs6" IS 'delta of news of FanClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_claim_oho7bryry4" IS 'delta of olds of FanClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_done_mkqknrlenj" IS 'delta of news of FanDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_done_2e2uue4dzm" IS 'delta of olds of FanDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_dust_input_j7e6cfzxa6" IS 'delta of news of FanDustInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_dust_input_brmi57nhgw" IS 'delta of olds of FanDustInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_dust_output_4f72cyde2g" IS 'delta of news of FanDustOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_ended_dkfqqyjetl" IS 'delta of news of FanEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_ended_tjmqbfdtfk" IS 'delta of olds of FanEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_exclusive_key_oqmcgybfxw" IS 'delta of news of FanExclusiveKey';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_exhausted_nbclhkowrr" IS 'delta of news of FanExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_failed_2rx2ri4qns" IS 'delta of news of FanFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_failed_seab7saulj" IS 'delta of olds of FanFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_fan_run_finish_output_drcqndbomc" IS 'delta of news of FanFanRunFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_fan_run_input_jqg4zqrmfm" IS 'delta of news of FanFanRunInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_fenced_tik3zkzdfm" IS 'delta of news of FanFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_finish_4qmm3oi7fz" IS 'delta of news of FanFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_held_mgdhhftvjt" IS 'delta of news of FanHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_held_475pn7x3qd" IS 'delta of olds of FanHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_hold_2p3dmwxdbz" IS 'delta of news of FanHold';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_mop_input_7hvgmq3thc" IS 'delta of news of FanMopInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_mop_input_5uglvrqw6m" IS 'delta of olds of FanMopInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_mop_output_4uvkt6twoe" IS 'delta of news of FanMopOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_refusal_dddsshkjy5" IS 'delta of news of FanRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_result_jer6lz7zef" IS 'delta of news of FanResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_result_ai3lex2xjx" IS 'delta of olds of FanResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_retry_bgu3cv7fsu" IS 'delta of news of FanRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_root_plxqrxvmkc" IS 'delta of news of FanRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_scope_spkyghauhj" IS 'delta of olds of FanScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_skipped_mmjras5jz6" IS 'delta of news of FanSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_square_input_yf5z7lgugn" IS 'delta of news of FanSquareInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_square_input_rpzipzp65h" IS 'delta of olds of FanSquareInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_square_output_qryab4dsah" IS 'delta of news of FanSquareOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_square_read_weights_4qfxob5oix" IS 'delta of news of FanSquareReadWeights';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_start_scope_q25up4u42p" IS 'delta of news of FanStartScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_start_step_7tpzbmsflv" IS 'delta of news of FanStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_step_ntlohvrxgt" IS 'delta of news of FanStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_step_clodcvjawm" IS 'delta of olds of FanStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_sweep_finish_output_lmk444uvot" IS 'delta of news of FanSweepFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_sweep_input_7oxzdh3dgz" IS 'delta of news of FanSweepInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_wanted_finish_output_7exkwk6s62" IS 'delta of news of FanWantedFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_wanted_input_eihd4ffwia" IS 'delta of news of FanWantedInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_wanted_key_vztcyuqygi" IS 'delta of news of FanWantedKey';

COMMENT ON TYPE "__grizzle_slice"."delta_news_fan_within_whktiw5epu" IS 'delta of news of FanWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_fan_within_zx6763o5dm" IS 'delta of olds of FanWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_admitted_eviyiruyji" IS 'delta of news of RetryAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_admitted_qlyipqcrw3" IS 'delta of olds of RetryAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_brittle_input_5usdn3f3eq" IS 'delta of news of RetryBrittleInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_brittle_input_hahkxrlwvz" IS 'delta of olds of RetryBrittleInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_brittle_output_wol2cz5vxa" IS 'delta of news of RetryBrittleOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_claim_77up2rp5my" IS 'delta of news of RetryClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_claim_byarr6scmc" IS 'delta of olds of RetryClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_done_dqucdcvoog" IS 'delta of news of RetryDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_done_tumgufkjrf" IS 'delta of olds of RetryDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_ended_by3cocxftr" IS 'delta of news of RetryEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_ended_a66bbhnw2r" IS 'delta of olds of RetryEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_exhausted_rtrmwiicuf" IS 'delta of news of RetryExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_failed_6s5lxydbgx" IS 'delta of news of RetryFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_failed_jyrhgimgsz" IS 'delta of olds of RetryFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_fenced_nh2rersdfg" IS 'delta of news of RetryFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_finish_eiv6irvq4b" IS 'delta of news of RetryFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_held_yl7btjbd43" IS 'delta of news of RetryHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_ladders_finish_output_2mrv4zekck" IS 'delta of news of RetryLaddersFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_ladders_input_qohvgyfp5m" IS 'delta of news of RetryLaddersInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_patient_input_6hp2brefxr" IS 'delta of news of RetryPatientInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_patient_input_mhpes5vhmz" IS 'delta of olds of RetryPatientInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_patient_output_r643app6mq" IS 'delta of news of RetryPatientOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_polite_input_v7oey5qc4l" IS 'delta of news of RetryPoliteInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_polite_input_mh5xkex7eq" IS 'delta of olds of RetryPoliteInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_polite_output_cxjj53jxce" IS 'delta of news of RetryPoliteOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_refusal_4photxvewn" IS 'delta of news of RetryRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_result_g2lveo4qmo" IS 'delta of news of RetryResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_result_c2cfjwdrst" IS 'delta of olds of RetryResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_retry_2zqc3wknhg" IS 'delta of news of RetryRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_root_cazfzq63kx" IS 'delta of news of RetryRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_scope_ztl5xpnkm4" IS 'delta of olds of RetryScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_skipped_yk3aehobyi" IS 'delta of news of RetrySkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_start_step_uf6c4cguea" IS 'delta of news of RetryStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_steadfast_input_2doi5gv5hg" IS 'delta of news of RetrySteadfastInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_steadfast_input_mw37wek3bh" IS 'delta of olds of RetrySteadfastInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_steadfast_output_6sjkq2vnbb" IS 'delta of news of RetrySteadfastOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_step_ufjogzv4tt" IS 'delta of news of RetryStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_retry_step_uuyb7n7upg" IS 'delta of olds of RetryStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_throttled_finish_output_utxfmshqz4" IS 'delta of news of RetryThrottledFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_throttled_input_vhoifhdcjg" IS 'delta of news of RetryThrottledInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_unhurried_finish_output_ix4pvigon3" IS 'delta of news of RetryUnhurriedFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_retry_unhurried_input_koz2ls2ztk" IS 'delta of news of RetryUnhurriedInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_admitted_c3hirbaluu" IS 'delta of news of ReviewAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_admitted_e7cno6ofbe" IS 'delta of olds of ReviewAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_analyze_input_2urxkogumg" IS 'delta of news of ReviewAnalyzeInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_analyze_input_nrkgark6ok" IS 'delta of olds of ReviewAnalyzeInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_analyze_output_mdow4s2mnb" IS 'delta of news of ReviewAnalyzeOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_claim_i5hl6qvsef" IS 'delta of news of ReviewClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_claim_6ihuuj2dv6" IS 'delta of olds of ReviewClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_done_7gttbw3l4c" IS 'delta of news of ReviewDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_done_3hu2oegbsl" IS 'delta of olds of ReviewDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_ended_vch5h5f7df" IS 'delta of news of ReviewEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_ended_bn5pvmokhd" IS 'delta of olds of ReviewEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_exhausted_k7mtwv5xhp" IS 'delta of news of ReviewExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_failed_bn2ype6eiy" IS 'delta of news of ReviewFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_failed_hiao7tvflm" IS 'delta of olds of ReviewFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_fenced_awmejwwvmh" IS 'delta of news of ReviewFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_finish_4rofizun76" IS 'delta of news of ReviewFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_gather_input_ol2hqay56n" IS 'delta of news of ReviewGatherInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_gather_input_74vrosmj63" IS 'delta of olds of ReviewGatherInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_gather_input_sizes_a5axzedmvk" IS 'delta of news of ReviewGatherInputSizes';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_gather_output_cb574pg6fg" IS 'delta of news of ReviewGatherOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_gather_output_r5pg6cbcup" IS 'delta of olds of ReviewGatherOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_held_v56x6i3gzq" IS 'delta of news of ReviewHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_held_e3ehuz7pwb" IS 'delta of olds of ReviewHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_hold_ljgnqs2466" IS 'delta of news of ReviewHold';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_questions_finish_output_7twlv5eg7y" IS 'delta of news of ReviewQuestionsFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_questions_finish_output_ek472wcinn" IS 'delta of olds of ReviewQuestionsFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_questions_input_ngxd76fxk3" IS 'delta of news of ReviewQuestionsInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_questions_input_yxhf65vljk" IS 'delta of olds of ReviewQuestionsInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_refusal_5hvqtkectk" IS 'delta of news of ReviewRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_result_f7dkusd2yn" IS 'delta of news of ReviewResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_result_6pj74vzbfb" IS 'delta of olds of ReviewResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_retry_ozh5unbf4r" IS 'delta of news of ReviewRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_review_run_finish_output_57wqj45zzp" IS 'delta of news of ReviewReviewRunFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_review_run_input_os2keht2n4" IS 'delta of news of ReviewReviewRunInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_review_run_input_qmvlwqy6ub" IS 'delta of olds of ReviewReviewRunInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_review_run_input_sizes_rcaswva5wz" IS 'delta of news of ReviewReviewRunInputSizes';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_root_2l5i5rqfjb" IS 'delta of news of ReviewRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_save_input_3yglvp3tdj" IS 'delta of news of ReviewSaveInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_save_input_6n4cqi5rc4" IS 'delta of olds of ReviewSaveInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_save_output_jiiuynsw6g" IS 'delta of news of ReviewSaveOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_saved_wti2nzinoc" IS 'delta of news of ReviewSaved';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_scope_bg7degyc4f" IS 'delta of olds of ReviewScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_skipped_pur5avac6z" IS 'delta of news of ReviewSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_split_lqxazovcs7" IS 'delta of news of ReviewSplit';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_start_scope_vdvlpofhz4" IS 'delta of news of ReviewStartScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_start_step_vkbvnce7w6" IS 'delta of news of ReviewStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_step_6s3e5ptty3" IS 'delta of news of ReviewStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_step_sasn7ttdur" IS 'delta of olds of ReviewStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_review_within_rdffnysypo" IS 'delta of news of ReviewWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_review_within_th5fratfoz" IS 'delta of olds of ReviewWithin';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_admitted_yqpytfa2e5" IS 'delta of news of SyncAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_admitted_htpddxyqoj" IS 'delta of olds of SyncAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_build_input_xkgpac6jga" IS 'delta of news of SyncBuildInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_build_input_pe66y74e7k" IS 'delta of olds of SyncBuildInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_build_output_wdqbwmozrz" IS 'delta of news of SyncBuildOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_claim_jquumcvmus" IS 'delta of news of SyncClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_claim_6bqyosb5wb" IS 'delta of olds of SyncClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_copy_input_sue36bsf46" IS 'delta of news of SyncCopyInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_copy_input_y2itpravgy" IS 'delta of olds of SyncCopyInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_copy_output_3xazrswaf6" IS 'delta of news of SyncCopyOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_done_medfxh6w7u" IS 'delta of news of SyncDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_done_fbsr4j5vvm" IS 'delta of olds of SyncDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_ended_5ghs5o6n4b" IS 'delta of news of SyncEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_ended_46ovf4nsvs" IS 'delta of olds of SyncEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_exclusive_key_wzowa767ta" IS 'delta of news of SyncExclusiveKey';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_exhausted_b7vw3kr3ga" IS 'delta of news of SyncExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_failed_whle4q3tfz" IS 'delta of news of SyncFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_failed_xgisrf6j6c" IS 'delta of olds of SyncFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_fenced_az3wgw7wqn" IS 'delta of news of SyncFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_finish_ogg5pos45m" IS 'delta of news of SyncFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_gold_finish_output_4i7orhsobc" IS 'delta of news of SyncGoldFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_gold_input_sn6z2q6ewg" IS 'delta of news of SyncGoldInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_held_beqinxcm4u" IS 'delta of news of SyncHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_refusal_vrfvt7mta6" IS 'delta of news of SyncRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_result_ywi6nlfip5" IS 'delta of news of SyncResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_result_kv2qoi5bnb" IS 'delta of olds of SyncResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_retry_jc63sun2tg" IS 'delta of news of SyncRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_root_2xupu7cqd5" IS 'delta of news of SyncRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_scope_bqdt3mvvbe" IS 'delta of olds of SyncScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_skipped_b42j2w7xg7" IS 'delta of news of SyncSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_start_step_vmavbwndfe" IS 'delta of news of SyncStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_step_7tihteh2pr" IS 'delta of news of SyncStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_sync_step_m6ct4fzeyp" IS 'delta of olds of SyncStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_sync_run_finish_output_g6f2d63t5m" IS 'delta of news of SyncSyncRunFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_sync_sync_run_input_p7zdr2mx6u" IS 'delta of news of SyncSyncRunInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_admitted_2olpq3ijhh" IS 'delta of news of WritebackAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_admitted_w3c7v3pa72" IS 'delta of olds of WritebackAdmitted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_claim_i3uhdmkbxb" IS 'delta of news of WritebackClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_claim_dhuggrwo23" IS 'delta of olds of WritebackClaim';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_deliver_input_vgdxtcrlyr" IS 'delta of news of WritebackDeliverInput';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_deliver_input_j777a6bjlr" IS 'delta of olds of WritebackDeliverInput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_deliver_output_mq4mgxg6si" IS 'delta of news of WritebackDeliverOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_done_y4syizacty" IS 'delta of news of WritebackDone';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_done_lkxzz4ly5f" IS 'delta of olds of WritebackDone';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_ended_rvk77rl2nz" IS 'delta of news of WritebackEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_ended_bzioabh4qp" IS 'delta of olds of WritebackEnded';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_exhausted_2ncjnd77kn" IS 'delta of news of WritebackExhausted';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_failed_nfsptfwxmn" IS 'delta of news of WritebackFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_failed_c2yl76nmvn" IS 'delta of olds of WritebackFailed';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_fenced_hzkorh56h3" IS 'delta of news of WritebackFenced';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_finish_3nmfqdiok4" IS 'delta of news of WritebackFinish';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_held_flxiek3vjj" IS 'delta of news of WritebackHeld';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_refusal_j3mr74xgsn" IS 'delta of news of WritebackRefusal';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_result_u3kimkch34" IS 'delta of news of WritebackResult';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_result_abfz5u3ekm" IS 'delta of olds of WritebackResult';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_retry_e3axqoejnw" IS 'delta of news of WritebackRetry';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_root_335pazrom4" IS 'delta of news of WritebackRoot';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_scope_hbw6tsozx3" IS 'delta of olds of WritebackScope';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_skipped_enduplp2sb" IS 'delta of news of WritebackSkipped';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_start_step_uqxspftyjp" IS 'delta of news of WritebackStartStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_step_vfohsjuo44" IS 'delta of news of WritebackStep';

COMMENT ON TYPE "__grizzle_slice"."delta_olds_writeback_step_7i7j5wikk5" IS 'delta of olds of WritebackStep';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_writeback_finish_output_w6kimhtucp" IS 'delta of news of WritebackWritebackFinishOutput';

COMMENT ON TYPE "__grizzle_slice"."delta_news_writeback_writeback_input_f2nhoh67hl" IS 'delta of news of WritebackWritebackInput';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_assign_root_4pvrpth5fl" IS 'the netted deltas of AssignRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_chain_root_qx7iufxwpl" IS 'the netted deltas of ChainRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_clock_hourly_key_ydvipbg7tv" IS 'the netted deltas of ClockHourlyKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_clock_rechime_key_sasdq5plqx" IS 'the netted deltas of ClockRechimeKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_clock_root_q4palebdno" IS 'the netted deltas of ClockRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_fan_claim_ym5hc4llzo" IS 'the netted deltas of FanClaim its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_fan_ended_ice4xhghgy" IS 'the netted deltas of FanEnded its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_fan_held_yw46rmh74b" IS 'the netted deltas of FanHeld its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_fan_hold_jetlhkoz22" IS 'the netted deltas of FanHold its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_fan_root_sfr5dg62tg" IS 'the netted deltas of FanRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_fan_wanted_key_hrh3wcnhxm" IS 'the netted deltas of FanWantedKey its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_retry_root_owqbahthw6" IS 'the netted deltas of RetryRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_review_claim_glv5vx3da2" IS 'the netted deltas of ReviewClaim its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_review_ended_jbmgpebaar" IS 'the netted deltas of ReviewEnded its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_review_held_4ail55mm7j" IS 'the netted deltas of ReviewHeld its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_review_hold_bfeubepxdn" IS 'the netted deltas of ReviewHold its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_review_root_ipvkra6gx2" IS 'the netted deltas of ReviewRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_sync_root_3t6xlnbra7" IS 'the netted deltas of SyncRoot its netting returns to the one rule judge part that reads them';

COMMENT ON TYPE "__grizzle_slice"."judge_netted_writeback_root_ryktmkcct2" IS 'the netted deltas of WritebackRoot its netting returns to the one rule judge part that reads them';
