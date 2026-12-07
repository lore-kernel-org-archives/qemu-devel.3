Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590EB606A31C
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqE2LAen
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xafaO-0007PW-RS; Mon, 07 Dec 2026 15:45:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <seminariokevin4@gmail.com>)
 id 1xad9v-0003FU-FM
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:09:56 -0500
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <seminariokevin4@gmail.com>)
 id 1xad9t-0004nf-0J
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 13:09:54 -0500
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-4b8587b395aso2195589fac.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796666989; x=1797271789; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=r89MfV1qp3lfQPG/1COL/O/zM472QOhYAIMgk4ghEAo=;
 b=VqE2LAenAVfLA2aBHMQaHdkT267c8OvIekpV14ZXtF09m89Qa7DUGm10r15q1vAL/C
 iyuG2qeZlyGb5T+3uXq8AVcZ8k9B9pnNCUX898merWIrSvoZBpgG+mzOGetZ8ouP/MR7
 aSjF7o3106TdKPFbY4dKiS5MqDB+Jpo9jq28+jd6F0OZq9mMAIQODxiPRLCnNdt11MCG
 UTfAXlY2aJC2/j5D+pdgHhrqPG3UvoS06SvBlyQpYdQOj42RgUeboLblgnEnnKx18IvK
 hB4f+ozdhHrue1GuCS27zdOWobX/p/1oFN79cFgRXeDvCDLwEEITkkBCcjz3rxz34osM
 NMmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796666989; x=1797271789;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=r89MfV1qp3lfQPG/1COL/O/zM472QOhYAIMgk4ghEAo=;
 b=uEEAnl3Y9PdivCtQdH04teMtZwW+LP0InJlwaIy9eEPTW24bDs0G1rGsgoHvkHzFEF
 QK2mXZwK5QnpAM9n7ahqFDjcTbRxU2SOSZv8D6QCXZLbrmfPH1uBSAnkAZkQWYFDaFfX
 Ey6pHXAVMr8pIQww+YtHJs2LDu9q1FJ1QccvxlnkVp76hpvFZl6IKMgE4gAhd19h5MDz
 rGm1fJ2hnZ0HWqB+Bf3l8va/PpK8jX0w2/pJSq639LsD2O19y4ULmG2qpJ5UlcUiHiMk
 Z5JzJLwiSb6jMFdNMtvNLJCPDq9uWv9RjPe5bzKtlXSDJS8kbkSvCxUbNbeVJysyJYTC
 leWA==
X-Gm-Message-State: APuU4Z88P93GJETsi8yyRHjFYkzRF4d53hKAmVj5Cl2F9PLwGAgQbBMa
 4OHLOeUg9h7AnZh1fFcA7eR1UC2gDf8A5xZ9XL6OGATE/CnqP+6/GTlp
X-Gm-Gg: AZFdTZd1Edyx9R0PD529iJJB965dhhfdSVxxReIuABujulT6Iry4uxDcBS64RdIcB6C
 YoBe0DyDo10EEon8qX/FEPBLuaRyAqohz5jAt/Ln9e9fBIVbZAl5HJstCuqDbXSKglZr/73q1tS
 /8n6ASlUMe3gFB3uaqqOoe6Vzv0Vr0WPYP30/3xwg7ztZHeBRYdNBkz57eUZWqiV14pxctyRrjt
 3o3iFmpxXNnmn3FE9Otl0MOg3zdi5LbCjkkONuFjaaTbx2V5fCrgnP2GoUeykbecPX3rPnlZ2no
 PQ1shVrnZZ7ShSJHPhkK+fe3sMTpqMFGxP9wpr5W2eXa2fIswaHf93OGIe2j44UU4EuCiDvNbb1
 omt49XbjkB0RhSQ9DJQ13aM0Zx6/NS21SM+ZMN5vmp67BAx37soc05ytSS1EQVu5CVFSKPvgEym
 xlYwt2VJ4yYGZw79sfu1Dcg7y9WtzDjTYwj3IEhE+Srvg3jfJ65miZ1ZKIBIj793lIFCO6sIzPg
 A1vxNzR4HGwZ3MXbuCC5skjRZJbknh3PMsGRVE8n6YTSs4vasbGgve0zPZCpPmAc846UH4QBWld
 5n2aPa+cx4YHaqcbUwWOzQM3ZD07vpEgMOZ89wVreMWyR5YUdFYGpo2etOSXtSeuiA==
