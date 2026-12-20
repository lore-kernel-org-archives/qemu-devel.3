Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C28606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQxybune
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf7U5-0003D9-I7; Sat, 19 Dec 2026 22:21:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7Tu-0003Ch-EP
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:21:08 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7Ts-0008BW-Kw
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:21:06 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38aad6102a7so259974eec.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 19:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797736863; x=1798341663; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oBOkMus/sj21ybP5u4zKG2rWJrfELG+apATZoypGRhA=;
 b=kQxybunelcO05Hv3x6X1oLU9x3wgkJAZUMANSjtptiUfiLinKh9sJkIcleRUC18Pqc
 PqMRu/KqRdxxvCCWaJuLRLRNIwrDaV4no//IHL1aKxTfUNIUevvFFTl3phpA8x4TzM/m
 +gYQf+roy33AGxLxOatWsJnqz5gJt4I4+aBGxuztuLpNtyHPUueYl6zHKs0QX9FI55I+
 pvImMJwDERD7zI2GX3rZ73b8w8tv9F4I8/UunCXyG2wb4zorfqhFZ+b4n63wxbIhoUPk
 CZLyK66bU+jy6ICfNAtD0iAO1G5giDj4XsuTYK0lRySBZVdo21C/4vM2F0joH0cdpNOD
 7baA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797736863; x=1798341663;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oBOkMus/sj21ybP5u4zKG2rWJrfELG+apATZoypGRhA=;
 b=djq6MLQaPD7ALFGuuwFWHsYAW+BnCWyRCaSafBogZ/OvwmiNqglzTrN8bQGExcOfC1
 XAdgHMn4y7Y6rdMyaV6bKVobonaFqV5Rg1fE61Qx2twFPz+Ff1G6SXmmmtIotdYCVqGZ
 PnOeQeOPFfIpyWGK6bPiw4O3SsKbcnwTUnP2HFwLepaZ76X3aQKKwDhiPKqzeH2NwmcN
 bPcGZvUkA/4VmsAJph5Pa0UID/z10PrVzhDRPF9IqkkqFwFOTFTsiz7z0+JCTRVH9gPT
 p8W5JEyWfrS1/PXil2TxKHXN0DejgH2Z14FRs8KXmSIqGrHJdxY8T8dlKLw6UegsgE79
 PaPg==
X-Gm-Message-State: AB4q+uGV49zfqxdI9HAqS6TWDS1nfw5us7n0TiRZaf7AhO+Kbso4Tte3
 5DvP4w7eXt2cVfmel17t0BqtWJI/01hhHMW4DKK693Nj6jCPPV+3l8+LrWHa8QBKdBw=
X-Gm-Gg: AZFdTZfpPplLDu5vN7fYPLzfcLMkwp/L55afojz8jhAvZYvG18wlAuPPk7SeASUBCyd
 AV0YnDi2a83WbRHu2UDqPE0a4a2eHaBCgxHo9GVeIw44VI+d4cLvEjSo5OllucqeXxcwk3ZGQ4q
 U12+jXJmLd7AHF2TkmhsQcBSZdpbHf8wFzpp8s1JuuwU19kIm6AU+tM5OO3m/bdYy3lpHkaGP3y
 mNSjFwUWuC7+kHbf55OYaO28+9mkUIfte8wERAY5Ag/27iBSYcAAgXfffRpBTMqyNscMFBIgB2J
 RDSSyonyKWjItlDPMoQC7dXc6RUsZVDkD4C1d98QKgeNL8Q2cgD7mscyKbocWQVpEjsZLed2ztu
 qbn9fRLSu7llR+rHXhdx+8Gp//TGzctMpRvJcoHwv2dzpfAOz6dJ833xzOrcNQB1AXM+hrRtdiC
 VtI7leiw3lPyLQlza9N8dnsG7R8KJC3cBFycoGhf1a9cVz3Cg/SifRBagMMRnBineMYUAAoGysk
 46AX9wDTjxRwiqJnverUCsLbO1Z//CFhGIWYKOvKyYEcfgIsyC702qgWb8iZvGUclC9mXCTpTuc
 Yv3RhamQTH3GAXhtlH2aKKXT/pRfNvQTZx0CtVTf25s+krdHbICd8IuQcGIdk6qzIwigHfjMrsg
 0VRseGts=
X-Received: by 2002:a05:693c:2285:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-38a9a0dc397mr5573458eec.10.1797736862662; 
 Sat, 19 Dec 2026 19:21:02 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a392856sm10610863eec.23.2026.12.19.19.21.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 19:21:02 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: [PATCH] target/arm: Transition CPU power state to PSCI_ON_PENDING
 before async CPU_ON
