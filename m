Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1746E606A334
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lZ67Qg3v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZUdQ-0008CN-7C; Fri, 04 Dec 2026 09:51:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUdF-00087y-6o
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:51:30 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZUdB-00078q-Bn
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 09:51:27 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so550782f8f.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 06:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796395883; x=1797000683; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5hP1eApP1L6oeQ39YTKt8r5mu+V8EyaNMmiL/AJggJQ=;
 b=lZ67Qg3vn8WqDEspGFXveDHVaSWW/uZe/PUP6zjh6rRrIP0NsH4mUz4V7ZYgKVDbJw
 a1gvBoZUInYP7CvOUZ/J8wcdaXexMVnj2+wc/g8KeFpXz8saGDI/nX4YtQ7XG+ue3w14
 O42yEszzPQPklpTCnr+LHo41I/AAXXShWwJeBhJCuSlkyUJncTO3CpSnFNYSwoFAcMpK
 NJTIQlHUNn/ztNgBFLG5UffjaFIjC/1kSRYnWGCRUxpnxeaBErkq0tzo/Q7j8NF2ziRa
 Pe8T3K9D/c6Cx7GrSsNF3pgVh4Tn3hGSbMwSt8vI8Y5CHJxbUfCVJWNCbvLPJRbLGsrT
 zwMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395883; x=1797000683;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5hP1eApP1L6oeQ39YTKt8r5mu+V8EyaNMmiL/AJggJQ=;
 b=cx3eE6+5jn6W7ihbxSXc4C/dlzOSRsqx5l1BsgFC626zJEOpBy8Nc6uFZDBqI7LoFG
 EXecyAlVjOvmx9jbQg4aixMpHnEHPWEgOzw9Vg25ntk4obDkLpN0pcGOEJQvjamJoMj3
 MNwFk5gX86hxf+9heKgbcKV6PhGt7BeXPOVK+AWay5LoTKnqY86odW9DhgovxaL8EoGK
 7h3a6nztlI7zcgyX6lUcVuZEH/ys3PxiNqGwZdQKOzoOttGbKJnxsIWmuUxMEFl36TcL
 kmjxG2g4qssrSXiNuQBB9ThRYJSFbN/++dCOwm6tSDMa2UF1TAzNoLtbgv/i+FKfra/z
 ykkw==
X-Gm-Message-State: AB4q+uGR/Q8S7+af83jk8K+KFmwCPRT0EvRfZFOjf9zR3E0mnYwBm3gR
 kAJ+kVk5wE0CY2rEUupEoOGJs7AcxZgt39pCA630aSuUr5qAUG09DdTHgc9+4bqd/uYWKfv/JCt
 U3YFT
X-Gm-Gg: AZFdTZcFKK16XK3Op9txFsLcYG/qSLraFddsPmT+9PadQEeCgud6zQIbj/Yi6vNcUsw
 pA99zS11yEW9l0ZucaOIlf6GyTKvlng0XyQyPSGtrPPb4irHOoibt8RtQpwDG7at0CeQZHEvuEZ
 Bz/3hWEm3GFqZ7DlVURwi952ZpfLU52isJjB0H/zqdSDczVQUw8oYuxjMO2zLCCa79Ik6V3d5up
 6j8O/uDPKlmcJf1f3MHFHh0t1UeNl22woCqQFxxonGfCc0RGO/imos/7Esl3pQg8T1tDWFRfIjk
 NCdEunIwKRbtrI8vqlpHOD3pTpL6AN60bq7iPXgXfA8fKbaD32bZ2xUNcqp0f5swJ+WfKb0Kfn5
 wVxawecwTuh9Fa9/jVroy4lCNXfIABAZohsfO/Qt8L9KNVlw1YW5OUMJMsWfDuw1o22SnOGotGk
 3N3pWbbKj2d+QFABWOzAJU+WgwmkAmytwrzEdNfLIyPC+jcUkAYDhk+WhaBrE+d0oB4eSYcOctE
 riOvsXWLkcL9cH8qORaItjEWu4N6hAuKlnxY50b2soWGC2OfyGwPNs85ujfz19bJ2BKxtYewX+9
 564tECGVm2o15wIfEJe6O3ubUaMds/+ryZKczgZ0dEdzgHpOnQxfwuiW22fmpoDJuNvwvCoiFW0
 mFWZVgc9wtx8BxQy0Wi84wLy0+4FkOCqBYa0=
X-Received: by 2002:adf:e00d:0:10b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4d1eb30e9f1mr3243975f8f.52.1796395883159; 
 Fri, 04 Dec 2026 06:51:23 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e11fsm5962489f8f.51.2026.12.04.06.51.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:51:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>,
	Shubham Antil <shubham@octane.security>
Subject: [PATCH] hw/usb: reject a transfer whose direction contradicts its
 endpoint
Date: Fri,  4 Dec 2026 14:51:21 +0000
Message-ID: <20261204145121.2291106-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
---
 hw/usb/core.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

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
2.43.0


