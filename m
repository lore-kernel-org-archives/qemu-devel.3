Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84886606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=UTd1deCk;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=gNx3pQGD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawfM-00033S-SG; Tue, 08 Dec 2026 09:59:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfI-00032o-7I
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:36 -0500
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.4])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <francesco@valla.it>)
 id 1xawfF-0006yx-EC
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:59:35 -0500
ARC-Seal: i=1; cv=none; a=rsa-sha256;
 d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741972; 
 b=EngvqRTrjYIQa/8qH5UrpX8efVrsSYzebd4rHemRUUTxmXtewDjWXOhnLvCnqmZ48pAp6RJpxi
 7XjDAMU2ZfM2xMMhC65sFM0tC3hBom01msGnsOGThnKAob4VUtTsMzEcgp9Hu/v13ZvnbG9yky
 BRIoSeW9NFIiv0IMnWsW45NRdPJkWnRpYCfLgxQVITl6LlW9AJxcOLQd+y16PZXc1EZ47tXylq
 6IV2m4P7352DFag8mZvw6Fyo9/i7Rpi37PzAvtkgk9SWl7Q7+T8LfAy8C/D1Bti3V72afYfk1D
 6Fepn5R9uWFN6Menpg/cSljr4Jb3e6dAcYvrBqZpOXrnOg==;
ARC-Authentication-Results: i=1;
 outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
 smtp.remote-ip=35.214.173.214; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed;
 d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
 s=arckey; t=1796741972; 
 bh=hIhX0BlCkNQ6lWl7P8WTVGppHfxDY8/ggcTWb6RFRS4=;
 h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
 b=ePn40kLlJZfv+zSCkmgPbsHHziqWNDiUy/JIUSKVpg23zsCUFO+XFUf6Wxiav5bxHSSrhBSM2T
 A0QEZA9LSb+PK7cz5kZ4P04VKNGmzuc+RsFGSp6S67uqS0C4he4oWaDKrelQlof6aQHavMt6+X
 sEkc61xPXsfXD4EQ9ygZWIicKpBZLes0XaE92Aa4BcpIc36d+lTAVlTEbuc1xxdI2Dn8R2xB78
 fQmEJA5A1XmiIU6kDlnRwC30P/+DS6picLjP53sQSoX9H9jrNNtvO+zVg63dMHe0PBK8rWWglr
 m3fWAq08Nux9kHbN4E6J4ge1clnLZkfJg+HzrbGQMUZhCw==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
 :Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
 :Date:From:Reply-To:List-Unsubscribe;
 bh=nvtuYStYzNkqgEmS5WlPytOb5wh9u+HBAl9NoRRnNnU=; b=UTd1deCkST7J3fNTMlO9kx+XpO
 SSuhkZpfBpRTziX9axSn8kIl6U6MQ5WjwOS9B2Ml79QLp108cDwE7eYifDvf5ZqA3UWpu3gIdAeZO
 VC8jegQIlWL0j9tGW37lmaMr2wjc8oyTdDw7yJDEU6OXXH1qkmmdyfxyU46TZjHteEeE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214]
 helo=esm19.siteground.biz)
 by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with
 esmtpsa (TLS1.3) tls TLS_AES_256_GCM_SHA384 (Exim 4.100.3)
 (envelope-from <francesco@valla.it>) id 1xawfC-00000000vlo-1JrH
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:59:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
 s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
 list-subscribe:list-post:list-owner:list-archive;
 bh=nvtuYStYzNkqgEmS5WlPytOb5wh9u+HBAl9NoRRnNnU=; b=gNx3pQGDLVs5u6z0BIM/uTVujO
 LZc3IDPx/iREejfZXMHK0isS/lCX+3cFf0g65VKuuZGcz8B7PnnVKlke+ENb3jL57Tf+ImnPR4gNh
 sWwLo7eFrsNodbCfykO1BeXrRoEVZ4nrskBI3zWFNJca+O9xiq2Qx+kv1gGndSyvAUqQ=;
Received: from [79.28.115.6] (port=61843 helo=[192.168.178.175])
 by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <francesco@valla.it>)
 id 1xawf3-000000001sy-2hjp; Tue, 08 Dec 2026 14:59:21 +0000
