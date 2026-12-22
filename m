Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327F8606A688
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFbqbR48
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAv-00006V-Ed; Mon, 21 Dec 2026 19:56:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAD-0005h6-5M
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:42 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoAB-00088G-DD
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:36 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8f24950ad78so145697b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900934; x=1798505734; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HasFU3hNpx6y1kcz4DqOkw+95KMwnBkoEO4PM0kjrsg=;
 b=dFbqbR484SIH2ktAN1EQorncWF26EOODtmx+L/tQh1uSMiE/T4FGtnaZH5hrHZlY8A
 UQX4QbohPGSJOHO1txZXj+sby/US4AD6sykEX/FUeRGP3b49Dd+Ch0QOkTpWtFZmYllA
 uDwXewfcLu1zaovE58kR0a0bgsPB2kWHM4RM/4Id8+JdncgQxcgHLNQT62ZZ0qKe8jC2
 Tsb5WCsbI+hXjuK1iP31wq3Ha9E50ZBUmcYq1FPbGhh6G2DM2PdSGbC7cFBvb0qMCxDD
 2kQEFpQ02c2587hvR3Qswk1cJAws40YtJUxxjCWwOgXZl5OzQQjgnHaoiSjeUro0crdI
 mxYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900934; x=1798505734;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HasFU3hNpx6y1kcz4DqOkw+95KMwnBkoEO4PM0kjrsg=;
 b=tA7/pXYVwdTJdXqVp0J04EDsHUu5jVuAejj/lwrH9VhQeVJEIwr/UcjOGqjZe/csJq
 t285ZoHwBPKMVrozESMx68SOh2MSJaMYzndNjlieydpb1QKAi1TT6qIVxVYKfUEIh/ny
 tIeQYdfF4cRJ3vlzYbbFOiv+s7wttGrNa7qXos7P10AO2DSW5IV7xjHkpuGriW0RtWxi
 1ZZ0PyQeEOz4c2XZRCNGc8zRNNzPQXeciho5zZMaO2e718EHnU1g5mNnTHiJ5BLSMgEq
 z+GWPElXzDXoY+zVwoeks1bhak0og78dRefGF4xoNGAU97/aEfGeHKrDSSjO3cqOhWkM
 nKZg==
X-Gm-Message-State: AB4q+uGaaXDltbCeqyZg+sFICXF8dMcsPKHjISDu9AyNhAI3ANELFJuv
 fCBfXE0fHTb80buhmhWRjGXPw/NKaSuMUxciHbVVN1bEiS22v86YXKp4XQNZ5l/B
X-Gm-Gg: AZFdTZdvxc89dNKqyYriPnIBKs8NTbHWJHqcJiQiR0x6Xx2RnEuFtH9YevdjvLYBkvg
 tNJxcY7JXCfUoTDMxDDb/3KAMz+eUSU4F/9eAtArMPSQl0rAMC1IodzO6OTWbq0HPiCInnO3/eZ
 AxGSW/3JSg4l739CZg7tJOC8gx9A1MzacWE9SQw5WOHBujAmNYm6nUWui6HTARcRBrX+ogV7raK
 qOqOHnXXdVJzWQmJrPUXJst4uCKxHNozrBAMHcN6VIfOEzENlvqRS9VL89WKMG5KuJwSK3WlR4H
 LrbjI+xQ3AoZaV4NUJ5c0wcNp0iAJ4Y9zNM9qhz4R1n6o/LW4cZ1RVOMpQeEs5RsLs5txSln3wK
 uHsHBlItb7KxabixIqkBqSlJl0avhjIxMi3z6OavNZkI90HoROQ73ljHNPCU0TLqMI175XhSK2j
 peolW0D3pmzT72tB4qgPVP7fXv1UYDnCMRf9PY+laW953sW6mZhITo9QfTAOPD6eodEoKvUEgoa
 RpFYvnslGlV/knZkXK1tpxx4GmNTPQZodj8LVMRtI5ldYhlieAfTG0RjuXowRraHePhFpw6N+xl
 Sb7+CGtmSry62V96TydiAm1p8QfeFrDJgJJBMLcqZIrUaPGSnqEAEC18F4Ok/hBllL0DKw==
X-Received: by 2002:a05:6a00:3409:b0:8e2:eb7:35b3 with SMTP id
 d2e1a72fcca58-8f274d98b14mr288381b3a.28.1797900934051; 
 Mon, 21 Dec 2026 16:55:34 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:33 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: ZhengXiang Qin <qinzhengxiang@foxmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Chao Liu <chao.liu.zevorn@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Nutty Liu <nutty.liu@hotmail.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 41/91] target/riscv: raise access fault for Zicbom MMIO-like
 accesses
Date: Tue, 22 Dec 2026 10:50:32 +1000
Message-ID: <20261222005122.284896-42-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42b.google.com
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

From: ZhengXiang Qin <qinzhengxiang@foxmail.com>

check_zicbom_access() currently treats any probe_access_flags() result
other than TLB_INVALID_MASK as a successful access. However, a result
with TLB_MMIO means that the target is MMIO-like and should not be
treated as a normal cache block management target.

Raise a store/AMO access fault for Zicbom accesses to MMIO-like regions
so that cbo.clean, cbo.flush and cbo.inval do not silently succeed on
non-cacheable/MMIO-like memory.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3501
Fixes: e05da09b7cfd ("target/riscv: implement Zicbom extension")
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Chao Liu <chao.liu.zevorn@gmail.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: ZhengXiang Qin <qinzhengxiang@foxmail.com>
Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261111065815.167869-3-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/op_helper.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
index d7af56ef6172..52aa545eecad 100644
--- a/target/riscv/tcg/op_helper.c
+++ b/target/riscv/tcg/op_helper.c
@@ -231,6 +231,7 @@ static void check_zicbom_access(CPURISCVState *env,
 {
     uint16_t cbomlen = riscv_cpu_cfg(env)->cbom_blocksize;
     int mmu_idx = riscv_env_mmu_index(env, false);
+    uint64_t fault_addr = address;
     void *phost;
     int ret;
 
@@ -251,7 +252,10 @@ static void check_zicbom_access(CPURISCVState *env,
      */
     ret = probe_access_flags(env, address, cbomlen, MMU_DATA_LOAD,
                              mmu_idx, true, &phost, ra);
-    if (ret != TLB_INVALID_MASK) {
+    if (ret & TLB_MMIO) {
+        env->badaddr = fault_addr;
+        riscv_raise_exception(env, RISCV_EXCP_STORE_AMO_ACCESS_FAULT, ra);
+    } else if (ret != TLB_INVALID_MASK) {
         /* Success: readable */
         return;
     }
-- 
2.56.1


