Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D57D606A338
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJNy9Dbr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBj-00040L-OC; Mon, 21 Dec 2026 19:57:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBh-0003u6-Ij
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:09 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoBf-0003F8-J9
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:57:09 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so141805a91.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797901026; x=1798505826; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sB5vKsqxGQLfadp9QSMQoYz7lkBiNlpCzILPMFCKZ4A=;
 b=jJNy9DbrvD+QCYPrVaKklcRmGamoeg9Rv9wrtHGZOBUlxLFZ2wEH/rkGhIEPAFhGg+
 kHnO+6YCppoNkfwH07N+DJt4om4suMe6nwjIrYfNAKpEaJZVU6jaKzgn8A6zDqSyFJll
 6Wbm594otjG7T8Pcq5NOQn7TB/STQ+vqUSNtyPnYlzTtT6c7MlvUggpkN2GcoJrimFG1
 KIXmYni4XRxeKkD/rfWilm6uFFHPhGZjRLK/os0mf24JC0I/Sj86eLFJVsdQ4J+UrVGm
 vluzX1m/vkzMEZhu2X6mHpMOvHafcFS91J2HRnGwxgiI+i8uaHct940FuLg5G6Eweh+D
 //iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797901026; x=1798505826;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sB5vKsqxGQLfadp9QSMQoYz7lkBiNlpCzILPMFCKZ4A=;
 b=Puto+9WupvCU83cEGx8sGtCWfDkC9fdW7Ff4EZziIAagTmyjNQibwt9I1AZHtRt0iE
 ozdW99YtYmGLexOPhrdGVmb54sPDXaganwfkNEqZTi70a0dZc3iGKhqs3LbLOBkDqVG+
 +5iaQP3PnnVSQK0RQ2h/hBGwSsohsvrvIRNa2KmADUqNMznNgO+8bCebZJ1sv4cjwxzB
 Uk1p1e6wbJbK0xAoochVm95s6lKRINx75Q07CIlsOlTTSp880RhBBSDCf7heOC9wQrPH
 mdUHqmusrDj6fYer36FAUw/gcpfUlVqJemuHHSpb6PEfhiPxMtLVsrXlaa71DReSPVhi
 umAA==
X-Gm-Message-State: AB4q+uEUjrxvxfxe5wqkhKGoee5golFZ+ribOpnXTcStCkp7oIXYuAUa
 gquENC5DWOb8gBoM8Qj5RPnApbdfVNYRCXigvVUA/Vphw/fEjXPN7iYunNEkCcpX
X-Gm-Gg: AZFdTZdrY/2TAdkGuKHOnRKaYsa21QPxJHkNY/nJeObIXYlQmkc4F77iOvBX/R+wLT/
 YSZYmFZdBBfkSnNqu/kGCFfnzmrlO7fMVlJkRp572+hP9MrsokL8uLfEOzrrPPyaSyBB74vmVWi
 Qop8ooMcx5h0enqW3TXO9u8+dkaWMQUyy3WqqTCYlSUwhj3bi9uuTTjpWDWumjzVFwXG7vFeE5W
 ooDVZe8mKzVB86prI854+dczpcVqQXbrFNmQh8Xh/6MMF0fr3JYnTzKBLkCdWLU+CHlHbUgyiJ7
 IfmnGiQGB6lRkrmeLuMKjop0MzSCPs2u/o5U0z5ZSUVmyASiwmrZCm4wL6V8+sA0Ml9Wa+VhQyC
 BgNvSGKkr/HBiu5oPSQy+F1qXM8NNNkWF7BSfVIYNmv09RJQkiB7G1/dmc9QgeStvgyrX86u4DK
 SrDaHCRgz/CqUA2CC3a0DAlZK5v2XIT5DNwHza7Zv1R/l8/ree1NwmIRzS3iDd56lUIBGvPdC8w
 ErbHuzO2LfGGb6mqP5x0pbdowR5z35D1xS4VCshmhDabPiwKxAlRoXtZdTtBxMjjzghzrnFoqxK
 h5Ubdj48Ih2qiwhXNjIhMcgkepnPGjnQQMc2D+QDh3Nrtf6P3y+0hnweQTCxTsAvhywW
X-Received: by 2002:a17:90b:4d04:b0:3b9:2fe2:2bd with SMTP id
 98e67ed59e1d1-3bbadd46845mr835062a91.52.1797901026026; 
 Mon, 21 Dec 2026 16:57:06 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.57.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:57:05 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Zephyr Li <fritchleybohrer@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PULL 75/91] target/riscv: Reject shadow-stack accesses in Bare mode
Date: Tue, 22 Dec 2026 10:51:06 +1000
Message-ID: <20261222005122.284896-76-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=alistair23@gmail.com; helo=mail-pj1-x1031.google.com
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

From: Zephyr Li <fritchleybohrer@gmail.com>

Zicfiss requires shadow-stack memory accesses to raise a store/AMO
access fault when the effective privilege is below M and satp.MODE
(or vsatp.MODE when virtualized) is Bare.

get_physical_address() currently returns an identity mapping with full
permissions for Bare before applying any shadow-stack checks. A
shadow-stack instruction can therefore access ordinary memory instead
of taking the required exception.

Reject shadow-stack accesses in the first-stage Bare path using
TRANSLATE_PMP_FAIL, so the existing exception handling reports an
access fault. SSPOPCHK's existing unwind metadata promotes its load
fault to the required store/AMO fault.

Apply the same restriction to the MMU-disabled identity-mapping path,
while preserving the M-mode fast path.

Restrict the check to the first stage so a valid VS-stage shadow-stack
mapping can still be used with G-stage Bare, subject to the usual
PMP/PMA checks.

Fixes: 669b4867495c ("target/riscv: mmu changes for zicfiss shadow stack protection")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4432
Signed-off-by: Zephyr Li <fritchleybohrer@gmail.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261118063027.33313-1-fritchleybohrer@gmail.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/tcg/cpu_helper.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index 33d6b41ceb25..cc10fc5a2acd 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1131,6 +1131,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     }
 
     if (mode == PRV_M || !riscv_cpu_cfg(env)->mmu) {
+        if (mode != PRV_M && first_stage && is_sstack_idx) {
+            return TRANSLATE_PMP_FAIL;
+        }
         *physical = addr;
         *ret_prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
         return TRANSLATE_SUCCESS;
@@ -1181,6 +1184,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
     case VM_1_10_SV57:
       levels = 5; ptidxbits = 9; ptesize = 8; break;
     case VM_1_10_MBARE:
+        if (first_stage && is_sstack_idx) {
+            return TRANSLATE_PMP_FAIL;
+        }
         *physical = addr;
         *ret_prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
         return TRANSLATE_SUCCESS;
-- 
2.56.1


