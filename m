Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7413C606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7mh/yZ9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczWl-0006nV-7O; Mon, 14 Dec 2026 01:27:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczWb-0006bY-Ux
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:27:10 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczWa-0001AZ-2o
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:27:05 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso5816211c88.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229623; x=1797834423; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9iyo+tDEK7lfNfQm7+yUWYZjXhfF5vXjB1xwp2NCw4s=;
 b=M7mh/yZ9RZKDPpC2MWmm8lYeE+rG+c06wAAsciutAAoM1Eed3IZ/jt8Jfg0R3PKtLW
 ZetxIvM3S4zS5W2FC7CuomAo3IpjpffXpgysb2DzgXL59o44f2OXPd3uS7/QTopFWwf7
 xmWkWma5v/FGHIL1MbXvUpckvpSSA6X5Lr3x47lmMkhL0nbP5a1yHPFx+JuAZPfZ4J9h
 ilZT5HUEd4FCPCVEUi/NUva8HT/+xqz6T8+LPKbFdHxOy2EShg9lL0lJn/mVGdCtSGjW
 eWAiJJ9vdARbplND4sR0Z29lfr1aKHam0vkEIZ19Y3dplaShORJzek/s13C8+TcL1gBT
 UoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229623; x=1797834423;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9iyo+tDEK7lfNfQm7+yUWYZjXhfF5vXjB1xwp2NCw4s=;
 b=RBhVU7laR+Sgq4Jawf/Qp9Sm84nw4txB81m+TmgYbG+wDItW7cg0L6/mwEe5ieHVvc
 +Gql4RTzE3xB6tVJSyArxt5vw+Gqpvn2KN+NgL3N6cOrR+wO2EGspZV+pg/ajSBMZP/7
 Nm8NUaLsLGQjWYW9WuVxK6a+l7ktOFI804bxMlbR86d8UOa/oRXSk8XtUdFCH4YJlDBi
 vrm3UOfJuENr7iVFtOlKiTN46izeB6jicpG6WC1lvCiLGcdbqrR5n/kBBKp5YvKNAg0g
 d6dlXwi5jIQ1JGXhRiMKg3FJrmmn5NeRvVbX4+U8l7i9S0DS/WYHJYdfGxv/mELnVy5H
 dWhA==
X-Gm-Message-State: APuU4Z9HsT3NBmiyxq2SyPSOb0RIKGVIEsqK08hY7EsizIFoa/Fidy2i
 Bi04Dl1AlrRfBPzNOhADd8eCW5xspoG+3tKcj1FcjMQYWcYJuxRpowmXg8P22EKyYIs=
X-Gm-Gg: AZFdTZdrgs4ZAmN5hNleF+lafqQHvNr0vR74gkJBi1oDsfpb/MnnDSboaz0ThAqvAyR
 Ibm8B76NG2VgiMvcNF73DipORnrv7L1y2hEkuvju7ZrLga53cnDKD1bVt8nRiaM7RtmTUc4RE19
 yirQt+3VXkGeDtrLFlWR8YeYOkSZibVWAHnKNExTDviNkpj6lvvvpxqE+QHLdqeHofy48GNYy4t
 6ISFq2P6nIefWVTjumyf94lx04UViWB+OJMlc+/z6CyVr46SBVcGHlxots1Mbq5IT9iW9ogx1T/
 Vs3ZaUqFgval7KIVAEO34pzIQEBNSRbBvdmrMghwii6T2uaJbiAwQmw0l99NA2QeOVZp6Hd2O7P
 V/Y5n/LgM4JuKgOvs3SdQRzFB0mchjd3jLDlO6IURgpPmeAPVy7nQT9oUQrqSMY9ttZFg0853xV
 pvfZ58V8f5n1fe8L28q2xX1God6D53tb6KLWIrb8vaTekIs1YpP9Ebws67prefK8pZCvz2Bzsn3
 KN0IA6vD4UtSL/TNbCXa72FZcHEm3z9lkBahZqrc58wv+mcpoZC+Q9ZtLF+9cjbjWt+8ANeVhkT
 5HNU2Quj+UauYmOnLn9VQzw/4fc4CN0W
X-Received: by 2002:a05:7022:b15f:20b0:1ab:aaf3:389d with SMTP id
 a92af1059eb24-1b621ab3a56mr4708376c88.1.1797229622528; 
 Sun, 13 Dec 2026 22:27:02 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622138eabsm18895376c88.7.2026.12.13.22.27.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:27:02 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/arm: Fix FEAT_S1PIE/S2PIE dirty-bit tracking in
 get_phys_addr_lpae()
