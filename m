Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98AF606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g2TvcgCS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe3tB-0007Xg-2c; Thu, 17 Dec 2026 00:18:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3U2QjawsKCgo2y41k5zkxnkqyyqvo.myw0ow4-no5ovxyxqx4.y1q@flex--souravpanda.bounces.google.com>)
 id 1xe344-0001iN-04
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 23:26:00 -0500
Received: from mail-oa1-x47.google.com ([2001:4860:4864:20::47])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3U2QjawsKCgo2y41k5zkxnkqyyqvo.myw0ow4-no5ovxyxqx4.y1q@flex--souravpanda.bounces.google.com>)
 id 1xe342-00012O-6Q
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 23:25:59 -0500
Received: by mail-oa1-x47.google.com with SMTP id
 586e51a60fabf-47d75bcf3ebso311410fac.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 20:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797481555; x=1798086355; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s0oW+4AmkovoNO5nxiVapOhi7fGUGSwyom4/BuauIpo=;
 b=g2TvcgCSR1fEMMom4gxNRGwq+fif4uAUyi4qm3Hjd/E+BhFuwYCICGqO1mTj+v5nwN
 44BQ8ozlgZjBBmA5kI4N4r9FkZkI4y83OgPJNbO03Ep2LHmVioNiwhCc73t+6CY2PO/H
 /XsSuSQxNoabZdAhUGZBGsI4P0eune9TnGKgykgGHY9IF3nQCVThTJVVALTA6CGsCXyb
 zA5DNsp64lYsS5ky62/2zzatOHJ68iNqYtvzBUlMIP4GXIqH2dGAU9K1S9tZpWvEfANb
 Ml7oLosR6Up+ZOTENERLtrKQiJIqnlfuqfO76pCwBClQXVXNe3vuxOmY7YAd/rXyrTH0
 8m6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797481555; x=1798086355;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s0oW+4AmkovoNO5nxiVapOhi7fGUGSwyom4/BuauIpo=;
 b=mXfy6KErWjj0vFJGt+CV3h9x/r19fnDfFYiODwg779zmYOumPpY2o9MJSH1LaMsywJ
 jyXFNkA1hCN9tpOsMl4teBXsPbLMku7CanzgAbhfCPfIb69fMt/pW8pIt/UIC3ttcnM2
 SUWK0uLe++uyGHafs6SUFtgBwcF5F/pUsl8IQD7mvJvrYfbh20JFgn9GrYJcHjqKQ/iE
 wt0m2b+W7nt4PjXHVw4q+997fo4ARwA+7t3nXX5VrZzuCa8HgbIIlmDAJgy18YzT09DW
 dc+9xaE6QjOG8997UESlhja3ytp0FzSdfghd9MKMgNrVbt0VsmFqJJdKjeEc32hoiYx9
 0fsw==
X-Gm-Message-State: AB4q+uFYGEzevcmnkqhbIx/BSPZPQOgBFBywjikEWBhgJBS+yVS86Pm0
 c2DHGTG7hHmQgPWpX5Z07TAyeDvzyxH6PERGxY1l8/4QL3gp8Q8uS/9s2+9wV3qQyVgx+OyHu6X
 qp1xj2iigLOoGwyZ9AzTKL3D1YVH7bALBDlQgbKw9II2Qbm+QnVE75jcL5l9PHNDzg9DpgzaBpC
 gdfseBckL8NMKw/XI/zYddvBnJTMYaA5CcywI5whRBldo0T6TfKdnyEqw0svJnZw==
X-Received: from oigq13-n2.prod.google.com
 ([2002:a05:6808:890d:20b0:543:3025:5ff4])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f23:b0:572:e0b1:18f4 with SMTP id
 5614622812f47-58272978861mr385840b6e.20.1797481555187; 
 Wed, 16 Dec 2026 20:25:55 -0800 (PST)
Date: Thu, 17 Dec 2026 04:25:50 +0000
In-Reply-To: <20261217042552.1929711-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217042552.1929711-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217042552.1929711-2-souravpanda@google.com>
Subject: [RFC PATCH 1/3] standard-headers: virtio_pmem: add
 VIRTIO_PMEM_F_DISCARD definitions
