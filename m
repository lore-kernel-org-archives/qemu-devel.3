Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F4B606A687
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOihAMPx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAp-0007sS-J9; Mon, 21 Dec 2026 19:56:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9y-0005QX-Vr
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:26 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9x-00060x-2g
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:22 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8e23e2f6fb2so121777b3a.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900920; x=1798505720; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Q0n9Df1WNkSYW26RXWx7AyYV2TIe0gd1Nw10H4ePuG0=;
 b=NOihAMPxEpxEaWb30B47bOPyCm7ZC2B106u8N0Bi1tLZULdQFsLMab6+1JO7gs/dwM
 /LWC9mNRn7nzZ4McJOk2os4HcWQHrcHOiunyHROMN7Iajx+/PElPzPzN5V4KmuJs8RR2
 CWvogekU6FcbSCKFw/7+uMv07sSGKJT9ziw2sXbpHGzjE+JQTZH6fgxCEh6qqrvh+kd0
 6Pd3nMyrRdOJuPoPKPZRJ7z61YCrVxYfxLWxnKSc9rGSZQcBoTjaEPxNkpCHviRPA+Tz
 NT7ggMbn7DbhXgMzv7KMXhrMUKaYFiCtEs8eaSIlIZLRXUQyvWJ3NVey9v0wdTz0PJOh
 BH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900920; x=1798505720;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Q0n9Df1WNkSYW26RXWx7AyYV2TIe0gd1Nw10H4ePuG0=;
 b=xFFyRhO0k2VJuLtAxE3DthDEgLwK9xjOmh3jgb89Hjr6BszWupYkwfQxrGPwAZmCjs
 sOn3a15NSpPLNcL0xqqTFxtFjB9/j+h56R17YHy8pHeFnO65kODelH//gBaPkgdz1hUN
 gGqSQap7cD/ZREb3B0pC6/COilswk+94vuLXGeIjDRTfLuJrBwyENPV444T9UwqcDeZd
 MGAPk8wDTmF2JIGHG/5Z5qPOq6vKzhiLyZ8UhkVCzanEHon9Rhb4nK7jSBiS9DEktkwB
 YKH8uQ+pN8uf0FMVYs+2XdeoJmaynG+hMx5SRm0YytU9Ew8y/glMSVZ2SkSUutRP/UzV
 dgSQ==
X-Gm-Message-State: AB4q+uFX1BVsU8H1UJPGhjZKBd3KGGbDEKkPyuwqzqHBJU8tBRl5bC5k
 YddnUgUrpBWm8jdoSi7aMBwrW7q9X2ergyHbTucy+PcRIu96aZflF3EL409CWgs4
X-Gm-Gg: AZFdTZfl8KbzDkJEiuIj3XCW3OdqxwfnjpkorLYE9pTvaZDA9HMj6b4P1ENP02O5Xgs
 yrA5RTdL212sOfxn9Vh8+K4H5F5OT1Lhqz5vlIl60HCrCyBDFks1kZqPjSeYf4AEMGM7jf9LKjD
 JjoWkJnM0tD/+gauc+gw8JDdKf8Gpmlz5GiUp7CZxGf1La+w2fs/l6x6+Vo0tIonyYiexxffinr
 O68avzY2V6/lfBvzH0YnQe2BoEW8zZffdnvpuAjaHhFm7g30xLWGPGNlF9L9f1qOLLNGPUVZX9s
 AbKUH1MxrTo+47nTJzytafv9AQbtIbRDvRll4tdYHMT9AeoVU+T0rYE3YYys92LbAPVYihqcKZ9
 aohKND7jIY8KSvCDJrzErGyolbUSK3gDnSbbh+qmRhIzpZjRwxTgUkTfQnm6LmddiZRu6tY7SF0
 m3JGmL4177F764GSJ2mm1Q9YZeov3MKJjtpvTdcNRBevZlqrVy8iQYK4YLh4MFFsKloxb+k3USD
 Dx0BzSF97rP0QvOu8pt1LkpeZKplCqSLPdnqJwxSoNFlEB/ACWaazB3xeU/Amh9SvFSbawP5sk9
 Z6kK4ZfSXDVzeYuibjjdgbe8KaNuV/Eo/VxALeGLMYuhoZAHYl5kE3dcUEkysBBgfBy0
