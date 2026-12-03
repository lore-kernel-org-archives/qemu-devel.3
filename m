Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809DF606A682
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GR2U4vk6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4kV-0006lW-OM; Thu, 03 Dec 2026 06:13:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jB-0003oY-Ve
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:54 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j8-0008TY-U3
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:11:53 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso10996441f8f.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296309; x=1796901109; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9A5rYFx2VLlU3QDUpERIrtQm6suwZTaAoXd0ygZXQx0=;
 b=GR2U4vk6tGxFk8yGeMYJpFa2uvqdhhbYElNp3wOPDqPkQ2KBPIyrK0BgTYbi7VFjO8
 N9F+X8JLRPOqbjq4BgXlc35jK3POulOKiGAh7zs1rjx1nQ6Ft526QKftH1PfDu8HiLaq
 OsvFobWYVw8iDaeusy2/cUQZkOpAKcah1FYQRt9L6LLhtvcad5oRAXRb1kTXCYZSoseD
 MH03ZCYqjggTqWpTB1YJuxCAgY0H5xrQs+DfApt+TL2Mqgklxi8SSX1ma1jM4NNU4jn7
 d8uCv3ho2uIV0bSW4XJhHY2SxusaJpWxdKIgnJMMJ+V4foqr9DrNILkss15X0dM9wQui
 ltqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296309; x=1796901109;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9A5rYFx2VLlU3QDUpERIrtQm6suwZTaAoXd0ygZXQx0=;
 b=iNL2C/8UaZDShJIMOul217JdJKMJWF7oCphyrfzSum1bL5YSPSUtfAMeGodfvf/1j1
 1sf5isdo8xE760M4HJJ7iHScjKMGbx2s0OInG1YXSZiBgKngm5Vb6FKDli6LLg4qQEXd
 u7DSVjTcQ0XTh3COyBayW+X74EynIUS9S0cI/K/ZdwfzeIisSdxZ2vMPumCthAVX4Oxd
 AJkm3aHW+vVO2MV4AX8Lz66liGuOWWVj79QXROTzRZ2+j6xdUQWwkaNX+g8xJSb5+R+q
 11/ce7S4s8JscJHPGDiW5xjYH8qkkdSxzxlBrKWHzUhdM5gs+P/cKX1YKlmMouri4iFF
 B2jA==
X-Forwarded-Encrypted: i=1;
 AL+hErEHyyr1ZtycXHP8PookwG2I3Dm5zfTmC9ey6p2MDo2G82pAAZxL3KuFp7uYKZcJ9OdDTKdk8fV1VeTj@nongnu.org
X-Gm-Message-State: APuU4Z/WFf6OseuMMDpU56HE050L26UXGx7jttGzwy3mJQ1Kv9khgujq
 tOXFcl3EoB7h7UsN/GPiT2IznYdx7FMYO0bJb0lRUDo3WRIOfR2vq+vQBdrrVlHv4L0=
X-Gm-Gg: AZFdTZd4UXK9QLgcN1ikxsbaROWDcZTziRkZuBjmBQf0ZvZkI+eE3P0OMFBVtDnPqXW
 ymhGdDgrcjHXfbOr41N1xSG3ymmKzie/neJRZi60Tep6OmDoBBCakKhcjWABuEM3LWd4dv7mSkV
 5w3xgq4oABHZTV3o+Dwt7QU+EdYQlSYNMjD4uysjBpt0SUrI8Z1/lnzDBpRZvO0W5lTO93iiP6e
 mgYoNulEA596Pe72kOziYQJRotY5EHWfUI2Wm9s6SeGtuyOi+dTb24NOZvlmXAYFZq+hac4I317
 Sr+pQzojY/Dt3ETxVdIBSjp9aFGolL9jhdm4EXcewL5p0vXzyOqiSn3mw7Pz32wvNBgpXIcQDzq
 /T/VY2VfRkN0NiSemFznhNyPj5tJynsZyDM+1VdPEzEIFQhKk2hNWQAzx0F98XrDYLdvFb3n5PO
 dg43Nm8Kn3PxZu5vUIwN9zJpO6UDQ3bH2BlSzzZ8h2tB5cXhUphGwTSaBcokaD36b+pVOwihOaX
 lM/rOFW9D5UQiBdeEljnxL7XEq+HX6SBSob9aHGgCwrXEcDPsWdIhkXyLGZG1Gr1ZzQOAfYZ6IB
 8dm9YhNA1tlYxMBDT0pq8M3FNU8l3Ut5nqCnlF6PW3DZTcbz/8cXXp/7J1NB/7lK8uFm2C/arP7
 EIXD2A+nhKw/5uuHsE8/c7v4CFIuprocfVAf33b6kB7Gk4t91tf5WJQ8=
