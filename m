Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33EB606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=joTMBqGj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=KSO6TEzyvh7trZ6QfNntfdnpqTOSjg1pZmo9oWTIfYU=; b=joTMBqGj+EF+3j
	89B4+Dax9dbDSOR3ahNOU5nfNwEruIrYZa/KiG3oNHxf0d2lLAtyqaVfe25BInjP5YsR/lULUW1my
	Bwymmw1KkgWl8+E/b0vDfxvYstflmArC824iWahB4Gzg7e+SwFq+TAG3M4teFf/LMPpESRyfYR6EE
	AdPLB8PCxMKHTEnSLGbn8YtrWXlgysF+j9X9ZzVzzy3YxsZXVUcGhSBX3yJpfJnL0ZipQESRkLaT6
	+rPhkpQESSNY6XFCWneWY1QvVJC/oZb8L1x8WzZwajyJ44coQm7btQtMj2baLQ6bIgh8eyTpnq3E7
	SsvI5Hy6/5MVc95Y7oHw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkUc-0005yd-Na; Wed, 02 Dec 2026 08:35:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arkadiusz.grzelka@arivemb.com>)
 id 1xYkGz-0001ui-FI; Wed, 02 Dec 2026 08:21:27 -0500
Received: from mail-southindiaazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c409::1] helo=MA0PR01CU009.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arkadiusz.grzelka@arivemb.com>)
 id 1xYkGv-0007FY-GJ; Wed, 02 Dec 2026 08:21:24 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DRh3ipEZbiaEIkKNExZO8ana9V7Oxp8UxX2p+PnwhloSq9e+YAkFuZXcXQECXNzFtLeXktebXRW2gRXT07Q2oDrDCjdbVQ5vayNboK6JavWxKUotbsrejzLPlDF4BL+8Cyvwe84TBvm/qVO7hP+2ZEGlZ6RyXPDiCBX2jnfFQyIImkAjqKdOVNoaT0IaQC0Qag4kQil5xgHMtUWTYT+WB6x4ZedsdKUKSlpLjxXP4Nl1+WBWBJh/TFJSSoE6ixiuiUsaDfzKXWQLUa2sUdUCzNMorm6zZUEZYU5Hpt7E9z9eI+4DLX1uuJ+2yn5hVyB18mdby8lLumPbSLhEzhvADQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KSO6TEzyvh7trZ6QfNntfdnpqTOSjg1pZmo9oWTIfYU=;
 b=UVwl5+Nw/KWAAoVY/kGs4aZdVQpw0XpJ84WXSTeBrgdaY4RPNaoInLmch+h2nsDznSvCsfZuvqXe2NO1pTvm3vWl3SuwaJiLr6mqSU2s4egqB++IgP0yIzz5y+/yWwDSIMfkvH96E1MzwHWZ37cZ7zdwuxmz5UMunluXG02Zxa7oCJt5433uJdSQYXaMISRf/9btcgTHZK5wT1h4R0RTpqgURu4g52m51MSTj7/Pjwt1ryYZ1LI6ztcX9qZ5yi62H6C72El5IDDUV7mG05Nw8dBiOBf5D21I7hYvtJRXKuTKKn0VvA48QWgVOXNtO0FScJWkP+viBAtqa63BYPxE6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arivemb.com; dmarc=pass action=none header.from=arivemb.com;
 dkim=pass header.d=arivemb.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arivemb.com;
Received: from PN3P287MB1189.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:196::14)
 by PN2P287MB1197.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:1b5::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:20:41 +0000
