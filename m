Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9B1606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ncm2C3uI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXrl-0007pq-4K; Tue, 15 Dec 2026 14:07:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrL-0007if-41
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:48 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrH-0003nA-MC
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:46 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so753365f8f.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361598; x=1797966398; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b94EYHD+4/lCSPRz5UO9lpy/KrZRAieB4p/YkfO4PZk=;
 b=ncm2C3uIoT7LZiUAZ+6Nrw3607hn4VmmPmsN7WhAyvhpQF+xsAJk/GRof68l8Lm8++
 pFH284SWlfDYGQh7yr6vYNYeXYzKHsBebFHwKOGKzTOUm2RLfWjG5YW4pcKZAJB0FMbQ
 elSamcZOQkrbB/0ee3qdmBXt+xfiLPKjDV5bSXbbsbK1wg1w5QX9Fhfn5GBtYsPQ6CNw
 +xYQoHKedTzY0aXEHqrudfSz5vDMcCj2SK0ywFRSfZ5KXiIhLH6uPvZBOpBuKJaBP/hh
 RDTVAlgRpyzYyc7EXRrVOFq2YWIUaI3J5OW2l6Uv1lf7T6XUwunRYvxYIT+I1J0pFsGU
 OEAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361598; x=1797966398;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=b94EYHD+4/lCSPRz5UO9lpy/KrZRAieB4p/YkfO4PZk=;
 b=De1P3ERynk5T/8RjKMootGjRcYbbWzFTjZpmIcyKUXUhnYVSIboFPJLbbx8eNDdw9c
 WGNkyI3qqXf0aIHzIoHyaJOisBXVN5YoSUMUkHcpVv5qnCGASFpIg6/RYomt1ZAMiycl
 nYU1h1e06c4A1dQ4ee5/bIbY2l+enmLfpUFIazMG3XvZ5OnJNuPv90jgc/7ORkNFe1+/
 EYlM38Rvy4Lzqz/ewlReJVq+XEqgE5DAlTx7LJxW1fkkByr3gr06K23IEasouGLKsaf2
 FuAvXrAD/O3Jfy89hhU0MB3gWviR/7HGZqQejoBgUDtn191zMKs+mHrwiYJlvyDcLODh
 G4Iw==
X-Gm-Message-State: AB4q+uH9OfpfFur40DaxRdsLIXA/skF48jKXkM+MxdFDf6b1GP0XEN3z
 +IQdLuomlMaXqt3ebB+feEtzcCapjzvdRvcExRgHLZE9LrFxYjfIi82btRueLdLcvVVSumXKlOp
 tPGMEKXk=
X-Gm-Gg: AZFdTZdJD5th2z6I3yo0uVmoGROpdOMK6ow0PcpkDg4gB7t38jAbThlf7DPfyF2IDti
 9lrlMIkcHFCpt/lywraZmnXI/94Ztur1OK71vX0MahExbZl4TVnvUIS5uZN7TqsCMU4COoEC3aZ
 /4H+WkRR9eBd7mNk/1vYXVlmLIah3biwuqoh+3e1E/f51zjxofA8MnxA9TsDRTgwDRS9ardjEVf
 wMWxLUVuxo7N3C2tNpfwRbxHK/VSDekJoBuHRg2/iNpTDv8G0uCHYsmJJve6V0aj8lt0Z0jBvU6
 UJgdC/HgFDG4sS6y7TRlTlwxvl0TsIqt15zsmGVePbcus4lqljJEZO1BCHhNdvINOkNq4LsZQuA
 gtmqkQVupspOdkhx5Mi9+S83grblfA3PeAR5Dy8wX73lr+EgTrRJ7CQ95yXGFZQb93jLPoArtzP
 b1zOw+Fvv+pzMTzIFnnvisWhz0rGT+zfKoMv6s6OX+3jJ6JvHTmejHeSWNawTlZWXpb8JoNgkOK
 wrSlPgpcztZpJsn2j41dvmdbkJOqHEXiGc+uiT13sSD/Z+Xa5qBR7WPlhrEK1FYSltri1O8mYrM
 SWbD5IH94Z/Kpl7BnevPicf11ObmKoiBqGxQR1l7qQ2piSFa/fdJsVSMj12/RHhpSYQ5BAeeEFQ
 LkEG4QP/kEONwT0xHPQsWb24U0twNgHSnL52qVdpbmcB7IerE1VPARcCoBTqRjrDwMJraqNJw6k
 4r
X-Received: by 2002:a05:6000:178a:b0:4ab:7c3:105 with SMTP id
 ffacd0b85a97d-4ea5d2827eamr329951f8f.22.1797361598409; 
 Tue, 15 Dec 2026 11:06:38 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:37 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 07/15] mem-reentrancy: Abstract out engage/restore to functions
Date: Tue, 15 Dec 2026 19:06:19 +0000
Message-ID: <20261215190627.3850482-8-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x436.google.com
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