X-Received: by 2002:a05:6a00:2d04:b0:8e1:8b:5138 with SMTP id
 d2e1a72fcca58-8f274c64eb4mr299219b3a.13.1797900919752; 
 Mon, 21 Dec 2026 16:55:19 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:19 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: "Christian S. Lima" <christianslima@proton.me>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 36/91] target/riscv: change mstatus bits for read-only if S or
 U unsupported
Date: Tue, 22 Dec 2026 10:50:27 +1000
Message-ID: <20261222005122.284896-37-alistair.francis@wdc.com>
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

From: "Christian S. Lima" <christianslima@proton.me>

The risc v privileged architecture says that mstatus.SXL, UXL, TSR,
TVM and MPRV should be read-only when S-mode or U-mode are not
present.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4456
Signed-off-by: Christian S. Lima <christianslima@proton.me>
Suggested-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261113214854.40425-2-christianslima@proton.me>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu.c     | 12 ++++++++++--
 target/riscv/tcg/csr.c | 17 ++++++++++++-----
 2 files changed, 22 insertions(+), 7 deletions(-)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 84e8589b77bb..44348ed2e700 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -1011,8 +1011,16 @@ static void riscv_cpu_reset_hold(Object *obj, ResetType type)
          * The reset status of SXL/UXL is undefined, but mstatus is WARL
          * and we must ensure that the value after init is valid for read.
          */
-        env->mstatus = set_field(env->mstatus, MSTATUS64_SXL, env->misa_mxl);
-        env->mstatus = set_field(env->mstatus, MSTATUS64_UXL, env->misa_mxl);
+        if (riscv_has_ext(env, RVS)) {
+            env->mstatus = set_field(env->mstatus,
+                                     MSTATUS64_SXL, env->misa_mxl);
+        }
+
+        if (riscv_has_ext(env, RVU)) {
+            env->mstatus = set_field(env->mstatus,
+                                     MSTATUS64_UXL, env->misa_mxl);
+        }
+
         if (riscv_has_ext(env, RVH)) {
             env->vsstatus = set_field(env->vsstatus,
                                       MSTATUS64_SXL, env->misa_mxl);
diff --git a/target/riscv/tcg/csr.c b/target/riscv/tcg/csr.c
index e73455d021db..fb31be181716 100644
--- a/target/riscv/tcg/csr.c
+++ b/target/riscv/tcg/csr.c
@@ -2081,18 +2081,24 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
         tlb_flush(env_cpu(env));
     }
     mask = MSTATUS_SIE | MSTATUS_SPIE | MSTATUS_MIE | MSTATUS_MPIE |
-        MSTATUS_SPP | MSTATUS_MPRV | MSTATUS_SUM |
-        MSTATUS_MPP | MSTATUS_MXR | MSTATUS_TVM | MSTATUS_TSR |
-        MSTATUS_TW;
+        MSTATUS_SPP | MSTATUS_SUM | MSTATUS_MPP | MSTATUS_MXR | MSTATUS_TW;
 
     if (riscv_has_ext(env, RVF)) {
         mask |= MSTATUS_FS;
     }
 
+    if (riscv_has_ext(env, RVS) || riscv_has_ext(env, RVU)) {
+        mask |= MSTATUS_MPRV;
+    }
+
     if (riscv_cpu_cfg(env)->ext_zve32x) {
         mask |= MSTATUS_VS;
     }
 
+    if (riscv_has_ext(env, RVS)) {
+        mask |= MSTATUS_TSR | MSTATUS_TVM;
+    }
+
     if (riscv_env_smode_dbltrp_enabled(env, env->virt_enabled)) {
         mask |= MSTATUS_SDT;
         if ((val & MSTATUS_SDT) != 0) {
@@ -2111,12 +2117,13 @@ static RISCVException write_mstatus(CPURISCVState *env, int csrno,
         if (riscv_has_ext(env, RVH)) {
             mask |= MSTATUS_MPV | MSTATUS_GVA;
         }
-        if ((val & MSTATUS64_SXL) != 0) {
+
+        if (riscv_has_ext(env, RVS) && (val & MSTATUS64_SXL) != 0) {
             mask |= MSTATUS64_SXL;
             val = riscv_write_uxl(env, val, MSTATUS64_SXL);
         }
 
-        if ((val & MSTATUS64_UXL) != 0) {
+        if (riscv_has_ext(env, RVU) && (val & MSTATUS64_UXL) != 0) {
             mask |= MSTATUS64_UXL;
             val = riscv_write_uxl(env, val, MSTATUS64_UXL);
         }
-- 
2.56.1


