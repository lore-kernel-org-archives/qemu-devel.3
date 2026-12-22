Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAD9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 00:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHsSVCVh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAV-0005tT-Cs; Mon, 21 Dec 2026 19:55:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8v-0004fE-PW
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:23 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo8u-0000vO-7n
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:54:17 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so246846b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900855; x=1798505655; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p/EvSiKbgcMas+oLeJhnenzv2Borpv1ClcBXzbxii+4=;
 b=BHsSVCVhmrEV0kD2ze+zNuuXnGC3a+9S5mLBTNIBAzbGT9f/uWfFrQpG7lD+JBWn/k
 qPrlrtO45KrEJ3Tz0NorYOBIpF14yPHQZ1rZIWQ5YBpeC68s6T1A2sGVvmYM8UwysBsA
 vG+384xhTq6xYqHyyqqdOhHaBkwYZBAXB60QKPVKTODwCWJAiwrny9W/mHM7MaTFFSFS
 sG3pc9YQWERPwLXridDHjAQLyt4vFVRwNCZJOifSFmLq0BM3fYaF0zLemC3UHT+UoK8T
 zCv9ZOcwJhQYFVMhIbiJzXxlnoEvS+hs1WWiy68Phsmal15hNmKRFNkG0PJHjd5ARyJf
 mKxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900855; x=1798505655;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p/EvSiKbgcMas+oLeJhnenzv2Borpv1ClcBXzbxii+4=;
 b=IDuj4FPGk/SrDkm6UVLQtlvmgM3qQU48fvNwxoOtSQfYRHQEXucWGLtBrW0GsK1JC5
 bDn/zEFuP4YRrEglTWiKh+ENP3AqAhOf6691ZDOPV5UPltoPnJZzXLsDrjV+gzAYwsOe
 q2EXQjihZt9Anc2gTRYg+mRmcuY27xS5Gm0qLKr8NKMoNHQh3MYM9V1sP9SguaHtm2ma
 MLc8rWu0d9zem6oOsWy3EHGKPQhZqfnQsms228Llp9prHFu++1BLN51MsahuNN9McyRF
 s9RtGKwqCq3V7HTKua78+5WnvQk1tqG5ExNvfaSHi73+2VzKKN2kTi6rXIBb8XTr6lNd
 5zIA==
X-Gm-Message-State: AB4q+uF0obiZJi2T6qmxpHxLvYaJzKN3TQljbHM2DdfgyNrlALN1B6pg
 oNMEUNGzLos0/FUDtzUoat4g02vWCQpKHHeaKmlTo/67VLYV1SVk9oM334zv9DHT
X-Gm-Gg: AZFdTZepzDyUNUXhep3rRkj89NO2svpynTqDh+EHCLuEZ+aUsdu4WlIhM456uOctwGV
 azE4QzN0Bt/21y0jUnsJmc1XqL/12QzldycIF0iq/dx+5xodbHShN5b0WEsZCEPkEDS7LVmEMRc
 XyXJpjgZVUiUK9G2GCXUwSI2AQDSCqMfxkM+qwxVD+uFgIoBbtAQUEosIIko7pk7pQ2+M28Lv7N
 DM5vtsWpZYhzHizsH44IsKGbYJheq4b0sPiXCds3HvME86zwvFsgD6Rt32Rnb7ZfEab3sqAKB47
 KO3ETd9nY+G5JlgCkaKadzM405fUoJ/1e3sZJ5enc5B+z33SC1nngmuiWYllYkJW5CnzK0HLYPR
 5Tu1YDSE5smwHlK3ONRLdJqrMGUEabREPbEtUbjYRXRl7RDkMd8kT2A6aPCXQrbbgpQ9w8VL59n
 NAuTIale/rTPm9u02dNWiIwyZuizRXUcH8QAeJDd7Nui8Gy8lh1MZBJrp8Hr1DGnW5xvEIfl4/S
 nh+pf+e12SE/l7KPtAHHrWkiq4IMpw6zzBGFqPdJa3Jy9rjRz+ousJa9qGQEr5OODTcH+AW3Lnu
 SDK1Kj5x0v2b4zfaXLcHCl0KmoEqaianUxRZTMMwgqX755ZEd/dahTtqXMK9Qb11zDZnBW6tw4E
 cBQd4UEFuhezA3g==
X-Received: by 2002:a05:6a00:3d07:b0:8e2:a5ee:b3b5 with SMTP id
 d2e1a72fcca58-8f274da62bdmr342528b3a.15.1797900854751; 
 Mon, 21 Dec 2026 16:54:14 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.54.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:54:14 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PULL 14/91] target/riscv: add riscv_cpu_has_supervisor_mode()
Date: Tue, 22 Dec 2026 10:50:05 +1000
Message-ID: <20261222005122.284896-15-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>

Whether a hart has supervisor mode is decided in two places: KVM harts
always have it, and for TCG it follows from RVS in the ISA string.
riscv_plic_hart_config_string() already spells out both cases.

Board code needs the same answer to describe the interrupt controller,
but it should not have to reach into CPURISCVState for it.  Add a helper
next to riscv_cpu_is_vendor() so the next patches can ask the CPU
instead of inspecting its internals.

Suggested-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Signed-off-by: Ralf Ramsauer <ralf.ramsauer@oth-regensburg.de>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Reviewed-by: Chao Liu <chao.liu@processmission.com>
Message-ID: <7ce612fe810e410dcac32b9da863182b1f6d2c5e.1792700406.git.ralf@vmexit.de>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 target/riscv/cpu.h |  1 +
 target/riscv/cpu.c | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 10029d6e7092..d0e2a6584d90 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -1002,6 +1002,7 @@ void isa_ext_update_enabled(RISCVCPU *cpu, uint32_t ext_offset, bool en);
 bool isa_ext_is_enabled(RISCVCPU *cpu, uint32_t ext_offset);
 void riscv_cpu_set_misa_ext(CPURISCVState *env, uint32_t ext);
 bool riscv_cpu_is_vendor(Object *cpu_obj);
+bool riscv_cpu_has_supervisor_mode(RISCVCPU *cpu);
 
 typedef struct isa_ext_data {
     const char *name;
diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 15c27f4ce46f..84e8589b77bb 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -341,6 +341,20 @@ bool riscv_cpu_is_vendor(Object *cpu_obj)
     return object_dynamic_cast(cpu_obj, TYPE_RISCV_VENDOR_CPU) != NULL;
 }
 
+bool riscv_cpu_has_supervisor_mode(RISCVCPU *cpu)
+{
+#ifndef CONFIG_USER_ONLY
+    /* KVM always provides supervisor mode, regardless of the ISA string */
+    if (kvm_enabled()) {
+        return true;
+    }
+
+    return riscv_has_ext(&cpu->env, RVS);
+#else
+    return false;
+#endif
+}
+
 const char * const riscv_int_regnames[] = {
     "x0/zero", "x1/ra",  "x2/sp",  "x3/gp",  "x4/tp",  "x5/t0",   "x6/t1",
     "x7/t2",   "x8/s0",  "x9/s1",  "x10/a0", "x11/a1", "x12/a2",  "x13/a3",
-- 
2.56.1


