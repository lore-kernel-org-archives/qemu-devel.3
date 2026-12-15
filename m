Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34339606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Hldp2cKX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsW-0008GE-Fm; Tue, 15 Dec 2026 14:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lB-MT
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrJ-0003oZ-NN
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:49 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c5198302d38so196104266b.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361603; x=1797966403; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w/JlDNew4XJfNW5VT1gWU8oSempDQZFiAXuMXlR1QcA=;
 b=Hldp2cKXRJgXEcUOG80Q7xGQtLahLZvNyz8HQr+Qs19FJ4OHbcsT2cNKT96y/jGkpp
 fynHFYw51TswEzhrMg3bAJLJu6KtniqEXpE5Gwumsca+LX4bEIAMj2fE8yZT+LYkXsLo
 nLh89NrFoqwghM8vneZK/0mdXS9Rm5y4/Zz5zftSjtzZRpjdUjMflNGKMkgODGbkUAj1
 UoUSyCQgkKaeqbwdqwxi6PQit3R/SPsCrokz6gOdG6+Jj+rkS9iYhmlggFJw6XKIkGEY
 DhKz9waKzfMs07EpWl8ItwE3ktpB0oeWu2B1J4AB8OZSgPqnBURuRKrlHZTZH8AUuQXI
 k7OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361603; x=1797966403;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=w/JlDNew4XJfNW5VT1gWU8oSempDQZFiAXuMXlR1QcA=;
 b=sBAVgrEQcSogcEP1YgNnIIAoZ3S5dTfKaY6wwjsDYG17el7YKLwJhWoaI/0gLP+JIm
 6Dcc85Kg84X4mpE6YSX6Z2o8OrE7ac56DPhs6epMDX+TV2HyqzsubhxpO97OLISOlw/A
 kfA5RobMSFFa2spvn/sms3Mn2c4rU09AwJu8nCk4AvFa+W0g/6AOKMhxJnSPeznjhKrc
 I4XljxsCvFAt3ZaCs1uSujQ38Kwkf0VDnMx1YKH9xU89I8quYcYHgUYhhlkfOyZXQp1X
 dBuIgnZkO2kougVhkhRlpec3SXN6zkDioBIEgSOI7gz+XQ3VGpXigmILonYuAQiYuiBC
 9bhg==
X-Gm-Message-State: AB4q+uFJDbUsfrP5jkhA7yZBC4VloKBeREgh+JyBv6Ta81KOW5IfxeH8
 iHmDYARF9T6I34jqzoXlkp+S1FKFxmIAa9S+zB7bUAm7m402e3HSnm3dEY6cWl4LcCUfEEDTkFa
 q7RBD1EI=
X-Gm-Gg: AZFdTZeOsUUdB7DU0wp5/X3vdk7q2RuxYdfJ5ViPQ9r/UrglPiduL64tDXGFSO2yqLB
 3xRRPrjp1h6/7Re4t10sFiAG5vjEplLJc0Ksc00GKFQQRcJlsVYlHa3RVs0Kp4COq+EOzVLLQNP
 2oISbT/n52d8mZzLUihp3PI4qxcDlQX4vfO7zUDGA3hNQzfJyKQVjB6FVAeS8Gx2XmQsGDt8lgF
 3B9xVXOVHj+c1DcBB4Kai4MaaxzMRKYnlP/MWgrrYp+TVTEo9wjd+mPqKyeeO4+iymc0ScTuzhj
 cDoQHa0t243NqOCARFvJ3JKQRLkuU0Ym0IYCNc1KCvjKTxsHcuFeJgLpSm/NoX3IDgE9Ud3b1vC
 NcsAPS+MZLFMXOn8lxShATq0k8o3rD6w+uI0a/dmB2pLxFgvJijSsKY7bkAmhkyWcRMP9lsl2Lm
 VDIvRz/z5nxQGG7zhOaZTTdAWDPdot7tGRwats5JZqOBufG6MAkkTYrpZ6rwTIY22wEgPePcXju
 Z5I8GuzuLPfMYZ1BJpU6QphZhfLSVRKFluAFkxiEBD9UvUdbK8MFWTwV4I3BeJdeydXzz9TtjRl
 USmM8+LI4WZPJZXavOMA4pdDfIMneVBAqwc6FLSyRSoW+eMMmiQdrZqfHjsIXQJqGOiOQV1il46
 eFw1cgjlLQlJU/xzbOGm4bXEPAVf349bsErecpWStWpS4ONmQ25CmsaQ=
X-Received: by 2002:a17:906:99ca:b0:c55:f1d2:b10e with SMTP id
 a640c23a62f3a-c566e50bd31mr52254166b.41.1797361603393; 
 Tue, 15 Dec 2026 11:06:43 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:42 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 11/15] hw/virtio: Link transport and backend
 MemReentrancyGuards
Date: Tue, 15 Dec 2026 19:06:23 +0000
Message-ID: <20261215190627.3850482-12-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=peter.maydell@linaro.org; helo=mail-ej1-x629.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A virtio device has two guards: one in the backend device itself, and
one in the transport (PCI or otherwise) that it is connected to.  By
linking the two guards, we don't need to be careful to always use the
right one (with the penalty for getting it wrong being to allow
through a reentrant access with possible security-important
consquences).

A concrete example of a bug this fixes is that the virtio-balloon
device uses aio_bh_new_guarded() to set up a BH handler, passing it
the backend device's guard, which is ineffective at preventing
reentrancy via the PCI BARs which check the transport's guard.  (The
consequences of this bug seem to be "guest can self-DoS by getting
QEMU to deadlock".) We could also fix that bug by using
virtio_bh_new_guarded() instead (which is careful to find the
transport and use its guard), but linking the guards eliminates a
whole set of easy-to-make mistakes.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4746
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/virtio/virtio.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
index c9f9e5b5116..501137313c5 100644
--- a/hw/virtio/virtio.c
+++ b/hw/virtio/virtio.c
@@ -4253,6 +4253,24 @@ static void virtio_memory_listener_commit(MemoryListener *listener)
     }
 }
 
+static void virtio_link_reentrancy_guard_to_transport(DeviceState *dev)
+{
+    /*
+     * Link the reentrancy guard of this virtio device to that
+     * of the transport we're plugged into. The transport lasts
+     * longer than the device, so we link device to transport.
+     */
+    DeviceState *transport = qdev_get_parent_bus(dev)->parent;
+
+    link_reentrancy_guard(&dev->mem_reentrancy_guard,
+                          &transport->mem_reentrancy_guard);
+}
+
+static void virtio_unlink_reentrancy_guard_from_transport(DeviceState *dev)
+{
+    unlink_reentrancy_guard(&dev->mem_reentrancy_guard);
+}
+
 static void virtio_device_realize(DeviceState *dev, Error **errp)
 {
     VirtIODevice *vdev = VIRTIO_DEVICE(dev);
@@ -4285,6 +4303,8 @@ static void virtio_device_realize(DeviceState *dev, Error **errp)
         return;
     }
 
+    virtio_link_reentrancy_guard_to_transport(dev);
+
     vdev->listener.commit = virtio_memory_listener_commit;
     vdev->listener.name = "virtio";
     memory_listener_register(&vdev->listener, vdev->dma_as);
@@ -4302,6 +4322,8 @@ static void virtio_device_unrealize(DeviceState *dev)
         vdc->unrealize(dev);
     }
 
+    virtio_unlink_reentrancy_guard_from_transport(dev);
+
     g_free(vdev->bus_name);
     vdev->bus_name = NULL;
 }
-- 
2.43.0


