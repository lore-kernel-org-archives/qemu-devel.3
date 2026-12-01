Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F6A606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bMkGVJrg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPVX-0004Vm-Lx; Tue, 01 Dec 2026 10:11:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <3euMOawoKCts9E7KDVR7KIDLLDIB.9LJNBJR-ABSBIKLKDKR.LOD@flex--changyuanl.bounces.google.com>)
 id 1xYPVS-0004VN-Fq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:10:59 -0500
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from
 <3euMOawoKCts9E7KDVR7KIDLLDIB.9LJNBJR-ABSBIKLKDKR.LOD@flex--changyuanl.bounces.google.com>)
 id 1xYPVQ-0001U0-5B
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:10:58 -0500
Received: by mail-dy1-x1348.google.com with SMTP id
 5a478bee46e88-386a65fca25so11447796eec.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796137851; x=1796742651; darn=nongnu.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a28Z/lvXYUKWgM63u+5T1CrWj4iotzdAGJkGOYXlGWA=;
 b=bMkGVJrgYGNoBSF/B/E5sEvZLeU2BFDqPvzA2lLJYDpmxm+E+yTQZjeFb9DHlPZaMX
 MqNLBTvT3DBj6MqCNRhEQhLzXTAnObjeTvUt8IrFsD2gZ16yC3FRs62LVhUAHi5PrMnj
 zwsLFj+l89+ZER27JDvCJQFlsBqYHYwGampyMM22WpcgiUAHgvF1IFk7kOM5Wqg8nwhZ
 mIhM5pihlK9M3UH3K9PcbyRTgRXdzp4+Xkep1PTMLgacrnyMBineyWTbo3+WZ/8UQXT/
 Tn/XMBXq9CEJSd9brbAimt3mC2RHoq9hxB25tbkH8/F36ej3N0aux/0QghDgGI6GZf2S
 ljgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137851; x=1796742651;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a28Z/lvXYUKWgM63u+5T1CrWj4iotzdAGJkGOYXlGWA=;
 b=ArJeMUWwlNtbxVpqjeqp2tORdtDdgPScWxaL174Rs5TYNLFz3SScKZCBz3BlgqQKGw
 85ccGoXx8ifZhWkK412ZxyT/5yC9KY02upr70Cbx7v4ngcenlZigeyhqE9Iv+y7dfbxk
 RZoQAxIdhP0yQrioglZyC90HRtRzF9UQTyCjCEaBG82CgpTLRXw8ZGy+/aK+Wpy2QlC7
 qi+1itdOF3VL7k0ZZR1J8gyeyZGMVYPjhHyyajsCZDd5o0RlY2VFwmEjAS3P2odqmGfv
 zEH/iX2GM0dy1R5nmxXypdPziSp+KFXzM+A0PRdNglulf+XwNDXAHRyMg5J67WFf8W+M
 rAnA==
X-Forwarded-Encrypted: i=1;
 AL+hErF23p/pahuRaGE+ndU9ag4mtaRvuxQK/I8DvgMsJqa1Pc8JmzSFyrRmPnuboGSKQ1XjMH3SQn+IwDIc@nongnu.org
X-Gm-Message-State: APuU4Z9OmdN6Kf+6oqsCJg0HWXVp0qc+6oenmUJLAhTnScmadpJAB5ss
 HiT7wPXFFqni9mUhspSkiKPzeeVSzUHgjicw2pVH2JnEFFHQJQ1/J++hxKQVYtcnCQf2bn9hfb+
 bU2MGpFdswEHgXoZcMpkR8w==
