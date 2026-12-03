Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DD6606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ERa7lCzQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4l2-0008Eh-Lx; Thu, 03 Dec 2026 06:13:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jE-0003rd-IK
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:56 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jC-0000IY-AA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:56 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so10787837f8f.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296313; x=1796901113; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g0rMmU12OucbZjk71OXuyHArjbv5ACMHZCI5dmfEg8U=;
 b=ERa7lCzQGdmG6YOGbutV3gCZGQ2iByvVOX9Q1eovoTCDu94IVw1NkoHqIXSDjISg38
 /i/gVHFFO64zWSfjsJ995VfliB60VE4yfVcVPAJGg9TOl7tyKodre2EuS3shq1h1I2d8
 3ey8ENdibc7kkztd2MX7VG4If2V6BKra20aflVAybPl7u/VODtOOHeHc1Mx7ejwx+ejK
 aPTm3itYoF87+puEBExB9c5uay4EVb3LBWJSWCACYFruIvK41s9mx6z9SI/nH0tGeYrD
 3fLi39T0DuKYlWQ4jCdieGNphjvBC7VRGeJPBAFM1aZcMq1ir4AKYCiYHoBVXFpkFS/o
 H1Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296313; x=1796901113;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=g0rMmU12OucbZjk71OXuyHArjbv5ACMHZCI5dmfEg8U=;
 b=YCAJktyErY+rZaQq+dL19y6MhO9zNDY5CHRJhWtOgWFALRbEn3AWMkerpn3pVwgPMQ
 X1D7JWoSm34EO9Ww2DAS1L8K+AHHbN+Ba7RWGDr/s1KYmW4fyTFJ3Y/A2Eco1JuUSjtS
 y/0P1fUc6g479BjkMgzRhsy66lowu6mZ6sdqSaEfthHMlsMF4F4TREkGD6zI3VycNKzo
 yBaZw1oT9/7QED+zeTtJYLFE3Jt1uygu1hVurGiYtySJNOuu6SaW7r6Y9Te6W0jA2iPc
 V0Wo1V+k8wV7F9Qx+HsKmbnGPAStQvx92TZI+N6jGiHOILcdQX7Z6lyZl6/of47ciJXk
 yFBA==
X-Forwarded-Encrypted: i=1;
 AL+hErHd3fPrl04CjlmqgTGJOp0VIr95ucRU/+wF96x9t50ifSIQuSC1mvMmLOycoXx6w1GjylA7Xh+LxOkS@nongnu.org
X-Gm-Message-State: APuU4Z8x9EnKOrU/JEfApiybri+gZKwJ7aQJm41TrlLjXOPRSs3dnVHR
 uMjKyZMBvHudz9Og2dvwfcMqVAg5qIkxqG8opvNF4DT8X7F3UBKGr5e7jK3iPqDto24=
X-Gm-Gg: AZFdTZfXWWGdwDrgrgvqtLbTvqBIzhJtrYXs6obTbPETAY9Q2c0I3/uLCpD3+neSne4
 ZURCkM2Hhc2yaRZRUEmoQ6WIu2itZJmWMrihO9nS4MyIggifdLGEHtZi782r0Ehyt69f3ol9ci/
 9N7J2eFfNecFx5hy477EpgjulBU1hDKJAlJg8RKMS3IljsgW4StO81h3NMoJz+15j+lob+jPSCF
 qVoG95YcLLjFxnNmyqfff5qc57UwYZlFaU8rcKQK/dG0qrFDuyk0VnECk+1RkpP2l7VlKmKAAzI
 s9XRKmQhCQjWVYwCKG8IqIQrtwdwUBbt4pcBOpjD6q6HJsPqfj7Vvk+r8apnjY1nartLt6/x5Yd
 VigRAfD1LGXxLMXCHlgIuQQqpbyv8Wt2FA0EZCYsD4j7mDjNqJl82VsF7yjK8aX0uB6BO8T+s4/
 Hb93OGQrSJCmwVJ99dRYbM55Em04ZM9YArJidlfNuPa2RvP0sJFE6iF4LR/0Aulnen1XCi8xBuW
 Tgb+CKzxBx/ho0tXwiWzJnIP2JMm5FLjimwVczH1CEz94MPDC1d03MO63wOnYmAZwj9iOGkgQ6A
 /QXsiiVRgRKHXT1TJlpMG4NJqGWOUrTDBPxeWDQ5BSDIe3OHjJc1SN7zqTgwgFDfTq9aZEA5y1o
 spxS9T7lY8gqaVzhIdj85Pgn/KWUeyNNnyw==
