Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8911606A325
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Vw2VGIPy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdk2-0002HV-I4; Thu, 10 Dec 2026 07:59:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xbdjq-0002Gc-7k
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:12 -0500
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xbdjn-0006sa-2r
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:59:09 -0500
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7076c51d3;
 Thu, 10 Dec 2026 20:51:49 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Alexandre Iooss <erdnaxe@crans.org>,
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH v2] tests/tcg/plugins: fix dangling key and free records in
 insn plugin
Date: Thu, 10 Dec 2026 20:51:44 +0800
Message-ID: <20261210125145.181671-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa260028a9c03a1kunm1dab0fad9394c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHh5LVhgdTRpDGk9OTE1JSlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
 NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=Vw2VGIPyR4efs+JpdIah4r/faqlsS/lBZeaVUuvJIhUe89Qf2Qo+9D4521Dbegq7iLV5O0TNt2I7eS1AJ8UxlySgIgvRu7G4vAX8pw7HTKRCxQmn+u98EVb3PHEl/SwLMccCN/es9lgdNN/ngXw+zCOpaENPWLwo0kawVZKnOUc=;
 s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1; 
 bh=PLNME0qHpprW1BxpXWmX6QOYKH7oggjI4yR+/iBarao=;
 h=date:mime-version:subject:message-id:from;
Received-SPF: pass client-ip=101.71.155.101;
 envelope-from=liguangshuo@mail.sdu.edu.cn; helo=mail-m155101.qiye.163.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In get_insn_record(), 'str_hash' is declared with g_autofree and passed
directly as the key to g_hash_table_insert(match_insn_records, ...),
where 'match_insn_records' stores the raw key pointer without copying
it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
a dangling key pointer in 'match_insn_records' for subsequent lookups.

Steal 'str_hash' via g_steal_pointer() when inserting a new record, and
initialize 'match_insn_records' with key and value destroy callbacks so
both keys and Instruction records are freed on TB cache flush (via
qemu_plugin_register_flush_cb()) and in plugin_exit().

Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
v2:
- Free keys and Instruction records in match_insn_records on TB flush
  (via qemu_plugin_register_flush_cb) and in plugin_exit() (Pierrick).

 tests/tcg/plugins/insn.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/tests/tcg/plugins/insn.c b/tests/tcg/plugins/insn.c
index 4ab30d6df8..de302f24b3 100644
--- a/tests/tcg/plugins/insn.c
+++ b/tests/tcg/plugins/insn.c
@@ -47,6 +47,13 @@ typedef struct {
 static GHashTable *match_insn_records;
 static GMutex match_hash_lock;
 
+static void free_insn_record(gpointer data)
+{
+    Instruction *rec = data;
+
+    g_free(rec->disas);
+    g_free(rec);
+}
 
 static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m)
 {
@@ -55,10 +62,6 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
 
     g_mutex_lock(&match_hash_lock);
 
-    if (!match_insn_records) {
-        match_insn_records = g_hash_table_new(g_str_hash, g_str_equal);
-    }
-
     record = g_hash_table_lookup(match_insn_records, str_hash);
 
     if (!record) {
@@ -69,7 +72,8 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
         record->vaddr = vaddr;
         record->match = m;
 
-        g_hash_table_insert(match_insn_records, str_hash, record);
+        g_hash_table_insert(match_insn_records,
+                            g_steal_pointer(&str_hash), record);
 
         g_string_prepend(ts, "Created record for: ");
         g_string_append(ts, "\n");
@@ -242,12 +246,20 @@ static void plugin_exit(void *p)
         qemu_plugin_scoreboard_free(m->counts);
     }
 
+    g_hash_table_destroy(match_insn_records);
     g_mutex_unlock(&match_hash_lock);
 
     g_array_free(matches, TRUE);
     g_array_free(sizes, TRUE);
 }
 
+static void plugin_flush(void *p)
+{
+    g_mutex_lock(&match_hash_lock);
+    g_hash_table_remove_all(match_insn_records);
+    g_mutex_unlock(&match_hash_lock);
+}
+
 
 /* Add a match to the array of matches */
 static void parse_match(char *match)
@@ -294,10 +306,13 @@ QEMU_PLUGIN_EXPORT int qemu_plugin_install(qemu_plugin_id_t id,
 
     insn_count = qemu_plugin_scoreboard_u64(
         qemu_plugin_scoreboard_new(sizeof(uint64_t)));
+    match_insn_records = g_hash_table_new_full(g_str_hash, g_str_equal,
+                                               g_free, free_insn_record);
 
-    /* Register init, translation block and exit callbacks */
+    /* Register init, translation block, flush and exit callbacks */
     qemu_plugin_register_vcpu_init_cb(id, vcpu_init, NULL);
     qemu_plugin_register_vcpu_tb_trans_cb(id, vcpu_tb_trans, NULL);
+    qemu_plugin_register_flush_cb(id, plugin_flush, NULL);
     qemu_plugin_register_atexit_cb(id, plugin_exit, NULL);
     return 0;
 }
-- 
2.43.0


