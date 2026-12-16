Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB97B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:27:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtic-0001La-St; Wed, 16 Dec 2026 13:27:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dominic.plunkett@gmail.com>)
 id 1xdtia-0001Ia-Ln
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:27:12 -0500
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dominic.plunkett@gmail.com>)
 id 1xdtiT-0006x2-Fg
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:27:12 -0500
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so22890015e9.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445621; x=1798050421;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UrdzIYP6cAZ2wR/6VzXHJOCoCIZ53HjC6r8zZH9oEq8=;
 b=0zzu056hOFu0moa/9bk/HRCyBXIcECR+ntl+v+GKO6JwB+Nkys6U1J2i9CMmQ5lfCe
 8ULvLw9TofKStvH+BS9n+E9BHDGjKphMbq56Jy9X702R39jFE0qo9aBounbAqdjpTBJ2
 r6zujEkio6u0W458K7PxPtP9UYKzLpFlCcD3IckzRDAVKaYQ1wwROA1cDWbyG6Vg8SBB
 WmGNetrYYLR9w9t0tWzuibv9X8bi1e1juJikBEZ/sEXAA7L8hDluKMeGO9O/piJe7aF0
 oasY4STyajK4kWPuhnHD3z0iN7Z5LBP3QNvfpRUhMaIGLcyXTsUZDPFIfP5hnVIG8ItU
 rE7Q==
X-Gm-Message-State: AB4q+uEuYdDK895tQ4Zd04eVV3ufwl7S4CDrCCe0JVZLMhK+bdBidR/L
 QCr5h4o8IvEW3qEOvCtn6R7gXvCxI1ZZrmTESf2DjOS6HOV5BZ9UO13T0UPFOCHN
X-Gm-Gg: AZFdTZe4QHfVVstAYpRLW4JNfixEAS9/umc5W9G/qIQROLkqfXYTr1ts4A/ikUa/qfJ
 /Mz5Me0FtfVi0sG5KQZoK2DEWxfnjvB9pvuQ1ObkRXo/zLm615a5TFEtqOpedCML00Bsz+H/t+a
 Rek9bTKst8TDLiSHD3fe+iEuEBy0TtuyuyPGjtfutY2eNAeohP80hJQgHHIwKrG/C4zbL1PMlS9
 8sJ+zgc7u248cX33EU4Eq4K6T1iivYM2/SyYUNAy4GecG5eNnbonD7F0l7EHY9Y9t9cZ7z4fk76
 In/NFxziZ+jYNnlhNh62v1yMLMioEbPZ7K15BaxiMgEW72iP8diZKDy9qiZ/TeQRnJPaiytj7ue
 PY3/VkxHftD80NfdSpVPdy7f9XR1apTRpom9KL0MC2Ui1C90ToqIx+1rq9bBBkrrsnM+o76JxCG
 x8teLJIHwCkhaFj4BdsHqUYWORO9fIIsfKvw7yc3T0UtifZmGE22uiXmrY5xDUok9jEqmPs4Hmm
 kTe/95w97Rsr/KjAeXMd2Ujrsm30J0uyohesEf5Y+jlLrKir7Vr5G1TiEGcYzfzj+i4dm7RP2Fc
 isOeKz2jvIMR/xvWvtja/MbzCBY1hx/c
X-Received: by 2002:a05:600c:8b4b:b0:4bb:7571:5743 with SMTP id
 5b1f17b1804b1-4bd936c959emr60517825e9.27.1797445621386; 
 Wed, 16 Dec 2026 10:27:01 -0800 (PST)
Received: from tower ([185.42.0.11]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897a1b24sm171142585e9.11.2026.12.16.10.27.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 10:27:00 -0800 (PST)
From: Dominic P <gcc@gcc.dp11.uk>
To: qemu-devel@nongnu.org
Cc: peter.maydell@linaro.org, richard.henderson@linaro.org,
 qemu-arm@nongnu.org, qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Check element alignment for MVE
 VLD2/VLD4/VST2/VST4
Date: Wed, 16 Dec 2026 18:26:59 +0000
Message-ID: <20261216.qemu-mve-align-1-gcc@gcc.dp11.uk>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=209.85.128.48;
 envelope-from=dominic.plunkett@gmail.com; helo=mail-wm1-f48.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VLD2, VLD4,VST2,VST4 only require alignment based on size, not 32bits.
This patch fixes this and matches the documentation.

Cc: qemu-stable@nongnu.org
Fixes: a7498d625fb1 ("target/arm: Fix VLD4 helper load alignment checks")
Fixes: 26aa0e36bfdb ("target/arm: Fix VLD2 helper load alignment checks")
Fixes: 28b3745991ad ("target/arm: Fix VST4 helper store alignment checks")
Fixes: c9bc9f57ffba ("target/arm: Fix VST2 helper store alignment checks")
AI-used-for: code
Signed-off-by: Dominic P <gcc@gcc.dp11.uk>
---
 target/arm/tcg/mve_helper.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/target/arm/tcg/mve_helper.c b/target/arm/tcg/mve_helper.c
index 4a8e0b210e..1457196ef7 100644
--- a/target/arm/tcg/mve_helper.c
+++ b/target/arm/tcg/mve_helper.c
@@ -414,7 +414,7 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -441,8 +441,8 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         int y; /* y counts 0 2 0 2 */                                   \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0, y = 0; beat < 4; beat++, mask >>= 4, y ^= 2) {   \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -509,7 +509,7 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -536,8 +536,8 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         int e;                                                          \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -594,7 +594,7 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -622,8 +622,8 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         int y; /* y counts 0 2 0 2 */                                   \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0, y = 0; beat < 4; beat++, mask >>= 4, y ^= 2) {   \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
@@ -689,7 +689,7 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -717,8 +717,8 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         int e;                                                          \
         uint16_t *qd;                                                   \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
-                                     mmu_idx);                          \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL |           \
+                                     MO_ALIGN_2, mmu_idx);              \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
                 /* ECI says skip this beat */                           \
-- 
2.56.0


