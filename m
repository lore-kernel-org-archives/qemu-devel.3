Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763C4606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQMGjVx7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBi-0003w1-5J; Mon, 21 Dec 2026 19:57:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBQ-0003Iw-Lr
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:54 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBN-0000tL-QB
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:51 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so115654b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901008; x=1798505808; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KC8TAeOfb17eGMhIZx6A/9RpWws1ZhE4KbWi/UE7kng=;
 b=AQMGjVx7QE8+AhIcFDF5aVV8F09TXr1UHQ+05YyxzLmAF109rbS/nkdIOrHHWmaDem
 bee++AHPZM2aedIFy9h32wgcBrJ2iwDR0pJkm0iR6h1rxWPZvxHlfozvH+RBR48ag15u
 O/zCadnxhBG8FoE1vF7a7m9SrQHv+0Affxq7L5FFzRAcl6RRVrEppSrzRErvZ9Q3eit2
 Cnu0GJNFmmh6g1WAvSWnW94mQtNh6c9YnzD4z9AfCQQPhAwwH51IDZtGO0eCPRus/SAl
 uP93rFr2F4G04zgU5CQ+ndXlYiyhPramTJrzCRb5bsm7phbF/osy40z+yjYszlQgaEtc
 9J9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901008; x=1798505808;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KC8TAeOfb17eGMhIZx6A/9RpWws1ZhE4KbWi/UE7kng=;
 b=PctwaGX27pen11LHpKiD0rzART281p2LMcJLipQ/ZD9/SCimaWleZLx/as7hL5M/tQ
 78sTJsojxvo/X4QfLxnwCf+x1fP50YwDeSW6PGmF+Pb8LMUrxbJWEH5QtLWWgjOrX+A9
 n/yqZEb21wVNUtX7KaMJwXRqHgebL/lelOKuagVzaz0aFHf4CY3j9qz04Rr35ywyqBlO
 pXzM4KASGjkN1l78wm/frCk4tDZ1vHcK4UX9eXkr2I5YS0Sjnpq/rgt5uIzFHxyZ+Hw4
 h71JWl/idc4OO26/aGtnmO78eEK/pcF8jldQv0jAN1xaNEVhkUaSZXhpXC9WRrlzzfXE
 fHEQ==
X-Gm-Message-State: AB4q+uG7a3ZpK6j+HHi8vzUppOAwVatgF+oqHayLxCnAoLTVjzXHMF5W
 sbgLtasLegmSY+w5hJs5Uhfx/vgZhAcM5oUXq4M1Bz7ItFjhBHMsoNCEuWOZHSaP
X-Gm-Gg: AZFdTZdHdUT4ZSxBudAxd6cIHB2x3J0UAScMGF/o5XN6Qfpy3H5NYl6F07RbqtPY9nc
 lpZPz9A28j/PMP9zILzrsHOeznNvZ8JfBfimFTj4OdKGeDo64Mm1jt77U/n5ub3lwr9iVjEOzUs
 U5uT6UW/UYK9jst95xtDIuprgx4E6/2cXPgPozUMaRNpjZ2bQZkKD6NjO5KGsSvX1ojdEh2rU3O
 LNyK7gxMCVGkNhW7gsTlyUfbnqWV9rlDeuFKGuYv71Tnt0SxrE9qfHGLTfB1EVQwQQgn7mQLIu8
 xz8HNJMJFtDyVjGaJg68Wm84SBpel25pmZu2G4X7yCeU+Ee1sKBii8jOiY85HzIS9QG8pkgr6OB
 XbWokOwc+CxRMLtehUcbMZjKyTFheVRQ5vGyQ/QqMZ1Fwq0fdx2N7HgYOVL2QLwx+2PkmIhNckM
 oR2VIU4F89FG+xi9m/FlWxD1WY25JfjBiEkOL2MCEtkMQc1xFpej/cHleaYXVEtAeDF97fwg4fq
 3vFS4NjJoDE+7tG/6eiIXLQgj4iTDxfyH7+AJTGydTNdGupmc1kxMFKLKWo8/kPH9LBaRxau89L
 T1YYv4TEBRem0ErDxRAFrx3Jxyi0iqUfzXyPQwyFDI9Op0tUJCbXlEOOTByHPdGzJnFg
