Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DBB606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=u2WlKFHT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJPt-0008IA-6I; Thu, 17 Dec 2026 16:53:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeELO-0006xT-3A; Thu, 17 Dec 2026 11:28:45 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeELC-00019y-3d; Thu, 17 Dec 2026 11:28:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797523016; bh=p8ZXvmWNYHhjdaDM66/WJYYBvpSI6FJyq7I61xTOxFI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=u2WlKFHTPUEHpfodPYorQpbW7lDvFMAbtY73pE0dKD6+eXackiY3SH70nL2y3jazr
 89z87LV69hmy0rRl86yXQEKnLxDei456m1Q5RuGDqvjUqLfpM1w1C6ROVXmtFuns+n
 AXkQFIBGrU2RAXpaeizDpPUYCmHiDGeX52mEWDDxfqmwLWcYN0WwKJ9VYxVU7Ctbxy
 dL9jjAQKCDolwVVDLdGZLZTCPj1xh/RbKLgdv29BC70iwcvdDt72wbaDpCkGNCcUEw
 7PIJT2ohWMdduVailtbrkPup9yj55aOVlMpyuCMgaku5/L8PGo9GbsX94zx/BNE6O9
 vvFhxk5qAZwHA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B38971F0AD5;
 Thu, 17 Dec 2026 18:56:56 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id B0EDB47BD68;
 Thu, 17 Dec 2026 18:56:56 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 8BAF6F02E4; Thu, 17 Dec 2026 18:56:56 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Shubham Antil <shubham@octane.security>,
 Peter Maydell <peter.maydell@linaro.org>, Thomas Huth <thuth@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 42/56] hw/usb: reject a transfer whose direction
 contradicts its endpoint
Date: Thu, 17 Dec 2026 18:55:36 +0300
Message-ID: <20261217155557.2570656-42-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261217183948@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

From: Shubham Antil <shubham@octane.security>

A non-control USB endpoint is unidirectional, so the token direction of a
data transfer must agree with the direction of the endpoint object it is
delivered to.  Every host controller derives both from the same source and
so preserves this -- except xHCI, which takes the transfer direction from
the endpoint *type* (EP_TYPE, hw/usb/hcd-xhci.c:xhci_setup_packet()) but
selects the endpoint *object* from the EPID *parity* (xhci_epid_to_usbep()),
and never checks that the two agree.

A guest can therefore configure an endpoint context whose EP_TYPE says IN at
an even (OUT) EPID -- e.g. the usb-uas command pipe -- post an IN Transfer
TRB and ring the doorbell.  The resulting IN packet is delivered to an OUT
endpoint handler.  A device model whose handler copies a local buffer to the
guest as its first action then discloses uninitialized host (QEMU process)
stack to the guest; with usb-uas this leaks a live image pointer and defeats
QEMU's ASLR.  hw/usb/dev-uas.c (uas_iu) and hw/usb/dev-mtp.c (container) are
both reachable this way, and any future device with the same shape would be
too.

Fix it once in the USB core, where every HCD's transfer converges:
usb_handle_packet() already has the packet and its endpoint object in hand,
so reject a non-control transfer whose pid does not match the endpoint
direction (as usb_ep_get() assigned it).  This closes the class for every
HCD and every device rather than per-sink.  The check is a no-op for all
other HCDs, which fetch the endpoint with the very pid they then transfer
(ehci/uhci/ohci/dwc2/xen-usb), so ep->pid == p->pid always holds there; only
the xHCI mismatch is rejected, reported as a guest error and stalled rather
than aborting QEMU.

Cc: qemu-stable@nongnu.org
Reported-by: Octane Security (https://octane.security)
Fixes: CVE-2026-144984
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4192
Signed-off-by: Shubham Antil <shubham@octane.security>
[PMM: Cut an excessively verbose comment down to size]
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Message-ID: <20261204145121.2291106-1-peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
(cherry picked from commit 1ec51a500b4fb4dc1c9f3678931bc92739b11aa3)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/usb/core.c b/hw/usb/core.c
index 43653c26cae..ac71dd9deca 100644
--- a/hw/usb/core.c
+++ b/hw/usb/core.c
@@ -439,6 +439,21 @@ void usb_handle_packet(USBDevice *dev, USBPacket *p)
     assert(dev->state == USB_STATE_DEFAULT);
     usb_packet_check_state(p, USB_PACKET_SETUP);
 
+    /*
+     * A non-control endpoint is unidirectional, so a data transfer
+     * must match the direction of the endpoint object it targets. For
+     * some host controllers this mismatch is impossible, but for xHCI
+     * in particular it can happen.
+     */
+    if (p->ep->nr != 0 && p->ep->pid != p->pid) {
+        qemu_log_mask(LOG_GUEST_ERROR,
+                      "usb: %s token delivered to ep #%d which is %s\n",
+                      p->pid == USB_TOKEN_IN ? "IN" : "OUT", p->ep->nr,
+                      p->ep->pid == USB_TOKEN_IN ? "IN-only" : "OUT-only");
+        p->status = USB_RET_STALL;
+        return;
+    }
+
     /* Submitting a new packet clears halt */
     if (p->ep->halted) {
         assert(QTAILQ_EMPTY(&p->ep->queue));
-- 
2.47.3


