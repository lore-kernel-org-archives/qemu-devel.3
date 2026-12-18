Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A20606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HHGBHiMQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaW9-0002qX-Iq; Fri, 18 Dec 2026 11:09:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVK-00012t-SK
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:24 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVH-0002fo-Th
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:22 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1737959f8f.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610098; x=1798214898; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RbxEdmD23lb+4H9NiCGjJxg3e/fi7uL1D7OWW9XxzV0=;
 b=HHGBHiMQFURCML8GU/MJW193Q44iPiL9ljUhog+wShtqgLHwTsXusYeuB11BgwGmzM
 TQdPHPorgIN4lwG3Z/0KOq+IjllU6b50gonja2a+8hJtq8BB0s/gbJ5hUIWyYy2gzbvB
 SUOsa3pYGciugOtZOSTYoiMyMy59oukgxoZHBw9YbWPuTmY4vnmgiMc+34MvA67D7Mbp
 dnr1sGs6lhk1Cww1HWog3hx/N7WylEl91g2Lt73Q5aWtmGU2AWm8ZWu47BJPQNvLkdlm
 UutL6b0Onq4xZif+J8hminda3MDZBYqzUPKwUk9CWGB42nzyJEfbMN3xYWoIJhTivsbX
 8hVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610098; x=1798214898;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=RbxEdmD23lb+4H9NiCGjJxg3e/fi7uL1D7OWW9XxzV0=;
 b=uhmSrAUuvJi0Se5bgWACeCprjdTyqRd6++yujF0OL77WuWcGALWXro0dRbftWIP577
 QjdkoV0AlJjkTJMzXbZkUUgBU6h+v6jLOUr6ipK2p3q8K1YSREhbxm7Z4Lm40h4fLzcZ
 I6jxpWDUvxBP09ItD9ueGq2kJ5Ufw0pfsVtDLV6sn3SVDjuXlnSqznm98lpd3CzHaK52
 lsT+efUfm0jbH97I2SOI6NKZ2N0RSpo4kclSTcl6RVVZyH66hFZ9TXzi+gCLrBKSBwm5
 ampCO1sAsIu3bYBA+dTw71Lx1ligIq1t95WVvTpE+tbc0EYCwl8E4lMNzwjYdbVqL+nC
 2BCw==
X-Gm-Message-State: AB4q+uHGMd23pw3aRsoiMh8AgIWO70acgovxIKTIhL1rREYx94JWrLIF
 b8+lxZexh6ABvG+OSLe4YzBuqqhZ/VhVKXcACA4fLYdQGMCPdTcFho2li3GUL+8lLjjyv19gJCq
 5lNY5rW0=
X-Gm-Gg: AZFdTZfz/aY1YMptFmPLcfBq2qK5q94ndPTyLc5QCINZhIGq/TsV7GpLxRctezAIxB0
 sNBcc7UhZ+7ugIOVtm80AgO1Sovgt5PMIb36GsP5lFgU9/FpwxWNLMXqmzgweg1Ry4Niqmz70Gw
 PQg8YPOz4X/ejktEp8uCAQ3QzGgglQaop/tzRNI1Zf/IEMGBtOgRkPx0ZbkvBtDwJSgUZF8iN+Q
 2tVQtY1GXD5TOBqoJoCEjwcjxak/jDoq5+YXAh+W/CXs8drsR9on35LjiUJpX+KKwcGQuWgKUGg
 Q9xVgNPtYVVSgXnYK8sBtRnei9yekN9eg6MuCParVkO4nqNv2c8OWT0bA+86nk9SNdAXrOPt/xo
 Hqrs8spP6U1p1E723mSSCNc5H7dCM1ToEs6H2kpCoh2IFNZWz1JcHrFwoSkhB4IU7LIhVT65Hs6
 6Atk+1z02IxCZMjeSZyIxsOMLcUxwWlbVNKk+ZcJeb0c+XaWUxa8Lh6nktxhE98W1794ch+iW/c
 CGXECGJ5UVYgzywr/MM04aAUKJKnQQZKIWlUHQSMvtacMtZ6aCzIF2RxQji7npSborFUjcn2e0c
 eiMUcWdCfqEqeGbdFX8KmqKHOZpnUMwMm09t9wwk/uW6rMFRafOeZa0j2sZQKeU2EetExQvycKc
 LH3czNXhFhqI8N/pQfPYDZd4bw61016cYO55Lf2nDSHOLkpNshWNKVyY=