X-Received: by 2002:a5d:5d88:0:b0:4b4:510c:51da with SMTP id
 ffacd0b85a97d-4b4510c553amr68887914f8f.11.1796296312750; 
 Thu, 03 Dec 2026 03:11:52 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:52 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 32/77] target/arm: GICv5 cpuif: Handle GIC VDPEND VM
 argument
Date: Thu,  3 Dec 2026 11:10:33 +0000
Message-ID: <20261203111118.1380524-33-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the GIC system instructions, VDPEND is special: the other "act on
virtual interrupt domain" operations act on the resident VPE/VM, but
this one allows the guest to pass in the VM ID, so that a hypervisor
can pend an interrupt for a VM even if there isn't currently a VPE
for that VM resident on the CPU.

Add the VM argument to gicv5_set_pending(), and fill it in with the
VM argument from the guest for VDPEND, or the current VM (as set in
ICH_CONTEXTR_EL2) for CDPEND and LDPEND. (The IRS will fail all
virtual interrupt operations until we implement its virtualization
support.)

The placing of the VM field moves the PENDING bit from bit 32 to 63,
so we need also to special case the reading of that bit.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_stream.h |  3 ++-
 hw/intc/arm_gicv5.c                |  5 +++--
 target/arm/tcg/gicv5-cpuif.c       | 34 +++++++++++++++++++++++++++++-
 hw/intc/trace-events               |  2 +-
 4 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
index 162d55a8e6b..f6d32c6beca 100644
--- a/include/hw/intc/arm_gicv5_stream.h
+++ b/include/hw/intc/arm_gicv5_stream.h
@@ -86,6 +86,7 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id,
  * @domain: interrupt Domain to act on
  * @type: interrupt type (LPI or SPI)
  * @virtual: true if this is a virtual interrupt
+ * @vm: VM ID (for virtual interrupts)
  *
  * Set pending state of an interrupt; matches stream interface
  * SetPending command from CPUIF to IRS. There is no report back of
