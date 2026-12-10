Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0033A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=giT/Gng9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2o-0007gQ-Ht; Thu, 10 Dec 2026 08:18:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbal7-0007f3-Ti
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:48:17 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbal5-0003h3-Pn
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:48:17 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b5cd9b3131so214776c88.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 01:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796896094; x=1797500894; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=k6wL6lXwP0SytUkhJ9JquS7FqtPyHSC6HimeYKXeZzc=;
 b=giT/Gng91vRfvaQqQ74HBMK1kBkY9bp7suPSuwsuWvI3kfl4ZRsXGXcctc4C3+k/g5
 +cJbnmVMtb+3tXaZmBovIuXBOF9Ji1VDKn/zw+87G7AXmeifL8taIZtNppvRP5FbfnHz
 nuZ6CFe9jbHGVsc86w/r2XDa+4mcDsHrDNHpT8zdYREB79ODwd48XqaCmeeP8K00jlqR
 rJFLYdK0VhewXP74fs6E1b1CvLER03+JmCXeyDXV0c5jtNQ/Ksg10mr7PAXuDlS20jGK
 3PiW9awBtK9f2reScydOZjaaBg+exNlMt1U7p7mO6G8PG/3L0nBLaRZRujNBIbhJxCVu
 O4pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896094; x=1797500894;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=k6wL6lXwP0SytUkhJ9JquS7FqtPyHSC6HimeYKXeZzc=;
 b=w8G6jcgeWixdLjsmAmwdycBCwQiTP/RbJEq/E6yqKVkGs1FO4eoqRQWMngbA5ao19k
 Qstdu9anODHbkAOnKeTXGTm8kvcPuUZnP4Rz1hsllafB2hnGnAUJmyz6O4UrG3YkVPcS
 h2ZPA6iq7KeMuNuPNRdHuFnrdk2lezAhzDx08PaML2Hs+H4xeM9aH5RgdRJ24bJQNn4a
 lHwOmS19uc6wWxXRinLxfgtcGfEA5eRBuPRYAYHtgp1IlzxWulZ46YFAO27pJi8HmFIE
 kY3nGATj82CgMhDVAuZSB9v1/qSlzfgKp/TjZOFmHL1wFVFDM/XRf0MLv/ql0iiKA3Va
 25ew==
X-Gm-Message-State: APuU4Z/yfsKjo+dEADUQgrNJ0MGU5O1hSeIrURWtE1Gwvcnye5tOvKau
 sgu8MOREQaxZyadk2yP4a7XKXLNapMFBdVVkBKdtLrhPLlNAFYEzCSCKqIRrWBWU
X-Gm-Gg: AZFdTZctyxWDhrhcsOgXGT90G0wPEzRryJUZBO20Wf+ecujbVY3mt+mkNhCvd5guLTw
 y4romsbi8CowPAd/YZcU8Nrl/1+zYyEcDC+WEHuGz1QqhjOV8XCgh2HeLqYQhUtExCmCqgzN36c
 icFGWlqvptQjaU/umvVEdTwH94U3YHIAqIW0tQH+vXngjfjPBHl/qZscpxGH36J57BOnyZIctaW
 yX1KEchI4wOv6pd2Z/K/QjK9OLT0A2pBmfTlEZ8elCybRwQtEZva2+k7ZlJFiOIjBIYnzinrnKk
 ujDVjwn3/wDgqaQRtcU+fTBlwNpqUhAe/DtYCMFa7qHBQWFog5ag92+uvaV1forMPBKOATOlKPw
 fr0slpYSwqMkAeOR0IsgLhae77kndNCtimvLHCnxOxah9oxM9e6Unh7arH03Wf0ConXCLv4OcHB
 vXPaoHWpyHwdKVeljgER4sakTj32S1J6lWL7IRZKz41oUyJY1sVpe1rhyYNg0uqFCZwkgYwhQyl
 cPOyebvRJuCkQeaDmnqpwxAHZXmdunZH/MtPi9vcZnMLhFebq7DT4lO99kwYIpsBuIIp0rqQwBm
 bdATjM5wByJ2wkJImMxmjfhDGeok39s=
X-Received: by 2002:a05:701b:4588:10b0:1b5:b7c8:2607 with SMTP id
 a92af1059eb24-1b606e51f3cmr1811454c88.15.1796896093976; 
 Thu, 10 Dec 2026 01:48:13 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe65774csm20951906c88.3.2026.12.10.01.48.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:48:13 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] target/arm: Aggregate PE power states in PSCI
 AFFINITY_INFO above level 0