X-Received: by 2002:a05:600c:8597:b0:4bd:81fa:b086 with SMTP id
 5b1f17b1804b1-4bda5f59958mr35495355e9.20.1797610097644; 
 Fri, 18 Dec 2026 08:08:17 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.16
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:17 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 42/42] target/arm: Check element alignment for MVE
 VLD2/VLD4/VST2/VST4
Date: Fri, 18 Dec 2026 16:07:36 +0000
Message-ID: <20261218160736.656188-43-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dominic P <gcc@gcc.dp11.uk>

VLD2, VLD4,VST2,VST4 only require alignment based on size, not 32bits.
This patch fixes this and matches the documentation.

Cc: qemu-stable@nongnu.org
Fixes: a7498d625fb1 ("target/arm: Fix VLD4 helper load alignment checks")
Fixes: 26aa0e36bfdb ("target/arm: Fix VLD2 helper load alignment checks")
Fixes: 28b3745991ad ("target/arm: Fix VST4 helper store alignment checks")
Fixes: c9bc9f57ffba ("target/arm: Fix VST2 helper store alignment checks")
AI-used-for: code
Signed-off-by: Dominic P <gcc@gcc.dp11.uk>
Message-id: 20261216.qemu-mve-align-1-gcc@gcc.dp11.uk
[PMM: added comment update]
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/mve_helper.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/target/arm/tcg/mve_helper.c b/target/arm/tcg/mve_helper.c
index 4a8e0b210e6..62757ecfcf1 100644
--- a/target/arm/tcg/mve_helper.c
+++ b/target/arm/tcg/mve_helper.c
@@ -403,7 +403,8 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
  *
  * The pseudocode implements these insns with multiple memory accesses
  * of the element size, but rules R_VVVG and R_FXDM permit us to make
- * one 32-bit memory access per beat.
+ * one 32-bit memory access per beat. Note that the alignment requirement
+ * remains that of the element size.
  */
 #define DO_VLD4B(OP, O1, O2, O3, O4)                                    \
     void HELPER(mve_##OP)(CPUARMState *env, uint32_t qnidx,             \
@@ -414,7 +415,7 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -441,8 +442,8 @@ DO_VSTR64_SG(vstrd_sg_wb_ud, ADDR_ADD, true)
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
@@ -509,7 +510,7 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -536,8 +537,8 @@ DO_VLD4W(vld43w, 6, 7, 8, 9)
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
@@ -594,7 +595,7 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
         static const uint8_t off[4] = { O1, O2, O3, O4 };               \
         uint32_t addr, data;                                            \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -622,8 +623,8 @@ DO_VLD2W(vld21w, 8, 12, 16, 20)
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
@@ -689,7 +690,7 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
         uint32_t addr, data;                                            \
         uint8_t *qd;                                                    \
         int mmu_idx = arm_to_core_mmu_idx(arm_mmu_idx(env));            \
-        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL | MO_ALIGN, \
+        MemOpIdx oi = make_memop_idx(mo_endian(env) | MO_UL,            \
                                      mmu_idx);                          \
         for (beat = 0; beat < 4; beat++, mask >>= 4) {                  \
             if ((mask & 1) == 0) {                                      \
@@ -717,8 +718,8 @@ DO_VST4W(vst43w, 6, 7, 8, 9)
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
2.43.0