Received: from PN3P287MB1189.INDP287.PROD.OUTLOOK.COM
 ([fe80::edbd:4f01:ca92:72c3]) by PN3P287MB1189.INDP287.PROD.OUTLOOK.COM
 ([fe80::edbd:4f01:ca92:72c3%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:20:41 +0000
To: qemu-devel@nongnu.org
Cc: pbonzini@redhat.com, peterx@redhat.com, farosas@suse.de, iii@linux.ibm.com,
 qemu-stable@nongnu.org
Subject: [PATCH] util/qemu-timer: restore expired timers into the list on
 snapshot load
Date: Wed,  2 Dec 2026 13:20:36 +0000
Message-ID: <20261202132036.7-1-arkadiusz.grzelka@arivemb.com>
X-Mailer: git-send-email 2.47.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA3PEPF00000512.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::666) To PN3P287MB1189.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:196::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN3P287MB1189:EE_|PN2P287MB1197:EE_
X-MS-Office365-Filtering-Correlation-Id: 9eb46e4c-e99b-4683-a935-08df50770ffc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|56012099006|261021123027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|10067099003|261022105027099003|261022075727099003|261009223027099003|5023799004|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info: f4zcba5toMLoDIrpFzR5yR3lmCqEoVxL1Ldlv0gytDP9K0NFl6QiF5rz1ctB3dM21xf+7VMu0rEURNFaW3+a759+UpM90b3d+8C5xIZ4amrZ58ng4wdXyYeuF6yL/DEbz0qq1/DT4bsGH9XDxxypMtMlc+MNUt/51tHwyHT+14LYAXMCUdVmbddHWRd4oo91CWWPPQ9WRvWsIpeT0yYxUNTpo04LQ1KtuWCcdyunNhqhQ+AFbUbvqyNssYPMDzogaLHsBn9Yu7KAiy7iAaYvx63du9scZoDUJgQOalkrhTFUeoFhnTNMrigOlQbItRwVttqD5da1qzxpnz/viAOemjEggnPencmEPqF2vVL5NldX5Mao02drhc4npnLZHAVX53yIEt9gpYh0luYTN46gd6ZDtT183vwtnWIin+5oNk5o1FGTTXhSzSDyzH2sfih2SUhe+qAJDQx4F6nADLN1/DO33gE8zy7s8xKRKMn9iIf/0yxpMuTElaF1wpjTWFEOrie4uYu7f4SA1Jvqdno+LyWq2azi/RGAlzhp/3wmUPNtpE7/gUSe970zv9/UHaA2G3OkvLCgFaabMQ4fIunnA47L1oCxs76sOiZBJTBeTEftw4iUFHvNVsPB2kV6f71TDwzXis1Mm3DG/ZPgawLL2h/DuapCoh3DmJwyXLOyiqE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PN3P287MB1189.INDP287.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(5023799004)(18002099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IOzNpznXfHUkH5+sNvl2YIWpnyAfgeUQVEVaol5Hy7X7cPIRUL7Wj6ZJJGX8?=
 =?us-ascii?Q?jcMRRaS1Ctx/M3s75UyFFx5JFV/bXz6gTyJuY+zqLuZvWtDkNclp6qNxIoXR?=
 =?us-ascii?Q?1zGCmBwQJq2CgokCI/ee1w7aGTshCMHimVlmAEIJ/FoTdbv1/aqj66//aV23?=
 =?us-ascii?Q?BACMB4KSHS5aztHIB6kc5+4KEV+0CnG87SZadtMEVxJOBKzvbHyK2Itp6AN+?=
 =?us-ascii?Q?WQQMOzj6VP4xZUVT9RoqGuuRMOvRVpqvPTae6D2eM9JeQCKQZs7siK7vdZQB?=
 =?us-ascii?Q?cfAKwwiPVMY3aLpdniCKo9tlQUPR5z7WKUmODwsui2KqyIXId+SZXEvHek4A?=
 =?us-ascii?Q?GIyN5fNgbXcbI+WqMs1Ciw01Z4nstSLzUrdEngqWGF5UlgxBqUV6PXd2le9Z?=
 =?us-ascii?Q?b/a4OW83RZFGZxpmpA7B3h53kS3v1fbGcjVxgGcAZiGRf03oTVvwl55TqL8m?=
 =?us-ascii?Q?ySvz8/XtiQ8+9ixnOuhmUqm1WyfxhriCsKU76RfnBbbOT+FBqceze450sG/j?=
 =?us-ascii?Q?QToWVmSbOx04nEutkgCUwWZlJtWaOCeJl9EjacreL7IZwjvwe4ulmuRFCqMp?=
 =?us-ascii?Q?mfnFCci6AiEelYZCBz2rdxfJxNWzRKylqjmO8dlpg4noXtQdSrjjXjdJHEnJ?=
 =?us-ascii?Q?rR1oQd45Hk/mtKfVS/bkM/p1CxaMfQI4XOu3NMfb25NX23BaoWxIzNArnFgv?=
 =?us-ascii?Q?u22EzL2XSsOPwHApG70JqHnVsfD+boG5QGsPw6SH7629ptgXN1f7alTqRbfC?=
 =?us-ascii?Q?iG8hh4n8PBAvLMZizp9KuaMiidLw0jE+aRHT0BZXwz+3M+wr2ABupVZYl8dl?=
 =?us-ascii?Q?XbzQtdzUoz7Z0VlBEpMJyxRfihlklddRnaFZ3viNPX79bUyIPuScSO3BlL8U?=
 =?us-ascii?Q?1RJwL3tkwJb4vAnY+cMq24BR78DYAT00fIuYUngR9D+iZHUU34oKX8mAcF4s?=
 =?us-ascii?Q?LADgqQGzQ/pMiqxsgS9Im7W6Um+T2FaNBRPy24i2+GYdTvM9dgp8oqhvhiKL?=
 =?us-ascii?Q?nOI+ZNXnIp1XbSVXla8ijFaB5SYvM6B1C5yq87vcZurNGQzA3V9Vt+MG6/jW?=
 =?us-ascii?Q?uOnK67GmDh+Kl0xJgY9Cbinjxa8qNtazS7MQDuQaeWmblsa+IvIHs6iSKmrl?=
 =?us-ascii?Q?Yn0v6R247hiHgayAGW6cHuY/TEAQk5tds71N7T08s+TLwYjpdyP9HdhraRKZ?=
 =?us-ascii?Q?djECC+rdsgmBOYiHX5eODfgS0NtrNDh0hIaSUAwPrRe5E9BywhoJ4qEc+6Ie?=
 =?us-ascii?Q?I8xnAM+8uYelDjyN8oHib9Xo/n/C2a2CJiLupmNdPgC92jTsNrbNt2rSX2aZ?=
 =?us-ascii?Q?hGc+9gqMO9uWZ9ltgbqT11vNDLv5ioufsXfr/P9AQkWcB+tbaV4CcXDSGooG?=
 =?us-ascii?Q?sHZ2erPsltymUYzJJGJ+a4OS/Pk6ljL9EH702/1wUE0N6AMM8cNlajZ7tW9C?=
 =?us-ascii?Q?VVaM4bNd/0pKAueIuGyNebUQ4GPXN1rrmE2BAaTFCI21pXDfwh2zkQa4/Wc7?=
 =?us-ascii?Q?0IPJLmwe/kJEu+53evkKBJtXiyqkj0j0hwLLDe5WBo5lcn6KNnO34W/sKbvU?=
 =?us-ascii?Q?d1UUfIz32aTngF+YPESwG3jEb496EntXwblCEGiDVV6w4DkdnpU6S3Tki8ha?=
 =?us-ascii?Q?CBivk3JaK6Vm392/AGTcLl5YFAfRlTQ/mon4buMhVGjR8zp7czm8S3CMkHwc?=
 =?us-ascii?Q?r1ZsWTSXEGec3hJA8etslI4MTm9D+DNvxFLVaSDQX/gtQKVCwptp9B0DUmqM?=
 =?us-ascii?Q?c3CZRKQ5I2z5INOl8jL4oTcb6fx3Xw4=3D?=
X-OriginatorOrg: arivemb.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9eb46e4c-e99b-4683-a935-08df50770ffc
X-MS-Exchange-CrossTenant-AuthSource: PN3P287MB1189.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:20:41.0044 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0da69f4d-e180-47b8-9ef2-0eda68c86ebf
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 30WGCanZ4tASuHXyDSllIAAC23odZnyWk4RyczQW9a/gamm5PTQEFPDO5MMLh0WqbkuYqBVrVKOIHGocinIVlZeKuNAQhmZuGq8eCQo5LfI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN2P287MB1197
Received-SPF: pass client-ip=2a01:111:f403:c409::1;
 envelope-from=arkadiusz.grzelka@arivemb.com;
 helo=MA0PR01CU009.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 02 Dec 2026 08:35:26 -0500
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Arkadiusz Grzelka <arkadiusz.grzelka@arivemb.com>
From:  Arkadiusz Grzelka via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit f098c32db487, timer_mod_ns() turns a QEMU_CLOCK_VIRTUAL timer
armed already expired into CPU work when record/replay is active, so
that its callback is ordered against CPU work deterministically.

timer_get() restores timers from a snapshot through timer_mod_ns() as
well. A snapshot taken in replay at the exact instruction count where a
virtual timer is due holds that timer pending and expired, and the log
at that point expects the CHECKPOINT_CLOCK_VIRTUAL at which it fires.
On load the timer is converted to CPU work, its callback runs without
consuming the checkpoint, and nothing is left to consume it: the vCPU
gets no instruction budget and the replay hangs. Reverse debugging hits
this whenever reverse-step or reverse-continue loads such a snapshot.

Such a timer is not armed anew; it was pending when the state was saved
and fired from the timer list in the original run. Add
timer_restore_ns(), which puts the timer back in the list as it was,
and use it in timer_get(). Timers armed by device code, including from
post_load hooks as in the s390x case, still go through timer_mod_ns().

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5068
Fixes: f098c32db487 ("target/s390x: Fix infinite loop during replay")
Signed-off-by: Arkadiusz Grzelka <arkadiusz.grzelka@arivemb.com>
---
Reproduced:

aarch64 -M virt -cpu cortex-a57, bare-metal guest with the CNTV timer
every 1 ms through the GICv2. Snapshot at a timer checkpoint count:
replay from it killed after 30 s. One instruction later: finishes in 32
ms.

Checked after the fix:

- Replay from the same snapshot: exit 0 in 31 ms.
- gdb: bs and bc across the snapshots work; register state at the
  breakpoint identical in all 6 runs (before and after, snapshot offset
  0, 1 and init only).
- Not tested: s390x (the case f098c32db487 fixed), upstream functional
  replay tests.

 include/qemu/timer.h | 15 +++++++++++++++
 migration/savevm.c   |  2 +-
 util/qemu-timer.c    | 24 ++++++++++++++++++++----
 3 files changed, 36 insertions(+), 5 deletions(-)

diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 9a62ac8cde..2f16865ccc 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -652,6 +652,21 @@ static inline void timer_free(QEMUTimer *ts)
  */
 void timer_mod_ns(QEMUTimer *ts, int64_t expire_time);
 
+/**
+ * timer_restore_ns:
+ * @ts: the timer
+ * @expire_time: the expiry time in nanoseconds
+ *
+ * Re-arm a timer from saved state to expire at @expire_time.  Unlike
+ * timer_mod_ns(), a timer that has already expired stays in the timer
+ * list in record/replay mode, so that it fires at its recorded
+ * checkpoint.
+ *
+ * This function is thread-safe but the timer and its timer list must not be
+ * freed while this function is running.
+ */
+void timer_restore_ns(QEMUTimer *ts, int64_t expire_time);
+
 /**
  * timer_mod_anticipate_ns:
  * @ts: the timer
diff --git a/migration/savevm.c b/migration/savevm.c
index fe94ba96e4..13a4898b28 100644
--- a/migration/savevm.c
+++ b/migration/savevm.c
@@ -199,7 +199,7 @@ void timer_get(QEMUFile *f, QEMUTimer *ts)
 
     expire_time = qemu_get_be64(f);
     if (expire_time != -1) {
-        timer_mod_ns(ts, expire_time);
+        timer_restore_ns(ts, expire_time);
     } else {
         timer_del(ts);
     }
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index d93a020064..e4e32caff9 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -396,7 +396,8 @@ static void timer_fire(CPUState *cpu, run_on_cpu_data data)
 }
 
 static bool timer_mod_ns_locked(QEMUTimerList *timer_list,
-                                QEMUTimer *ts, int64_t expire_time)
+                                QEMUTimer *ts, int64_t expire_time,
+                                bool restore)
 {
     QEMUTimer **pt, *t;
 
@@ -413,7 +414,7 @@ static bool timer_mod_ns_locked(QEMUTimerList *timer_list,
      *
      * Convert such timers to CPU work in order to avoid it.
      */
-    if (replay_mode != REPLAY_MODE_NONE &&
+    if (!restore && replay_mode != REPLAY_MODE_NONE &&
         timer_list->clock->type == QEMU_CLOCK_VIRTUAL &&
         !(ts->attributes & QEMU_TIMER_ATTR_EXTERNAL) &&
         expire_time <= qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL)) {
@@ -464,7 +465,22 @@ void timer_mod_ns(QEMUTimer *ts, int64_t expire_time)
 
     qemu_mutex_lock(&timer_list->active_timers_lock);
     timer_del_locked(timer_list, ts);
-    rearm = timer_mod_ns_locked(timer_list, ts, expire_time);
+    rearm = timer_mod_ns_locked(timer_list, ts, expire_time, false);
+    qemu_mutex_unlock(&timer_list->active_timers_lock);
+
+    if (rearm) {
+        timerlist_rearm(timer_list);
+    }
+}
+
+void timer_restore_ns(QEMUTimer *ts, int64_t expire_time)
+{
+    QEMUTimerList *timer_list = ts->timer_list;
+    bool rearm;
+
+    qemu_mutex_lock(&timer_list->active_timers_lock);
+    timer_del_locked(timer_list, ts);
+    rearm = timer_mod_ns_locked(timer_list, ts, expire_time, true);
     qemu_mutex_unlock(&timer_list->active_timers_lock);
 
     if (rearm) {
@@ -485,7 +501,7 @@ void timer_mod_anticipate_ns(QEMUTimer *ts, int64_t expire_time)
             if (ts->expire_time != -1) {
                 timer_del_locked(timer_list, ts);
             }
-            rearm = timer_mod_ns_locked(timer_list, ts, expire_time);
+            rearm = timer_mod_ns_locked(timer_list, ts, expire_time, false);
         } else {
             rearm = false;
         }

base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
-- 
2.43.0



