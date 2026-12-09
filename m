Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24463606A323
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i2qFXGYn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO66-0005PR-3L; Wed, 09 Dec 2026 15:17:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5l-0005GI-UT
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5k-0001hY-2d
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:45 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f11330e550so9097175ad.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847403; x=1797452203; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
 b=i2qFXGYnPkp1sxP+YKwVFElH2/qtYfNI7strzwRBhsX5sLQSF1Jqlzd+cQHHSq1jHv
 vcRsVFgni2sXWDmdJtPQFSde2Dz94RtQAG7L6YGKgI6qTzdAx92+2OZjV2pT5+1IDPDz
 e8gQni4WqDIigzawyXQVWvCOLqEwTf81WW4VwEneGSJBhVKU5WcSQRihP0ZpGYNx4XBp
 V7r+EQWnvyvYA/TM1IJF4L2Bad8eycX43foPvaMXEwZK6eLBSMGnzt19gByYtPO0eO/o
 45Wg15ZR93BE+OHddYMexfLgZnsewO+NIt+GODx4rcXiNa2u/l23Miwi2HRwV4Vb7T9d
 Okvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847403; x=1797452203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l7cfw0TdjsR+3R0sW/rw9uWVrC9z73bNOgT/MeSJe90=;
 b=qttx2z0hlAix49KJSRw8ghb+6VaX/X7Lyl0KrQ545ByRV/CSO6o+Em/egMKjw6yXLy
 bdpf8oGoIfKKcVDu9kJGCCPUYZQCDz0pS/wuczgu3qEhHekzaF8bXh2QssxEw2K+/hFr
 uuptUAEn5AUNxatmaJQVq2GqX/IqBz9Xc5fWhIqp3urGlG4r+0I1p/XR6YGKsGMLvxeU
 BtEmvNb5SpE95xI4t0GDflNNocFflLmLh+8kErw7CE6pGizfRv4d0zrngvRZanCJC3/b
 ooQYq5uo0wTK7uO8pXrQ4z1K9umvDyn6tjkKOC07tssyRZpJ+a3aeb7t97wQAmx6/RRx
 FfLQ==
X-Gm-Message-State: AB4q+uENdC8j+SMzfzRP/VfpPe7PlSuzSmBYfmQXE2yUlXePwE+Tgi3P
 gCQulWqq6LEylT722GlhSE8a6Loji38Ocqzmu3FwPsC5V3k1EqfA4XXsJt8Q0upxrSU=
X-Gm-Gg: AZFdTZcPNFOLXLD3gFLwVJhaw2WGqRfvSGJJZxvVqDX4wgCuFxWuzUqTbSvssZxJeCD
 +YFBoSEOWSxfDCzSb5Xs3m8OBZpfWg3c3MdrQC0eoaAIDojHKJ/CYqN+G79Gcuo1iXQfcYqVP6E
 UIunEHfV5yhbXmXiEWWnCibScr70JZa7CgA75y3m97E5ReWJeonc9T7LZ8tyddKez0uc8H70fEx
 bulFuIIuPOgDL4SInUUbwbbntSp54CwXWhENY+MejXj88WNOCJ26uHExg9xZ43zxGslwwWdq7Ex
 G/Zn4hJjNdkYcDLwwnhGDsm3vTPvBZ2mAHmoh0u4LnpNnDl4vRO1FDqC5sGPiyLF36mA4EwRlku
 GgnN+I4qBOAboAURJHgNX7g7U/S+Z6UdK1hTslkapDCYNUF6X8rMhP+1J/9/5J3i7M6P7b8SHpE
 CahIXRLj2o/to4jgvPG4zt8ZJxz6qEY/8LxMmpkT5GAs8u/PHEmixJE3nD4ZDdnxDNmNwEU+nQG
 0E+qZDReIjNkPf/pEpn+uH9qUD0eOQXvX+Ah4ebvvW6Pi/fhjzIQ8Se6R6DZLsdjPUFvZVyasnb
 7IAwgeSSses1zcrQEn5uCArtxLxR7HEwORSkyo4AKi7DsXaz5U7EPaI=
X-Received: by 2002:a17:902:d2c7:b0:2f0:25ea:8fc6 with SMTP id
 d9443c01a7336-2f42c43e163mr41639255ad.28.1796847402819; 
 Wed, 09 Dec 2026 12:16:42 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:42 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 09/24] target/arm/kvm-rme: Keep track of images loaded in
 Realm memory
Date: Wed,  9 Dec 2026 14:16:12 -0600
Message-ID: <20261209201627.358877-10-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62e.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Add a Rom notifier to keep track of binary blobs loaded in Realm memory.
That way we can deterministically calculate the Realm Initial Measurement (RIM).

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/core/loader.c         | 24 ++++++++++++++++++++++++
 include/hw/core/loader.h | 14 ++++++++++++++
 target/arm/kvm-rme.c     | 30 ++++++++++++++++++++++++++++++
 3 files changed, 68 insertions(+)

diff --git a/hw/core/loader.c b/hw/core/loader.c
index 5cbfba0a86d2..644d55c9e0ed 100644
--- a/hw/core/loader.c
+++ b/hw/core/loader.c
@@ -74,6 +74,8 @@
 #endif
 
 static int roms_loaded;
