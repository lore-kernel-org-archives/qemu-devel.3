Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F27606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MujQL2v4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTCd-0002F8-TA; Fri, 04 Dec 2026 08:19:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCb-0002Di-Pv
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:53 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCZ-0004tq-KV
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:53 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so6459615e9.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 05:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796390390; x=1796995190; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eb3a/XHcGnKoe60vKCWLtT8hZIt59hvyLZsvG9VyEJ8=;
 b=MujQL2v4CJQUJhcAv6W4Eey8lpLvWrdPivSIvHFAANCdC7Xe4sZibLxCvZSei9hTEJ
 ctKJcpB5/e3jFqntDzLhqy1rDyWrfGMb1mX/CHlghKVVT3jZb5wZqu7ExpkTz3kPFGhX
 +6+qGntJESpaVvVNZKC4GwuM2rfKAWW9p8kOg/SQoFh8+1V3ji3f6dmjoBWYXCicNNrc
 BkdIQk/X1iUnm+JEAHlLBe395F97NtzcXmMFRhR6F75K2GRHpgUaGxd1yMmVYt/lBD/u
 j8VJGUoFmrb+UZWOph5v+F1qygcndNvEgM8+g+zV6xVUua/AfDM8wZMKTmR1LbTsPKIG
 8mQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796390390; x=1796995190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Eb3a/XHcGnKoe60vKCWLtT8hZIt59hvyLZsvG9VyEJ8=;
 b=D2zGyz1WRI/lHAqOpBxzDXdGuZqwIjEPvynzCsGtiJx9W8CW1i+RGZHZzhzvBgHAUB
 h/TYAUxxfCKqSTeXBiGXHRcqVKZnqKYsMkhS8go9fZkVC0GeZDX3a+qhffMaJd6lm88G
 h0fDfFWjmkJGkoCydMYnkpG8oUtieGCXPLnG3qCXU8xJn3R0eFKSpjzl3kwPEGe0advA
 jUVMhV1QM3zgMXGd8swWptq4cpbVrjF1EB1fNQSPC1XKgTfM2gozAJ4Gz6QMBTg03Kml
 cOk+h4O50nebt5FYKhCftIE7WHy7ypEFJxC75oxQhqgo2SyRU/K+Fhd3Tq6bwEwptmSB
 0Ocg==
X-Gm-Message-State: APuU4Z+qR7i6Rh6Sol298jqReDONZEUZYL2cUyNgQDf5yOSG8i32PYgZ
 DaQUfw+XVHAQEYjPgG7pyerN+xn78GY6dTJtrCaApZKWNaBdMk7H/UoVIyfyw5gO9aUlVPGGMX+
 Txoav
X-Gm-Gg: AZFdTZe/ZDLxZthzWO1gVfDygNXytSAmJHdkf7M5zG3YiV2SZsgOoIza+mrxhu9xpNS
 NuXRptYkKYOhr5IMZ4BP5kvvhGIACTi+UM2oz61inUQ/6vDhODB4Z2f3xFplStjE7VPFDUdcXQL
 sVXZIdVTJqnYYKZwwceEYScC1kzJAeCx8hGyWAGEhdflzOdnNT21tDDLnSGjHdWHcj3rScb8hAA
 ejdHocdlMLTjKY0o/nP1kpiUpDbfG/RVQ2Wuj9qQwUiWyTRoXe4vLPb+QDfSOvgMIQP6V1qE0dE
 wL75PXHgK/7e94YAPsndCyxSJxxccuU6UYiAn0O9t74KfOfHGZ8Ye1KJxAi2H6UKbX6clCbFMHn
 lXDu4bzb1aVHkIKS3wZC7s9lL8EMtjN8dsxX8oy2Mv1GsDYSAgTcVDKaaQR4wgR8uWBqvfA3fo4
 GI/BGtBNxqd9sznv9OS0HvId6Rdxn4DlZVyhBoXAl0imRCub8yOXl/knhXHm2XzIxpld4+cE5Qg
 Iq+9N9opla61N6TMH1PwR+Pk7y8DexfPnMCKUg9qFNQ495BvTF+gveIWPhocg3yeR9IAuKntDTk
 FyEJXJkfjjErHNO9/KW0kSi34o7aQHseQ5J/mdORFc6Em8w4S6LW+hQVSkyKCzeolZ9QfsC7zfE
 Sp20mUQt22TT8oqcjDioxwuY5dHo/Bofk0Q==
X-Received: by 2002:a05:600c:34d2:b0:4a1:fae5:f2e2 with SMTP id
 5b1f17b1804b1-4bbeb6ef054mr40912535e9.4.1796390389787; 
 Fri, 04 Dec 2026 05:19:49 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5342097f8f.36.2026.12.04.05.19.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:19:48 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: [PATCH 2/6] util/qemu-timer: Add optional reentrancy guard to the
 timer API
Date: Fri,  4 Dec 2026 13:19:42 +0000
Message-ID: <20261204131946.2175006-3-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131946.2175006-1-peter.maydell@linaro.org>
References: <20261204131946.2175006-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x330.google.com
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

It's common for devices that use QEMU timers to do things in their
timer callbacks that may either directly be a DMA operation, or to
call out to other device models (e.g.  by setting an interrupt) that
might indirectly trigger a DMA operation.  If the guest can arrange
for that DMA operation to be to an address which is in the device's
own memory-mapped registers, the device code will be re-entered in a
way it doesn't expect.

