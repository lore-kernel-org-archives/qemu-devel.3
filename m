Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A1D606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=wei_zhang@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=LImtYFrC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbe2t-00082f-Bg; Thu, 10 Dec 2026 08:18:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaJe-0002lC-4d
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:19:54 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wei_zhang@gmx.com>) id 1xbaJb-00049V-NQ
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 04:19:53 -0500
DKIM2-Signature: i=1; m=1; t=1796894390; mf=PHdlaV96aGFuZ0BnbXguY29tPg==;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.com;
 s=s31663417:rsa-sha256:SJcmbkgJUECKPmZR6I2foZ+WKxUK
 BrEj350quiMYwhAnT+HYbt2t6arW5u2dsO8/+kkOogTNXK3UffFQH30bkSXjFu/32yB6ev+1FMs
 QQcYk0MvIbDiWyqMP8aPzOA+zRrGOjhcHc8cJKfsJaYK3zIMpTo37WQlkM4LBzcDvGRiUvpXPnq
 V5v4gEylEkkj/jL/BL6TddVjNkKyIqBh/p1xNPBeqadvIl1O6PRcpzEmpB3+RNHO7ZzCglMasH1
 9l3RbTfmfSXaHUieyxJvXfa9CNYQYAON6lDEl5V7/wHd3BBcM6a4cRCd23qZqXdj8Wa07UAeIds
 0Y8xCceOySUKfQ==;
Message-Instance: m=1; h=sha256: To+xmO3R8ilB6jEhGAmeUEQyn2VRnKATLI0CV+eUEvc=:
 43+5VME25/VFYhqZY7Ch814wyoY6WkzJCzb79KiC5tE=, sha512:
 37cdiRbcMUdoJ76Pq8TsCDRmwtmi7FNlC6U++Y4dmy0x/S1am3+b6c4pON0fdZmTzkeZHxYH6L6srRBJ3G4e5A==:
 RgMQv1wS0eX2NIfkP8U8B74TxEwYRYeV7CKhT2eTbTyyKaeu7xLIMgptK+faYiT9J+OJWXQMpRSX7nynJ624gw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
 s=s31663417; t=1796894386; x=1797499186; i=wei_zhang@gmx.com;
 bh=H+SRW3l9lgnQ5gdR//xjy21Uh+24YulPGxuLfCs0zpo=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
 Content-Type:Content-Transfer-Encoding:MIME-Version:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=LImtYFrCo6FyK71sJTVvM5OzFKCswKI5UswVIShJJwBUs5tHnA2K8zqJoRktkaL0
 Ka3j62DzGzfbauQTIhu87Kfvhp0DlWD0paQVccqECt+/Ki3zFPdx1gDM7c0f4jUwt
 CPhZOIkP8npsAOq86bYqR8VpFF13T3fomp7+V6qYS9eRGzkeKKyofPOa9K3ZhCb6G
 SDzd0GdOSJoxHK+f+EDR84TImV+cbYilISIefOxCP+wcjYfljzWTyY+oSxPUFGDtU
 h/EI30eaowuCEZUY6qeCjQFn9bGoWtQRnUGVaYIjT7+RBKhhiVU8Xme6DZDw3deLz
 sPeW8DPy76eaGLgs+Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MTRMs-1y0ldF3FLo-00HhNm; Thu, 10
 Dec 2026 10:19:46 +0100
From: Wei Zhang <wei_zhang@gmx.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] target/arm: Aggregate PE power states in PSCI
 AFFINITY_INFO above level 0
Date: Thu, 10 Dec 2026 09:18:40 +0000
Message-ID: <20261210091840.5124-1-wei_zhang@gmx.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:uEJBrDrFuJdGx9izdtVADpuJUACxDrz4J3Kv4BpXx9y9EZn8uIH
 1nrYyO0+R6WFRNIh9rYyTcM5Vjt3p4siZMariGX8aOUAlGPWGRGvx068a9/HMSeQiMHSTdL
 JtXONfrLf0LCoXSY+AKnimysN8JQfCKDj8APKbFXDksCxb2ypiZiGfW511crhhFJ24aQVKu
 Ys7ErmwmJSBe/8S28GXwg==