X-Received: by 2002:a05:6808:6710:b0:572:75e6:1cf3 with SMTP id
 5614622812f47-57f2071c154mr10088635b6e.35.1796666989238; 
 Mon, 07 Dec 2026 10:09:49 -0800 (PST)
Received: from [127.0.1.1] (ip-198-214-81-55.utguest.org. [198.214.81.55])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57f1f6fe2ecsm7624219b6e.14.2026.12.07.10.09.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:09:48 -0800 (PST)
From: Kevin Seminario <seminariokevin4@gmail.com>
Date: Mon, 07 Dec 2026 12:09:40 -0600
Subject: [PATCH] hw/virtio/vhost-user: fix notifier remapping before RCU
 unmaps address
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-vhost-user-notifier-fix-v1-1-5c9eaa7c7076@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAMAwEv1JyNqCtCPoV8aA11VxaaaoI4t8N3
 nYWZh4QykwCg3kg08XCKSo0lQG/z3Ej5FUZbG27xtYdXnuSgqdqGFPhwDoC3+hp6Z2n2bk2gNp
 HJr3/8ji97we+J0rHaQAAAA==
X-Change-ID: 20261206-vhost-user-notifier-fix-ceb93cea334f
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, vhost-user@lists.linux.dev, 
 Xueming Li <xuemingl@nvidia.com>, 
 Kevin Seminario <seminariokevin4@gmail.com>
X-Mailer: b4 0.14.3
Received-SPF: pass client-ip=2001:4860:4864:20::2a;
 envelope-from=seminariokevin4@gmail.com; helo=mail-oa1-x2a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 07 Dec 2026 15:45:22 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replacing a notifier before the RCU callback unmaps the previous
address causes QEMU to abort upon hitting assert(!n->unmap_addr) in
vhost_user_host_notifier_remove(). This is due to a notifier having
one rcu_head for unmapping its address using the RCU callback. The
callback is then run after a grace period. In replacing the notifier
during this period, the rcu_head is already queued to unmap the
pending address in unmap_addr. The code then hits the assertion since
the address in unmap_addr is still pending.

vhost_user_host_notifier_remove() allocates a VhostUserRemoveAddr
record and appends the record's RCU head to the RCU queue so that the
RCU callback unmaps the record's address and frees the record. The
RCU head of the notifier is enqueued only when the destroy parameter
is true in vhost_user_host_notifier_remove(). unmap_addr and destroy
in VhostUserHostNotifier are removed.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4858
Fixes: 0b0af4d62f70 ("vhost-user: fix VirtQ notifier cleanup")
Signed-off-by: Kevin Seminario <seminariokevin4@gmail.com>
---
Testing:
- Before the fix, the baseline had an assertion hit in 3 of 3 runs.
- The patch passed back-to-back runs, and with a 500 ms delay
between the messages the backend sent. Both tests had four success
replies (three mappings, one removal) followed by "ok 1".
- LeakSanitizer reported no leaks.
- The vhost-user-blk qtests (both basic and indirect) pass.
- Passed a stress test with 45 runs and a varying number of
notifier messages sent by the backend (3, 10, and 50) and delay
between them (0, 1, 5, 20, and 100 ms). Every run passed,
acknowledged all messages and the removal, and no assertion/abort
appeared.
- checkpatch --strict on patch reported no style issues.

Reviewed by reading:
Each object is freed once and each mapping is unmapped once. Since
ram-device regions are RAM_PREALLOC, QEMU's own teardown never
unmaps the page, so the record callback is the only unmapper.
Neither callback touches the other's object, and n->rcu is queued
only once.

Not covered:
- Only vhost-user-blk, under an ASan build, was tested.
- Destroying with a live mapping wasn't tested as the qtest ends
by killing QEMU, so vhost_user_cleanup() doesn't run for the
real notifier.

The notifier keeps no additional pending unmap-state, and a record
tracks the address that will be unmapped after the RCU grace
period. Changes are restricted to two files. I'd be happy to
adjust this design or implement a different approach given your
feedback.
---
 hw/virtio/vhost-user.c         | 45 ++++++++++++++++++++++++++----------------
 include/hw/virtio/vhost-user.h | 15 ++++++--------
 2 files changed, 34 insertions(+), 26 deletions(-)

diff --git a/hw/virtio/vhost-user.c b/hw/virtio/vhost-user.c
index 402d9603c0..aa9f59c77d 100644
--- a/hw/virtio/vhost-user.c
+++ b/hw/virtio/vhost-user.c
@@ -314,6 +314,11 @@ typedef struct VhostUserMsg {
     VhostUserPayload payload;
 } QEMU_PACKED VhostUserMsg;
 
