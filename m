Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F624606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QWPny3f5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayOw-0000yK-Q2; Tue, 08 Dec 2026 11:50:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xaxCx-0008Pp-OX
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:34:23 -0500
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xaxCu-0006Ky-2x
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:34:23 -0500
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702d68d62;
 Tue, 8 Dec 2026 23:27:09 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Alexandre Iooss <erdnaxe@crans.org>,
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH] tests/tcg/plugins: steal key pointer on insert in insn plugin
Date: Tue,  8 Dec 2026 23:27:08 +0800
Message-ID: <20261208152708.3001091-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa256440c1803a1kunm1a7c6e0f656f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0xDVh1IS0tKSU1NT0wdSFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
 NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
 b=QWPny3f5dbcYkWrS1scKu9MTFwvLuMi+GxxXLZ01uXoC//2678BLZtGleVQhwlMQ/vfZr4bic8zoBWnkRdegUwC7Law6wGOdrflhUpOncdzyGDa76Dzq+OlzR0WuDmNNOGWG69I48W9zoBpkHfPSkVQjGHGEpI7tjpskQ97GUQU=;
 s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1; 
 bh=BwH1LsAiYt0IW6AVljH/UZc+mJRvZnKEaKfh5Wpv0wg=;
 h=date:mime-version:subject:message-id:from;
Received-SPF: pass client-ip=45.254.49.198;
 envelope-from=liguangshuo@mail.sdu.edu.cn; helo=mail-m49198.qiye.163.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Dec 2026 11:50:42 -0500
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

Use g_steal_pointer(&str_hash) when inserting a new record so the key
remains valid in 'match_insn_records', while cache hits still free the
temporary lookup string on scope exit.

Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 tests/tcg/plugins/insn.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/tcg/plugins/insn.c b/tests/tcg/plugins/insn.c
index 4ab30d6df8..df001bfe73 100644
--- a/tests/tcg/plugins/insn.c
+++ b/tests/tcg/plugins/insn.c
@@ -69,7 +69,8 @@ static Instruction * get_insn_record(const char *disas, uint64_t vaddr, Match *m
         record->vaddr = vaddr;
         record->match = m;
 
-        g_hash_table_insert(match_insn_records, str_hash, record);
+        g_hash_table_insert(match_insn_records,
+                            g_steal_pointer(&str_hash), record);
 
         g_string_prepend(ts, "Created record for: ");
         g_string_append(ts, "\n");
-- 
2.43.0


