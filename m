Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE43606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tRG7jHaV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTCg-0002H2-F2; Fri, 04 Dec 2026 08:19:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCe-0002Fk-Pc
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:56 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCc-0004un-9D
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:56 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so7819725e9.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 05:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796390393; x=1796995193; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mDI0aEPlnFbSUb5y+rDIdkh3gacUUdShJ7JA7o8MRSc=;
 b=tRG7jHaVSiH56y9Rfi8kldezvk8yMBqnTOhLp9Rwbnp47NVZyFZ/P3WfWA5JdPpf/R
 VgvzhJ/yovvlky8+JDpSC7vBponW/SQNCuMf+tmcdpUjoEMhpGKLCROPXm3TtbNy4kku
 V40LnzSk9w+jZIG+PkYzOWu/dXRmtMyVnljMo3iM1IQuR7InwC2yuRG1Fy7xoifNU/rU
 dYLqd4IUzrWSgY1gu9EK2kBdY/OwSIT5CmMwtWslgBhSzVyXk5hLjxyF9OK5JF0FK7RV
 e74AlB0ITZ73APirjfg+2QeXnfSt/yyCzRTtXx4PEOT9D67TYwbfANNaaoS3lnN59ITB
 szxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796390393; x=1796995193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mDI0aEPlnFbSUb5y+rDIdkh3gacUUdShJ7JA7o8MRSc=;
 b=qzNG4qGe1jen82p7BDVEM4EIOBslIvIVcc9yP2c+Q1fThiSoELdaLiDOvxkYq61Ims
 U2ySoxv/Jlq6q8ORb0q25i6QkiDyZ5uuSFrSSlWwghNLz7S3K6ceTBtb015ROpjPRtOW
 N+2iyl1NvoRJcufw7LzfIWgIGibg0NDioaSQp+hTJo12TYsm9H25aIjE+NCIni0yMVBv
 w6jk288K4ez/JqsjfG7dyc5FMEkvZkNdDZxk3RGqKnjnX0Z+7W1hq+CJwfx4SGzzt9kN
 XhwQdUv2TfciTLfQIaIYRLWWOH4hD2ZzuyZCRWv8zB+dLmbS+sHFKjvv5o7bEmQD7Ef4
 XRBQ==
X-Gm-Message-State: APuU4Z9PYzk135I14oo5tSw60P2Mi1Z1XJDF9q7s23kCqCj57FXJUvrP
 prDpC+cRcDXhhewjKtubX4cZCfdtbuZo1zIiw3ASazRNHkJGXouvb2L1fQQ2sh1N79xazbtYQXF
 lC1SZ
X-Gm-Gg: AZFdTZdUuhde/P0IWP7FQwPfipE19LcuA27o33m8kMDQEPSdoEA6ElM1WEavxTACrbD
 rYhK6gYgWUsQKHITFuOU9Z1yUwiz84JcVu0rnVk5+qdM+QWMqG2my3iO8Yegva+uyBx0YuB0AKb
 +0DDUrf3+E7j5pJM00svZVWScA0NouOsabiYC79R4cvcEElB8jwoFA0xeOv7hdZLKT3E4aaFpXQ
 G522QqMnI1/7fjn8uBemetJEEcCguTTSQRtKpkyUytPIPATeX1RIR6Go3LuFucTTC75bAzQ3FE+
 CT4xdUIgGZdWDyeL31+7hoEcvt+aot7QcmPkns/4FW8rCnQv8MXgkFz7p7JlAfvN8vL33g/sHeY
 xTHWP1gUf4R3tlqBfct70psS/9YKvpsfO1jAId/CJnUWinkC7hvABuxqOsYThdAb+Ts9OzYhxj9
 O5chpjHD4lTVnutGIu8BvpquKvLTtjLV00kyqBmL+UdLdRn5ueTkoBydyq7RdJ4jecWtgdjLN3v
 7ZvXHibjloY/fYg4wC6hDDfDbfvSxsdHPfcFjMSgDsab40zJrJ/Lwx3LEXBqTRb9/T8yy4Ap+On
 r3Tadpe+IkbqfkwixTYoyqShG1+tbbBX2uAg9L9xQJ/aL3hHOfmeyxEQw9AegCUPY2Q8tRY74fx
 Hy9iwYpedVK83RUsdrG6gr2vj0RpN1sCCiflYasVd1uVGmS+kCuXp2Co=
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id
 5b1f17b1804b1-4bbeb8b930emr41399685e9.18.1796390392806; 
 Fri, 04 Dec 2026 05:19:52 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5342097f8f.36.2026.12.04.05.19.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:19:52 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: [PATCH 5/6] hw/usb/hcd-xhci: Use timer reentrancy-guard API
Date: Fri,  4 Dec 2026 13:19:45 +0000
Message-ID: <20261204131946.2175006-6-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131946.2175006-1-peter.maydell@linaro.org>
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x329.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In commit f91b0544fe1 ("hw/usb/hcd-xhci: Set reentrancy guard in
timer functions") we manually applied a reentrancy guard in the
xhci_mfwrap_timer() and xhci_ep_kick_timer() timer callback
functions.  Now that the timer API supports automatically applying a
guard when it calls a callback, use that instead.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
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


