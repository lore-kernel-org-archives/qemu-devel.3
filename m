Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D848D606A336
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPB3kA6v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeJV-00013Q-HI; Mon, 07 Dec 2026 14:23:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xaeJJ-00012u-9u; Mon, 07 Dec 2026 14:23:41 -0500
Received: from mgamail.intel.com ([198.175.65.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dongwon.kim@intel.com>)
 id 1xaeJH-0001ED-Gy; Mon, 07 Dec 2026 14:23:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671420; x=1828207420;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=HT5zpNA9EetMNsCtPS+fa1kvPNA0rDeA066saVYTfzU=;
 b=BPB3kA6vpwte6LcsX7gMftDBfnQQcUSsom2+VVbFaWYjMIiouGFQaYJq
 rcNRAcmtXlndE/yaFVpTPUmBh1gmugQoCNElycMejgzo1v/1dVpdsuGiO
 c+oA9usSfJS9fAyWpH8bMf8raMF1YVLf6pMdzbka8vXqYEixtmrmOszzz
 9+OpWY34ad7ogKvl1RxzlCg4QFiHobCCThiB5ezyIlpcPJXr5jxynLLmA
 9bH0hjKWgqw5HyvW0WK3da/y46Cq8FqQMRl3ClxR25vUZRi0v3dcEjfzi
 VvI87XBTKOp1SU8tbWqRIhCxQmhCUglLaDraNU+5zB9Y6zqUT2tsXzuUs Q==;
X-CSE-ConnectionGUID: PFSpCzN2RKK86MP5varadg==
X-CSE-MsgGUID: eZhU08bYRnebGIG3NrjufA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5618282"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5618282"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:23:34 -0800
X-CSE-ConnectionGUID: WcJr0uFkSmGvFcas04hvNA==
X-CSE-MsgGUID: gmtYn9PsSA+TFtACCtttlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15055251"
Received: from dongwonk-z390-aorus-ultra.fm.intel.com ([10.80.113.172])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 11:23:33 -0800
From: dongwon.kim@intel.com
To: qemu-devel@nongnu.org
Cc: junjie.cao@linux.dev,
	qemu-stable@nongnu.org
Subject: [PATCH] usb-host: reset device state before updating endpoints
Date: Mon,  7 Dec 2026 11:23:19 -0800
Message-Id: <20261207192319.624602-1-dongwon.kim@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=198.175.65.18; envelope-from=dongwon.kim@intel.com;
 helo=mgamail.intel.com
X-Spam_score_int: -46
X-Spam_score: -4.7
X-Spam_bar: ----
X-Spam_report: (-4.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.257,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dongwon Kim <dongwon.kim@intel.com>

A usb-host device can retain its alternate-setting state after a
device is unplugged. When another device is opened on the same
usb-host instance, endpoint parsing may then use the stale setting
against the new device's descriptors.

Reset the device state before updating endpoints on open. Share the
reset helper with interface claiming so both paths clear the same
state.

Cc: qemu-stable@nongnu.org
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3189
Suggested-by: Junjie Cao <junjie.cao@linux.dev>
Signed-off-by: Dongwon Kim <dongwon.kim@intel.com>
---
 hw/usb/host-libusb.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/hw/usb/host-libusb.c b/hw/usb/host-libusb.c
index 9c4980995a..845510d000 100644
--- a/hw/usb/host-libusb.c
+++ b/hw/usb/host-libusb.c
@@ -954,6 +954,17 @@ static void usb_host_ep_update(USBHostDevice *s)
     }
 }
 
+static void usb_host_reset_state(USBDevice *udev)
+{
+    int i;
+
+    for (i = 0; i < USB_MAX_INTERFACES; i++) {
+        udev->altsetting[i] = 0;
+    }
+    udev->ninterfaces = 0;
+    udev->configuration = 0;
+}
+
 static int usb_host_open(USBHostDevice *s, libusb_device *dev, int hostfd)
 {
     USBDevice *udev = USB_DEVICE(s);
@@ -1005,6 +1016,7 @@ static int usb_host_open(USBHostDevice *s, libusb_device *dev, int hostfd)
     libusb_get_device_descriptor(dev, &s->ddesc);
     usb_host_get_port(s->dev, s->port, sizeof(s->port));
 
+    usb_host_reset_state(udev);
     usb_ep_init(udev);
     usb_host_ep_update(s);
 
@@ -1363,11 +1375,7 @@ static int usb_host_claim_interfaces(USBHostDevice *s, int configuration)
     g_autoptr(libusb_config_descriptor) conf = NULL;
     int rc, i, claimed;
 
-    for (i = 0; i < USB_MAX_INTERFACES; i++) {
-        udev->altsetting[i] = 0;
-    }
-    udev->ninterfaces   = 0;
-    udev->configuration = 0;
+    usb_host_reset_state(udev);
 
     usb_host_detach_kernel(s);
 
-- 
2.34.1


