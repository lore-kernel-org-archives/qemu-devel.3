Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E92606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w3VK59bM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsX-0008MB-KA; Tue, 15 Dec 2026 14:08:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrU-0007lY-Hv
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:58 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-00041d-5j
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:56 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso894511f8f.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361609; x=1797966409; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vzayt/jbRQvFwlrELPlTEVHcBq+ZwkLYskZ0rHBU6tk=;
 b=w3VK59bMe+ch4Y8kJ8E3HiGwoN7CPWRysMdXJYVO87XJCMmVX/ZG/ptiOXFJcua+f9
 bVv4fTnQTmbVRp2DuSWme/9gRs0kq9Lw597mT9OQSkp94k9zcuV6xe+DGLAHwKbFPjiS
 GXry/w3uni8zfV5O7sXlwlmlqepdzSi0DAiEXY+i5AcnBxrtz/j1SCsv9bRBUvJwG1Nn
 XwoXizqwmezAgh4mcw/r+jhhdlDq5rn8WUBfIyk9euv4BiXU2AWO4gSPi5sxwSHMM2Va
 TTcLv+ZWzERJm7Yn6be0Fsw0+DB+/CDZ/zNN6AxyF/DdTQDABM49ltPq/IEshKonUMj4
 MpTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361609; x=1797966409;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vzayt/jbRQvFwlrELPlTEVHcBq+ZwkLYskZ0rHBU6tk=;
 b=YWizrm3kXpSRhGWBbuGlxwhg7SCp97K2YTnSoSOZ+f7UOzmksa65hFNZtim2ThNaVu
 4MDTMUbXSvV0KM7wN1Fc86sLZS13a9ruE0ixtQJBwd9PaJhhG7AbBEZnIE3HKbPwD138
 LNoNZHuUzK7m67uv2wSDYO8yWreno5YyiXIpIR8Ago0csjTomFricdKcq8+V/v35Wx0Z
 LeF5FkZA10Ay75L5YofVvc2jtHnXqa1s619fxYqZ+k0pemKYthmb52koAq8P+wnJjPoD
 Zxxl1k3awkddmeYzovW7spls8njRkkJXVFSLbQSS1y9oK4fzcvI36qjjJCvd7Rm4ofuD
 hYng==
X-Gm-Message-State: AB4q+uHJpT0bL0tQAMlW/D5CLQh6LqthzAXERU6tJWkdPHMIrj8HMi3a
 ile+zGOUCbAvdpglyBF5+umH+KUo0DtK9BGazAe5aFUN0L2FcuXFYI2LpFFo/AKvB2EHoIFFUHP
 kJ0Rt+1s=
X-Gm-Gg: AZFdTZePolJsieZlquopBtFpuOKNZUa5aGeSc5Jb0e0dsxCf7yn77PO705yGAduGmK3
 Dxj33MFztm+l74nNQFh8Vsr8QCSLzQGu85tNQ4CXT/XW/d9jnqQmb7oEu4Fg56vFZRijbfzZVLs
 DRblxPVBTDqc0fMRkfqNRGQMjcIjnVQdaUkq/cd5yeRiCD6JB830x80qRxHlxdElRgHvl3n3EYN
 LIgBrkjIxxmEHUX4sKwUfb14F933cb8BC1EBUtnc6ICQVIzVug90hFaz0fIJVk42DIfpoNyEvHR
 KjHIAwZFJm5LHaWTaf81YNu18Rad2Ny/VS9q+qZYzzId7wOm7r0oOa2zVn/qZEM6pR5XJkE3Why
 27ziVnPRQ92yPeL8FV20Ns5lE8Rzb/5l1bme6M2zLU5n0mLr/VBJjBSUVSmxUH3ktIUvKhuSaMn
 QzJLdtRiWiezfFKKRl3panQlqH+8mMaUmBiXhfma4cdqLA0vsmHlO+ZtD+3mC2nv6kEB6Ckiow6
 yfHSq4EthOpctRP8pfa9jgjBFAR5ZAugTkvMjDzQOgizI5IrczbrPvv4JvkPZ6qWjcwGbnlHOY+
 kwwf8M71NW1LQ3fURYacN2C+rty+XhMY2M/x50vuqhwSXFgCW12/v+tb4D+Oyxa/rbE/3ISHL2q
 pzOEVO1OhO+QcoV0q0+hm/+oZrcX32AAX9bbESeHwxaMeY87KgAKJawE=
