Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4CB606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 08:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=YXt+0QBC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xepn6-0005aF-J2; Sat, 19 Dec 2026 03:27:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xepn0-0005a2-IO; Sat, 19 Dec 2026 03:27:38 -0500
Received: from [115.124.30.133] (helo=out30-133.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xepmw-0007PX-3b; Sat, 19 Dec 2026 03:27:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797668828; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=P5ajQwGQIOmvcTeQCe/WDKLQaod6yeFSh+/2mQviRas=;
 b=YXt+0QBCGv+OlQ8aU2s3Ud3uzsFdd8p9/p0QpY/+sO1uJTokReshCoAw1uhEa1MW3pijOKEBeUp0BnuD5cXGn5wQ7LXMsPzsQtzi0JlnSyvgju4UMhjWBtypZgfkMw3/KLqokCy4V8CSO+/ZIQru3S3B03rKlZL6my02+HF6418=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R701e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037033178;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0XHgLb7g_1797668826; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgLb7g_1797668826 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 16:27:07 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 16:26:55 +0800
Subject: [PATCH] disas/riscv: Reject incomplete instruction reads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-b4-riscv-disas-read-fix-v1-1-6a9381355334@linux.alibaba.com>
X-B4-Tracking: v=1; b=H4sIAM4/JmsC/x3M0QrCMAyF4VcZuTa4lOnQVxEv0jZ1Ae0kGUMYe
 3erl9+B82/gYioO124Dk1Vd59pAhw7SxPUhqLkZQh/OFGjAOKCppxWzOjuacMaiH0zEFzrRKGP
 pob3fJm3+l2/35sguGI1rmn69uRRNys/ji30Rg33/AmiZKGqLAAAA
X-Change-ID: 20261214-b4-riscv-disas-read-fix-c1a91517e7f0
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 TANG Tiancheng <lyndra@linux.alibaba.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797668827; l=1438;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=Zo1Ddu1ZEINFY6CDWWyBQoOlpBF54EoBxuC+3HHxnOk=;
 b=BVKuHSIl8UXsirp4nkt2Zq4p7PgUS6dHohfCu8KPGOuXnV3KwE4VxZCBiXzLSAdiwT4RLnOq+
 uBQ37DsN8qoAz2KXy08+Uhm/plx9OK0AxpP04HwAKfbmtSAK4vmNfG3
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.133 (deferred)
Received-SPF: pass client-ip=115.124.30.133;
 envelope-from=lyndra@linux.alibaba.com;
 helo=out30-133.freemail.mail.aliyun.com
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V disassembler may decode an incomplete instruction or
return a read error as an instruction length.

Report the failing address and return -1 whenever an instruction
cannot be read in full.

Reviewed-by: Philipp Tomsich <philipp.tomsich@vrull.eu>
Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 disas/riscv.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/disas/riscv.c b/disas/riscv.c
index ca0d6e90b37321e8c2b7ec07f3ae51f0797585cc..eb4851b4cd4b14a43cc6592bd5011c6df53ec219 100644
--- a/disas/riscv.c
+++ b/disas/riscv.c
@@ -3510,12 +3510,8 @@ print_insn_riscv(bfd_vma memaddr, struct disassemble_info *info, rv_isa isa)
     for (n = 0; n < len; n += 2) {
         status = (*info->read_memory_func)(memaddr + n, packet, 2, info);
         if (status != 0) {
-            /* Don't fail just because we fell off the end.  */
-            if (n > 0) {
-                break;
-            }
-            (*info->memory_error_func)(status, memaddr, info);
-            return status;
+            (*info->memory_error_func)(status, memaddr + n, info);
+            return -1;
         }
         inst |= ((rv_inst) bfd_getl16(packet)) << (8 * n);
         if (n == 0) {

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261214-b4-riscv-disas-read-fix-c1a91517e7f0

Best regards,
-- 
TANG Tiancheng <lyndra@linux.alibaba.com>