X-Received: by 2002:a05:6000:4607:b0:48e:69ff:ba36 with SMTP id
 ffacd0b85a97d-4abb2fc3fcbmr78085148f8f.28.1796296309238; 
 Thu, 03 Dec 2026 03:11:49 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:48 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 28/77] target/arm: GICv5 cpuif: Handle LD/VD insns when
 setting domain/virtual args
Date: Thu,  3 Dec 2026 11:10:29 +0000
Message-ID: <20261203111118.1380524-29-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GIC system instructions come in several families where the prefix
of the name indicates which interrupt domain they operate on:

 - LD* commands (opc1 == 6) operate on the logical interrupt domain.
 - VD* commands (opc1 == 4) operate on the virtual interrupt domain,
   which is the domain of the current resident VM, which is the same
   as the logical interrupt domain but with the virtual flag set.
 - CD* commands (opc1 == 0) operate on the current domain, which is
   the virtual one if ICC accesses redirect to ICV, and the current
   physical interrupt domain otherwise.

The actual operation of the command in each case is the same apart
from the domain/virtual parameter selection.

Currently we hardcode "virtual = false, domain = current physical
interrupt domain" in our writefns for the system insns, which is
only correct for the CD* commands when virtualization is not
enabled.

Generalize our code for implementing the various GIC system insns so
they call a new function gicv5_domain_for_insn() which sets the
domain and virtual parameters based on the insn family (which can be
determined from the system insn's opc1 field) and whether the virtual
CPU interface is enabled.  This will make the CD commands work
correctly in the virtual CPU interface, and will let us use the same
writefns for the LD and VD insns as we do for the CD insns.

This change is all we need for the CD* commands to handle the virtual
interrupt domain correctly in most cases; the commands which don't
simply pass the argument through to the IRS (CDEOI, CDDI, CDIA,
CDNMIA) need further changes which we will handle in the following
commits.  VDPEND also needs adjustment as it has an extra argument
from the guest to specify the VM (making it the only LD* or VD*
command that has a different field layout from the CD* version).

(The IRS will currently reject any commands with virtual=true;
we add virtualization support to the IRS later in the series.)

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 71 +++++++++++++++++++++++++++---------
 1 file changed, 53 insertions(+), 18 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 6d90f3133c9..9fc24c62789 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -154,6 +154,39 @@ static GICv5Domain gicv5_current_phys_domain(CPUARMState *env)
     return gicv5_logical_domain(env);
 }
 