@@ -93,7 +94,7 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id,
  */
 void gicv5_set_pending(GICv5Common *cs, uint32_t id,
                        bool pending, GICv5Domain domain,
-                       GICv5IntType type, bool virtual);
+                       GICv5IntType type, bool virtual, uint32_t vm);
 
 /**
  * gicv5_set_handling
diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index f25dbd7b426..c0e3e906754 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -848,13 +848,14 @@ void gicv5_set_enabled(GICv5Common *cs, uint32_t id, bool enabled,
 }
 
 void gicv5_set_pending(GICv5Common *cs, uint32_t id, bool pending,
-                       GICv5Domain domain, GICv5IntType type, bool virtual)
+                       GICv5Domain domain, GICv5IntType type, bool virtual,
+                       uint32_t vm)
 {
     GICv5 *s = ARM_GICV5(cs);
     uint32_t iaffid;
 
     trace_gicv5_set_pending(domain_name[domain], inttype_name(type), virtual,
-                            id, pending);
+                            vm, id, pending);
     if (virtual) {
         qemu_log_mask(LOG_GUEST_ERROR, "gicv5_set_pending: tried to set "
                       "pending state of a virtual interrupt\n");
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 93a627108da..2fc854c02a1 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -40,6 +40,11 @@ FIELD(GIC_CDPEND, ID, 0, 24)
 FIELD(GIC_CDPEND, TYPE, 29, 3)
 FIELD(GIC_CDPEND, PENDING, 32, 1)
 
+FIELD(GIC_VDPEND, ID, 0, 24)
+FIELD(GIC_VDPEND, TYPE, 29, 3)
+FIELD(GIC_VDPEND, VM, 32, 16)
+FIELD(GIC_VDPEND, PENDING, 63, 1)
+
 FIELD(GIC_CDHM, ID, 0, 24)
 FIELD(GIC_CDHM, TYPE, 29, 3)
 FIELD(GIC_CDHM, HM, 32, 1)
@@ -594,8 +599,35 @@ static void gic_cdpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
     uint32_t id = FIELD_EX64(value, GIC_CDPEND, ID);
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
+    uint32_t vm = 0;
 
-    gicv5_set_pending(gic, id, pending, domain, type, virtual);
+    if (virtual) {
+        if (ri->opc1 == 4) {
+            /*
+             * GIC VDPEND has a VM argument field, and PENDING
+             * is in a different bit location to normal
+             */
+            vm = FIELD_EX64(value, GIC_VDPEND, VM);
+            pending = FIELD_EX64(value, GIC_VDPEND, PENDING);
+        } else {
+            /*
+             * GIC CDPEND for the virtual interrupt domain operates on
+             * the VM for the resident VPE. Our implementation of
+             * ICH_CONTEXTR_EL2 means we can trust that if the V bit
+             * is set the VM field is the right one.
+             */
+            if (FIELD_EX64(env->gicv5_cpuif.ich_contextr_el2,
+                           ICH_CONTEXTR_EL2, V)) {
+                vm = FIELD_EX64(env->gicv5_cpuif.ich_contextr_el2,
+                                ICH_CONTEXTR_EL2, VM);
+            } else {
+                /* no resident VPE: instruction is a NOP */
+                return;
+            }
+        }
+    }
+
+    gicv5_set_pending(gic, id, pending, domain, type, virtual, vm);
 }
 
 static void gic_cdrcfg_write(CPUARMState *env, const ARMCPRegInfo *ri,
diff --git a/hw/intc/trace-events b/hw/intc/trace-events
index 003924ddb43..2016842450b 100644
--- a/hw/intc/trace-events
+++ b/hw/intc/trace-events
@@ -237,7 +237,7 @@ gicv5_ist_valid(const char *domain, uint64_t base, uint8_t id_bits, uint8_t l2_i
 gicv5_ist_invalid(const char *domain) "GICv5 IRS %s IST no longer valid"
 gicv5_set_priority(const char *domain, const char *type, bool virtual, uint32_t id, uint8_t priority) "GICv5 IRS SetPriority %s %s virtual:%d ID %u prio %u"
 gicv5_set_enabled(const char *domain, const char *type, bool virtual, uint32_t id, bool enabled) "GICv5 IRS SetEnabled %s %s virtual:%d ID %u enabled %d"
-gicv5_set_pending(const char *domain, const char *type, bool virtual, uint32_t id, bool pending) "GICv5 IRS SetPending %s %s virtual:%d ID %u pending %d"
+gicv5_set_pending(const char *domain, const char *type, bool virtual, uint32_t vm, uint32_t id, bool pending) "GICv5 IRS SetPending %s %s virtual:%d VM %u ID %u pending %d"
 gicv5_set_handling(const char *domain, const char *type, bool virtual, uint32_t id, int handling) "GICv5 IRS SetHandling %s %s virtual:%d ID %u handling %d"
 gicv5_set_target(const char *domain, const char *type, bool virtual, uint32_t id, uint32_t iaffid, int irm) "GICv5 IRS SetTarget %s %s virtual:%d ID %u IAFFID %u routingmode %d"
 gicv5_request_config(const char *domain, const char *type, bool virtual, uint32_t id, uint64_t icsr) "GICv5 IRS RequestConfig %s %s virtual:%d ID %u ICSR 0x%" PRIx64
-- 
2.43.0


