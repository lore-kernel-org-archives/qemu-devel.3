Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD2E606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xYmxajul
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaW7-0002gO-Gc; Fri, 18 Dec 2026 11:09:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVD-00012G-6G
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:21 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVB-00028L-8C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:14 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-49d05d51553so14419135e9.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610092; x=1798214892; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YesPllsFxlIUm9ZA3PxwgmfdyoWVekxz7WUrSTk30/k=;
 b=xYmxajulfZVdhrgXoXKgaQv9prqHrdpld+FglQ912CScKDxxpMEZ8m27rIZHHCnMN5
 qSnQIYf6W/Vn5BEKbtky5enQCp3FI9XtmnAX+QtTpWZgEHl6vEO1fAl410s/xNAynpuL
 NiDjc33245Y/b8jZLDGJpzNZhy0yTFNMfaRi8I0K1li5BcBMNxBlSRYASUWwu1A4I4e4
 BU9mD9GaLCzPF+Avcs0iP0w4+xyT4Kbf4WbjmPyyIaOQBeKwdELA/rw6Ky9C/x4YXeMK
 No4HzGqzdg2iye+OP54pfeB+MNDQjsyIVPvFiCknig9/ndnipaFd4adgM6pTMJUa2KTd
 /uxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610092; x=1798214892;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=YesPllsFxlIUm9ZA3PxwgmfdyoWVekxz7WUrSTk30/k=;
 b=C4ljQiRfCxlUhxfwgvjjZL8MpxrJnQ0pDZ6lMcbCE/MFD54YwgxuRFPBIiJ9bFFNmh
 G1FI3R1PFpo/8KBMGi3e8Ch6NwbcDB148Bq1vd+j/i3LdP3HR989Inu5DDd/cs+OXNSI
 0zl90hKO3Wbmyla83f+iif8JJlFnxBIjc3kXK2zvGP5qtqIDfCxcpt8PUelFYVtzvxRN
 m5sDZXhkMsfgVfRXsGLFtVtB4GtgosKUTi7dlcQRUHZSfV2UzK19wzUPD6ksVMJpwbWV
 XnJkkqsnvvFut9sIkoe8FCinS7kwlsvMzPdOUEho8N09WCL9zHV06AOITnTczw3bAkR0
 GB4Q==
X-Gm-Message-State: AB4q+uESYe5zJCp8b/DeRzPa/P72tUwdawd0oRy3+zPv+M9Gaf+qdX1N
 Qo9qbQ7jCRbTIfYD8ngxbrAVq9MuFqwi1bSXOdErDU/LgY3EuAgfwjPcwfsueqTRD2k4zEyrgVy
 BKE3Wf48=
X-Gm-Gg: AZFdTZcTBKsX1+S4r3VF3HlZAYNGzfanY4jyvW65Ul0QsG3WoeUH9xfMuB4zKCR9mkr
 z/CoCVg5n4EC+f5/1sNVHKT45XKNRoNMezX6UxFuC9d9S9Pa7UGOjV/VUThTYPQDyvoJmIGRglu
 1t1yQuKO0HJqnlOyFTXkdFv+g5aGjUfuRvBBh9roOI2l4LrcGzsP1vdUWY2fYJM/IsUEufiSHrb
 OzX936YJngIgz5RuO3poonkiEaNa2CwTM2uYgUhzztC7LVTMeqKLfAA80hOWDb3SRQPJHW3F3gQ
 X7oUQ4mHdqXOiFZTHtUKbW9tB8++oQIzL9abtdKXw9tNuc9wufIgeMvvDtX7+d3AI9ZMjBgML7F
 ejoyPOO4UbxRORb7rb4Lh5XJQJhggCOzuExZu+jLQffkp/wWkNwg2cvmIbMYxT0ZO6xkAH+zOTP
 dN4fIZ3SWWmDR0VFqd4qysDlb/cfCBAEhPJG/sB0A2uF94ooQHfADIi8y1mf7k5HFjcH3jMbiWo
 SfvzlfDJQET84ZUjpoklb4gJPftNlMk8uwXMPyodd51GVTgohZaNbi405DIdVLMbVSUXcYQUQK6
 YVp8me33J40orXF4PmXhE/CBictvFI/mXCNW8Pc5YXn1ekBog6WW8C2zlVZrKn1EEuli6LVqStw
 9ycAnzE1ouDjuK/ZFPSzcMMTDU5KVquUvsfk+f170c9Io5c7LU4Sryjx7BOxbPPS+T1iVIOpPH/
 gx
