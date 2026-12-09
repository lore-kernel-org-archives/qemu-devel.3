Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878B8606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PN+7Wn6C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6p-0006Jm-9N; Wed, 09 Dec 2026 15:17:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5z-0005O3-Cn
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:00 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5x-0001lU-EM
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:59 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0414c1062so9325985ad.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847416; x=1797452216; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
 b=PN+7Wn6CF+dpi/rIP4Fj+xB0WgThwlYY722+L5QEYLK6mRyyGkT7ASy+tkjSpeC3uu
 UrKgcPHO/GvoIZXetX2ammsXFPEj2lcMvI+eYunc2qmPAz97nvXZr4cZiRsesdNTtZ/5
 Pu5DhiRSTv3vPTtjkMBVsj2zAP9RBtZOeQTW0wHvyO0/MgYYCMLi8EmSy+/X6ptw+0jA
 UXDANlNXv9ef2Eg8Tfyfhvm9oauYrXzW/MzJNSeVH6SwnvtD2VIU+f3EHX5fmBwIM6KN
 o9VMlS5E28UmtNDtaHUd8IpaMPWg0ztYgsyWNBBS+lBeofRI6zLwcgGUQBRzR6TT8n3S
 N9JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847416; x=1797452216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2v6GFCmmyVopOT4+6X7oJautrva+0tDipmVQjAHAiYU=;
 b=yjWykG6hNbg6ZCQOOGxTeCgJcRHff1AEIh1eOmffmBmv/OJ2wvLCaqYH8xovjFdNsd
 Z29DzDzZsdAH2f1ON5yNuQgRW5ZOkkDqACBSfVL2p0MowgzoYPWRFqs8hl4Evd5cKfXi
 ASN3ZN74Q8KFI6cq4cASmTh2huYgM6/OM0gBP2e81PlfX2Ri3SHz2TlVD7vHAfCi9uB1
 nl/aJcXE8OZOFCVZuWV9WyjgEoEF7Bx8LBGcAaFqKUaJJ5n8DSSyAdAfqRgV3NgH6ktJ
 nD7QGqJXOoSDSmmlCl4QHmMxIcAy9uubYVeTVjIfnWniu08z+uV+r+lPfDKgbY3xuA7q
 6/BQ==
X-Gm-Message-State: AB4q+uHIz7vz0D3Eu/ULbwnjE6eIq4RHa35H3iGvELOkXFW0fsEYeTyz
 +/DvwsijGHT2NskbYGaia1A6y63vKlL4ZGDrJ9B5006rB5RCe+QIAME8cGGhiKoTvN8=
X-Gm-Gg: AZFdTZdN4xC42tJ2YHXP9yUaM3RkvADtvZ2Y0Nnxizqtfxv6BP3B02iIYZEYtzcY1Pa
 M3RPXBXVumUYAI4QCiImF79HFShvEkKUJEzuwj2t21yfEkgq2C+a8c3/ksECUyqd2tI6iGzH+8n
 /V6Lq2kAwL97LxYpk+FiBbtztV2/6SH/mWd+f6ucktpVpW371w0M4QH/4YlVgKvdgNDrM9aj8QM
 ER/k8Oqfnii+GvgXtb6Ix58UweyP3CfF0V00b07y0e90oKAw426yHyAff7HZkAgyaY+2EFqBh5u
 1FyBriKEWdjTIiuAZ4bAlZ6KOPBq5D5j4xKeTlc8oW/9gijtMILe8sWcOf/hTpDwQd4htpEz9f8
 P6iia++W3xWD/yJgCbbmRZPY3RLWRxVk33GJOO2bd1T2AWEoeXlRqU+++jIjZwtq0hu9cKRalBl
 f4bogEP5VVZvDno7JSIA2H7S/qHOI+KUZNvmVosqBmIGJTvZgtJPBVZHnw0OlzFIHRkwdOKjY0D
 /ZvTxwV12MgedyvtrE6lSObI3Npx4Ut1orIoMc2zrwO4wbDh8r0+G/Go1wJytwhGmolCCXg5NSZ
 TJbqPbLvf6ioAtY7UU9hpx1ZOEGYlaq0ZFEyyMlXGiXT/DKgEzNQw4ykiGk0BxDwiYbdVjw2qM3
 s
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id
 d9443c01a7336-2f42c5586a1mr35435935ad.65.1796847415964; 
 Wed, 09 Dec 2026 12:16:55 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:55 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 18/24] hw/arm/virt: Disable DTB randomness for confidential
 VMs
Date: Wed,  9 Dec 2026 14:16:21 -0600
Message-ID: <20261209201627.358877-19-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x633.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The dtb-randomness feature, which adds random seeds to the DTB, isn't
really compatible with confidential VMs since it randomizes the Realm
Initial Measurement. Enabling it is not an error, but it prevents
attestation. It also isn't useful to a Realm, which doesn't trust host
input.

Currently the feature is automatically enabled, unless the user disables
it on the command-line. Change it to OnOffAuto, and automatically
disable it for confidential VMs, unless the user explicitly enables it.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/system/arm/virt.rst |  9 +++++----
 hw/arm/virt.c            | 43 ++++++++++++++++++++++++++--------------
 include/hw/arm/virt.h    |  2 +-
 3 files changed, 34 insertions(+), 20 deletions(-)

diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
index 5f6dd1797862..9882b842ddd5 100644
--- a/docs/system/arm/virt.rst
+++ b/docs/system/arm/virt.rst
@@ -238,10 +238,11 @@ dtb-randomness
   rng-seed and kaslr-seed nodes (in both "/chosen" and
   "/secure-chosen") to use for features like the random number
   generator and address space randomisation. The default is
