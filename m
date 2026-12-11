Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CEB606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZWcI3ufA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2zW-00059b-04; Fri, 11 Dec 2026 10:57:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xc2zQ-00056p-GO; Fri, 11 Dec 2026 10:56:56 -0500
Received: from [115.124.30.110] (helo=out30-110.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xc2zI-0008IC-SP; Fri, 11 Dec 2026 10:56:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797004595; h=From:To:Subject:Date:Message-Id:MIME-Version;
 bh=k2Ew7NN2bycVsG9CtLx1ER5eZIVEc20G6fj66nmb3gM=;
 b=ZWcI3ufAEkEXfu0s0n3ycYomKm5m4ojQ/I8rQATIlPtb7kYaR/Y27Vb5kbU1HluwmrOzKYt7gaWAXxXLwOketPmgQc/IEDmRFOVGZY0Jq9HSfVaQDADKb2iwBXLawnRC5chlBOK4GiUc21BhlXfPePDhAAoLi4+GkBY444UYyhw=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R141e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033040069076;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=8; SR=0;
 TI=SMTPD_---0XGzzADb_1797004593; 
Received: from localhost.localdomain(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XGzzADb_1797004593 cluster:ay36) by smtp.aliyun-inc.com;
 Fri, 11 Dec 2026 23:56:34 +0800
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com
Subject: [PATCH v2 4/6] tests/tcg/riscv64: Check access faults during VS A/D
 updates
Date: Fri, 11 Dec 2026 23:56:24 +0800
Message-Id: <e154b765ccff6a5f1804302091562f7e4d8935cd.1797002765.git.zhiwei_liu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.110 (deferred)
Received-SPF: pass client-ip=115.124.30.110;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-110.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keep the G-stage mapping of the VS leaf PTE readable with A set and D
clear. Writing back the VS PTE's A/D bits then requires a G-stage D-bit
update, which PMP denies.

Check that guest loads and stores report the corresponding access fault,
preserve the original virtual address in mtval, and leave mtval2 zero.
Verify that the G-stage D bit stays clear. Before the preceding fix,
the load reported a guest-page fault.

Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
AI-used-for: tests
---
 tests/tcg/riscv64/test-gstage-access-fault.S | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/tests/tcg/riscv64/test-gstage-access-fault.S b/tests/tcg/riscv64/test-gstage-access-fault.S
index 61a0957270..e8ebb4b684 100644
--- a/tests/tcg/riscv64/test-gstage-access-fault.S
+++ b/tests/tcg/riscv64/test-gstage-access-fault.S
@@ -184,6 +184,24 @@ _start:
         TRY_FETCH 20, 8
         WRITE_PTE (G_L0 + 0x20), (((VS_ROOT >> 12) << 10) | 0xdf)
 
+        /*
+         * VS A/D updating re-runs G-stage with store semantics. Its leaf D
+         * update is rejected by PMP, after the initial read walk succeeded.
+         */
+        WRITE_PTE (VS_L0 + 0x20), 0x200f
+        WRITE_PTE (G_L0 + 0x30), (((VS_L0 >> 12) << 10) | 0x5f)
+        PMP_PAGE G_L0, 1
+        TRY_DATA 0, 5, 9
+        TRY_DATA 1, 7, 10
+        li t0, (G_L0 + 0x30)
+        ld t1, 0(t0)
+        andi t1, t1, 0x80
+        li a0, 11
+        bnez t1, fail
+        PMP_ALL
+        WRITE_PTE (VS_L0 + 0x20), 0x20cf
+        WRITE_PTE (G_L0 + 0x30), (((VS_L0 >> 12) << 10) | 0xdf)
+
         /* An unmapped physical G-stage root produces PMA access faults. */
         li t0, 0x8000000000090000
         csrw hgatp, t0
-- 
2.43.0