X-Received: from dlgx13-n2.prod.google.com
 ([2002:a05:701a:cccd:20b0:1b5:26be:e863])
 (user=changyuanl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:1585:b0:147:8a40:cdf3 with SMTP id
 a92af1059eb24-1b5568f00a6mr34649433c88.24.1796137850616; 
 Tue, 01 Dec 2026 07:10:50 -0800 (PST)
Date: Tue,  1 Dec 2026 07:10:24 -0800
In-Reply-To: <aw6rCnYaXneeFjaX@sgarzare-redhat>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201151024.544854-1-changyuanl@google.com>
Subject: [PATCH v2] libvhost-user: honor the offset of VHOST_USER_GET_CONFIG
From: Changyuan Lyu <changyuanl@google.com>
To: sgarzare@redhat.com
Cc: changyuanl@google.com, mst@redhat.com, qemu-devel@nongnu.org, 
 vhost-user@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::1348;
 envelope-from=3euMOawoKCts9E7KDVR7KIDLLDIB.9LJNBJR-ABSBIKLKDKR.LOD@flex--changyuanl.bounces.google.com;
 helo=mail-dy1-x1348.google.com
X-Spam_score_int: -95
X-Spam_score: -9.6
X-Spam_bar: ---------
X-Spam_report: (-9.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 USER_IN_DEF_DKIM_WL=-7.5 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
carries an offset into the config space of the virtio device, an access
size in bytes, and a byte array of that size with the contents of the
config space (see "Virtio device config space" in
docs/interop/vhost-user.rst). So a front-end may read any part of the
config space.

vu_get_config() hands the payload buffer and the size of the request to
the get_config() callback of the device, and ignores the offset. The
callback takes no offset and fills in the config space from its start,
so the reply always carries the first bytes of the config space,
whatever offset the front-end asked for.

QEMU does not notice, because it always reads the whole config space
from offset 0. A front-end that forwards each config space access of
the guest driver gets wrong data for every access at a non-zero offset.
For example, with a vhost-user-blk export of qemu-storage-daemon, a
Linux guest gets the low bytes of the capacity in place of num_queues
and fails to probe the device:

  virtio_blk virtio0: MQ advertised but zero queues reported
  virtio_blk virtio0: probe with driver virtio_blk failed with error -22

Ask the callback for the config space up to the end of the requested
range, and move the range to the start of the reply. This keeps the
callback as it is, so no device has to change. Reply with an error, a
zero-length payload as the specification says, if the range does not
fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
length beyond the end of their config space.

Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config space messages")
Signed-off-by: Changyuan Lyu <changyuanl@google.com>
---
Changes in v2:
- Separate the get_config callback check from the offset/size bounds check
  and unify the error path with goto err (Stefano).
---
 subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
 subprojects/libvhost-user/libvhost-user.h |  2 +-
 2 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
index 52817cc733..e42bfa6c2d 100644
--- a/subprojects/libvhost-user/libvhost-user.c
+++ b/subprojects/libvhost-user/libvhost-user.c
@@ -1902,19 +1902,40 @@ vu_set_backend_req_fd(VuDev *dev, VhostUserMsg *vmsg)
 static bool
 vu_get_config(VuDev *dev, VhostUserMsg *vmsg)
 {
-    int ret = -1;
+    uint32_t offset = vmsg->payload.config.offset;
+    uint32_t size = vmsg->payload.config.size;
+    uint8_t *region = vmsg->payload.config.region;
+    int ret;
+
+    if (!dev->iface->get_config) {
+        goto err;
+    }
 
-    if (dev->iface->get_config) {
-        ret = dev->iface->get_config(dev, vmsg->payload.config.region,
-                                     vmsg->payload.config.size);
+    if (offset > VHOST_USER_MAX_CONFIG_SIZE ||
+        size > VHOST_USER_MAX_CONFIG_SIZE - offset) {
+        goto err;
     }
 
+    /*
+     * The get_config() callback takes no offset and fills in the config
+     * space from its start. So get everything up to the end of the
+     * requested range, and move the range to the start of the reply.
+     */
+    ret = dev->iface->get_config(dev, region, offset + size);
     if (ret) {
-        /* resize to zero to indicate an error to frontend */
-        vmsg->size = 0;
+        goto err;
+    }
+
+    if (offset > 0) {
+        memmove(region, region + offset, size);
     }
 
     return true;
+
+err:
+    /* resize to zero to indicate an error to frontend */
+    vmsg->size = 0;
+    return true;
 }
 
 static bool
diff --git a/subprojects/libvhost-user/libvhost-user.h b/subprojects/libvhost-user/libvhost-user.h
index a534d70771..163adad719 100644
--- a/subprojects/libvhost-user/libvhost-user.h
+++ b/subprojects/libvhost-user/libvhost-user.h
@@ -290,7 +290,7 @@ typedef struct VuDevIface {
      * on unmanaged exit/crash.
      */
     vu_queue_is_processed_in_order_cb queue_is_processed_in_order;
-    /* get the config space of the device */
+    /* get the first len bytes of the config space of the device */
     vu_get_config_cb get_config;
     /* set the config space of the device */
     vu_set_config_cb set_config;
-- 
2.56.1.911.g883d8bcb20-goog


