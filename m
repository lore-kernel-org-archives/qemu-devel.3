Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F29606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=KUdTCVBE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ6bP-00061Q-Ny; Thu, 03 Dec 2026 08:12:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ6bM-000618-B3; Thu, 03 Dec 2026 08:11:56 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xZ6bI-0005GA-1z; Thu, 03 Dec 2026 08:11:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1796303499; bh=SOmICmMH/+bypACyVLn+x1nwQWEQoiN01CjgZjMoUhc=;
 h=From:To:Cc:Subject:Date;
 b=KUdTCVBE9lGZD6xr1JEz32BYuYdcRdZzC2eBZgPYKZWDcdKZIREmqT+dWLke8Zm+d
 7MwDoWV8T2qrLhw9Ct44AwUsXjYZeCXUlPlde7WTvEyI2/MWrkfIFTz3uKVeTUyECO
 eMppGstKwrQUfNoP0A9TTSlK16gxeKPdZ0TihoWxSS9+ej8tcCurr3AboGgjk6CiLu
 8I3DoLHMbf7YiK+gPnM5heBFAicgIHcKP/eHE4p+PrevTdbxeF6F27DRupKGlAA7TG
 dKdNIBTU9UIVszd6k0IwjoM3XYFshEg1lQ5nH0dYSfPmjNfesdXxWS2RAXMFJhLoan
 KvqjboK+idz8g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 811301EC608;
 Thu, 03 Dec 2026 16:11:39 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 7ACA146EE11;
 Thu, 03 Dec 2026 16:11:39 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 6FD47D373A; Thu, 03 Dec 2026 16:11:39 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, "Michael S . Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Daniel=20P=20=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [RFC PATCH] virtio: compensate for incoming migration of virtio
 queues from broken stable series
Date: Thu,  3 Dec 2026 16:11:37 +0300
Message-ID: <20261203131137.3127943-1-mjt@tls.msk.ru>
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit fbb87b0d358a "virtio-mmio: fix QUEUE_NUM_MAX" (v11.1.0)
increased queue sizes for virtio-mmio device for older machine
types to 1024.  This commit were back-ported to older stable
series (v10.0.13 and v11.0.5) incorrectly, increasing queue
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

Compile-tested only, I haven't actually tried to perform migration.
Also, this is my first change in this part of the code, so it might
be completely out of sanity.

 hw/virtio/virtio.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index c9f9e5b5116..d2583637cf0 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -3590,10 +3590,23 @@ virtio_load(VirtIODevice *vdev, QEMUFile *f, int version_id)
     for (i = 0; i < num; i++) {
         vdev->vq[i].vring.num = qemu_get_be32(f);
         if (vdev->vq[i].vring.num > vdev->vq[i].vring.num_default) {
-            error_report("VQ %d vring.num %u exceeds allocated max %u",
-                         i, vdev->vq[i].vring.num,
-                         vdev->vq[i].vring.num_default);
-            return -1;
+            /*
+             * Some older stable releases (10.0.13+, 11.0.5+) always allocated
+             * queue of size 1024 for all virtio devices, due to incorrect
+             * back-port of v11.1.0-rc1-50-ga5cff318f06c "virtio-mmio: fix
+             * QUEUE_NUM_MAX". Compensate for this by reallocating queue on
+             * load, but only for initially non-empty destination queues and
+             * only for queue of source size 1024 as used by these versions.
+             */
+            if (!vdev->vq[i].vring.num_default || vdev->vq[i].vring.num != 1024) {
+                error_report("VQ %d vring.num %u exceeds allocated max %u",
+                             i, vdev->vq[i].vring.num,
+                             vdev->vq[i].vring.num_default);
+                return -1;
+            }
+            g_free(vdev->vq[i].used_elems);
+            vdev->vq[i].used_elems = g_new0(VirtQueueElement, vdev->vq[i].vring.num);
+            vdev->vq[i].vring.num_default = vdev->vq[i].vring.num;
         }
         if (k->has_variable_vring_alignment) {
             vdev->vq[i].vring.align = qemu_get_be32(f);
-- 
2.47.3