+typedef struct VhostUserRemoveAddr {
+    struct rcu_head rcu;
+    void *addr;
+} VhostUserRemoveAddr;
+
 static VhostUserMsg m __attribute__ ((unused));
 #define VHOST_USER_HDR_SIZE (sizeof(VhostUserHeader))
 
@@ -1298,23 +1303,26 @@ static int vhost_user_set_vring_num(struct vhost_dev *dev,
     return vhost_set_vring(dev, VHOST_USER_SET_VRING_NUM, ring, false);
 }
 
-static void vhost_user_host_notifier_free(VhostUserHostNotifier *n)
+static void vhost_user_remove_addr_free(VhostUserRemoveAddr *nra)
 {
-    if (n->unmap_addr) {
-        munmap(n->unmap_addr, qemu_real_host_page_size());
-        n->unmap_addr = NULL;
-    }
-    if (n->destroy) {
-        memory_region_transaction_begin();
-        object_unparent(OBJECT(&n->mr));
-        memory_region_transaction_commit();
-        g_free(n);
-    }
+    munmap(nra->addr, qemu_real_host_page_size());
+    g_free(nra);
+}
+
+static void vhost_user_host_notifier_destroy(VhostUserHostNotifier *n)
+{
+    memory_region_transaction_begin();
+    object_unparent(OBJECT(&n->mr));
+    memory_region_transaction_commit();
+    g_free(n);
 }
 
 /*
- * clean-up function for notifier, will finally free the structure
- * under rcu.
+ * Clean-up function for a notifier. A live mapping is removed and
+ * the address is stored in a record to be unmapped by RCU. An RCU
+ * callback destroys and frees the notifier struct and its memory
+ * region after the RCU grace period and when the destroy parameter
+ * is true.
  */
 static void vhost_user_host_notifier_remove(VhostUserHostNotifier *n,
                                             VirtIODevice *vdev, bool destroy)
@@ -1328,17 +1336,20 @@ static void vhost_user_host_notifier_remove(VhostUserHostNotifier *n,
     }
 
     if (n->addr) {
+        VhostUserRemoveAddr *n_rem_addr = g_new0(VhostUserRemoveAddr, 1);
         if (vdev) {
             memory_region_transaction_begin();
             virtio_queue_set_host_notifier_mr(vdev, n->idx, &n->mr, false);
             memory_region_transaction_commit();
         }
-        assert(!n->unmap_addr);
-        n->unmap_addr = n->addr;
+        n_rem_addr->addr = n->addr;
         n->addr = NULL;
+        call_rcu(n_rem_addr, vhost_user_remove_addr_free, rcu);
+    }
+
+    if (destroy) {
+        call_rcu(n, vhost_user_host_notifier_destroy, rcu);
     }
-    n->destroy = destroy;
-    call_rcu(n, vhost_user_host_notifier_free, rcu);
 }
 
 static int vhost_user_set_vring_base(struct vhost_dev *dev,
diff --git a/include/hw/virtio/vhost-user.h b/include/hw/virtio/vhost-user.h
index 78b4fba27f..b202e60544 100644
--- a/include/hw/virtio/vhost-user.h
+++ b/include/hw/virtio/vhost-user.h
@@ -42,24 +42,21 @@ enum VhostUserProtocolFeature {
 
 /**
  * VhostUserHostNotifier - notifier information for one queue
- * @rcu: rcu_head for cleanup
+ * @rcu: rcu_head for freeing the notifier only on destroy
  * @mr: memory region of notifier
  * @addr: current mapped address
- * @unmap_addr: address to be un-mapped
- * @idx: virtioqueue index
+ * @idx: virtqueue index
  *
- * The VhostUserHostNotifier entries are re-used. When an old mapping
- * is to be released it is moved to @unmap_addr and @addr is replaced.
- * Once the RCU process has completed the unmap @unmap_addr is
- * cleared.
+ * VhostUserHostNotifier entries are reused when a notifier's
+ * mapping is retired without waiting for the RCU grace period.
+ * A record is created to store the old address that is waiting
+ * for the RCU callback to run after the RCU grace period.
  */
 typedef struct VhostUserHostNotifier {
     struct rcu_head rcu;
     MemoryRegion mr;
     void *addr;
-    void *unmap_addr;
     int idx;
-    bool destroy;
 } VhostUserHostNotifier;
 
 /**

---
base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
change-id: 20261206-vhost-user-notifier-fix-ceb93cea334f

Best regards,
-- 
Kevin Seminario <seminariokevin4@gmail.com>


