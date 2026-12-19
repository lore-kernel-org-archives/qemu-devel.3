Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D008E606A32F
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 10:14:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=fw/p/sNw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xerRW-0005vH-01; Sat, 19 Dec 2026 05:13:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerRF-0005k2-Jm; Sat, 19 Dec 2026 05:13:18 -0500
Received: from [115.124.30.110] (helo=out30-110.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lyndra@linux.alibaba.com>)
 id 1xerR7-0006Y2-HR; Sat, 19 Dec 2026 05:13:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797675173; h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:To;
 bh=9YHMyC7kNk/5u8/AjZVCtPDDldZENj65HK6YeeoFghg=;
 b=fw/p/sNw5G/x78AZwqGYUpGSIfWmYPCbO7p/E09ai7Y8Sl4d2GRIjio9CkDMEDB0zEWxfGguII8K9vbtg/95bNemciNImUUffzfi04388gxAox2PLHt49nnJdwn0OoQpt7E35gv0k+aKQN8HpKoX+7EejEwoLifAmwUoXpLe+y4=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R101e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033045144198;
 MF=lyndra@linux.alibaba.com; NM=1; PH=DS; RN=10; SR=0;
 TI=SMTPD_---0XHgY9as_1797675172; 
Received: from ea134-sw06.eng.xrvm.cn(mailfrom:lyndra@linux.alibaba.com
 fp:SMTPD_---0XHgY9as_1797675172 cluster:ay36) by smtp.aliyun-inc.com;
 Sat, 19 Dec 2026 18:12:52 +0800
From: TANG Tiancheng <lyndra@linux.alibaba.com>
Date: Sat, 19 Dec 2026 18:12:45 +0800
Subject: [PATCH RFC v2 4/9] target/riscv: Limit instruction bits to the
 trap CSR width
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-zl-master-v2-4-691207cdf9c6@linux.alibaba.com>
References: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
In-Reply-To: <20261219-zl-master-v2-0-691207cdf9c6@linux.alibaba.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 qemu-riscv@nongnu.org, Weiwei Li <liwei1518@gmail.com>, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 TANG Tiancheng <lyndra@linux.alibaba.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797675170; l=1546;
 i=lyndra@linux.alibaba.com; s=20250909; h=from:subject:message-id;
 bh=giHnJ7VF0ppNWv+ul2ePd3mqyqZwwfGhAnwG3NUHLw8=;
 b=fpz9kHxQ32xH1KxbitMdIXwhGSkUL0jtb9BR3jTnFV5JV2Ddo4oiv+VpWNyidzjNf9yiQvnUs
 qfceI7WIBJPBq9LMHLap6vLeyM6w9aN4CUjkiVDJASMtD94TyrNfZLX
X-Developer-Key: i=lyndra@linux.alibaba.com; a=ed25519;
 pk=GQh4uOSLVucXGkaZfEuQ956CrYS14cn1TA3N8AiIjBw=
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.110 (deferred)
Received-SPF: pass client-ip=115.124.30.110;
 envelope-from=lyndra@linux.alibaba.com;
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With long instructions, the instruction bits in env->bins can be
wider than the destination trap CSR. Keep env->bins intact and limit
the reported value to MXLEN for mtval or SXLEN for stval.

Reviewed-by: Philipp Tomsich <philipp.tomsich@vrull.eu>
Signed-off-by: TANG Tiancheng <lyndra@linux.alibaba.com>
---
 target/riscv/tcg/cpu_helper.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 58e98e975c29106f39074283a79038dbad255fae..568af11d24ccdfaf953a4d27d1a172847a547508 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -2260,7 +2260,7 @@ void riscv_cpu_do_interrupt(CPUState *cs)
             break;
         case RISCV_EXCP_ILLEGAL_INST:
         case RISCV_EXCP_VIRT_INSTRUCTION_FAULT:
-            tval = env->bins;
+            tval = mxlen == 32 ? (uint32_t)env->bins : env->bins;
             break;
         case RISCV_EXCP_BREAKPOINT:
             tval = env->badaddr;
@@ -2377,6 +2377,11 @@ void riscv_cpu_do_interrupt(CPUState *cs)
         sxlen = 16 << riscv_cpu_sxl(env);
         env->scause = cause | ((target_ulong)async << (sxlen - 1));
         env->sepc = env->pc;
+        if (!async && sxlen == 32 &&
+            (cause == RISCV_EXCP_ILLEGAL_INST ||
+             cause == RISCV_EXCP_VIRT_INSTRUCTION_FAULT)) {
+            tval = (uint32_t)tval;
+        }
         env->stval = tval;
         env->htval = htval;
         env->htinst = tinst;

-- 
2.43.0