Date: Sun, 20 Dec 2026 11:20:57 +0800
Message-ID: <20261220032058.3580239-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm_set_cpu_on() and arm_set_cpu_on_and_reset() both check for
PSCI_ON_PENDING to reject overlapping power-on requests, but neither
actually transitions target_cpu->power_state to PSCI_ON_PENDING before
queueing the asynchronous startup callback with async_run_on_cpu().

Until the queued callback runs on the target vCPU, target_cpu->power_state
remains PSCI_OFF, so:
- an immediate level-0 PSCI AFFINITY_INFO query reports OFF (1) instead
  of ON_PENDING (2);
- a concurrent CPU_ON from another PE succeeds and queues a second
  startup instead of returning ON_PENDING (-5).

Transition target_cpu to PSCI_ON_PENDING before queueing async startup
work, keep halt_reason set to HALT_PSCI whenever power_state != PSCI_ON
so arm_cpu_has_work() keeps the target halted until startup finishes,
and clear PSCI_ON_PENDING back to PSCI_OFF in arm_set_cpu_off() so
rapid reset-controller off/on sequences (e.g. xlnx-zcu102 CRF_APB) do
not fail with ON_PENDING while queued FIFO async works drain.

Fixes: 062ba099e01f ("target-arm/powerctl: defer cpu reset work to CPU context")
Fixes: ea824b97424a ("target/arm/arm-powerctl: Add new arm_set_cpu_on_and_reset()")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5227
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/arm-powerctl.c | 15 ++++++++++++++-
 target/arm/cpu.c          |  2 +-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/target/arm/arm-powerctl.c b/target/arm/arm-powerctl.c
index ef14a1f..2fc3220 100644
--- a/target/arm/arm-powerctl.c
+++ b/target/arm/arm-powerctl.c
@@ -50,7 +50,7 @@ void arm_set_cpu_power_state(ARMCPU *cpu, ARMPSCIState state)
     CPUARMState *env = &cpu->env;
 
     qatomic_set(&cpu->power_state, state);
-    qatomic_set(&env->halt_reason, state == PSCI_OFF ? HALT_PSCI : NOT_HALTED);
+    qatomic_set(&env->halt_reason, state == PSCI_ON ? NOT_HALTED : HALT_PSCI);
 }
 
 static void arm_set_cpu_on_async_work(CPUState *target_cpu_state,
@@ -175,6 +175,8 @@ int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
     info->target_el = target_el;
     info->target_aa64 = target_aa64;
 
+    arm_set_cpu_power_state(target_cpu, PSCI_ON_PENDING);
+
     async_run_on_cpu(target_cpu_state, arm_set_cpu_on_async_work,
                      RUN_ON_CPU_HOST_PTR(info));
 
@@ -233,6 +235,8 @@ int arm_set_cpu_on_and_reset(uint64_t cpuid)
         return QEMU_ARM_POWERCTL_ON_PENDING;
     }
 
+    arm_set_cpu_power_state(target_cpu, PSCI_ON_PENDING);
+
     async_run_on_cpu(target_cpu_state, arm_set_cpu_on_and_reset_async_work,
                      RUN_ON_CPU_NULL);
 
@@ -273,6 +277,15 @@ int arm_set_cpu_off(uint64_t cpuid)
         return QEMU_ARM_POWERCTL_IS_OFF;
     }
 
+    /*
+     * If a power-on is still pending in the async queue, transition back to
+     * PSCI_OFF immediately so subsequent reset-controller or PSCI power-on
+     * requests do not fail with ON_PENDING while the FIFO async works drain.
+     */
+    if (target_cpu->power_state == PSCI_ON_PENDING) {
+        arm_set_cpu_power_state(target_cpu, PSCI_OFF);
+    }
+
     /* Queue work to run under the target vCPUs context */
     async_run_on_cpu(target_cpu_state, arm_set_cpu_off_async_work,
                      RUN_ON_CPU_NULL);
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ff..2e06e22 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -150,7 +150,7 @@ static bool arm_cpu_has_work(CPUState *cs)
      * Only another PSCI call can wake the CPU up in which case the
      * power_state would be set by arm_set_cpu_on_and_reset_async_work()
      */
-    if (qatomic_read(&cpu->power_state) == PSCI_OFF) {
+    if (qatomic_read(&cpu->power_state) != PSCI_ON) {
         g_assert(halt_reason == HALT_PSCI);
         return false;
     }
-- 
2.43.0


