Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982D3606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=jfsuulev
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeITQ-0002Rw-Mp; Thu, 17 Dec 2026 15:53:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeCf7-0002o1-LF
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:40:55 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeCf4-0004tn-Ok
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 09:40:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797518442; bh=PSpqyC6dUzs12RjHYuFrckqYr2bTqy+wDXcoavwjfGY=;
 h=From:To:Cc:Subject:Date;
 b=jfsuulevmqRMAFUwjo4UFO0ZnIcHmVRlZf+faFRnGbb32BA9RPP2utNEz36n7sILV
 bK7QyhsEGziMIp5Kc2G+IHtNNUe8TpTZhslg2SqzaEHtNTGTpt2x9mrAUE8wNg2++T
 v+16re+PrJPU5zNSBxa4a//JJvPCtCW8DlmbqQr4=
Received: from localhost.localdomain ([111.15.93.168])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id A28006D5; Thu, 17 Dec 2026 22:40:40 +0800
X-QQ-mid: xmsmtpt1797518440t3306rvoa
Message-ID: <tencent_73E2DC2C8F32EB173732307FC70B9D133908@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ7FbhL5UaYzXIXRvuWohl24qBJVP4U724/4TgaxVJ7kuSuLWzvE
 zl9lBI0KTC1gEJ6aWikBprq8rGCz3iwgLH/qI2c/x/iaKoE6HMqivGQVzK5VOZmr0ti2ZtTvVcdv
 0INkS0ZjenMYwAKUt33FFLCzwD82NZwF3xX1YmAUhMyvPAwW6Z5WQKiBKRHJGC9jtz8cunP03E/e
 0hJrtHKSbLhF/7PeoSMPiqGRRHo2oUmRnpMOva8fzs4mYw599j1KlqMpZ0sxcZssxn5zO72GAlWR
 NEEdRIemqpP8YL2fk2hzj2HFOp6ZztG/K4rU/ZITDbUkeaTrZQhswXWFaQviLIcGarTE6DDkXrsK
 l6CwoZ4s+1yiogFjxHjODYLqILRJSpvH67FnyKbGXKBYju7psUSofFM/hHyMl0wBp55WutuuQAcT
 NlhrHgA1cAJqokYAhqxwsO8xNBtEX7MVfZpVh0njM9McW5+9JSbcNmtmQ4cQJNygABNhsogAIyAz
 8GIweUciJEN4xUVab13iFNSgfyhu01YCifFkmLHZMU6xTsDQgXNtlRO0aF37DPYJaFiTOf/CvZv+
 JFj3/Fh47ArutT4HB6sxMepARvtgq4rcD24+2FT7uKnce1kpSDNLbWJJORbwv00SCVJKqQcnTMMk
 KVqbvwRJGQda68Hvj+stRdcJB01sr6xxyP/WtshxWdB9788c0oJdmGse71G4c6zTSkjVkx/+aQVj
 oqufPbZsrU4qum+hHXPPtIrTM+CeJQomVX5xZJkDWA9cyi9VsI/nzPH5w7xPzItLm1eBuZbTld8l
 ntg3TZboh5QoGfLhlZIBN4+LUMKFFa7hZ7D2Ua6/J1ENcFATQ2/4t/Hq4FVQie01jVN5ReqeAidS
 2YYF4TCTBOaTcfeMVDGB928GCxnb6B1vmC6kOT4DWzEubIG5BAUUpAbfUl3XLGaWnstIAzmz7it5
 eJaORlnomMyCXcz/bQ3OcLv0OfVWgBaMuba3O0ZzuUrg3XG+KmGY03D5B/JbgxsJXJWpIS6n/o0i
 Ucvt2AeWDoikeiFhWc8MrU6pY4+OWV7LKW42FsuzD0oyntmuSvtwrhwn2kXnnwcYzNYZM9cc3Ce7
 bhIuNbzV26eBAJI8A=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: chenjiuliang <2141602904@qq.com>
To: qemu-devel@nongnu.org
Cc: alex.bennee@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 erdnaxe@crans.org
Subject: [PATCH] contrib/plugins/hotpages: Fix missing last page in the report
Date: Thu, 17 Dec 2026 22:40:37 +0800
X-OQ-MSGID: <20261217144037.71193-1-2141602904@qq.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.43; envelope-from=2141602904@qq.com;
 helo=xmbghk7.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:31:49 -0500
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