X-Received: by 2002:a05:600c:470d:b0:4bc:2433:520c with SMTP id
 5b1f17b1804b1-4bd9e0cc8b4mr101591035e9.25.1797610091486; 
 Fri, 18 Dec 2026 08:08:11 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.10
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:10 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 35/42] hw/usb/hcd-xhci: Use timer reentrancy-guard API
Date: Fri, 18 Dec 2026 16:07:29 +0000
Message-ID: <20261218160736.656188-36-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32b.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In commit f91b0544fe1 ("hw/usb/hcd-xhci: Set reentrancy guard in
timer functions") we manually applied a reentrancy guard in the
xhci_mfwrap_timer() and xhci_ep_kick_timer() timer callback
functions.  Now that the timer API supports automatically applying a
guard when it calls a callback, use that instead.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-6-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-6-peter.maydell@linaro.org
---
 hw/usb/hcd-xhci.c | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index aac7f6788e0..a9f7d1abbbe 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -456,15 +456,9 @@ static void xhci_mfwrap_timer(void *opaque)
 {
     XHCIState *xhci = opaque;
     XHCIEvent wrap = { ER_MFINDEX_WRAP, CC_SUCCESS };
-    MemReentrancyGuard *guard = &xhci->parent.mem_reentrancy_guard;
-
-    assert(!guard->engaged_in_io);
-    guard->engaged_in_io = true;
 
     xhci_event(xhci, &wrap, 0);
     xhci_mfwrap_update(xhci);
-
-    guard->engaged_in_io = false;
 }
 
 static void xhci_die(XHCIState *xhci)
@@ -1110,14 +1104,8 @@ static void xhci_set_ep_state(XHCIState *xhci, XHCIEPContext *epctx,
 static void xhci_ep_kick_timer(void *opaque)
 {
     XHCIEPContext *epctx = opaque;
-    MemReentrancyGuard *guard = &epctx->xhci->parent.mem_reentrancy_guard;
-
-    assert(!guard->engaged_in_io);
-    guard->engaged_in_io = true;
 
     xhci_kick_epctx(epctx, 0);
-
-    guard->engaged_in_io = false;
 }
 
 static XHCIEPContext *xhci_alloc_epctx(XHCIState *xhci,
@@ -1132,7 +1120,9 @@ static XHCIEPContext *xhci_alloc_epctx(XHCIState *xhci,
     epctx->epid = epid;
 
     QTAILQ_INIT(&epctx->transfers);
-    epctx->kick_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, xhci_ep_kick_timer, epctx);
+    epctx->kick_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
+                                             xhci_ep_kick_timer, epctx,
+                                             &xhci->parent.mem_reentrancy_guard);
 
     return epctx;
 }
@@ -3477,7 +3467,9 @@ static void usb_xhci_realize(DeviceState *dev, Error **errp)
     }
 
     usb_xhci_init(xhci);
-    xhci->mfwrap_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL, xhci_mfwrap_timer, xhci);
+    xhci->mfwrap_timer = timer_new_ns_guarded(QEMU_CLOCK_VIRTUAL,
+                                              xhci_mfwrap_timer, xhci,
+                                              &xhci->parent.mem_reentrancy_guard);
 
     memory_region_init(&xhci->mem, OBJECT(dev), "xhci", XHCI_LEN_REGS);
     memory_region_init_io(&xhci->mem_cap, OBJECT(dev), &xhci_cap_ops, xhci,
-- 
2.43.0


