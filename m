Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDC5606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 06:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=SzYXR+Y/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZjcp-0002eH-K8; Sat, 05 Dec 2026 01:52:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZjcl-0002e0-4H; Sat, 05 Dec 2026 01:51:59 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZjci-00070e-Hx; Sat, 05 Dec 2026 01:51:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796453511; bh=U+mdcJILSKLFbil/mb7Pw+xaa6sqhaq32CHJYnfE8XU=;
 h=From:To:Cc:Subject:Date;
 b=SzYXR+Y/7c2AaCHaYxr33igtU64BGUMJXZI+2QRmmDQRCvHbaDpUWfnBVnMz9iR3S
 ZEBtQpB6MaqLDx7TO/PV4NjEr44UlOsEYfwrVTkiA+8Ty5VodcbTB6FE+hQ+HexOm7
 Kh+HhVdC3mf+Wcz/x5DYoGNgeYU5xB8JJox0suhrkh2OBJT2b7gkfNLZM1CqRm+YeT
 EF8ywLZ8ysmGt5/P2rSh7ONb1HRow3rFH2eczS2nBv2j1nwXAZYQ35QH1OApT+IPSH
 l0OrCZpslFmPu0GzhJRKwrlpxlHAagpF6QacbqhFoxBx+Q3yHT6k/KH+KESVxVqKhU
 631UZIEb0O/Tw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B2BE51ECC05;
 Sat, 05 Dec 2026 09:51:51 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A1635471085;
 Sat, 05 Dec 2026 09:51:51 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 933E1D7B03; Sat, 05 Dec 2026 09:51:51 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, "Michael S . Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [RFC PATCH v2] virtio: compensate for incoming migration of virtio
 queues from broken stable series
Date: Sat,  5 Dec 2026 09:51:47 +0300
Message-ID: <20261205065147.335086-1-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit a5cff318f06c "virtio-mmio: fix QUEUE_NUM_MAX" (v11.1.0)
increased queue sizes for virtio-mmio device for older machine
types to 1024.  This commit were back-ported to older stable
series (v10.0.13 and v11.0.4) incorrectly, increasing queue
sizes not just for virtio-mmio but for all virtio devices.
The result is that for non-mmio virtio devices with queues,
migration from these broken versions to curren fails, since
the destination expects smaller queue than 1024.

Instead of making queue size tied to type of device and
machine version, we can reallocate the queue at the load
time to match the source.  This way, there's no need to
have fbb87b0d358a to compensate for the original bug either,
as the queues will be adjusted on load.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5042
Cc: qemu-stable@nongnu.org
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
---
v2: add x-cve-2026-50626-workaround bool property to VirtIODevice
    (true for machines <11.1) to cap machine versions to use this
    workaround for.

Only compile-tested.  And I still don't understand this machinery
enough to decide if this is the right approach or not.  Michael
and Dan expressed dislikes of this approach, and I don't understand
why, - to me it feels like it's a simple enough change which makes
migration from broken machines Just Work.

 hw/core/machine.c          |  1 +
 hw/virtio/virtio.c         | 31 +++++++++++++++++++++++++++----
 include/hw/virtio/virtio.h |  5 +++++
 3 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/hw/core/machine.c b/hw/core/machine.c
index 8342a3bb94c..e69062dd588 100644
--- a/hw/core/machine.c
+++ b/hw/core/machine.c
@@ -64,6 +64,7 @@ GlobalProperty hw_compat_11_0[] = {
     { "usb-ccid", "x-pin-support", "on" },
     { "usb-ccid", "x-t1-support", "off" },
     { "usb-ccid", "x-migrate-pending-answers", "off" },
+    { TYPE_VIRTIO_DEVICE, "x-cve-2026-50626-workaround", "on" },
 };
 const size_t hw_compat_11_0_len = G_N_ELEMENTS(hw_compat_11_0);
 
diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index c9f9e5b5116..a70d15ae2ed 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -3590,10 +3590,31 @@ virtio_load(VirtIODevice *vdev, QEMUFile *f, int version_id)
     for (i = 0; i < num; i++) {
         vdev->vq[i].vring.num = qemu_get_be32(f);
         if (vdev->vq[i].vring.num > vdev->vq[i].vring.num_default) {
-            error_report("VQ %d vring.num %u exceeds allocated max %u",
-                         i, vdev->vq[i].vring.num,
-                         vdev->vq[i].vring.num_default);
-            return -1;
+            /*
+             * In qemu versions prior to 11.1, virtio-mmio reported all queues
+             * to be of size 1024, no matter the size specified by guest, so
+             * it leads to OOB access when migrating to more recent versions
+             * (CVE-2026-50626).  11.1 introduced a workaround (a5cff318f06c)
+             * to always allocate queue of size 1024 for virtio-mmio device for
+             * older machines.  However, a back-port of this change to 10.0.13
+             * and 11.0.4 was wrong, resulted in queues for all virtio devices
+             * to be allocated of that size, which results in failed migration.
+             * from these bad stable versions to 11.1 and up.  Compensate for
+             * both problems by allowing reallocating queues on load for older
+             * machines.
+             */
+            if (!vdev->cve_2026_50626_workaround ||
+                !vdev->vq[i].vring.num_default ||
+                vdev->vq[i].vring.num > VIRTQUEUE_MAX_SIZE) {
+                error_report("VQ %d vring.num %u exceeds allocated max %u",
+                             i, vdev->vq[i].vring.num,
+                             vdev->vq[i].vring.num_default);
+                return -1;
+            }
+            g_free(vdev->vq[i].used_elems);
+            vdev->vq[i].used_elems = g_new0(VirtQueueElement,
+                                            vdev->vq[i].vring.num);
+            vdev->vq[i].vring.num_default = vdev->vq[i].vring.num;
         }
         if (k->has_variable_vring_alignment) {
             vdev->vq[i].vring.align = qemu_get_be32(f);
@@ -4352,6 +4373,8 @@ static const Property virtio_properties[] = {
     DEFINE_PROP_BOOL("use-disabled-flag", VirtIODevice, use_disabled_flag, true),
     DEFINE_PROP_BOOL("x-disable-legacy-check", VirtIODevice,
                      disable_legacy_check, false),
+    DEFINE_PROP_BOOL("x-cve-2026-50626-workaround", VirtIODevice,
+                     cve_2026_50626_workaround, false),
 };
 
 static int virtio_device_start_ioeventfd_impl(VirtIODevice *vdev)
diff --git a/include/hw/virtio/virtio.h b/include/hw/virtio/virtio.h
index 27c5fe3a6b4..28c9da11db1 100644
--- a/include/hw/virtio/virtio.h
+++ b/include/hw/virtio/virtio.h
@@ -210,6 +210,11 @@ struct VirtIODevice
     bool device_iotlb_enabled;
     /* Shared memory region for mappings. */
     QSIMPLEQ_HEAD(, VirtioSharedMemory) shmem_list;
+    /**
+     * @cve_2026_50626_workaround: when loading virtio devices for
+     * machines <11.1, allow to resize virtio queues
+     */
+    bool cve_2026_50626_workaround;
 };
 
 struct VirtioDeviceClass {
-- 
2.47.3


