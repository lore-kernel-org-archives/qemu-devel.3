Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC63606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Rs5tOVHZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO6j-0005n0-32; Wed, 09 Dec 2026 15:17:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5o-0005Gf-5P
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:48 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5m-0001i3-68
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:16:47 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f0918f9e6cso6488565ad.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847404; x=1797452204; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
 b=Rs5tOVHZc0yp8K2YcmHsDfd2hfFOQqTSnKefwmX92J5gcEe6tYtoJajzqzYkMro6se
 ny6iCl+OtYkTHB1pMTK+D2pg+8wSM9Ejl+VCFn7+ZlA6Nobf2s8SxzOFho/1VYJT6Cjw
 rc1kILS1LnfBzm90W4Rz7y3u5830jPGBcMhBZYqA4LGNdDlWsc0Wqd9q/gMQdzlUovaZ
 tfh0pCebQEQ/jFYjhVcOBFwFBTFyCj0nk2MTVQGTDwBcXq+roYUybjBmS2abYDL31E7o
 f1RbmYqsnPyXv4egv56A4UL9kFMsSIaCXsCGYoR64sg44g15IszEPgWy9HcZ+XKkbXg2
 ytLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847404; x=1797452204;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=btUbetnuXJs/xXAN/qzDAKN55zdtCIUFJdsrBrK8sZE=;
 b=R2GpS5+cTDHOA4ljEFHXM4cudfa/+CvHpq2iPqqEVG8r+lL0kpNuNtwWS8LmlLA9lZ
 uHn3S3TgMTH8b1c8yDLcRvJNo4p3WXaJKCtBlmADLHY4bdBor5upEbsvy71RiStFodTp
 3xYjoPjbNEd9cKi7HtmKXJq7gdLj2TGK2H9zfx+uBeQsfnIFCbg+CJpTv6cpnWzyAc6J
 mDMu4lLPzglpaWFFaJaWhvhXZj6Y2jS1Wv4zv60vd7tj6tZsjTrRzUP5mR5ix9yhzuej
 +5S7KizBOTGlmj0TomjdD/GTpnL8/FhzR3Qtg60Pnne0q7HWfnaeV+QoXPUquIAPkI6E
 1yqQ==
X-Gm-Message-State: AB4q+uHvosRsDRiBxZrmLeJ/kK43ngiNt5/RyRlLRreeprEscVM4ICmR
 WpEEaKrgSSdt7SMF8Z1OGwdVSWcjCtyXdejuct5KzQ9WI71B/bkHQ8ste6oeFuSQKGqitSlnEe+
 xRakZ
X-Gm-Gg: AZFdTZeoCRz+1sfESVmFSIfsVi3b0UJleXkS5WE8Zk3LOIu0pgtzUiMPUKE20Cokt1N
 PSauleWkM45JPcGiV2qbDdKoh1+LU56nKmRcBep98dIgtvdmhPllYFoIpgm7sIyGAX3bYTeScjW
 QqpVaTAjOXZ6i8rk5fuZeXyOHjqfY0oncIZUFFaBSCpA5Y4oBK2mZvIXWoGafBKs6jSqaPGUCdC
 44vDTruwtFuA7X5Dt4sXcpPHR+oSqqft7+zOBYYitmy0YPfKC96I56Ct97AwcF3kTLSWXAjdHmp
 tdxq8hJcW601GbxPo3/gWEIxkSCc/2u1AbasVsYnazLQeTH5XPwf9Cz7Wy00Bht5Nlzsdm5m5Yx
 9cmcrNXI3dJ/A0kQKygIsMAGO22JhqXuSsZ0oxo1d+xiy6Fc4uflUqiqMkaKxdjKu93RnRBrwQO
 Q7M+ILFprzX8irYHc/jvEM8DZ3J4v58+St0a7ldcnGhaIf/LGCl1SOMBeM8rhWmv/UWJREbTe9t
 7J/Yfy2oCKMrqxlJQh0vK4kPFdjm75FcpIXHcX9s+S/BuHPhuszIwS0VG6Digz9GHq0Es28MGbg
 B1MuQ390hZqrTLSjYGrvTASU9RwwmMEk806iqG0llpJ2yj+QmHJuqYU=
