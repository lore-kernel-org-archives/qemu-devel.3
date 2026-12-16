Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19128606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFC0dSd4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdhao-0008Pe-FX; Wed, 16 Dec 2026 00:30:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhal-0008Ln-3V
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:30:19 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xdhai-0008M1-Qu
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 00:30:18 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8f0c6476ba5so159113b3a.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797399015; x=1798003815; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1sjdUbH4P7cW8+GHZuNY2D+TcIcIPOqg4AG8a29yi9c=;
 b=jFC0dSd4D/Rn1pXNbvkJM9UMNTZgjYGsWeBWzLLeU1psBcniRFRg9toH+AySQl9ifb
 gGaT2NVR7mpNJtrGf1jjQd9OxQzKBVZN9ppUAHi92IDxbNQl2kVxbz8J18YoI40IifD7
 XHl4knZXxGYON4N9UwHej/AXfIDrU2KWho3A+aT7M+UP7xgnqzqBDw/RQBLkDlS3EcNm
 LlZyDFcHPm+HKPqfRuepni3n624wgJjxvHMw0DMw8iKMDa/98cq1+0SuhzeNuPySavU0
 mak8dvX5v6ETgCFxLGIm1ACoBjuYcyW9QyoQob8GsphvjpNutp4oc1DfvNpvVOCcyDDM
 0+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797399015; x=1798003815;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1sjdUbH4P7cW8+GHZuNY2D+TcIcIPOqg4AG8a29yi9c=;
 b=ssqvaDxeRQikh63cIvhMx01sIEn6cgSDN7uTzb+7HEw24LXJsuZkI/y5lnO9C+cdBC
 cXM8q2kkmpUdBi0OFqf6BUDP1kPLJLSbQhA+WFHQRsKgc+ClU9a+5vdzr32Q2GKZ1I6p
 P1A968N42ouXLcothE8nd0dc8birv4LS68eW7IA94xI5k3xVgAt5cF2ouwnj0aD6bJK4
 EvF0ExVqk8w+qJsgLSFt7U0RPIp5yZPtZT1UtzDCnxcnafkx1VkyzBDtx2weo7cWWyJl
 db8TTVaabBgIXhngj0aYSNapNRjuSZcCDjRTtlUEQ/ic6wE36rwEQytKyRW3m8YCZdSf
 EGMA==
X-Forwarded-Encrypted: i=1;
 AL+hErGlpMKyyZTOPjvXgIVqCxOoOYuxaZIWz0TLQckaNijbIQ+wj9BiOK5QH6NVh5C3R4CT+XmWM9dOTJM6@nongnu.org
X-Gm-Message-State: AB4q+uHK2iat65oeTSCE//eQCCHi80h5EgJuWeKZE0lsSXoKBDmQsIVX
 aA/d+tpEY1gI4vhAmlKMysVCHnw35MxGqTe5Ahmprtg0Gji4pp3n3yrl
X-Gm-Gg: AZFdTZe3C5BE/C7cYeofXMYt0ljluYQ8JaW2CL0quzqhydpUlCl06RPTs9fLSNGEgUa
 cYyp//jr1Trl0Bfi5I9F0zjRQmpJrfW5uKCvruv5Zl6NZVlqRHurXHzH91OK2NB7L69M6M4oLSD
 356jdgQ6xYYVsJwtfHgZZOidqZ28d9nXTfShLdAX2Lsqoml/ZyZCwbc1d4Sc4TZ6YUg2KhjxIsS
 kqHAAKcOq7rtP58hvoWCyv/ZrQmQNUI2FSU9FYWQcNiuHh7QGS6Qj+huND/fGWwHAObs1uBrGG1
 dc06KUJuQqmmxtgVx5YMRaGdspWDXJ3kTWh7iy8H5QNKO0Bbg/a0Og963VK5NKKnO/ZrWqE8OfA
 qIUC07qYZ4gl7qjM32iqueIM0Elrtsv/oCnSoYHxLdP9FDMKZiNUIkhvXQcq+jOB8iMq5EByRA0
 2sFhjH797zjilyeUWiWIf3bwLtNIfpCOGFP3tPtMADarOnR0xa4WLpnooG+Sje/1mJIPyL7wOSj
 J69JlcBRmzkAX5CaG5Pim3P6muK+ryXR0GfFHkRHdQU9+PuEElCYeHRHLD0DBSKI0srLqR2IYVK
 uVmQTI/glc6/4AOfpJ+Ofu9P2hyyDjBIQqG36DYbznAZsPV+hGqHfYAVliEAWGaOOc7X
X-Received: by 2002:a05:6a00:22c6:b0:8e1:227e:1b99 with SMTP id
 d2e1a72fcca58-8f0a2e4dbcdmr1013571b3a.35.1797399015279; 
 Tue, 15 Dec 2026 21:30:15 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703cd4sm3821107b3a.14.2026.12.15.21.30.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 21:30:14 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: palmer@dabbelt.com, alistair.francis@wdc.com, liwei1518@gmail.com,
 daniel.barboza@oss.qualcomm.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: qemu-stable@nongnu.org
Subject: [PATCH 1/2] target/riscv: Generate access fault if sc comparison fails
Date: Wed, 16 Dec 2026 15:27:58 +1000
Message-ID: <20261216052759.902340-2-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216052759.902340-1-alistair.francis@wdc.com>
References: <20261216052759.902340-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42e.google.com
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

From: Alistair Francis <alistair.francis@wdc.com>

This is the second attempt at fixing this. The previous commit tried to
generate access faults, but didn't correctly handle TLB_MMIO. As pretty
much the entire empty address space is system memory we didn't generate
a fault if trying to access that, when we should be.

This second attempt fixes that by using probe_access_flags() and
checking the return flags.

Cc: qemu-stable@nongnu.org
Fixes: d107b748072c ("target/riscv: Generate access fault if sc comparison fails")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4100
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/op_helper.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index db4cea326a0c..e9c0207e46d4 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -295,13 +295,23 @@ void HELPER(sc_probe_write)(CPURISCVState *env, target_ulong addr,
 {
     uintptr_t ra = GETPC();
     int mmu_idx = riscv_env_mmu_index(env, false);
+    void *phost;
+    int ret;
 
     if (addr & (size - 1)) {
         env->badaddr = addr;
         riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ADDR_MIS, ra);
     }
 
-    probe_write(env, addr, size, mmu_idx, ra);
+    ret = probe_access_flags(env, addr, size, MMU_DATA_STORE,
+                             mmu_idx, false, &phost, ra);
+    if (ret & TLB_MMIO) {
+        env->badaddr = addr;
+        riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ACCESS_FAULT, ra);
+    } else if (ret != TLB_INVALID_MASK) {
+        /* Success: readable */
+        return;
+    }
 }
 
 #ifndef CONFIG_USER_ONLY
-- 
2.56.1