Date: Mon, 14 Dec 2026 06:26:59 +0000
Message-ID: <20261214062659.5174-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x122d.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under FEAT_S1PIE and FEAT_S2PIE, descriptor bit 51 is PIIndex[1] rather
than DBM, and clean/dirty state is encoded in bit 7 (nDirty in Stage 1,
Dirty in Stage 2). Two issues in get_phys_addr_lpae() break PIE dirty
tracking:

1. Hardware dirty-bit writeback gates on extract64(descriptor, 51, 1),
   skipping bit-7 updates whenever PIIndex[1] is 0.
2. Non-store walks of clean writable PIE pages leave PAGE_WRITE set in
   result->f.prot and result->s2prot, allowing subsequent stores to hit
   the SoftTLB without raising a DirtyBit Permission Fault (HD=0) or
   updating bit 7 (HD=1).

Gate hardware dirty-bit writeback on param.pie || bit 51 when param.hd
is set, and clear PAGE_WRITE on non-store walks of clean PIE pages so
subsequent stores re-walk the page table.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5174
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
 target/arm/ptw.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index e36d2ff..6721a3b 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2261,16 +2261,18 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         /*
          * Dirty Bit.
          * If HD is enabled, pre-emptively set/clear the appropriate AP/S2AP
-         * bit for writeback. The actual write protection test may still be
-         * overridden by tableattrs, to be merged below.
+         * or PIE Dirty/nDirty bit for writeback. With FEAT_S1PIE / FEAT_S2PIE,
+         * bit 51 is PIIndex[1] rather than DBM, so hardware dirty-bit updates
+         * are gated by HD rather than descriptor bit 51. The actual write
+         * protection test is enforced below before any CAS writeback.
          */
         if (param.hd
-            && extract64(descriptor, 51, 1)  /* DBM */
+            && (param.pie || extract64(descriptor, 51, 1)) /* PIE or DBM */
             && access_type == MMU_DATA_STORE) {
             if (regime_is_stage2(mmu_idx)) {
-                new_descriptor |= 1ull << 7;    /* set S2AP[1] */
+                new_descriptor |= 1ull << 7;    /* set Dirty / S2AP[1] */
             } else {
-                new_descriptor &= ~(1ull << 7); /* clear AP[2] */
+                new_descriptor &= ~(1ull << 7); /* clear nDirty / AP[2] */
             }
         }
     }
@@ -2478,18 +2480,33 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
     }
 
     /* S1PIE and S2PIE both have a bit for software dirty page tracking. */
-    if (access_type == MMU_DATA_STORE && param.pie) {
+    if (param.pie) {
         /*
-         * For S1PIE, bit 7 is nDirty and both HA and HD are checked.
-         * For S2PIE, bit 7 is Dirty and only HD is checked.
+         * For S1PIE, bit 7 is nDirty (0 = dirty, 1 = clean) and both HA and HD
+         * are checked. For S2PIE, bit 7 is Dirty (1 = dirty, 0 = clean) and
+         * only HD is checked.
          */
         bool bit7 = extract64(attrs, 7, 1);
-        if (regime_is_stage2(mmu_idx)
-            ? !bit7 && !param.hd
-            : bit7 && !(param.ha && param.hd)) {
-            fi->type = ARMFault_Permission;
-            fi->dirtybit = true;
-            goto do_fault;
+        bool dirty = regime_is_stage2(mmu_idx) ? bit7 : !bit7;
+        if (!dirty) {
+            if (access_type == MMU_DATA_STORE) {
+                if (regime_is_stage2(mmu_idx)
+                    ? !param.hd
+                    : !(param.ha && param.hd)) {
+                    fi->type = ARMFault_Permission;
+                    fi->dirtybit = true;
+                    goto do_fault;
+                }
+            } else {
+                /*
+                 * Do not cache PAGE_WRITE in the softmmu TLB while the page
+                 * is still clean, so a subsequent store will re-walk the page
+                 * table to either update the dirty bit (HD=1) or raise a
+                 * dirty-bit Permission fault (HD=0).
+                 */
+                result->f.prot &= ~PAGE_WRITE;
+                result->s2prot &= ~PAGE_WRITE;
+            }
         }
     }
 
-- 
2.43.0