X-Received: by 2002:a05:6000:4211:b0:4e3:a4e:4370 with SMTP id
 ffacd0b85a97d-4ea5de0a0a8mr322956f8f.34.1797361607903; 
 Tue, 15 Dec 2026 11:06:47 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:46 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 15/15] hw/usb/hcd-xhci: Link MemReentrancyGuards
Date: Tue, 15 Dec 2026 19:06:27 +0000
Message-ID: <20261215190627.3850482-16-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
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

Our XHCI USB controller implementation comes in two parts: an
XHCIState object which is the actual controller, and a wrapper
XHCIPciState or XHCISysBusState object which is the PCI or sysbus
device.

For the memory reentrancy guards to work correctly, we need to link
the guard on the inner and outer objects, because the inner object
owns some of the MemoryRegions but guards on operations like writing
back into PCIe root port control registers will look at the guard on
the outer object.

Since the XHCIState in both cases is directly embedded into the
outer object's struct, there's no need to unlink the guards on
unrealize -- the lifetime of the memory containing them must be
identical.

This fixes bugs of the "get the device to DMA to its own eject
or reset register" variety for the hcd-xhci-pci device.

Cc: qemu-stable@nongnu.org
Fixes: CVE-2026-132203
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4888
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5108
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/usb/hcd-xhci-pci.c    | 11 +++++++++++
 hw/usb/hcd-xhci-sysbus.c | 11 +++++++++++
 2 files changed, 22 insertions(+)

diff --git a/hw/usb/hcd-xhci-pci.c b/hw/usb/hcd-xhci-pci.c
index a3615b29fbd..cc15978f953 100644
--- a/hw/usb/hcd-xhci-pci.c
+++ b/hw/usb/hcd-xhci-pci.c
@@ -120,6 +120,15 @@ static int xhci_pci_vmstate_post_load(void *opaque, int version_id)
    return 0;
 }
 
+static void usb_xhci_pci_link_guards(XHCIPciState *s)
+{
+    DeviceState *outer = DEVICE(s);
+    DeviceState *inner = DEVICE(&s->xhci);
+
+    link_reentrancy_guard(&inner->mem_reentrancy_guard,
+                          &outer->mem_reentrancy_guard);
+}
+
 static void usb_xhci_pci_realize(struct PCIDevice *dev, Error **errp)
 {
     int ret;
@@ -186,6 +195,8 @@ static void usb_xhci_pci_realize(struct PCIDevice *dev, Error **errp)
         }
     }
     s->xhci.as = pci_get_address_space(dev);
+
+    usb_xhci_pci_link_guards(s);
 }
 
 static void usb_xhci_pci_exit(PCIDevice *dev)
diff --git a/hw/usb/hcd-xhci-sysbus.c b/hw/usb/hcd-xhci-sysbus.c
index 8dd50fbbf13..ecb7303eba1 100644
--- a/hw/usb/hcd-xhci-sysbus.c
+++ b/hw/usb/hcd-xhci-sysbus.c
@@ -33,6 +33,15 @@ void xhci_sysbus_reset(DeviceState *dev)
     device_cold_reset(DEVICE(&s->xhci));
 }
 
+static void xhci_sysbus_link_guards(XHCISysbusState *s)
+{
+    DeviceState *outer = DEVICE(s);
+    DeviceState *inner = DEVICE(&s->xhci);
+
+    link_reentrancy_guard(&inner->mem_reentrancy_guard,
+                          &outer->mem_reentrancy_guard);
+}
+
 static void xhci_sysbus_realize(DeviceState *dev, Error **errp)
 {
     XHCISysbusState *s = XHCI_SYSBUS(dev);
@@ -52,6 +61,8 @@ static void xhci_sysbus_realize(DeviceState *dev, Error **errp)
     }
 
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->xhci.mem);
+
+    xhci_sysbus_link_guards(s);
 }
 
 static void xhci_sysbus_instance_init(Object *obj)
-- 
2.43.0


