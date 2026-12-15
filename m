Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ABA606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ct+ylT7P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXsK-00080Q-3P; Tue, 15 Dec 2026 14:07:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrS-0007lC-MW
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:55 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrL-0003mm-Gb
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:51 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so886229f8f.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361596; x=1797966396; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wKeg2Pswt0mPqh485S8VHDEPXVp/KYwb33/pYkeFyrc=;
 b=Ct+ylT7PYFjDqkb8PrPmeORBo4oP/NKkRNYcof7nXaIl/4ZybIR163j3bjjzM1CfIA
 qe+T355uZyrhlDq80JLGRnalwWBz+g9wYFQLbJrsjHGbCQvjJ5oBpGhOabHyFN4dip5x
 fbP0u69i+y+lWlE8JOCxXv/tKpGcKhEan9OqGJeq8ao8zrNpAXGoY7M0/pCvk0HnCiaF
 hKgf3Hm0a85ulJl/lDYOWH/16bjdt321RwcVbKff/7WtTgU4Vwb8PwTEpI4LxUtbD81T
 zVppdCi3rV5NAcxYr4FRBJD8Ff4bvhtHwGX6tSQS1ayxGegCGn6NGA1JU95zmUXNvf/m
 jz6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361596; x=1797966396;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wKeg2Pswt0mPqh485S8VHDEPXVp/KYwb33/pYkeFyrc=;
 b=BAVMgTFA63Qmr1M+f8WMYhu5ptLfYmfM4avgoEWUYBNv10CVYRwNu6DeQMB/Za97Ta
 5xEcBomNZcywSCuhSTdGd65Y7SwP1JnhXHJGTml2uG1oqzDPA5hrllZghJZYWlQHt6uF
 0OdeT8gzTh33C9/46DXatXpfpDiQXyKi1Di34TSKZopEqwLVc7nAPTREFcwX3+xDmQ5V
 G/mOrj4eDSPReH3qecQ4UGvOnJwAcjsjlAJapU49PN6zP+G0qQuydf5uNIXzewPW8M7N
 8MaV6q4kvQmZ1Kv4ww9IQGZqkCNSyMzWACTIRHyt+9IaVCELZclaj4UqSTU6oHJHl0wL
 mwPw==
X-Gm-Message-State: AB4q+uGcR148wtAfJ7z7N2RrbqJrJDMOCFrv/vfV8GSNVy5lyfyYzBFM
 CTBdo6OC0kcn19GReMVnCoa+66lFL43r7S+8sUCCS+PoBDbEYTRvWg71TOUm+bnHInw0T5tTsge
 TL5qDb74=
X-Gm-Gg: AZFdTZdneT2TAtcRHliLdXeBU8c5yyVdLBjlu6MYxuJ47D+XmFwqaNOggOmNQ6eUZAs
 mXZ380xOqDNDoGLRGt07Y+y+ZtTTy8NWcOo1nIzWLB2t88lfg4cj0LHU5j8/nG2QIyADhy/+rPJ
 RPoYR3m9VfeH1vygjIzmJVGS42TszgkwZL3PCSNShzXVXDrIODoTCV7oMUKoRVC0FZE+NfvOEGZ
 CfXv8qrwK0pOEAV8wV9CIo1+OE35rtlzFrDDYT3OiN01Uop7LQ2uvfPJOo+8xwWIDyud6ojwqMv
 UyQpXPoSg927OE8VZ2IpFH/JyZITdb0a1SF+pRXAemC5UW4L+Jn4xG5nDsDte4mWz+Q8I9QmBlP
 tYWiyhD0DyVrewygAq3x1jhS3VCa0bpE+cbhmDZ2Bh21xGFZT36SZNGpQE1fVoQmfxEUff0J8dB
 Wq5D+KXR5Sy+qPGGqsPXoGIGbLbVNG0IBDsUy1cTjMETsJchj420+Ub27Hy72usUkcnnxPKH56J
 Af0ONI8AWG3dx+7J++/HN9x0djWO5L1R80kXgjVeEjdTiqiGm9TlAEyB1WKs6SjKUzL/zwpz8Uu
 7H+y8EH7tcsMM3056CXmTu5e5380UXV5GpyC106seKxn84Y4KOx9//f8su3D7iW53tyP8RD6ghT
 J2V8FQLw+f9AQPRK4TZIv51AI5WB8wOFF2Cc4Xvs7ANwq/w/N2iogL3U=
X-Received: by 2002:a05:6000:290f:b0:4ab:f5b0:a7fa with SMTP id
 ffacd0b85a97d-4ea5c7f1de1mr403668f8f.33.1797361596428; 
 Tue, 15 Dec 2026 11:06:36 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:35 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 05/15] hw/usb/hcd-xhci: Use timer reentrancy-guard API
Date: Tue, 15 Dec 2026 19:06:17 +0000
Message-ID: <20261215190627.3850482-6-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42f.google.com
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


