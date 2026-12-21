Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2544606A332
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=kNQdCVjQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZfT-0005ez-GP; Mon, 21 Dec 2026 04:26:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xfZfR-0005ei-40
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:26:53 -0500
Received: from out162-62-57-210.mail.qq.com ([162.62.57.210])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xfZfN-0002Xi-TA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:26:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797845205; bh=y7ppHE2KNNE/cl5HkpSouatwkYNWqjGLn7brvjnLzP0=;
 h=From:To:Cc:Subject:Date;
 b=kNQdCVjQzHaVyx8F9BbZHOAHd3BaORmqy8CIuSd0R1gWIarnNVzukJ1aKnO3sk7C6
 6ct7AfopXImCMe2C5zIjLdvtO6Q16RPwW6LtG30wfr9VrDN/kNSwYjtphrzllMZy34
 3xrYQHzI2bRfLvNY3/9kzoBujSy74D37Yt4OXAIo=
Received: from localhost.localdomain ([111.15.93.168])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id 6AB03E33; Mon, 21 Dec 2026 17:26:43 +0800
X-QQ-mid: xmsmtpt1797845203tpmld12nj
Message-ID: <tencent_074788F5EB9B0498A2E3854EF01C7F6EC307@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25Gel07OgHEMkAMop/C2fX5NWZfZzmjjnpbFfJxk2JJmXBY4ylx1j
 5S7MAhpzSRi2RcfHa1BCZBmMq5cL9rlI8j6DfA8/40DmDX5oIRwxLrI4Rwd5ZPRQVBrZi1sPH0EF
 cfZfEEYhXLt9zqyCSbBc+LA7DzoBxwPfMP2pxCIEWK4ZVI/3boC4NlSNAige2PKt9J2yk1C+yiVw
 tXC2ERDMx/7x5IgHCMMOFcBzWiLtBbZQxPTlb1tO0o+Sccogo4fVfifnP+4xBupf8+1TU6QGNpjR
 kmdbyNfcWr1xHYx3V11nL4KUMCNyJbJ0RhIR+nXrPy4T2L9xGl9+8h1KhEiUJWhgWDwYbbjDGs7c
 3Wae+eEc1IR3iDh2b3U63t6tPQXsnNwaug9jbtPX5rssB4pAOHc3sbsGZ7AFnZvmyqISsS5Ah+Hk
 A8001defLuXDgCDfH02GFVaK4A2qkY1IVdy/jPTRQQEOlDJY2HVxteRiMAwlob7QawTBLe9UdBHG
 oydTIZEMq7RU8Ls/z86ieytcPZW75QxPt0aHMHvG8bClDoFyO3awXLJOvUpMt6nftnfxuoyeFoKi
 xO2JtUoid07RoeviPeOrfsTtLZlWuuBjwnlnPgtDhnPWs5JfW0U15QEDOsuc5zempe96QoKHCNfy
 UE+PRe5PMDm2Kf9hqu0hhaV0BmkJmMABzHd+/Yt4RL1Sh1+zJeBt5XztTtBZWt+xdyEdDtlvgMC9
 dxDhjlfVG8aywVuswehjt4MhzLpNIGh7zt2P3NYNdlipUUPvEnvN08YX9f+AkHPBuByDDC0yei7A
 IY+LeCNl+VpYmup38LszO473jZHfoBBwmS4YxvG5/Gwm0e02hvG+dCWGLEb1kRBj78uSJ9DRHQHF
 lAITnlKCTpQihxQlwJT1OTKBrW9usWwDim3BmG2iWF5R4VSXlqmI1t0DAk0V7qCyWTZaNqfee08K
 WJ47QXqEeZ0SST4iEIhi9uKm4s8JD5BXgTCKo+XjfcmHSKAVRIJ21cokzumRgGhWrvktiy7LN1Vv
 WPvTAeAioabEVYgzg7bxIwV1PWq5l6QZ+Oj1/+hw==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: chenjiuliang <2141602904@qq.com>
To: qemu-devel@nongnu.org
Cc: alex.bennee@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 erdnaxe@crans.org
Subject: [PATCH] contrib/plugins/cache: Fix missing L2 statistics for idle
 cores
Date: Mon, 21 Dec 2026 17:26:41 +0800
X-OQ-MSGID: <20261221092641.94097-1-2141602904@qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.210; envelope-from=2141602904@qq.com;
 helo=out162-62-57-210.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We noticed that with L2 cache simulation enabled, cores with no L2
accesses have only 7 columns in the report, while the header and
the rows for active cores have 10.

Testing showed that the plugin prints L2 statistics only when both
the access count and the miss count are nonzero.

We can use the L2 configuration to decide whether to print these
columns and check the access count before calculating the miss
rate to avoid division by zero.

Fixes: 60cb16c0d87a ("contrib/plugins: fix coverity warning in cache")
AI-used-for: code
Signed-off-by: chenjiuliang <2141602904@qq.com>
---
 contrib/plugins/cache.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/contrib/plugins/cache.c b/contrib/plugins/cache.c
index 0a5349f131..c1830a397a 100644
--- a/contrib/plugins/cache.c
+++ b/contrib/plugins/cache.c
@@ -546,8 +546,9 @@ static void append_stats_line(GString *line,
                            l1_imisses,
                            l1_iaccess ? l1_imiss_rate : 0.0);
 
-    if (l2_access && l2_misses) {
-        double l2_miss_rate =  ((double) l2_misses) / (l2_access) * 100.0;
+    if (use_l2) {
+        double l2_miss_rate = l2_access ?
+            ((double) l2_misses) / l2_access * 100.0 : 0.0;
         g_string_append_printf(line,
                                "  %-12" PRIu64 " %-11" PRIu64 " %10.4lf%%",
                                l2_access,
@@ -620,7 +621,8 @@ static void log_stats(void)
         dcache = l1_dcaches[i];
         icache = l1_icaches[i];
         l2_cache = use_l2 ? l2_ucaches[i] : NULL;
-        append_stats_line(rep, dcache->accesses, dcache->misses,
+        append_stats_line(rep,
+                dcache->accesses, dcache->misses,
                 icache->accesses, icache->misses,
                 l2_cache ? l2_cache->accesses : 0,
                 l2_cache ? l2_cache->misses : 0);
@@ -629,7 +631,8 @@ static void log_stats(void)
     if (cores > 1) {
         sum_stats();
         g_string_append_printf(rep, "%-8s", "sum");
-        append_stats_line(rep, l1_dmem_accesses, l1_dmisses,
+        append_stats_line(rep,
+                l1_dmem_accesses, l1_dmisses,
                 l1_imem_accesses, l1_imisses,
                 l2_cache ? l2_mem_accesses : 0, l2_cache ? l2_misses : 0);
     }
-- 
2.54.0 (Apple Git-157)