+static GICv5Domain gicv5_domain_for_insn(CPUARMState *env,
+                                         const ARMCPRegInfo *ri,
+                                         bool *virtual)
+{
+    /*
+     * Return the domain and virtual flag to use when GIC system insns
+     * result in commands to the IRS.
+     *
+     * GIC system insns come in several families where the prefix of
+     * the name indicates which interrupt domain they operate on:
+     *
+     * LD* commands (opc1 == 6) operate on the logical interrupt domain.
+     * VD* commands (opc1 == 4) operate on the virtual interrupt domain,
+     *   which is the domain of the current resident VM, which is the
+     *   the logical interrupt domain but with the virtual flag set.
+     * CD* commands (opc1 == 0) operate on the current domain, which is
+     *   the virtual one if ICC accesses redirect to ICV, and the
+     *   current physical interrupt domain otherwise.
+     *
+     * Returns the domain to use, and updates *virtual to return
+     * whether this is the virtual interrupt domain. The caller can
+     * then pass domain and virtual directly to the IRS functions.
+     */
+    bool logical = ri->opc1 == 6;
+
+    *virtual = ri->opc1 == 4 || gicv5_icv_access(env);
+
+    if (logical || *virtual) {
+        return gicv5_logical_domain(env);
+    }
+    return gicv5_current_phys_domain(env);
+}
+
 static uint64_t gic_running_prio(CPUARMState *env, GICv5Domain domain)
 {
     /*
@@ -507,8 +540,8 @@ static void gic_cddis_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5Common *gic = gicv5_get_gic(env);
     GICv5IntType type = FIELD_EX64(value, GIC_CDDIS, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDDIS, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     gicv5_set_enabled(gic, id, false, domain, type, virtual);
 }
@@ -519,8 +552,8 @@ static void gic_cden_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5Common *gic = gicv5_get_gic(env);
     GICv5IntType type = FIELD_EX64(value, GIC_CDEN, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDEN, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     gicv5_set_enabled(gic, id, true, domain, type, virtual);
 }
@@ -532,8 +565,8 @@ static void gic_cdpri_write(CPUARMState *env, const ARMCPRegInfo *ri,
     uint8_t priority = FIELD_EX64(value, GIC_CDPRI, PRIORITY);
     GICv5IntType type = FIELD_EX64(value, GIC_CDPRI, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDPRI, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     gicv5_set_priority(gic, id, priority, domain, type, virtual);
 }
@@ -546,8 +579,8 @@ static void gic_cdaff_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5RoutingMode irm = FIELD_EX64(value, GIC_CDAFF, IRM);
     GICv5IntType type = FIELD_EX64(value, GIC_CDAFF, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDAFF, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     gicv5_set_target(gic, id, iaffid, irm, domain, type, virtual);
 }
@@ -559,8 +592,8 @@ static void gic_cdpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
     bool pending = FIELD_EX64(value, GIC_CDPEND, PENDING);
     GICv5IntType type = FIELD_EX64(value, GIC_CDPEND, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDPEND, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     gicv5_set_pending(gic, id, pending, domain, type, virtual);
 }
@@ -571,8 +604,8 @@ static void gic_cdrcfg_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5Common *gic = gicv5_get_gic(env);
     GICv5IntType type = FIELD_EX64(value, GIC_CDRCFG, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDRCFG, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     env->gicv5_cpuif.icc_icsr_el1 =
         gicv5_request_config(gic, id, domain, type, virtual);
@@ -585,8 +618,8 @@ static void gic_cdhm_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5HandlingMode hm = FIELD_EX64(value, GIC_CDHM, HM);
     GICv5IntType type = FIELD_EX64(value, GIC_CDAFF, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDAFF, ID);
-    bool virtual = false;
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
 
     gicv5_set_handling(gic, id, hm, domain, type, virtual);
 }
@@ -1108,7 +1141,8 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
     /* Acknowledge HPPI in the current interrupt domain */
     GICv5Common *gic = gicv5_get_gic(env);
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
     GICv5PendingIrq hppi = gic_hppi(env, domain);
     GICv5IntType type = FIELD_EX64(hppi.intid, INTID, TYPE);
     uint32_t id = FIELD_EX64(hppi.intid, INTID, ID);
@@ -1185,7 +1219,8 @@ static void gic_cdeoi_write(CPUARMState *env, const ARMCPRegInfo *ri,
      * Perform Priority Drop in the current interrupt domain.
      * This is just clearing the lowest set bit in the APR.
      */
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
     uint64_t *apr = &env->gicv5_cpuif.icc_apr[domain];
 
     trace_gicv5_cdeoi(domain);
@@ -1203,10 +1238,10 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
      * current interrupt domain.
      */
     GICv5Common *gic = gicv5_get_gic(env);
-    GICv5Domain domain = gicv5_current_phys_domain(env);
+    bool virtual;
+    GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
     GICv5IntType type = FIELD_EX64(value, GIC_CDDI, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDDI, ID);
-    bool virtual = false;
 
     trace_gicv5_cddi(domain, value);
 
-- 
2.43.0


