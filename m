Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEDD606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FY8zpI/k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2p-0007lO-Bo; Thu, 10 Dec 2026 08:18:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbalM-0007mm-Lp
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:48:33 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbalK-0003i0-9L
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:48:32 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-33fb4680717so1064717eec.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 01:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796896109; x=1797500909; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VxNzy6Z8XBTeDfjAQulbX3P+beygp5mOWU9shCrEPro=;
 b=FY8zpI/kZNMlgn7x5gLWVIaPLP2wEL/z7hzGZsKpTR+rD4jWwxBSdQLZR2HA4AjkVs
 ZrU4+B6gT0LTsNFMgRQiFpmlHV+8tvcfN5EjpbMzE3S6cl+LqHZT2wLg3wJNTujCWiaG
 PiHT4GW1XPAoDpb+DzoPQzFUFWOugqvniJ4p2oxeiiHbu1gu81tD9CntIGkmkKGw8Yng
 vSAJmMIjenbCkfZHObWg918IJ9JoRxEMEQO7uqrRhQ0cLGdy4WcMBAg/Ho9ltRoUlTP4
 uXyR69tJcamoSllyDl/1oxHyGaL0/RYwj/oXPa9TSrFsGzpcdEUWhthLhw+WKvqSsqJ4
 2gJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896109; x=1797500909;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VxNzy6Z8XBTeDfjAQulbX3P+beygp5mOWU9shCrEPro=;
 b=wW3n7J64v4Kzx/VbVVMZErmFqRsUA9kMrC4CAS0bKD+gc4YRqPg79ATCNwy3zKpoYS
 rMSPtRkWjUujxE7AAOICznhB+3ysxBRUsg4r3HNerVBZT8MLXbCzM/GRUZerGt60i+ZS
 ToYiGyy1Zozq9NJ9c1BlJ9Ke1UEuwaFdxsg0rp2YzPn0+2N3YUb+OL1AtLuTeWrtlG+H
 oGP649To49jws8+xDwCjj618s7kFrv410ZhR7rlRwQy4Relb4czoLxjGK0HqSkMBZyqv
 o3ApU1QLXsUUOtP5hHvNb21D3W6jIZi1z/8PawbgEuRUCjD7cODf4G/lFEOscJ5Okhtv
 6n5g==
X-Gm-Message-State: AB4q+uF45xQ4Ki5855WkUcIDCSz6C5vZxvaGn4sSBF3WJAUXEzEdEm7N
 O9W66RXgANKZNhdzXvJMj/cjOMJ4bQAo76/3oNRONz0gqO2NO9Xlp6KQcwsakuWz
X-Gm-Gg: AZFdTZelrQqcpMh3UsA8JJ5WiYAgyKhsWn2Nv6+zP4KF0NJkS5jVG9G1OQuUk6JDx07
 qQIzGbCnwNl9d2I7S+OSauO6PDnCIzVNsvlS/HQXIosdTJS7Gp4iECwQWn/4MuCiggJXV36OEu3
 NOxIm3UOBZk8/4la214ke3zz0pOihEWP2q2jc+WM+zIXehyrjev//dibYB8FL9+78Xs8Sxy+msj
 mLl8FrTYu5RSPw83OfmgK3R4eLY9Se2NivgigfxOxGc8VRJy45uA7f4eyUC285qavdHJ2Lfk/JR
 WGyldTCIWnfpEs5KgdqETjQNHwcXGJP3HKYiiom9rF4+pzpoX17NC51iBm0l840K2l5+XA58hxb
 jTN7KsgNM1NNKFIyeE6VXG7vzJbypPSwD/rOCIneQC9i08a2z0NjsrOTga9h6353zozeziASBcT
 63Y1vuOQmEwJltlImFTqS/Cz20QLl0PWQ3wIwEiqx67bNUGeXTY84zv0enuQfUKdjDmocAKNpyk
 HH1avrREmViGCoABB4poy+9ddF9eP/+iGtfKUd08+Il/2RhU1dQMxvFPAS3EN6/FXnAOR7yKs57
 kQgRmen+/xS05kk3BFdicDdeTCYw5Qo=
