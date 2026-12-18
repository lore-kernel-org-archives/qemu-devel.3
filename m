Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5338C606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fugBPx3S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWL-0003fS-VK; Fri, 18 Dec 2026 11:09:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVA-00010g-TJ
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:19 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV7-0001rv-QG
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:11 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so18583445e9.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610088; x=1798214888; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SbD7qKqZ2CyCw+jce6Cxmci28xkNWWMjXqGShJ/g8DE=;
 b=fugBPx3S/l/Nv8jvNxd75ovhivgMaDkI4MXZwUtsJnkQ15cjlwFxBWXOF7AVTkNhQY
 VYE6+oNm5ggl5xWbI8bP0yPS5VjuF+baz9jmu+uOLBJJfYde8BhnbuM+i2pcOLvXxt0M
 t/Ra1ZzKu/oSrCDC6iObXtNgOlA3m8sEv57+0o564jYCb8IH+DbLNZIpAOT3SgEsfk3x
 DB36OY1SdP+21XZLB8PdU59+ZOWnIJxgeUg/aRnOCAn9rJID246j3C1y6r+3cA3rh6h9
 RXN4h8jUNbX+2AtNtIos0CbKT+IUg4OYS0gkqrM35v9UH7Aj8H28HhBqSDNq+qOtz+VD
 s/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610088; x=1798214888;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SbD7qKqZ2CyCw+jce6Cxmci28xkNWWMjXqGShJ/g8DE=;
 b=vgA1uOSJ8AqiC5tHvOEZ4R+9t+fiX+zI6r6bpflPLsw/ZSjBeFh8+dkBinDqLKm+a6
 myglAi9CmEPepzoogH75T+D79BC0QA/4BGSqXBGrFeNzweMWLSfr+7hcdllRKe0+CqIR
 wlt0/NfJ8ECvABDNLIMfrrDHvuUbSUrhCMl3MbBZoqBOtcSuFtCGkMftuNhOV5Rlugna
 L/qpXI14ujv6VzvnYrULx+IC94rcOQ1JasX2eeB9nYaAsEmoaVI3UHmhY/RCOzZ0PFO3
 +GcB2TVTRudhLBJdj4e3IrgX31q6m9uqO/XOMqYYCbOblQAPVwONEiGLb+aJQ5C8ntNo
 0THA==
X-Gm-Message-State: AB4q+uEn8A/5zACmWMru33M3n2o70uuQsGtLxv85aPixQU7XIuQCvrTx
 V9K248ElhcQlS5hm/w2zKoCpZwOB2IlSNknG6fJ7XRWRDniyEkSYvSbUA6ejxxDRqzg00aqoekG
 +Oaxln8s=
X-Gm-Gg: AZFdTZet854yaDrIAe9P6TmG/vtwTscGTPW/cHCTpaqR5WtaKcSpPwCJlpUwdZroOdj
 U/5YSbrX/7wzDI8wkR0edwp8PlDbMIkYdLmuhtNRPZC95JFJ5dV+xYeplhtjMno573ojc6RDtuG
 pHTVrg7ZY2ZdqAD/PHehmoMGcLP5aQyXZOZmDzPwf8nKysfHCf1K9ve2im3bCR8RQtJAFrgRakG
 FrHxTe41/3RM2hCQh27C1z5WuP+sIibDAOb1XWECgMH9h3DGbNV/2gku4moecMOqzUqWv7QD8jV
 0EoxU2+dXTzJ1EjLETvCgjmjX6q9n2FnwgqC7uLBrmt0ZRkCxRB3RcDpmdcPY2yzg+oA7n1J2LQ
 PfqBh82Dc5JVUG9WmskyEJoCig0pepXJsCTB8Wpo9Qmpb9Sleg1P1JIyjCLv1O0oYWLW1r+s+ge
 0PFqH/MyVpFPLwPOqiTnG1o/nStGmAcBmZ6/tEWKAa+toV5VxqXjel8eN7LQkB1f7qK4KaQbup8
 0lhwvwrQvFQ8OzILR4bEQrgaytqliVZFM/Oa30SiGvFPz45As49KqeJXgNc4v8iuhCkq2Wg+8vw
 GdCkIO4q5mR941xUfx3nvsbnue2pROvOCs3bWw6Wr3hvkIZhmJEpkYrb/reA5/3022Ru7uTq6Se
 bAwNRIuXOWSIzyodBMSJeoYCdk0H8QxeIAf67ZkziQe4bqQ4NXMzjmrs=
X-Received: by 2002:a05:600c:5544:b0:4bd:a21f:745b with SMTP id
 5b1f17b1804b1-4bda21f7565mr61269895e9.15.1797610088355; 
 Fri, 18 Dec 2026 08:08:08 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.07
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:07 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 32/42] util/qemu-timer: Add optional reentrancy guard to the
 timer API
Date: Fri, 18 Dec 2026 16:07:26 +0000
Message-ID: <20261218160736.656188-33-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x333.google.com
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
Reviewed-by: Thomas Huth <thuth@redhat.com>
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-3-peter.maydell@linaro.org
Message-id: 20261204131946.2175006-3-peter.maydell@linaro.org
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