Our mechanism for avoiding that is the MemReentrancyGuard.  We
automatically set that when calling into a device's memory operation
read and write functions, and if the device directly uses the QEMUBH
API they can ask for the BH callbacks to be guarded (via e.g.
aio_bh_new_guarded() or qemu_bh_new_guarded()), but for a timer
callback the device has to manually enable its guard.  We did that
for the USB XHCI device in commit f91b0544fe1f ("hw/usb/hcd-xhci: Set
reentrancy guard in timer functions").

To make it less awkward for devices to enable a reentrancy guard for
their timer callbacks, add support for the guard to the QEMU timer
API, in the same way that we did for the BH API in commit 9c86c97f12
("async: Add an optional reentrancy guard to the BH API").

In this commit, we add the MemReentrancyGuard pointer to the QEMU
timer struct, and if it is set we engage it across the callback.
This will do nothing yet because we don't expose any API changes to
allow it to be set up when the timer is initialized.

Note that it is OK to write to reentrancy_guard->engaged_in_io even
after the callback has returned and potentially might have e.g.
deleted a timer, because we are going to require that the guard
structure itself remains valid.  The expected guard is the one in the
DeviceState struct, and devices shouldn't be deleting themselves in
timer callbacks, so this should be OK.  (It's also an implicit
requirement for other uses of the reentrancy guard mechanism.)

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/qemu/timer.h |  2 ++
 util/qemu-timer.c    | 31 +++++++++++++++++++++++++++++--
 util/trace-events    |  3 +++
 3 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 8e7c217306b..11bcc3f0d36 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -4,6 +4,7 @@
 #include "qemu/bitops.h"
 #include "qemu/notify.h"
 #include "qemu/host-utils.h"
+#include "qemu/mem-reentrancy.h"
 
 #define NANOSECONDS_PER_SECOND 1000000000LL
 #define MICROSECONDS_PER_SECOND 1000000LL
@@ -88,6 +89,7 @@ struct QEMUTimer {
     QEMUTimerCB *cb;
     void *opaque;
     QEMUTimer *next;
+    MemReentrancyGuard *reentrancy_guard;
     int attributes;
     int scale;
 };
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index f7920130854..6658e5e623d 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -31,6 +31,7 @@
 #include "system/replay.h"
 #include "system/cpus.h"
 #include "hw/core/cpu.h"
+#include "trace.h"
 
 #ifdef CONFIG_POSIX
 #include <pthread.h>
@@ -362,6 +363,7 @@ void timer_init_full(QEMUTimer *ts,
     ts->scale = scale;
     ts->attributes = attributes;
     ts->expire_time = -1;
+    ts->reentrancy_guard = NULL;
 }
 
 void timer_deinit(QEMUTimer *ts)
@@ -388,11 +390,33 @@ static void timer_del_locked(QEMUTimerList *timer_list, QEMUTimer *ts)
     }
 }
 
+static void timer_run_callback(QEMUTimerCB *cb, void *opaque,
+                               MemReentrancyGuard *reentrancy_guard)
+{
+    /* Run the timer cb, optionally with a reentrancy guard engaged. */
+    bool last_engaged_in_io = false;
+
+    if (reentrancy_guard) {
+        last_engaged_in_io = reentrancy_guard->engaged_in_io;
+        if (last_engaged_in_io) {
+            trace_reentrant_timer(cb, opaque);
+        }
+
+        reentrancy_guard->engaged_in_io = true;
+    }
+
+    cb(opaque);
+
+    if (reentrancy_guard) {
+        reentrancy_guard->engaged_in_io = last_engaged_in_io;
+    }
+}
+
 static void timer_fire(CPUState *cpu, run_on_cpu_data data)
 {
     QEMUTimer *t = data.host_ptr;
 
-    t->cb(t->opaque);
+    timer_run_callback(t->cb, t->opaque, t->reentrancy_guard);
 }
 
 static bool timer_mod_ns_locked(QEMUTimerList *timer_list,
@@ -571,6 +595,8 @@ static bool timerlist_run_timers(QEMUTimerList *timer_list)
     current_time = qemu_clock_get_ns(timer_list->clock->type);
     qemu_mutex_lock(&timer_list->active_timers_lock);
     while ((ts = timer_list->active_timers)) {
+        MemReentrancyGuard *reentrancy_guard;
+
         if (!timer_expired_ns(ts, current_time)) {
             /* No expired timers left.  The checkpoint can be skipped
              * if no timers fired or they were all external.
@@ -595,10 +621,11 @@ static bool timerlist_run_timers(QEMUTimerList *timer_list)
         ts->expire_time = -1;
         cb = ts->cb;
         opaque = ts->opaque;
+        reentrancy_guard = ts->reentrancy_guard;
 
         /* run the callback (the timer list can be modified) */
         qemu_mutex_unlock(&timer_list->active_timers_lock);
-        cb(opaque);
+        timer_run_callback(cb, opaque, reentrancy_guard);
         qemu_mutex_lock(&timer_list->active_timers_lock);
 
         progress = true;
diff --git a/util/trace-events b/util/trace-events
index df549646d12..45763bca80f 100644
--- a/util/trace-events
+++ b/util/trace-events
@@ -85,6 +85,9 @@ qemu_mutex_lock(void *mutex, const char *file, const int line) "waiting on mutex
 qemu_mutex_locked(void *mutex, const char *file, const int line) "taken mutex %p (%s:%d)"
 qemu_mutex_unlock(void *mutex, const char *file, const int line) "released mutex %p (%s:%d)"
 
+# qemu-timer.c
+reentrant_timer(void *cb, void *opaque) "timer callback %p opaque %p"
+
 # vfio-helpers.c
 qemu_vfio_dma_reset_temporary(void *s) "s %p"
 qemu_vfio_ram_block_added(void *s, void *p, size_t size) "s %p host %p size 0x%zx"
-- 
2.43.0