Date: Thu, 10 Dec 2026 09:48:11 +0000
Message-ID: <20261210094811.5124-1-q1969730106@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x1231.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:18:43 -0500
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

Both arm_handle_psci_call() (TCG) and hvf_handle_psci_call() (HVF)
return target_cpu->power_state only when lowest_affinity_level == 0 and
unconditionally return 0 (PSCI_ON) for all higher affinity levels, even
when every PE in the queried affinity instance has powered down via
PSCI CPU_OFF.

Add arm_get_affinity_info() in arm-powerctl.c to validate the target
affinity mask and lowest_affinity_level (0..3, restricting level 3 to
64-bit calls per Arm DEN 0022F.b section 5.7.1) and aggregate power
states across all matching ARM CPUs (ON if any PE is ON, else
ON_PENDING if any PE is ON_PENDING, else OFF, or INVALID_PARAMS if no
PE matches).

Fixes: 98128601ac8f ("target-arm: add emulation of PSCI calls for system emulation")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5124
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Note: Resending from Gmail because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 target/arm/arm-powerctl.c |   63 +++++++++++++++++++++++++++++++++++++++++++++
 target/arm/arm-powerctl.h |   14 ++++++++++
 target/arm/hvf/hvf.c      |   22 ++--------------
 target/arm/tcg/psci.c     |   25 +++---------------
 4 files changed, 84 insertions(+), 40 deletions(-)

diff --git a/target/arm/arm-powerctl.c b/target/arm/arm-powerctl.c
index ef14a1f8a9..f4ceeff3c5 100644
--- a/target/arm/arm-powerctl.c
+++ b/target/arm/arm-powerctl.c
@@ -38,6 +38,69 @@ CPUState *arm_get_cpu_by_id(uint64_t id)
     return NULL;
 }
 