-  ``on``. You will want to disable it if your trusted boot chain
-  will verify the DTB it is passed, since this option causes the
-  DTB to be non-deterministic. It would be the responsibility of
-  the firmware to come up with a seed and pass it on if it wants to.
+  ``off`` for confidential VMs, and ``on`` otherwise. You will want
+  to disable it if your trusted boot chain will verify the DTB it is
+  passed, since this option causes the DTB to be non-deterministic.
+  It would be the responsibility of the firmware to come up with a
+  seed and pass it on if it wants to.
 
 dtb-kaslr-seed
   A deprecated synonym for dtb-randomness.
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 9dd89f39a044..9d53ed4d51ca 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -410,6 +410,7 @@ static int gic_fdt_irq_type_spi(const VirtMachineState *vms)
 
 static void create_fdt(VirtMachineState *vms)
 {
+    bool dtb_randomness = true;
     MachineState *ms = MACHINE(vms);
     int nb_numa_nodes = ms->numa_state->num_nodes;
     void *fdt = create_device_tree(&vms->fdt_size);
@@ -419,6 +420,16 @@ static void create_fdt(VirtMachineState *vms)
         exit(1);
     }
 
+    /*
+     * Including random data in the DTB causes random intial measurement on CCA,
+     * so disable it for confidential VMs.
+     */
+    if (vms->dtb_randomness == ON_OFF_AUTO_OFF ||
+        (vms->dtb_randomness == ON_OFF_AUTO_AUTO &&
+         virt_machine_is_confidential(vms))) {
+        dtb_randomness = false;
+    }
+
     ms->fdt = fdt;
 
     /* Header */
@@ -440,13 +451,13 @@ static void create_fdt(VirtMachineState *vms)
 
     /* /chosen must exist for load_dtb to fill in necessary properties later */
     qemu_fdt_add_subnode(fdt, "/chosen");
-    if (vms->dtb_randomness) {
+    if (dtb_randomness) {
         create_randomness(ms, "/chosen");
     }
 
     if (vms->secure) {
         qemu_fdt_add_subnode(fdt, "/secure-chosen");
-        if (vms->dtb_randomness) {
+        if (dtb_randomness) {
             create_randomness(ms, "/secure-chosen");
         }
     }
@@ -3523,18 +3534,21 @@ static void virt_set_virtio_transports(Object *obj, Visitor *v,
     vms->virtio_transports = transports;
 }
 
-static bool virt_get_dtb_randomness(Object *obj, Error **errp)
+static void virt_get_dtb_randomness(Object *obj, Visitor *v, const char *name,
+                                    void *opaque, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
+    OnOffAuto dtb_randomness = vms->dtb_randomness;
 
-    return vms->dtb_randomness;
+    visit_type_OnOffAuto(v, name, &dtb_randomness, errp);
 }
 
-static void virt_set_dtb_randomness(Object *obj, bool value, Error **errp)
+static void virt_set_dtb_randomness(Object *obj, Visitor *v, const char *name,
+                                    void *opaque, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
 
-    vms->dtb_randomness = value;
+    visit_type_OnOffAuto(v, name, &vms->dtb_randomness, errp);
 }
 
 static char *virt_get_oem_id(Object *obj, Error **errp)
@@ -4352,16 +4366,18 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
                                           "Set MSI settings. "
                                           "Valid values are auto, gicv2m, its and off");
 
-    object_class_property_add_bool(oc, "dtb-randomness",
-                                   virt_get_dtb_randomness,
-                                   virt_set_dtb_randomness);
+    object_class_property_add(oc, "dtb-randomness", "OnOffAuto",
+                              &OnOffAuto_type_info,
+                              virt_get_dtb_randomness, virt_set_dtb_randomness,
+                              NULL, NULL);
     object_class_property_set_description(oc, "dtb-randomness",
                                           "Set off to disable passing random or "
                                           "non-deterministic dtb nodes to guest");
 
-    object_class_property_add_bool(oc, "dtb-kaslr-seed",
-                                   virt_get_dtb_randomness,
-                                   virt_set_dtb_randomness);
+    object_class_property_add(oc, "dtb-kaslr-seed", "OnOffAuto",
+                              &OnOffAuto_type_info,
+                              virt_get_dtb_randomness, virt_set_dtb_randomness,
+                              NULL, NULL);
     object_class_property_set_description(oc, "dtb-kaslr-seed",
                                           "Deprecated synonym of dtb-randomness");
 
@@ -4424,9 +4440,6 @@ static void virt_instance_init(Object *obj)
     /* MTE is disabled by default.  */
     vms->mte = false;
 
-    /* Supply kaslr-seed and rng-seed by default */
-    vms->dtb_randomness = true;
-
     vms->irqmap = a15irqmap;
 
     vms->virtio_transports = NUM_VIRTIO_TRANSPORTS;
diff --git a/include/hw/arm/virt.h b/include/hw/arm/virt.h
index 22e66d1a113c..d4c1aa04f664 100644
--- a/include/hw/arm/virt.h
+++ b/include/hw/arm/virt.h
@@ -176,7 +176,7 @@ struct VirtMachineState {
     bool virt;
     bool ras;
     bool mte;
-    bool dtb_randomness;
+    OnOffAuto dtb_randomness;
     bool second_ns_uart_present;
     OnOffAuto acpi;
     VirtGICType gic_version;
-- 
2.53.0


