Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9886F606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgZgspRE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7eo-0003cC-JU; Thu, 03 Dec 2026 09:19:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4iE-0003Op-L2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:57 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4iC-0005MI-Ll
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:10:54 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so22888948c88.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296251; x=1796901051; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=tPaipIGCdi/QWrmnNqyfzDRgdrXosONIwjk+oPxk1qc=;
 b=dgZgspRErjF6ZnW1xf1BcyMZygXWFwwEadpMsimaTrrhI+MEJyukl5gpythkKsqw8r
 qABtSB71P4XFeJgB6GTjIQGIWb3SanzsVBREMYHQ5nVU6kSoE7jCUKsvhAEQ6cAmwi5U
 riQWb6kBrkeOFCyZ4sHf7k09/IVay1vf1a5gZgdpw6I1AJN1xMH8Y9FMrmrmCsXA/Egs
 SHdqade5zWDTJkOd/TIcznab/kY7ys5n6Bw3IZnslt+uYwoX85jLhiXdhe/Oz0ABFuew
 cSvd95gef/riEr/n8BRFh3PprW2WQLR3fOce+dP1D0fwOGN/YAv5PUsHZUfOw0QZT6jc
 9J/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296251; x=1796901051;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tPaipIGCdi/QWrmnNqyfzDRgdrXosONIwjk+oPxk1qc=;
 b=VmAyxhQKyzchr9x/KzNIJ4CNhe2GZedrkVDcpJ/4NHh5zGqv2sXP1+Q1WXsYOXKMbH
 ERO41yvJylSJvgEiqEaDyMWiMzmbHogP26PApx8XNRgCriYVCLJ8W/JtzjhHUGfwbCeo
 T6BMjGVTb2eREU0+e+xD6SjwL+QgWc2XOkqr8boieMejXNp9yDOWhjNslMND/i4iJad7
 Rztu2x2+q2RgZoBfXW8dC3pTyxGNsXbpJHvjCoS3WwFf7XUtyGLuq+sLYT16eBbXpiti
 xpZILUxhGLLwnoRvo6Mc1dB3u5x5eGnA4FZLYit6QLJeNjgI6/lXEf+Sam2fkHkEdMvq
 t0vA==
X-Gm-Message-State: APuU4Z+eIAbBis+1qeseYFCD3r+5Z1PbEIm1fIZ+N1gto6XtIg2X98PC
 lKztQ8IHJxtQicCibIm01Ka+51Zjk7nae6uXKQloAfDV2Gdw1V6gRuflMxbXjs5UOnT4WJwp
X-Gm-Gg: AZFdTZdmWEpWJPwkq95PSVr5UyIbGjZwxHvMo/twkelVzRB6H7Wqk+h12vNHOHoXmcZ
 E8Zug7QBXuAh5l3EotB3J8uHf4InZocCzcxPodhCKE/jy4Drk0o8P3o/7ZZwcBJig4TjSKlJdDw
 qulfLiI7K4awIQxGOoTm4fjdqB/v9PDPr5sGPC+JTZ57+GT0oEmkNAGL11UPWBhmRPvoXCntWoL
 9b0rhmtHNOt1PQigwEwT+Omo3g96OHLEXm7Z+ywqVE80oLN5q8ORmjIeoPofxhJL9xAZkJnn5aV
 cdny20edTtqjCMH9Q8fEq8akaEVwVYcF2u7Ep1HG3CFP1b0qnm0bxA7fzuvLSDtD92/2EHYKQKY
 ch9VB9geh06b6nWtJf+e3nRDJ/4fmZCaQG8fzxmXd7GyAG6W0jvokyYus8G1dGheXwry6LVJoSC
 8VI9RBAyX7uP6g68w/Q6l28M3QD1a9FNRt699CDvNeCX83EgIWti0eKeBsiu5lZd4b4WcWChP8L
 xM8W01WyqwAxBw4z6mzNYh1lBpobggz1iAU2QRvUmFl/yyQjMf2UnUSu30nh3ZClYflwwJpkeyM
 XXJ8f6TMtXAGlSookKwlTgUPIuYgK4smkEfJEy2L7ND6bSeUtu7JgKC3wmE=
X-Received: by 2002:a05:693c:83cb:20b0:387:44b1:3b3b with SMTP id
 5a478bee46e88-38744b13c86mr1336597eec.42.1796296250903; 
 Thu, 03 Dec 2026 03:10:50 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385c6830815sm115975349eec.20.2026.12.03.03.10.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:10:50 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] target/arm: propagate caller endianness on PSCI CPU_ON
Date: Thu,  3 Dec 2026 19:10:46 +0800
Message-ID: <20261203111046.3402059-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sample the calling PE's effective data endianness via
arm_cpu_data_is_big_endian(env) in arm_handle_psci_call() and apply it to
SCTLR_ELx.EE (AArch64) or CPSR.E (AArch32) on the target PE per Arm PSCI
(DEN 0022D.b) §6.4.3.2.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5092
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/arm-powerctl.c | 39 +++++++++++++++++++++++++++++++++++++--
 target/arm/arm-powerctl.h | 10 ++++++++++
 target/arm/tcg/psci.c     |  6 ++++--
 3 files changed, 51 insertions(+), 4 deletions(-)