UI-OutboundReport: notjunk:1;M01:P0:hxbFzE2r7EU=;FI8KhvFS2Y1Ay6Z7rCKJFBsmFjM
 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
 dLctFqEiR11Ga3q
Received-SPF: pass client-ip=212.227.15.15; envelope-from=wei_zhang@gmx.com;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:18:42 -0500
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both arm_handle_psci_call() (TCG) and hvf_handle_psci_call() (HVF)
return target_cpu->power_state only when lowest_affinity_level =3D=3D 0 an=
d
unconditionally return 0 (PSCI_ON) for all higher affinity levels, even
when every PE in the queried affinity instance has powered down via
PSCI CPU_OFF.

Add arm_get_affinity_info() in arm-powerctl.c to validate the target
affinity mask and lowest_affinity_level (0..3, restricting level 3 to
64-bit calls per Arm DEN 0022F.b section 5.7.1) and aggregate power
states across all matching ARM CPUs (ON if any PE is ON, else
ON_PENDING if any PE is ON_PENDING, else OFF, or INVALID_PARAMS if no
PE matches).

Fixes: 98128601ac8f ("target-arm: add emulation of PSCI calls for system e=
mulation")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5124
Signed-off-by: Wei Zhang <wei_zhang@gmx.com>
=2D--
Note: Resending from GMX because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 target/arm/arm-powerctl.c |   63 ++++++++++++++++++++++++++++++++++++++++=
+++++
 target/arm/arm-powerctl.h |   14 ++++++++++
 target/arm/hvf/hvf.c      |   22 ++--------------
 target/arm/tcg/psci.c     |   25 +++---------------
 4 files changed, 84 insertions(+), 40 deletions(-)

diff --git a/target/arm/arm-powerctl.c b/target/arm/arm-powerctl.c
index ef14a1f8a9..f4ceeff3c5 100644
=2D-- a/target/arm/arm-powerctl.c
+++ b/target/arm/arm-powerctl.c
@@ -38,6 +38,69 @@ CPUState *arm_get_cpu_by_id(uint64_t id)
     return NULL;
 }