+int32_t arm_get_affinity_info(bool is_64bit, uint64_t mpidr,
+                              uint32_t lowest_affinity_level)
+{
+    uint64_t mask;
+    CPUState *cs;
+    bool found = false;
+    bool any_on_pending = false;
+
+    assert(bql_locked());
+
+    if (!is_64bit) {
+        mpidr &= UINT32_MAX;
+    }
+
+    switch (lowest_affinity_level) {
+    case 0:
+        mask = ARM64_AFFINITY_MASK;
+        break;
+    case 1:
+        mask = ARM_AFF1_MASK | ARM_AFF2_MASK | ARM_AFF3_MASK;
+        break;
+    case 2:
+        mask = ARM_AFF2_MASK | ARM_AFF3_MASK;
+        break;
+    case 3:
+        if (!is_64bit) {
+            return QEMU_PSCI_RET_INVALID_PARAMS;
+        }
+        mask = ARM_AFF3_MASK;
+        break;
+    default:
+        return QEMU_PSCI_RET_INVALID_PARAMS;
+    }
+
+    if (mpidr & ~ARM64_AFFINITY_MASK) {
+        return QEMU_PSCI_RET_INVALID_PARAMS;
+    }
+
+    CPU_FOREACH(cs) {
+        ARMCPU *target_cpu = ARM_CPU(object_dynamic_cast(OBJECT(cs),
+                                                         TYPE_ARM_CPU));
+        if (!target_cpu) {
+            continue;
+        }
+        if ((arm_cpu_mp_affinity(target_cpu) & mask) == (mpidr & mask)) {
+            ARMPSCIState state = qatomic_read(&target_cpu->power_state);
+
+            found = true;
+            if (state == PSCI_ON) {
+                return PSCI_ON;
+            }
+            if (state == PSCI_ON_PENDING) {
+                any_on_pending = true;
+            }
+        }
+    }
+
+    if (!found) {
+        return QEMU_PSCI_RET_INVALID_PARAMS;
+    }
+    return any_on_pending ? PSCI_ON_PENDING : PSCI_OFF;
+}
+
 struct CpuOnInfo {
     uint64_t entry;
     uint64_t context_id;
diff --git a/target/arm/arm-powerctl.h b/target/arm/arm-powerctl.h
index 37c8a04f0a..652264d59a 100644
--- a/target/arm/arm-powerctl.h
+++ b/target/arm/arm-powerctl.h
@@ -29,6 +29,20 @@
  */
 CPUState *arm_get_cpu_by_id(uint64_t cpuid);
 
+/*
+ * arm_get_affinity_info:
+ * @is_64bit: true for 64-bit AFFINITY_INFO, false for 32-bit AFFINITY_INFO
+ * @mpidr: target affinity MPIDR value
+ * @lowest_affinity_level: lowest affinity level to match (0..3)
+ *
+ * Aggregate power states of all ARM CPUs matching @mpidr at or above
+ * @lowest_affinity_level per Arm DEN0022 PSCI AFFINITY_INFO.
+ *
+ * Returns: PSCI_ON, PSCI_ON_PENDING, PSCI_OFF, or QEMU_PSCI_RET_INVALID_PARAMS.
+ */
+int32_t arm_get_affinity_info(bool is_64bit, uint64_t mpidr,
+                              uint32_t lowest_affinity_level);
+
 /*
  * arm_set_cpu_on:
  * @cpuid: the id of the CPU we want to start/wake up.
diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index b00a7e1a84..58789efc78 100644
--- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -1569,8 +1569,6 @@ static bool hvf_handle_psci_call(CPUState *cpu, int *excp_ret)
     };
     uint64_t context_id, mpidr;
     bool target_aarch64 = true;
-    CPUState *target_cpu_state;
-    ARMCPU *target_cpu;
     uint64_t entry;
     int32_t ret = 0;
 
@@ -1586,23 +1584,9 @@ static bool hvf_handle_psci_call(CPUState *cpu, int *excp_ret)
         break;
     case QEMU_PSCI_0_2_FN_AFFINITY_INFO:
     case QEMU_PSCI_0_2_FN64_AFFINITY_INFO:
-        mpidr = param[1];
-
-        switch (param[2]) {
-        case 0:
-            target_cpu_state = arm_get_cpu_by_id(mpidr);
-            if (!target_cpu_state) {
-                ret = QEMU_PSCI_RET_INVALID_PARAMS;
-                break;
-            }
-            target_cpu = ARM_CPU(target_cpu_state);
-
-            ret = target_cpu->power_state;
-            break;
-        default:
-            /* Everything above affinity level 0 is always on. */
-            ret = 0;
-        }
+        ret = arm_get_affinity_info(
+            param[0] == QEMU_PSCI_0_2_FN64_AFFINITY_INFO,
+            param[1], (uint32_t)param[2]);
         break;
     case QEMU_PSCI_0_2_FN_SYSTEM_RESET:
         qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
diff --git a/target/arm/tcg/psci.c b/target/arm/tcg/psci.c
index 56754bde95..f95ed6d89e 100644
--- a/target/arm/tcg/psci.c
+++ b/target/arm/tcg/psci.c
@@ -89,9 +89,6 @@ void arm_handle_psci_call(ARMCPU *cpu)
     }
 
     switch (param[0]) {
-        CPUState *target_cpu_state;
-        ARMCPU *target_cpu;
-
     case QEMU_PSCI_0_2_FN_PSCI_VERSION:
         ret = QEMU_PSCI_VERSION_1_1;
         break;
@@ -100,24 +97,10 @@ void arm_handle_psci_call(ARMCPU *cpu)
         break;
     case QEMU_PSCI_0_2_FN_AFFINITY_INFO:
     case QEMU_PSCI_0_2_FN64_AFFINITY_INFO:
-        mpidr = param[1];
-
-        switch (param[2]) {
-        case 0:
-            target_cpu_state = arm_get_cpu_by_id(mpidr);
-            if (!target_cpu_state) {
-                ret = QEMU_PSCI_RET_INVALID_PARAMS;
-                break;
-            }
-            target_cpu = ARM_CPU(target_cpu_state);
-
-            g_assert(bql_locked());
-            ret = target_cpu->power_state;
-            break;
-        default:
-            /* Everything above affinity level 0 is always on. */
-            ret = 0;
-        }
+        g_assert(bql_locked());
+        ret = arm_get_affinity_info(
+            param[0] == QEMU_PSCI_0_2_FN64_AFFINITY_INFO,
+            param[1], (uint32_t)param[2]);
         break;
     case QEMU_PSCI_0_2_FN_SYSTEM_RESET:
         qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);