X-Received: by 2002:a17:902:f650:b0:2e8:4f3f:60dd with SMTP id
 d9443c01a7336-2f42c5389c2mr33021435ad.37.1796847404479; 
 Wed, 09 Dec 2026 12:16:44 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:44 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 10/24] target/arm/kvm-rme: Populate Realm with runtime
 images
Date: Wed,  9 Dec 2026 14:16:13 -0600
Message-ID: <20261209201627.358877-11-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x631.google.com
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

Once the Realm descriptor has been created, tell KVM to transfer runtime
images (kernel, DT, and rootfs) from guest memory to Realm memory.

This patch was originally authored by Jean-Philippe Brucker
<jean-philippe@linaro.org> and updated to account for guest-memfd
convert-in-place by Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>.
It was later completely refactored by the current author.

Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm-rme.c | 166 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index ca90bf5af890..0996cddf0849 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -15,6 +15,7 @@
 #include "migration/blocker.h"
 #include "qapi/error.h"
 #include "qemu/error-report.h"
+#include "qemu/memalign.h"
 #include "qom/object_interfaces.h"
 #include "system/confidential-guest-support.h"
 #include "system/kvm.h"
@@ -29,18 +30,182 @@ struct RmeGuest {
     GSList *ram_regions;
 };
 
+typedef struct RmeAlignedSlab {
+    hwaddr aligned_start, aligned_end;
+    hwaddr end;
+    GList *region_list;
+} RmeAlignedSlab;
+
 OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
                                           CONFIDENTIAL_GUEST_SUPPORT,
                                           { TYPE_USER_CREATABLE }, { })
 
 static RmeGuest *rme_guest;
 