From: Francesco Valla <francesco@valla.it>
Date: Tue, 08 Dec 2026 15:58:58 +0100
Subject: [PATCH 2/4] virtio-qmp: add virtio-can features mapping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-vhost-user-can-v1-2-d9c0399c4cd4@valla.it>
References: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
In-Reply-To: <20261208-vhost-user-can-v1-0-d9c0399c4cd4@valla.it>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Timos Ampelikiotis <t.ampelikiotis@virtualopensystems.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, 
 Cornelia Huck <cohuck@redhat.com>, Pavel Pisa <pisa@cmp.felk.cvut.cz>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 Vikram Garhwal <vgarhw@gmail.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660; i=francesco@valla.it;
 h=from:subject:message-id; bh=hIhX0BlCkNQ6lWl7P8WTVGppHfxDY8/ggcTWb6RFRS4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS0q6uYowXW12tGKQqVq6qzovyqqzb2na4qizu6XGZv
 rTmjuUdpSwMYlwMsmKKLCHrbtzbM9f8W9oGxkcwc1iZQIYwcHEKwESePGZkuLy3R/H1P+VrF4J+
 dXDzNYa+yg980Hel90jkTa2jgm+E3Bn+6YQuOBb8/dHMw7wXZQN/icR1zkm/rLzlfna3WtLJNQd
 z+AE=
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - nongnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: c2da0ce030567daf86420ce435e99aca
X-AntiAbuse: ID - c2da0ce030567daf86420ce435e99aca
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xawfC-00000000vlo-1JrH-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; 
 iprev=pass (214.173.214.35.bc.googleusercontent.com)
 smtp.remote-ip=35.214.173.214; 
 auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
 dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
 arc=none
Received-SPF: pass client-ip=185.56.87.4; envelope-from=francesco@valla.it;
 helo=delivery.antispam.mailspamprotection.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add virtio-can features mapping using definitions from Virtio
specification 1.4.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 hw/virtio/virtio-qmp.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/hw/virtio/virtio-qmp.c b/hw/virtio/virtio-qmp.c
index af2f4b73dcec..2283bd405b2c 100644
--- a/hw/virtio/virtio-qmp.c
+++ b/hw/virtio/virtio-qmp.c
@@ -32,6 +32,7 @@
 #include "standard-headers/linux/virtio_mem.h"
 #include "standard-headers/linux/virtio_vsock.h"
 #include "standard-headers/linux/virtio_gpio.h"
+#include "standard-headers/linux/virtio_can.h"
 
 /* TODO Remove once the Linux headers have caught up */
 #ifndef VIRTIO_BLK_F_REQ_FLAGS_OUT_FUA
@@ -474,6 +475,23 @@ static const qmp_virtio_feature_map_t virtio_gpio_feature_map[] = {
     { -1, "" }
 };
 
+/* virtio/vhost-can features mapping */
+static const qmp_virtio_feature_map_t virtio_can_feature_map[] = {
+    FEATURE_ENTRY(VIRTIO_CAN_F_CAN_CLASSIC, \
+            "VIRTIO_CAN_F_CAN_CLASSIC: Device supports CAN classic frames"),
+    FEATURE_ENTRY(VIRTIO_CAN_F_CAN_FD, \
+            "VIRTIO_CAN_F_CAN_FD: Device supports CAN FD frames"),
+    FEATURE_ENTRY(VIRTIO_CAN_F_RTR_FRAMES, \
+            "VIRTIO_CAN_F_RTR_FRAMES: Device supports RTR frames"),
+    FEATURE_ENTRY(VIRTIO_CAN_F_LATE_TX_ACK, \
+            "VIRTIO_CAN_F_LATE_TX_ACK: Device marks transmission requests "
+            "as used after the CAN frame has been transmitted on the CAN bus"),
+    FEATURE_ENTRY(VHOST_USER_F_PROTOCOL_FEATURES, \
+            "VHOST_USER_F_PROTOCOL_FEATURES: Vhost-user protocol features "
+            "negotiation supported"),
+    { -1, "" }
+};
+
 #define CONVERT_FEATURES(type, map, is_status, bitmap)   \
     ({                                                   \
         type *list = NULL;                               \
@@ -628,6 +646,10 @@ VirtioDeviceFeatures *qmp_decode_features(uint16_t device_id,
         features->dev_features =
             CONVERT_FEATURES_EX(strList, virtio_gpio_feature_map, bitmap);
         break;
+    case VIRTIO_ID_CAN:
+        features->dev_features =
+            CONVERT_FEATURES_EX(strList, virtio_can_feature_map, bitmap);
+        break;
     /* No features */
     case VIRTIO_ID_9P:
     case VIRTIO_ID_PMEM:
@@ -649,7 +671,6 @@ VirtioDeviceFeatures *qmp_decode_features(uint16_t device_id,
     case VIRTIO_ID_SCMI:
     case VIRTIO_ID_NITRO_SEC_MOD:
     case VIRTIO_ID_WATCHDOG:
-    case VIRTIO_ID_CAN:
     case VIRTIO_ID_DMABUF:
     case VIRTIO_ID_PARAM_SERV:
     case VIRTIO_ID_AUDIO_POLICY:

-- 
2.56.1


