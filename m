Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A50606A337
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvsmPmr7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoCJ-0005pt-IO; Mon, 21 Dec 2026 19:57:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCH-0005cL-30
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:45 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoCF-0008Kp-6P
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:44 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso182210b3a.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901062; x=1798505862; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MALh7Cltybk4ECraLjybSU4qIUpbuvt/S9GkBz3iikI=;
 b=tvsmPmr7rA4fJN2BvRT6ZI2AmMIP7DoqWyLwUYnfWk3qvm9gpspqlwW6ODAcf3AIha
 YzYMWBJNWPHeuflE9mrS/8ydmfqH7AQqZYQsYVkvNZMPPNutRIQqjbx4l0wduxkPU3hI
 mmFfZdE+I4GTW8Hf2hHiDvsbm4GxCsedFaTXXBQSr3an7Aob5/lf30jOTW7FJEv2HTCm
 VDnQoRLxfHjsg+O+MNDgoHE7aOe+/qqMGwANdeIZ+5ZC9NCBr4H12l3birdFhc1Z6nd9
 zCCW1T/EV7+8I/iZB1D3rdcw2/IPibKqWQbPxt12EUe1enMr+U1yr/QGxyPEto2CztiT
 yvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901062; x=1798505862;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MALh7Cltybk4ECraLjybSU4qIUpbuvt/S9GkBz3iikI=;
 b=APD4leNP1VthzefkQGSMi9kyngaPGunqTf55a9C7CuGUk5Qu3PqYCvZFqqJibORfWi
 vY+Kot60QHqooJSErhoDi4Bm0/UO11uB161juJvL78UjWN0/m1AjUFebplaZlNnAsuzj
 yzd+mnKeJ1Nr3ifo3LQ1lzdMRSbYHkEtwGexeurEIhMAPBVDXRTmRIzYm/dFvNBJeStB
 xtX3hcPTFxfdGDDk4XK2KlxT60dUw1Ivj8bNnTFkC3RARix+DD7kQDqriOB4FhqAScnR
 Vgi6G3+zhyMmYDbhr0m4gWQLNmnb7hfNteVrxAYsUe89kQpH5Z9MuYLtATxwSSLZh60M
 0yGA==
X-Gm-Message-State: AB4q+uEwd7KwALd1bzyTwHsu9fkLvXP0OWcpRgv13Lhm2oc3gXYJoJsr
 wAmNAcYlETyYRjfHz1Bdh3iSJfZdZWN7lkgvyCTvcuVZpLQ12rU1uyElKRtQeNqa
X-Gm-Gg: AZFdTZcoM4eGCXQWi3XU3gECNnN0ClywOsUPmtH4L/gwgEQz+6wH2tdqeGCYLwEgCAO
 +8fciTqFHoyxTYYSI8xPlSn+dj4+wDQ0G9irgsdgwZuHpu4FqeZOZs+wOLA9fg3MHm6IoOEAxeQ
 zo/p0DNJHevU1mOo1j5SzK8vSeDboF1sdOwMMO1IWuxlN0c21T8jAXbEPOSzQCqfW11bEgE5+0X
 k3BwMn/USqCo7bfLeJs8wd5Q7lkpRa+ru+OR7p8ezHNSooQs/v09n1dTZPA+1Lu+P9lk2I815vC
 mYC/9qlNJdrCOU+klJROzboHqDh8MbRTGbvWW4G1Abvun5DuMf3FD0F5ZBlwaQizNXD1RdAGua9
 Xac2EqX7BCBHKVZP3cPPCTDBVFrDebvaIQVMsbwnl9SdsrrzCHa81p9oyBdKRFEGISbUezeavD+
 gryzOVOVhSwH4aGWiAA9Vbm7owvyXGUnSzumeiKLphbcEzJJLWm6yiHDlz7ucdLLZ/0pEy80Z8v
 TBB/gzobv7dEEmqorn3LYMeFF1/ajWpvSfM6pHPAcl7lS1vu4LbFklk6NQuUqbziBs16tLST54t
 tVjhPR/XIMF+AGUjTShXae4GllNcw53fvLeBIQNVrAkro/ftU75pWrd6mBnZgv+r48/1
X-Received: by 2002:a17:90b:35c3:b0:3b9:53f5:da24 with SMTP id
 98e67ed59e1d1-3bbbb7d8dabmr455534a91.45.1797901061783; 
 Mon, 21 Dec 2026 16:57:41 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:41 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-stable@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PULL 88/91] target/riscv: Generate access fault if sc comparison
 fails
Date: Tue, 22 Dec 2026 10:51:19 +1000
Message-ID: <20261222005122.284896-89-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x431.google.com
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
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261216052759.902340-2-alistair.francis@wdc.com>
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