X-Received: by 2002:a05:693c:20d0:20b0:387:6822:49c with SMTP id
 5a478bee46e88-389bc391053mr5379118eec.31.1796896108588; 
 Thu, 10 Dec 2026 01:48:28 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389becad15fsm18273891eec.2.2026.12.10.01.48.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:48:28 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] hw/intc/arm_gic: Bank GICD_ICFGR1 PPI trigger
 configuration per CPU
Date: Thu, 10 Dec 2026 09:48:25 +0000
Message-ID: <20261210094825.5125-1-q1969730106@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x1333.google.com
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

GICv2 requires GICD_ICFGR1 (PPIs 16..31) to be banked per connected
processor whenever PPI trigger sensitivity is programmable (Arm IHI
0048B.b section 4.3.13). QEMU currently stores edge_trigger as a single
shared boolean per INTID in gic_irq_state, so one CPU writing
GICD_ICFGR1 overwrites the PPI trigger mode and GICD_ICFGR1 readback of
all other CPUs.

Track internal-interrupt trigger configuration per CPU in
GICState::ppi_edge_trigger[], update KVM's translate_trigger() helper,
and add an on-demand arm_gic/ppi_edge_trigger VMState subsection that
is emitted only when per-CPU PPI trigger bits diverge across CPUs so
uniform configurations remain wire-compatible with older QEMU releases.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5125
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Note: Resending from Gmail because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 hw/intc/arm_gic.c                |   18 ++++++----
 hw/intc/arm_gic_common.c         |   71 +++++++++++++++++++++++++++++++++++++-
 hw/intc/arm_gic_kvm.c            |    8 +++-
 hw/intc/gic_internal.h           |   25 +++++++++++--
 include/hw/intc/arm_gic_common.h |    3 ++
 5 files changed, 110 insertions(+), 15 deletions(-)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 4d4b79e6f3..9dfd73a3e5 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -355,7 +355,8 @@ static void gic_set_irq_11mpcore(GICState *s, int irq, int level,
 {
     if (level) {
         GIC_DIST_SET_LEVEL(irq, cm);
-        if (GIC_DIST_TEST_EDGE_TRIGGER(irq) || GIC_DIST_TEST_ENABLED(irq, cm)) {
+        if (GIC_DIST_TEST_EDGE_TRIGGER(irq, cm) ||
+            GIC_DIST_TEST_ENABLED(irq, cm)) {
             DPRINTF("Set %d pending mask %x\n", irq, target);
             GIC_DIST_SET_PENDING(irq, target);
         }
@@ -370,7 +371,7 @@ static void gic_set_irq_generic(GICState *s, int irq, int level,
     if (level) {
         GIC_DIST_SET_LEVEL(irq, cm);
         DPRINTF("Set %d pending mask %x\n", irq, target);
-        if (GIC_DIST_TEST_EDGE_TRIGGER(irq)) {
+        if (GIC_DIST_TEST_EDGE_TRIGGER(irq, cm)) {
             GIC_DIST_SET_PENDING(irq, target);
         }
     } else {
@@ -912,7 +913,8 @@ static void gic_complete_irq(GICState *s, int cpu, int irq, MemTxAttrs attrs)
     if (s->revision == REV_11MPCORE) {
         /* Mark level triggered interrupts as pending if they are still
            raised.  */
-        if (!GIC_DIST_TEST_EDGE_TRIGGER(irq) && GIC_DIST_TEST_ENABLED(irq, cm)
+        if (!GIC_DIST_TEST_EDGE_TRIGGER(irq, cm)
+            && GIC_DIST_TEST_ENABLED(irq, cm)
             && GIC_DIST_TEST_LEVEL(irq, cm)
             && (GIC_DIST_TARGET(irq) & cm) != 0) {
             DPRINTF("Set %d pending mask %x\n", irq, cm);
@@ -1108,7 +1110,7 @@ static uint8_t gic_dist_readb(void *opaque, hwaddr offset, MemTxAttrs attrs)
             if (GIC_DIST_TEST_MODEL(irq + i)) {
                 res |= (1 << (i * 2));
             }
-            if (GIC_DIST_TEST_EDGE_TRIGGER(irq + i)) {
+            if (GIC_DIST_TEST_EDGE_TRIGGER(irq + i, cm)) {
                 res |= (2 << (i * 2));
             }
         }
@@ -1271,7 +1273,7 @@ static void gic_dist_writeb(void *opaque, hwaddr offset,
                  */
                 if (s->revision == REV_11MPCORE
                         && GIC_DIST_TEST_LEVEL(irq + i, mask)
-                        && !GIC_DIST_TEST_EDGE_TRIGGER(irq + i)) {
+                        && !GIC_DIST_TEST_EDGE_TRIGGER(irq + i, cm)) {
                     DPRINTF("Set %d pending mask %x\n", irq + i, mask);
                     GIC_DIST_SET_PENDING(irq + i, mask);
                 }
@@ -1443,10 +1445,12 @@ static void gic_dist_writeb(void *opaque, hwaddr offset,
                     GIC_DIST_CLEAR_MODEL(irq + i);
                 }
             }
+            int mask = (irq < GIC_INTERNAL) ? (1 << cpu) : ALL_CPU_MASK;
+
             if (value & (2 << (i * 2))) {
-                GIC_DIST_SET_EDGE_TRIGGER(irq + i);
+                GIC_DIST_SET_EDGE_TRIGGER(irq + i, mask);
             } else {
-                GIC_DIST_CLEAR_EDGE_TRIGGER(irq + i);
+                GIC_DIST_CLEAR_EDGE_TRIGGER(irq + i, mask);
             }
         }
     } else if (offset < 0xf10) {
diff --git a/hw/intc/arm_gic_common.c b/hw/intc/arm_gic_common.c
index 304d89cf56..4ffbd5bcef 100644
--- a/hw/intc/arm_gic_common.c
+++ b/hw/intc/arm_gic_common.c
@@ -32,11 +32,29 @@ static int gic_pre_save(void *opaque)
 {
     GICState *s = (GICState *)opaque;
     ARMGICCommonClass *c = ARM_GIC_COMMON_GET_CLASS(s);
+    int i;
 
     if (c->pre_save) {
         c->pre_save(s);
     }
 
+    /*
+     * Mirror CPU0's internal-interrupt trigger configuration into the legacy
+     * boolean wire field so migration streams without differing per-CPU PPI
+     * trigger modes stay 100% compatible with older QEMU versions.
+     */
+    for (i = 0; i < GIC_INTERNAL; i++) {
+        s->irq_state[i].edge_trigger = (s->ppi_edge_trigger[i] & 1) != 0;
+    }
+
+    return 0;
+}
+
+static int gic_pre_load(void *opaque)
+{
+    GICState *s = (GICState *)opaque;
+
+    s->ppi_edge_trigger_migrated = false;
     return 0;
 }
 
@@ -44,6 +62,18 @@ static int gic_post_load(void *opaque, int version_id)
 {
     GICState *s = (GICState *)opaque;
     ARMGICCommonClass *c = ARM_GIC_COMMON_GET_CLASS(s);
+    int i;
+
+    /*
+     * If migrating from an older QEMU that did not emit the per-CPU PPI
+     * edge_trigger subsection, expand the legacy boolean across all CPUs.
+     */
+    if (!s->ppi_edge_trigger_migrated) {
+        for (i = 0; i < GIC_INTERNAL; i++) {
+            s->ppi_edge_trigger[i] =
+                s->irq_state[i].edge_trigger ? ALL_CPU_MASK : 0;
+        }
+    }
 
     if (c->post_load) {
         c->post_load(s);
@@ -51,6 +81,30 @@ static int gic_post_load(void *opaque, int version_id)
     return 0;
 }
 
+static bool gic_ppi_edge_trigger_needed(void *opaque)
+{
+    GICState *s = (GICState *)opaque;
+    uint8_t cpu_mask = (1U << s->num_cpu) - 1;
+    int i;
+
+    for (i = 0; i < GIC_INTERNAL; i++) {
+        uint8_t expected = s->irq_state[i].edge_trigger ? cpu_mask : 0;
+
+        if ((s->ppi_edge_trigger[i] & cpu_mask) != expected) {
+            return true;
+        }
+    }
+    return false;
+}
+
+static int gic_ppi_edge_trigger_post_load(void *opaque, int version_id)
+{
+    GICState *s = (GICState *)opaque;
+
+    s->ppi_edge_trigger_migrated = true;
+    return 0;
+}
+
 static bool gic_virt_state_needed(void *opaque)
 {
     GICState *s = (GICState *)opaque;
@@ -98,10 +152,23 @@ static const VMStateDescription vmstate_gic_virt_state = {
     }
 };
 
+static const VMStateDescription vmstate_gic_ppi_edge_trigger = {
+    .name = "arm_gic/ppi_edge_trigger",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = gic_ppi_edge_trigger_needed,
+    .post_load = gic_ppi_edge_trigger_post_load,
+    .fields = (const VMStateField[]) {
+        VMSTATE_UINT8_ARRAY(ppi_edge_trigger, GICState, GIC_INTERNAL),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static const VMStateDescription vmstate_gic = {
     .name = "arm_gic",
     .version_id = 12,
     .minimum_version_id = 12,
+    .pre_load = gic_pre_load,
     .pre_save = gic_pre_save,
     .post_load = gic_post_load,
     .fields = (const VMStateField[]) {
@@ -124,6 +191,7 @@ static const VMStateDescription vmstate_gic = {
     },
     .subsections = (const VMStateDescription * const []) {
         &vmstate_gic_virt_state,
+        &vmstate_gic_ppi_edge_trigger,
         NULL
     }
 };
@@ -283,6 +351,7 @@ static void arm_gic_common_reset_hold(Object *obj, ResetType type)
     }
 
     memset(s->irq_state, 0, GIC_MAXIRQ * sizeof(gic_irq_state));
+    memset(s->ppi_edge_trigger, 0, sizeof(s->ppi_edge_trigger));
     arm_gic_common_reset_irq_state(s, 0, resetprio);
 
     if (s->virt_extn) {
@@ -294,7 +363,7 @@ static void arm_gic_common_reset_hold(Object *obj, ResetType type)
 
     for (i = 0; i < GIC_NR_SGIS; i++) {
         GIC_DIST_SET_ENABLED(i, ALL_CPU_MASK);
-        GIC_DIST_SET_EDGE_TRIGGER(i);
+        GIC_DIST_SET_EDGE_TRIGGER(i, ALL_CPU_MASK);
     }
 
     for (i = 0; i < ARRAY_SIZE(s->priority2); i++) {
diff --git a/hw/intc/arm_gic_kvm.c b/hw/intc/arm_gic_kvm.c
index 1e9232f47c..321de9a999 100644
--- a/hw/intc/arm_gic_kvm.c
+++ b/hw/intc/arm_gic_kvm.c
@@ -188,11 +188,15 @@ static void translate_active(GICState *s, int irq, int cpu,
 static void translate_trigger(GICState *s, int irq, int cpu,
                               uint32_t *field, bool to_kernel)
 {
+    int cm = (irq < GIC_INTERNAL) ? (1 << cpu) : ALL_CPU_MASK;
+
     if (to_kernel) {
-        *field = (GIC_DIST_TEST_EDGE_TRIGGER(irq)) ? 0x2 : 0x0;
+        *field = GIC_DIST_TEST_EDGE_TRIGGER(irq, cm) ? 0x2 : 0x0;
     } else {
         if (*field & 0x2) {
-            GIC_DIST_SET_EDGE_TRIGGER(irq);
+            GIC_DIST_SET_EDGE_TRIGGER(irq, cm);
+        } else {
+            GIC_DIST_CLEAR_EDGE_TRIGGER(irq, cm);
         }
     }
 }
diff --git a/hw/intc/gic_internal.h b/hw/intc/gic_internal.h
index b821f1feb3..beb751a793 100644
--- a/hw/intc/gic_internal.h
+++ b/hw/intc/gic_internal.h
@@ -40,10 +40,24 @@
 #define GIC_DIST_SET_LEVEL(irq, cm) (s->irq_state[irq].level |= (cm))
 #define GIC_DIST_CLEAR_LEVEL(irq, cm) (s->irq_state[irq].level &= ~(cm))
 #define GIC_DIST_TEST_LEVEL(irq, cm) ((s->irq_state[irq].level & (cm)) != 0)
-#define GIC_DIST_SET_EDGE_TRIGGER(irq) (s->irq_state[irq].edge_trigger = true)
-#define GIC_DIST_CLEAR_EDGE_TRIGGER(irq) \
-    (s->irq_state[irq].edge_trigger = false)
-#define GIC_DIST_TEST_EDGE_TRIGGER(irq) (s->irq_state[irq].edge_trigger)
+#define GIC_DIST_SET_EDGE_TRIGGER(irq, cm) do { \
+    if ((irq) < GIC_INTERNAL) { \
+        s->ppi_edge_trigger[irq] |= (cm); \
+    } else { \
+        s->irq_state[irq].edge_trigger = true; \
+    } \
+} while (0)
+#define GIC_DIST_CLEAR_EDGE_TRIGGER(irq, cm) do { \
+    if ((irq) < GIC_INTERNAL) { \
+        s->ppi_edge_trigger[irq] &= ~(cm); \
+    } else { \
+        s->irq_state[irq].edge_trigger = false; \
+    } \
+} while (0)
+#define GIC_DIST_TEST_EDGE_TRIGGER(irq, cm) \
+    (((irq) < GIC_INTERNAL) ? \
+     ((s->ppi_edge_trigger[irq] & (cm)) != 0) : \
+     s->irq_state[irq].edge_trigger)
 #define GIC_DIST_GET_PRIORITY(irq, cpu) (((irq) < GIC_INTERNAL) ?            \
                                     s->priority1[irq][cpu] :            \
                                     s->priority2[(irq) - GIC_INTERNAL])
@@ -174,7 +188,8 @@ static inline bool gic_test_pending(GICState *s, int irq, int cm)
          * GICD_ISPENDR to set the state pending.
          */
         return (s->irq_state[irq].pending & cm) ||
-            (!GIC_DIST_TEST_EDGE_TRIGGER(irq) && GIC_DIST_TEST_LEVEL(irq, cm));
+            (!GIC_DIST_TEST_EDGE_TRIGGER(irq, cm) &&
+             GIC_DIST_TEST_LEVEL(irq, cm));
     }
 }
 
diff --git a/include/hw/intc/arm_gic_common.h b/include/hw/intc/arm_gic_common.h
index b169394e6c..1abdba91c2 100644
--- a/include/hw/intc/arm_gic_common.h
+++ b/include/hw/intc/arm_gic_common.h
@@ -85,6 +85,9 @@ struct GICState {
     uint32_t cpu_ctlr[GIC_NCPU_VCPU];
 
     gic_irq_state irq_state[GIC_MAXIRQ];
+    /* Per-CPU edge-trigger bitmask for internal interrupts (SGIs/PPIs). */
+    uint8_t ppi_edge_trigger[GIC_INTERNAL];
+    bool ppi_edge_trigger_migrated;
     uint8_t irq_target[GIC_MAXIRQ];
     uint8_t priority1[GIC_INTERNAL][GIC_NCPU];
     uint8_t priority2[GIC_MAXIRQ - GIC_INTERNAL];