=20
+int32_t arm_get_affinity_info(bool is_64bit, uint64_t mpidr,
+                              uint32_t lowest_affinity_level)
+{
+    uint64_t mask;
+    CPUState *cs;
+    bool found =3D false;
+    bool any_on_pending =3D false;
+
+    assert(bql_locked());
+
+    if (!is_64bit) {
+        mpidr &=3D UINT32_MAX;
+    }
+
+    switch (lowest_affinity_level) {
+    case 0:
+        mask =3D ARM64_AFFINITY_MASK;
+        break;
+    case 1:
+        mask =3D ARM_AFF1_MASK | ARM_AFF2_MASK | ARM_AFF3_MASK;
+        break;
+    case 2:
+        mask =3D ARM_AFF2_MASK | ARM_AFF3_MASK;
+        break;
+    case 3:
+        if (!is_64bit) {
+            return QEMU_PSCI_RET_INVALID_PARAMS;
+        }
+        mask =3D ARM_AFF3_MASK;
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
+        ARMCPU *target_cpu =3D ARM_CPU(object_dynamic_cast(OBJECT(cs),
+                                                         TYPE_ARM_CPU));
+        if (!target_cpu) {
+            continue;
+        }
+        if ((arm_cpu_mp_affinity(target_cpu) & mask) =3D=3D (mpidr & mask=
)) {
+            ARMPSCIState state =3D qatomic_read(&target_cpu->power_state)=
;
+
+            found =3D true;
+            if (state =3D=3D PSCI_ON) {
+                return PSCI_ON;
+            }
+            if (state =3D=3D PSCI_ON_PENDING) {
+                any_on_pending =3D true;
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
=2D-- a/target/arm/arm-powerctl.h
+++ b/target/arm/arm-powerctl.h
@@ -29,6 +29,20 @@
  */
 CPUState *arm_get_cpu_by_id(uint64_t cpuid);
=20
+/*
+ * arm_get_affinity_info:
+ * @is_64bit: true for 64-bit AFFINITY_INFO, false for 32-bit AFFINITY_IN=
FO
+ * @mpidr: target affinity MPIDR value
+ * @lowest_affinity_level: lowest affinity level to match (0..3)
+ *
+ * Aggregate power states of all ARM CPUs matching @mpidr at or above
+ * @lowest_affinity_level per Arm DEN0022 PSCI AFFINITY_INFO.
+ *
+ * Returns: PSCI_ON, PSCI_ON_PENDING, PSCI_OFF, or QEMU_PSCI_RET_INVALID_=
PARAMS.
+ */
+int32_t arm_get_affinity_info(bool is_64bit, uint64_t mpidr,
+                              uint32_t lowest_affinity_level);
+
 /*
  * arm_set_cpu_on:
  * @cpuid: the id of the CPU we want to start/wake up.
diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index b00a7e1a84..58789efc78 100644
=2D-- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -1569,8 +1569,6 @@ static bool hvf_handle_psci_call(CPUState *cpu, int =
*excp_ret)
     };
     uint64_t context_id, mpidr;
     bool target_aarch64 =3D true;
-    CPUState *target_cpu_state;
-    ARMCPU *target_cpu;
     uint64_t entry;
     int32_t ret =3D 0;
=20
@@ -1586,23 +1584,9 @@ static bool hvf_handle_psci_call(CPUState *cpu, int=
 *excp_ret)
         break;
     case QEMU_PSCI_0_2_FN_AFFINITY_INFO:
     case QEMU_PSCI_0_2_FN64_AFFINITY_INFO:
-        mpidr =3D param[1];
-
-        switch (param[2]) {
-        case 0:
-            target_cpu_state =3D arm_get_cpu_by_id(mpidr);
-            if (!target_cpu_state) {
-                ret =3D QEMU_PSCI_RET_INVALID_PARAMS;
-                break;
-            }
-            target_cpu =3D ARM_CPU(target_cpu_state);
-
-            ret =3D target_cpu->power_state;
-            break;
-        default:
-            /* Everything above affinity level 0 is always on. */
-            ret =3D 0;
-        }
+        ret =3D arm_get_affinity_info(
+            param[0] =3D=3D QEMU_PSCI_0_2_FN64_AFFINITY_INFO,
+            param[1], (uint32_t)param[2]);
         break;
     case QEMU_PSCI_0_2_FN_SYSTEM_RESET:
         qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);
diff --git a/target/arm/tcg/psci.c b/target/arm/tcg/psci.c
index 56754bde95..f95ed6d89e 100644
=2D-- a/target/arm/tcg/psci.c
+++ b/target/arm/tcg/psci.c
@@ -89,9 +89,6 @@ void arm_handle_psci_call(ARMCPU *cpu)
     }
=20
     switch (param[0]) {
-        CPUState *target_cpu_state;
-        ARMCPU *target_cpu;
-
     case QEMU_PSCI_0_2_FN_PSCI_VERSION:
         ret =3D QEMU_PSCI_VERSION_1_1;
         break;
@@ -100,24 +97,10 @@ void arm_handle_psci_call(ARMCPU *cpu)
         break;
     case QEMU_PSCI_0_2_FN_AFFINITY_INFO:
     case QEMU_PSCI_0_2_FN64_AFFINITY_INFO:
-        mpidr =3D param[1];
-
-        switch (param[2]) {
-        case 0:
-            target_cpu_state =3D arm_get_cpu_by_id(mpidr);
-            if (!target_cpu_state) {
-                ret =3D QEMU_PSCI_RET_INVALID_PARAMS;
-                break;
-            }
-            target_cpu =3D ARM_CPU(target_cpu_state);
-
-            g_assert(bql_locked());
-            ret =3D target_cpu->power_state;
-            break;
-        default:
-            /* Everything above affinity level 0 is always on. */
-            ret =3D 0;
-        }
+        g_assert(bql_locked());
+        ret =3D arm_get_affinity_info(
+            param[0] =3D=3D QEMU_PSCI_0_2_FN64_AFFINITY_INFO,
+            param[1], (uint32_t)param[2]);
         break;
     case QEMU_PSCI_0_2_FN_SYSTEM_RESET:
         qemu_system_reset_request(SHUTDOWN_CAUSE_GUEST_RESET);