From: Sourav Panda <souravpanda@google.com>
To: qemu-devel@nongnu.org
Cc: mst@redhat.com, pankaj.gupta.linux@gmail.com, david@kernel.org, 
 cohuck@redhat.com, pbonzini@redhat.com, pierrick.bouvier@oss.qualcomm.com, 
 souravpanda@google.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:4860:4864:20::47;
 envelope-from=3U2QjawsKCgo2y41k5zkxnkqyyqvo.myw0ow4-no5ovxyxqx4.y1q@flex--souravpanda.bounces.google.com;
 helo=mail-oa1-x47.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:18:41 -0500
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the feature bit, config fields, request and status definitions for
VIRTIO_PMEM_F_DISCARD.  They are not in Linux yet.  The file is the
header from the kernel series below, run through the kernel's
headers_install.sh and the conversion rules of cp_portable() in
scripts/update-linux-headers.sh.

Kernel series:
https://lore.kernel.org/linux-mm/20261214030448.2826328-1-souravpanda@google.com/
Specification change:
https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com/

AI-used-for: code
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 include/standard-headers/linux/virtio_pmem.h | 49 +++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/include/standard-headers/linux/virtio_pmem.h b/include/standard-headers/linux/virtio_pmem.h
index 1a2576d..826dfd0 100644
--- a/include/standard-headers/linux/virtio_pmem.h
+++ b/include/standard-headers/linux/virtio_pmem.h
@@ -17,6 +17,11 @@
 /* Feature bits */
 /* guest physical address range will be indicated as shared memory region 0 */
 #define VIRTIO_PMEM_F_SHMEM_REGION 0
+/*
+ * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the host
+ * to release the backing store of ranges of the pmem region.
+ */
+#define VIRTIO_PMEM_F_DISCARD 1
 
 /* shmid of the shared memory region corresponding to the pmem */
 #define VIRTIO_PMEM_SHMEM_REGION_ID 0
@@ -24,12 +29,29 @@
 struct virtio_pmem_config {
 	uint64_t start;
 	uint64_t size;
+	/*
+	 * Only present when VIRTIO_PMEM_F_DISCARD is offered:
+	 * @discard_granularity: power-of-2 byte alignment (>= PAGE_SIZE) for
+	 *   discard extent offsets and lengths.
+	 * @max_discard_extents: maximum number of extents per discard request,
+	 *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
+	 */
+	uint64_t discard_granularity;
+	uint32_t max_discard_extents;
+	uint32_t reserved;
 };
 
 #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
+#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
+
+/* Host return status (struct virtio_pmem_resp.ret) */
+#define VIRTIO_PMEM_RESP_TYPE_OK	0
+#define VIRTIO_PMEM_RESP_TYPE_EIO	1
+#define VIRTIO_PMEM_RESP_TYPE_EINVAL	2
+#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP	3
 
 struct virtio_pmem_resp {
-	/* Host return status corresponding to flush request */
+	/* Host return status corresponding to the request */
 	uint32_t ret;
 };
 
@@ -38,4 +60,29 @@ struct virtio_pmem_req {
 	uint32_t type;
 };
 
+struct virtio_pmem_discard_extent {
+	/* byte offset relative to the start of the pmem region */
+	uint64_t offset;
+	/* number of bytes, non-zero */
+	uint64_t len;
+};
+
+/*
+ * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
+ * multiples of virtio_pmem_config.discard_granularity, and @count must be
+ * in 1..virtio_pmem_config.max_discard_extents.  The device validates every
+ * extent before releasing any backing store (e.g. fallocate(FALLOC_FL_PUNCH_HOLE)
+ * on the host file) and only completes the request once all extents have
+ * been released; subsequent guest reads of the ranges return zeroes.
+ */
+struct virtio_pmem_discard_req {
+	/* VIRTIO_PMEM_REQ_TYPE_DISCARD */
+	uint32_t type;
+	/* reserved, must be zero */
+	uint16_t flags;
+	/* number of valid entries in @extents */
+	uint16_t count;
+	struct virtio_pmem_discard_extent extents[];
+};
+
 #endif
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


