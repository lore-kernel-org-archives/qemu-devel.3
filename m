Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2F0606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ym222Lyz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKG6-00075X-Tn; Thu, 17 Dec 2026 17:47:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeCey-0002gS-DL
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:40:46 -0500
Received: from out203-205-221-240.mail.qq.com ([203.205.221.240])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeCep-0003bt-N4
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:40:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797518425; bh=PSpqyC6dUzs12RjHYuFrckqYr2bTqy+wDXcoavwjfGY=;
 h=From:To:Cc:Subject:Date;
 b=Ym222LyzkkrprglKl8gWGnBSpik//64MkUG+mRB67NM7Rr8M/2+J/OFyLuT4FVpPm
 fyxhIXfKOMY40zjfYPylv+0aXUlS1kgns11ook0frDex74crFQpA0+yIHxDveG42z8
 gnbubaA6hkkPp35eiow89atujUtNR8WUJ8C6ibes=
Received: from localhost.localdomain ([111.15.93.168])
 by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
 id A171EC3F; Thu, 17 Dec 2026 22:40:23 +0800
X-QQ-mid: xmsmtpt1797518423tsioomop2
Message-ID: <tencent_4E381D0377D6E5A470933D46AFFFDEB0C00A@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgK4x7Q+j1lyaTV4IR06tQwnU8Ss+1fpAxzY14P2PpPXcbfFQhuc
 u0FM3cMyzpPMGRf1H8ffvee4QVY9bEHOCIpVUvK0oNtAbFcTGpEjlw9CDoxCIzYT1mVdc+Zr+NkR
 XLXmeYrZQf4IVSftPIic5XSU21+mouVt6tK4PQR4iA8X8n5rdKIfblJsKbiRpV2Vrqav0B8qtDhm
 pvfHlOjTXG2guIPytOcSrLPylgoKI5tm4K4OVJSoTWBHTtAWJldX24x0vEirLHnoJnDob7trYZPm
 oHr4NA/Ld+Mgm+VOfbx7moOj9zqLA81yOhZtlCWaHwSqPP+GNbodmAsapKUxqDpgDEKX9XIxAPnT
 G8/htMtZo47IIqrX87n0Vy1/4kHIuhcwETQt+cPKVAhANIwYrMVQSeGV12wV9ghPp/C3OWM8imcn
 TpGplx8HUSAG+YI9RtDT0P4u9iz8n+7HUWZN714Lqi/jPFwapkjNBd4jE1EnywVWejFessmaaR2J
 M7bzoyrLUYyqk9IpdM4oAhfLe8rtkk1uo3Eo2NAS3ib+Wd8JyjOkRIpIPuAAb84o69717Ychm3Vq
 zl7HWUow21IHjWaiaS6NAz+sVTCuDr+o1neyS8SLvkFIwadr2G6wQ3N13XHBwcwUVgxAbjFl3wkS
 vxnIqK1S5XFYb8BOVBu6A2hkrs3VXp9qCMJTuoEQVlkX6x9n///B5Bin6BVovR5nuJVW/Z2RKp5Q
 huQ6ksFz4nISZqCfkZsP0CBHWVaJXEYKyj/4cp0OBFbBOP3bBYt80yVenI7HJWtnvETaaouKF5iB
 yq6KhKCkcPKnKER1X8VPl6DxRAhGWXw5tv4tbXDbSmm0j20989WIazREb9w8QDabVQI8cuFvH2EM
 U5ZtSWLNqxUomcn0A0E84W7PWz932RXl8UmCeeJSTk4j7ey0UT3+h0Zzx3ILutf16nJ2H6o4a22R
 yM1XRwrTbx40fwbN2klzDYThypeP47YTCZi4LFIyvELIGJjiStvRD9Az/aC+5DwMYi4rnDKoxb2t
 SLv2KZUCUi8oqBYk6RISXaUHkw6rg=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: chenjiuliang <2141602904@qq.com>
To: qemu-devel@nongnu.org
Cc: alex.bennee@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 erdnaxe@crans.org
Subject: [PATCH] contrib/plugins/hotpages: Fix missing last page in the report
Date: Thu, 17 Dec 2026 22:40:19 +0800
X-OQ-MSGID: <20261217144019.71125-1-2141602904@qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.240; envelope-from=2141602904@qq.com;
 helo=out203-205-221-240.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:31:33 -0500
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

We noticed that hotpages reports only 49 pages when 50 distinct
pages are accessed.

Testing showed that the iteration stops before processing the last
entry because it checks whether the next entry exists. A single
entry is also skipped entirely.

Check the current entry instead and retain the head of the sorted
list so that it can be freed correctly.

Fixes: 12268df39372 ("tests/plugin: add hotpages to analyse memory access patterns")
AI-used-for: code
Signed-off-by: chenjiuliang <2141602904@qq.com>
---
 contrib/plugins/hotpages.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/contrib/plugins/hotpages.c b/contrib/plugins/hotpages.c
index 56e5698ce1..780261f0f8 100644
--- a/contrib/plugins/hotpages.c
+++ b/contrib/plugins/hotpages.c
@@ -76,16 +76,14 @@ static gint cmp_access_count(gconstpointer a, gconstpointer b, gpointer d)
 static void plugin_exit(void *p)
 {
     g_autoptr(GString) report = g_string_new("Addr, RCPUs, Reads, WCPUs, Writes\n");
+    GList *counts, *sorted_counts, *it;
     int i;
-    GList *counts;
 
     counts = g_hash_table_get_values(pages);
-    if (counts && g_list_next(counts)) {
-        GList *it;
+    sorted_counts = g_list_sort_with_data(counts, cmp_access_count, NULL);
 
-        it = g_list_sort_with_data(counts, cmp_access_count, NULL);
-
-        for (i = 0; i < limit && it->next; i++, it = it->next) {
+    if (sorted_counts) {
+        for (i = 0, it = sorted_counts; i < limit && it; i++, it = it->next) {
             PageCounters *rec = (PageCounters *) it->data;
             g_string_append_printf(report,
                                    "0x%016"PRIx64", 0x%04x, %"PRId64
@@ -94,7 +92,7 @@ static void plugin_exit(void *p)
                                    rec->cpu_read, rec->reads,
                                    rec->cpu_write, rec->writes);
         }
-        g_list_free(it);
+        g_list_free(sorted_counts);
     }
 
     qemu_plugin_outs(report->str);
-- 
2.54.0 (Apple Git-157)