+static void rme_populate_slab(gpointer data, gpointer err)
+{
+    RmeAlignedSlab *slab = data;
+    hwaddr aligned_start = slab->aligned_start;
+    hwaddr aligned_end = slab->aligned_end;
+    unsigned long page_size = qemu_real_host_page_size();
+    size_t aligned_size = aligned_end - aligned_start;
+    struct kvm_arm_rmi_populate populate_args;
+    GList *list = slab->region_list;
+    Error **errp = err;
+    void *buffer;
+    int ret;
+
+    if (*errp) {
+        goto out;
+    }
+
+    ret = kvm_set_memory_attributes_private(aligned_start, aligned_size);
+    if (ret) {
+        error_setg_errno(errp, -ret, "RME: failed to configure initial"
+                         "private guest memory");
+        goto out;
+    }
+
+    /* Allocate page-aligned memory */
+    buffer = qemu_memalign(page_size, aligned_size);
+    if (!buffer) {
+        goto out;
+    }
+
+    memset(buffer, 0, aligned_size);
+
+    for (GList *elem = g_list_first(list); elem; elem = g_list_next(elem)) {
+        RomLoaderNotifyData *region = elem->data;
+        hwaddr offset = region->addr - aligned_start;
+        memcpy(buffer + offset, region->data, region->len);
+    }
+
+    populate_args = (struct kvm_arm_rmi_populate) {
+        .base = aligned_start,
+        .size = aligned_size,
+        .source_uaddr = (uintptr_t)buffer,
+        .flags = KVM_ARM_RMI_POPULATE_FLAGS_MEASURE,
+    };
+
+    while (populate_args.size > 0) {
+        ret = kvm_vm_ioctl(kvm_state, KVM_ARM_RMI_POPULATE, &populate_args, 0);
+        if (ret) {
+            error_setg_errno(errp, -ret,
+                "failed to populate realm [0x%"HWADDR_PRIx", 0x%"HWADDR_PRIx")",
+                aligned_start, aligned_end);
+            break;
+        }
+    }
+
+    qemu_vfree(buffer);
+out:
+    g_list_free_full(g_steal_pointer(&slab->region_list), g_free);
+}
+
+static RmeAlignedSlab *
+rme_init_aligned_slab(RomLoaderNotifyData *region)
+{
+    RmeAlignedSlab *slab = g_malloc0(sizeof(RmeAlignedSlab));
+    unsigned long page_size = qemu_real_host_page_size();
+    hwaddr base = region->addr;
+    hwaddr size = region->len;
+
+    slab->aligned_start = QEMU_ALIGN_DOWN(base, page_size);
+    slab->aligned_end = QEMU_ALIGN_UP(base + size, page_size);
+    slab->end = base + size;
+
+    slab->region_list = g_list_append(slab->region_list, region);
+
+    return slab;
+}
+
+static void rme_insert_in_aligned_slab(RmeAlignedSlab *slab,
+                                       RomLoaderNotifyData *region)
+{
+    slab->end = region->addr + region->len;
+    slab->region_list = g_list_append(slab->region_list, region);
+}
+
+static GList *rme_swizzle_memory_regions(void)
+{
+    GSList *tmp, *node = g_steal_pointer(&rme_guest->ram_regions);
+    GList *slab_list = NULL;
+    RomLoaderNotifyData *region;
+    RmeAlignedSlab *slab;
+
+    /* Memory regions, i.e @node, appear in ascending order */
+    while (node) {
+        region = (RomLoaderNotifyData *)node->data;
+        tmp = node;
+        node = g_slist_remove_link(node, tmp);
+        g_slist_free(tmp);
+
+        /*
+         * The slab list is empty, so simply create a slab based on the first
+         * entry we got from @rme_guest->ram_regions.  Since ->ram_regions are
+         * sorted, we are guaranteed to start with the lowest region.
+         */
+        if (!slab_list) {
+            slab = rme_init_aligned_slab(region);
+            slab_list = g_list_append(slab_list, slab);
+            continue;
+        }
+
+        /*
+         * Slabs and ->ram_regions are sorted, so we know the last slab in the
+         * list is always the current one.
+         */
+        slab = g_list_last(slab_list)->data;
+
+        /*
+         * TODO: Add support for memory region that straddle two pages if we
+         * think it is important.  Doing so may lead to large memory areas that
+         * may not be accommodated easily by qemu_memalign() in
+         * rme_populate_slab().
+         */
+        if (region->addr < slab->aligned_end &&
+            region->addr + region->len > slab->aligned_end) {
+            error_report("Memory region [0x%"HWADDR_PRIx", 0x%lx]"
+                         "straddles two pages",
+                         region->addr, region->len);
+            g_free(region);
+            continue;
+        }
+
+        /* Add the memory region in the current slab if it fits */
+        if (region->addr >= slab->end &&
+            region->addr + region->len <= slab->aligned_end) {
+            rme_insert_in_aligned_slab(slab, region);
+            continue;
+        }
+
+        /*
+         * Allocate a new page aligned slab if the region can't be fitted
+         * in the current slab.
+         */
+        slab = rme_init_aligned_slab(region);
+        slab_list = g_list_append(slab_list, slab);
+    }
+
+    return slab_list;
+}
+
 static void rme_vm_state_change(void *opaque, bool running, RunState state)
 {
+    Error *errp = NULL;
+    GList *slab_list;
+
     if (!running) {
         return;
     }
 
+    slab_list = rme_swizzle_memory_regions();
+    g_list_foreach(slab_list, rme_populate_slab, &errp);
+    g_list_free_full(slab_list, g_free);
+    if (errp) {
+        return;
+    }
+
     kvm_mark_guest_state_protected();
 }
 
@@ -55,6 +220,7 @@ static gint rme_compare_ram_regions(gconstpointer a, gconstpointer b)
 
 static void rme_rom_load_notify(Notifier *notifier, void *data)
 {
+    /* Each memory region is free'ed in rme_populate_slab() */
     RomLoaderNotifyData *region = g_memdup2(data,
                                             sizeof(struct RomLoaderNotifyData));
 
-- 
2.53.0