+static NotifierList rom_loader_notifier =
+    NOTIFIER_LIST_INITIALIZER(rom_loader_notifier);
 
 /* return the size or -1 if error */
 int64_t get_image_size(const char *filename, Error **errp)
@@ -1201,6 +1203,11 @@ MemoryRegion *rom_add_blob(const char *name, const void *blob, size_t len,
     return mr;
 }
 
+void rom_add_load_notifier(Notifier *notifier)
+{
+    notifier_list_add(&rom_loader_notifier, notifier);
+}
+
 /* This function is specific for elf program because we don't need to allocate
  * all the rom. We just allocate the first part and the rest is just zeros. This
  * is why romsize and datasize are different. Also, this function takes its own
@@ -1242,6 +1249,7 @@ ssize_t rom_add_option(const char *file, int32_t bootindex)
 static void rom_reset(void *unused)
 {
     Rom *rom;
+    RomLoaderNotifyData notify;
 
     QTAILQ_FOREACH(rom, &roms, next) {
         if (rom->fw_file) {
@@ -1290,6 +1298,22 @@ static void rom_reset(void *unused)
         address_space_flush_icache_range(rom->as, rom->addr, rom->datasize);
 
         trace_loader_write_rom(rom->name, rom->addr, rom->datasize, rom->isrom);
+
+        if (rom->addr == -1) {
+            /*
+             * These blobs (ACPI tables) are not loaded into guest RAM at reset.
+             * Instead the firmware will load them via fw_cfg and measure them
+             * itself.
+             */
+            continue;
+        }
+
+        notify = (RomLoaderNotifyData) {
+            .addr = rom->addr,
+            .len = rom->datasize,
+            .data = rom->data,
+        };
+        notifier_list_notify(&rom_loader_notifier, &notify);
     }
 }
 
diff --git a/include/hw/core/loader.h b/include/hw/core/loader.h
index d9431e8a8d12..e22f587627f5 100644
--- a/include/hw/core/loader.h
+++ b/include/hw/core/loader.h
@@ -342,6 +342,20 @@ void *rom_ptr_for_as(AddressSpace *as, hwaddr addr, size_t size);
 ssize_t rom_add_vga(const char *file);
 ssize_t rom_add_option(const char *file, int32_t bootindex);
 
+typedef struct RomLoaderNotifyData {
+    hwaddr  addr;   /* Address of the blob in guest memory */
+    size_t  len;    /* Length of the blob */
+    uint8_t *data;  /* Blob data */
+} RomLoaderNotifyData;
+
+/**
+ * rom_add_load_notifier - Add a notifier for loaded images
+ *
+ * Add a notifier that will be invoked with a RomLoaderNotifyData structure for
+ * each blob loaded into guest memory, after the blob is loaded.
+ */
+void rom_add_load_notifier(Notifier *notifier);
+
 /* This is the usual maximum in uboot, so if a uImage overflows this, it would
  * overflow on real hardware too. */
 #define UBOOT_MAX_DECOMPRESSED_BYTES (64 << 20)
diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index b3edfa8e0a95..ca90bf5af890 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -10,6 +10,7 @@
 
 #include "hw/core/boards.h"
 #include "hw/core/cpu.h"
+#include "hw/core/loader.h"
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
@@ -24,6 +25,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(RmeGuest, RME_GUEST)
 
 struct RmeGuest {
     ConfidentialGuestSupport parent_obj;
+    Notifier rom_load_notifier;
+    GSList *ram_regions;
 };
 
 OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
@@ -41,6 +44,30 @@ static void rme_vm_state_change(void *opaque, bool running, RunState state)
     kvm_mark_guest_state_protected();
 }
 
+static gint rme_compare_ram_regions(gconstpointer a, gconstpointer b)
+{
+    const RomLoaderNotifyData *ra = a;
+    const RomLoaderNotifyData *rb = b;
+
+    g_assert(ra->addr != rb->addr);
+    return ra->addr < rb->addr ? -1 : 1;
+}
+
+static void rme_rom_load_notify(Notifier *notifier, void *data)
+{
+    RomLoaderNotifyData *region = g_memdup2(data,
+                                            sizeof(struct RomLoaderNotifyData));
+
+    /*
+     * The Realm Initial Measurement (RIM) depends on the order in which we
+     * initialize and populate the RAM regions. To help a verifier
+     * independently calculate the RIM, sort regions by GPA.
+     */
+    rme_guest->ram_regions = g_slist_insert_sorted(rme_guest->ram_regions,
+                                                   region,
+                                                   rme_compare_ram_regions);
+}
+
 static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
 {
     KVMState *s = KVM_STATE(current_accel());
@@ -58,6 +85,9 @@ static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
     error_setg(&rme_mig_blocker, "RME: migration is not implemented");
     migrate_add_blocker(&rme_mig_blocker, &error_fatal);
 
+    rme_guest->rom_load_notifier.notify = rme_rom_load_notify;
+    rom_add_load_notifier(&rme_guest->rom_load_notifier);
+
     /*
      * The realm activation is done last, when the VM starts, after all images
      * have been loaded and all vcpus finalized.
-- 
2.53.0