X-Received: by 2002:a05:6a00:3d56:b0:8e0:8606:43cf with SMTP id
 d2e1a72fcca58-8f274c071f3mr290834b3a.5.1797901008311; 
 Mon, 21 Dec 2026 16:56:48 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:47 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 69/91] target/riscv: preserve interrupt-pending state under
 qtest
Date: Tue, 22 Dec 2026 10:51:00 +1000
Message-ID: <20261222005122.284896-70-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zixin Wang <w1355457260@gmail.com>

The qtest accelerator is neither TCG nor KVM, so the mip updates gated
by tcg_enabled() in commit 6c91b423a9a4 are skipped even though device
models still inject interrupts.  Treat qtest like TCG for the
architectural pending-state updates in TCG-enabled builds, where the
qtest csr command is available.

The update blocks are additionally wrapped in #ifdef CONFIG_TCG because
riscv_cpu_update_mip() is only built with TCG.  Without this guard, the
runtime qtest_enabled() check keeps the reference in the link and breaks
--disable-tcg builds.

Fixes: 6c91b423a9a4 ("target/riscv: gate riscv_cpu_update_mip with tcg_enabled()")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4929
Signed-off-by: Zixin Wang <w1355457260@gmail.com>
Message-ID: <20261123104909.197758-2-w1355457260@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu.c         | 13 ++++++++++---
 target/riscv/time_helper.c |  5 ++++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 3b64fab0d760..13cc131e0aea 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -39,6 +39,7 @@
 #include "fpu/softfloat-helpers.h"
 #include "system/device_tree.h"
 #include "system/kvm.h"
+#include "system/qtest.h"
 #include "system/tcg.h"
 #include "kvm/kvm_riscv.h"
 #include "tcg/tcg-cpu.h"
@@ -1481,20 +1482,24 @@ static void riscv_cpu_set_irq(void *opaque, int irq, int level)
                 kvm_riscv_set_irq(cpu, irq, level);
             }
 
-            if (tcg_enabled()) {
+#ifdef CONFIG_TCG
+            if (tcg_enabled() || qtest_enabled()) {
                 riscv_cpu_update_mip(env, 1 << irq, BOOL_TO_MASK(level));
             }
+#endif
              break;
         case IRQ_S_EXT:
             if (kvm_enabled()) {
                 kvm_riscv_set_irq(cpu, irq, level);
             }
 
-            if (tcg_enabled()) {
+#ifdef CONFIG_TCG
+            if (tcg_enabled() || qtest_enabled()) {
                 env->external_seip = level;
                 riscv_cpu_update_mip(env, 1 << irq,
                                      BOOL_TO_MASK(level | env->software_seip));
             }
+#endif
             break;
         default:
             g_assert_not_reached();
@@ -1520,11 +1525,13 @@ static void riscv_cpu_set_irq(void *opaque, int irq, int level)
         if (kvm_enabled()) {
             kvm_riscv_set_irq(cpu, irq, level);
         }
-        if (tcg_enabled()) {
+#ifdef CONFIG_TCG
+        if (tcg_enabled() || qtest_enabled()) {
             /* Update mip.SGEIP bit */
             riscv_cpu_update_mip(env, MIP_SGEIP,
                                  BOOL_TO_MASK(!!(env->hgeie & env->hgeip)));
         }
+#endif
     } else {
         g_assert_not_reached();
     }
diff --git a/target/riscv/time_helper.c b/target/riscv/time_helper.c
index 29bbebb96fc8..579e05f7eecd 100644
--- a/target/riscv/time_helper.c
+++ b/target/riscv/time_helper.c
@@ -23,6 +23,7 @@
 #include "hw/intc/riscv_aclint.h"
 #include "kvm/kvm_riscv.h"
 #include "system/kvm.h"
+#include "system/qtest.h"
 #include "system/tcg.h"
 
 static void riscv_accel_set_irq(RISCVCPU *cpu,
@@ -35,12 +36,14 @@ static void riscv_accel_set_irq(RISCVCPU *cpu,
         kvm_riscv_set_irq(cpu, irq, level);
     }
 
-    if (tcg_enabled()) {
+#ifdef CONFIG_TCG
+    if (tcg_enabled() || qtest_enabled()) {
         uint64_t mask = irq_or_mask;
         uint64_t value = level_or_value;
 
         riscv_cpu_update_mip(&cpu->env, mask, value);
     }
+#endif
 }
 
 static void riscv_vstimer_cb(void *opaque)
-- 
2.56.1