Currently the various places where we use a MemReentrancyGuard
open-code the process of setting and clearing the engaged_in_io flag.
Abstract this out into functions for engaging and restoring the
guard.  This reduces duplication of code, and provides a place where
we can put extra functionality that needs to happen whenever
a guard is checked.

In this commit we define the functions, and convert those places
which had behaviour obviously exactly identical to what the new
functions do.

Cc'd to stable because a bugfix which we want to backport will
rely on these functions existing.

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/qemu/mem-reentrancy.h | 30 ++++++++++++++++++++++++++++++
 hw/usb/hcd-xhci.c             |  7 ++-----
 util/async.c                  |  7 +++----
 util/qemu-timer.c             |  6 ++----
 4 files changed, 37 insertions(+), 13 deletions(-)

diff --git a/include/qemu/mem-reentrancy.h b/include/qemu/mem-reentrancy.h
index 07cafd47179..b57cfe3dfe2 100644
--- a/include/qemu/mem-reentrancy.h
+++ b/include/qemu/mem-reentrancy.h
@@ -7,4 +7,34 @@ typedef struct MemReentrancyGuard {
     bool engaged_in_io;
 } MemReentrancyGuard;
 
+/**
+ * engage_reentrancy_guard: Engage the guard and return its previous state
+ * @g: guard
+ *
+ * Engage the specified reentrancy guard, returning whatever
+ * its previous status was. If this function returns true, then the
+ * owner of the guard was already performing an IO or similar operation.
+ * The caller will probably want to log or trace this, and may wish
+ * to ignore or fail its action rather than calling into the device.
+ */
+static inline bool engage_reentrancy_guard(MemReentrancyGuard *g)
+{
+    bool prev = g->engaged_in_io;
+    g->engaged_in_io = true;
+    return prev;
+}
+
+/**
+ * restore_reentrancy_guard: Restore guard to its previous state
+ * @g: guard
+ 8 @prev: previous status (returned by engage_reentrancy_guard())
+ *
+ * Return the reentrancy guard to the state it had before
+ * engage_reentrancy_guard() was called.
+ */
+static inline void restore_reentrancy_guard(MemReentrancyGuard *g, bool prev)
+{
+    g->engaged_in_io = prev;
+}
+
 #endif
diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index a9f7d1abbbe..4e84ab3ba2b 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -3259,15 +3259,12 @@ static const MemoryRegionOps xhci_doorbell_ops = {
 
 static bool xhci_engage_reentrancy_guard(XHCIState *xhci)
 {
-    bool prev_engaged = xhci->parent.mem_reentrancy_guard.engaged_in_io;
-
-    xhci->parent.mem_reentrancy_guard.engaged_in_io = true;
-    return prev_engaged;
+    return engage_reentrancy_guard(&xhci->parent.mem_reentrancy_guard);
 }
 
 static void xhci_restore_reentrancy_guard(XHCIState *xhci, bool engaged)
 {
-    xhci->parent.mem_reentrancy_guard.engaged_in_io = engaged;
+    restore_reentrancy_guard(&xhci->parent.mem_reentrancy_guard, engaged);
 }
 
 static void xhci_attach(USBPort *usbport)
diff --git a/util/async.c b/util/async.c
index 741fcfd6a7a..2833cfc8414 100644
--- a/util/async.c
+++ b/util/async.c
@@ -163,17 +163,16 @@ void aio_bh_call(QEMUBH *bh)
     /* Make a copy of the guard-pointer as cb may free the bh */
     MemReentrancyGuard *reentrancy_guard = bh->reentrancy_guard;
     if (reentrancy_guard) {
-        last_engaged_in_io = reentrancy_guard->engaged_in_io;
-        if (reentrancy_guard->engaged_in_io) {
+        last_engaged_in_io = engage_reentrancy_guard(reentrancy_guard);
+        if (last_engaged_in_io) {
             trace_reentrant_aio(bh->ctx, bh->name);
         }
-        reentrancy_guard->engaged_in_io = true;
     }
 
     bh->cb(bh->opaque);
 
     if (reentrancy_guard) {
-        reentrancy_guard->engaged_in_io = last_engaged_in_io;
+        restore_reentrancy_guard(reentrancy_guard, last_engaged_in_io);
     }
 }
 
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index 946c3dab13d..fef67405371 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -398,18 +398,16 @@ static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
     bool last_engaged_in_io = false;
 
     if (reentrancy_guard) {
-        last_engaged_in_io = reentrancy_guard->engaged_in_io;
+        last_engaged_in_io = engage_reentrancy_guard(reentrancy_guard);
         if (last_engaged_in_io) {
             trace_reentrant_timer(cb, opaque);
         }
-
-        reentrancy_guard->engaged_in_io = true;
     }
 
     cb(opaque);
 
     if (reentrancy_guard) {
-        reentrancy_guard->engaged_in_io = last_engaged_in_io;
+        restore_reentrancy_guard(reentrancy_guard, last_engaged_in_io);
     }
 }
 
-- 
2.43.0