diff --git a/target/arm/arm-powerctl.c b/target/arm/arm-powerctl.c
index ef14a1f..0357a90 100644
--- a/target/arm/arm-powerctl.c
+++ b/target/arm/arm-powerctl.c
@@ -43,6 +43,8 @@ struct CpuOnInfo {
     uint64_t context_id;
     uint32_t target_el;
     bool target_aa64;
+    bool override_endian;
+    bool target_big_endian;
 };
 
 void arm_set_cpu_power_state(ARMCPU *cpu, ARMPSCIState state)
@@ -73,6 +75,20 @@ static void arm_set_cpu_on_async_work(CPUState *target_cpu_state,
         target_cpu->env.regs[0] = info->context_id;
     }
 
+    if (info->override_endian) {
+        if (info->target_aa64) {
+            if (info->target_big_endian) {
+                target_cpu->env.cp15.sctlr_el[info->target_el] |= SCTLR_EE;
+            } else {
+                target_cpu->env.cp15.sctlr_el[info->target_el] &= ~SCTLR_EE;
+            }
+        } else {
+            cpsr_write(&target_cpu->env,
+                       info->target_big_endian ? CPSR_E : 0,
+                       CPSR_E, CPSRWriteRaw);
+        }
+    }
+
     if (tcg_enabled()) {
         /* CP15 update requires rebuilding hflags */
         arm_rebuild_hflags(&target_cpu->env);
@@ -88,8 +104,10 @@ static void arm_set_cpu_on_async_work(CPUState *target_cpu_state,
     arm_set_cpu_power_state(target_cpu, PSCI_ON);
 }
 
-int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
-                   uint32_t target_el, bool target_aa64)
+static int arm_set_cpu_on_common(uint64_t cpuid, uint64_t entry,
+                                 uint64_t context_id, uint32_t target_el,
+                                 bool target_aa64, bool override_endian,
+                                 bool target_big_endian)
 {
     CPUState *target_cpu_state;
     ARMCPU *target_cpu;
@@ -174,6 +192,8 @@ int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
     info->context_id = context_id;
     info->target_el = target_el;
     info->target_aa64 = target_aa64;
+    info->override_endian = override_endian;
+    info->target_big_endian = target_big_endian;
 
     async_run_on_cpu(target_cpu_state, arm_set_cpu_on_async_work,
                      RUN_ON_CPU_HOST_PTR(info));
@@ -182,6 +202,21 @@ int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
     return QEMU_ARM_POWERCTL_RET_SUCCESS;
 }
 
+int arm_set_cpu_on_with_endian(uint64_t cpuid, uint64_t entry,
+                               uint64_t context_id, uint32_t target_el,
+                               bool target_aa64, bool target_big_endian)
+{
+    return arm_set_cpu_on_common(cpuid, entry, context_id, target_el,
+                                 target_aa64, true, target_big_endian);
+}
+
+int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
+                   uint32_t target_el, bool target_aa64)
+{
+    return arm_set_cpu_on_common(cpuid, entry, context_id, target_el,
+                                 target_aa64, false, false);
+}
+
 static void arm_set_cpu_on_and_reset_async_work(CPUState *target_cpu_state,
                                                 run_on_cpu_data data)
 {
diff --git a/target/arm/arm-powerctl.h b/target/arm/arm-powerctl.h
index 37c8a04..983a85d 100644
--- a/target/arm/arm-powerctl.h
+++ b/target/arm/arm-powerctl.h
@@ -49,6 +49,16 @@ CPUState *arm_get_cpu_by_id(uint64_t cpuid);
 int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
                    uint32_t target_el, bool target_aa64);
 
+/*
+ * arm_set_cpu_on_with_endian:
+ * Same as arm_set_cpu_on(), but explicitly overrides the target EL's
+ * data endianness (SCTLR_ELx.EE in AArch64, CPSR.E in AArch32) per PSCI
+ * CPU_ON rules.
+ */
+int arm_set_cpu_on_with_endian(uint64_t cpuid, uint64_t entry,
+                               uint64_t context_id, uint32_t target_el,
+                               bool target_aa64, bool target_big_endian);
+
 /*
  * arm_set_cpu_off:
  * @cpuid: the id of the CPU we want to stop/shut down.
diff --git a/target/arm/tcg/psci.c b/target/arm/tcg/psci.c
index d8e01df..57296ef 100644
--- a/target/arm/tcg/psci.c
+++ b/target/arm/tcg/psci.c
@@ -147,12 +147,14 @@ void arm_handle_psci_call(ARMCPU *cpu)
          */
         int target_el = arm_feature(env, ARM_FEATURE_EL2) ? 2 : 1;
         bool target_aarch64 = arm_el_is_aa64(env, target_el);
+        bool target_big_endian = arm_cpu_data_is_big_endian(env);
 
         mpidr = param[1];
         entry = param[2];
         context_id = param[3];
-        ret = arm_set_cpu_on(mpidr, entry, context_id,
-                             target_el, target_aarch64);
+        ret = arm_set_cpu_on_with_endian(mpidr, entry, context_id,
+                                         target_el, target_aarch64,
+                                         target_big_endian);
         break;
     }
     case QEMU_PSCI_0_1_FN_CPU_OFF:
-- 
2.43.0


