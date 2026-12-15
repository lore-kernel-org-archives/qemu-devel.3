Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFA0606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EaxuEaHA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdXro-0007r3-Ub; Tue, 15 Dec 2026 14:07:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrI-0007iJ-3q
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:47 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xdXrD-0003mN-5P
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 14:06:43 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so836789f8f.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 11:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797361594; x=1797966394; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZUvnGULMDzfgPqQYE2UQpMMGpMZxFrTq1DR7B7h90H8=;
 b=EaxuEaHAoIHEFIFhLUqtEUg7yU1KcVxuYKv4J1gFlX9VNbI3XytKxegQqQt+/MHNz8
 aTqu2TuAUTk33usvcVHXVXT+8sFNbc0VSY8XaKpbq3obLVbqYkw72heuaI40kjZSpR5u
 jyZQE5cHP8RpYbyYD7SRmVjF0Ro0Cn5piU1KaxAWpkinrHK1/IXGgY7UVAV8A1yMYGyX
 PVeYRLzkvA6G961D0aufrWDuYbR6lP0tbds1Lmn3P7tel8PgEpvNLGN0shJSpdEqeLle
 WY75tulGQZpwD914C7zq0cWL2tGa2RtGte5ryFBTUbfJdWsiurnW65QgYIX4p0o398lT
 fwHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361594; x=1797966394;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZUvnGULMDzfgPqQYE2UQpMMGpMZxFrTq1DR7B7h90H8=;
 b=jzZo4cJKyc4p0Z0x5YA7j3qo7CoU8WTEZZQ24oBFF3tyFRmMQUv0XQNI3q9zYU3J/5
 Y7R7XWORdj0+zazxwKbuWd4HRXoLNjUsz5XI8lrVTpu3yyIeRPfCqygQu0N2wUQObhcD
 l5954VadL4rMqqWa8iqqkdMX1/JTr6vWK4dck8bG47JsrgVteBNHfMoEALdr/1UQ2ZHc
 dpNIzdpKqvZThTwcwIPzTCSH0ZOqhLtUqmFfzaSXFKoqNxF5Q7naQZ98gxdZZzv8wnPN
 Gx0DneQa+IosQBzUa3HkKRaC7OLJCX/IBm956j4vKG+ctuLZk/W81GFsLPMu3ueMxcdd
 nrTA==
X-Gm-Message-State: AB4q+uFQSLzr61Fjq9bPzee8ktzvtPVVHLoStHHfwVDw1knOGSutDidH
 AzminTAzwsnbHx6Z+kMjOOiZ7/HinL8avl3KgXbl+rzCC4njZuyxQg1bYpeYgmJQkPKwB57Hm9p
 EumhttKM=
X-Gm-Gg: AZFdTZddWAj5wyTBUZk3KNdBelMu5HSMsOfeyW6XotVIFVP1Pi1zffg24h1GC4GIfgX
 pIvXRQTbvv9yCHUmziqTGeu3lrIIjjPYXe2SiWh2/9fy4j0MrtwD8SzybVuYyVLPhDPl32XhF78
 H21ujuRl4YAjvBf7UuXD399+uuJAoQI8buHOKL4oJp1cs55cihf+wFKHSailO4JgQxTpBCpnzgQ
 5lBzHOxtwJP9mADTlSrJTa+lU2TmInOyPxLjwDXaG01dw45j/g17OP8u+8XRzmJqmjGYEYgLV42
 qD6jsTg89paEFbS7e3irmHTLmMdnuabEOYbm+MRZCWYD520JtgA/qQlbOl+XFbgDBejqj7uIT/R
 tXBqxMPlVCfwzTnjqp9o3MXmXI0G/fLpJaTXsvCyQS+RWHWmu212CYeFGyyUJhD9x0TpBNzgqNQ
 uNBXDhmXLWwebbZJU4n4Oe2bxgRiTdcL/5XPXrM7Ue/uT7n/cM13NJK0ntYnSqNYyOUJswZPSfi
 E47XzH4KQbSjdmaltbh8Nkuny89ncMEPB9RK51SZSTLNrk5cVjMAvRSn/xC3Anmxazp+9e1DC05
 TZlAdC1VJyPxdp8NwAYRLHzMN5k1D3+B0czPKlYFWu34h9zryRnaPK0Ufnveisdfud+mrY+iLZN
 NIvH61sFhZl1xdJ4cSyxqyVKwEmBwZv8ibF3uWG3Nmkz2L0HpYbN5pk/Yk9NP0ocJ3WaW05xYUT
 F5
X-Received: by 2002:a05:6000:1a8d:b0:48e:3767:d885 with SMTP id
 ffacd0b85a97d-4ea5cea91abmr312590f8f.53.1797361594438; 
 Tue, 15 Dec 2026 11:06:34 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm284841f8f.41.2026.12.15.11.06.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:06:33 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Huth <thuth@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Peter Xu <peterx@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>
Subject: [PATCH 03/15] util/qemu-timer: Add MemReentrancyGuard to timer_{init,
 new}_full()
Date: Tue, 15 Dec 2026 19:06:15 +0000
Message-ID: <20261215190627.3850482-4-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215190627.3850482-1-peter.maydell@linaro.org>
References: <20261215190627.3850482-1-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a MemReentrancyGuard parameter to timer_init_full() and
timer_new_full(), so callers can specify a guard if they want to.
Since there are not many direct callers of these two "full" functions
we add the parameter here rather than having a new function
timer_init_full_guarded().

In a following commit we'll add _guarded() versions of some of the
simpler timer initialization functions, which are what most callers
will probably prefer over timer_init_full().

Cc: qemu-stable@nongnu.org
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Thomas Huth <thuth@redhat.com>
Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Message-id: 20261204131946.2175006-4-peter.maydell@linaro.org
---
 include/qemu/aio.h             |  8 ++++----
 include/qemu/timer.h           | 17 ++++++++++++-----
 net/slirp.c                    |  4 ++--
 tests/unit/ptimer-test-stubs.c |  4 +++-
 ui/input.c                     |  3 ++-
 util/qemu-timer.c              |  5 +++--
 rust/util/src/timer.rs         |  1 +
 7 files changed, 27 insertions(+), 15 deletions(-)

diff --git a/include/qemu/aio.h b/include/qemu/aio.h
index dbc5370eb03..b175d3f50d8 100644
--- a/include/qemu/aio.h
+++ b/include/qemu/aio.h
@@ -628,7 +628,7 @@ static inline QEMUTimer *aio_timer_new_with_attrs(AioContext *ctx,
                                                   int scale, int attributes,
                                                   QEMUTimerCB *cb, void *opaque)
 {
-    return timer_new_full(&ctx->tlg, type, scale, attributes, cb, opaque);
+    return timer_new_full(&ctx->tlg, type, scale, attributes, cb, opaque, NULL);
 }
 
 /**
@@ -648,7 +648,7 @@ static inline QEMUTimer *aio_timer_new(AioContext *ctx, QEMUClockType type,
                                        int scale,
                                        QEMUTimerCB *cb, void *opaque)
 {
-    return timer_new_full(&ctx->tlg, type, scale, 0, cb, opaque);
+    return timer_new_full(&ctx->tlg, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
@@ -670,7 +670,7 @@ static inline void aio_timer_init_with_attrs(AioContext *ctx,
                                              int scale, int attributes,
                                              QEMUTimerCB *cb, void *opaque)
 {
-    timer_init_full(ts, &ctx->tlg, type, scale, attributes, cb, opaque);
+    timer_init_full(ts, &ctx->tlg, type, scale, attributes, cb, opaque, NULL);
 }
 
 /**
@@ -690,7 +690,7 @@ static inline void aio_timer_init(AioContext *ctx,
                                   int scale,
                                   QEMUTimerCB *cb, void *opaque)
 {
-    timer_init_full(ts, &ctx->tlg, type, scale, 0, cb, opaque);
+    timer_init_full(ts, &ctx->tlg, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
diff --git a/include/qemu/timer.h b/include/qemu/timer.h
index 11bcc3f0d36..52f835a362b 100644
--- a/include/qemu/timer.h
+++ b/include/qemu/timer.h
@@ -394,6 +394,8 @@ int64_t timerlistgroup_deadline_ns(QEMUTimerListGroup *tlg);
  * @attributes: 0, or one or more OR'ed QEMU_TIMER_ATTR_<id> values
  * @cb: the callback to be called when the timer expires
  * @opaque: the opaque pointer to be passed to the callback
+ * @reentrancy_guard: A guard set when entering @cb to prevent
+ *    device-reentrancy issues. Optional; NULL for no guard.
  *
  * Initialise a timer with the given scale and attributes,
  * and associate it with timer list for given clock @type in @timer_list_group
@@ -406,7 +408,8 @@ int64_t timerlistgroup_deadline_ns(QEMUTimerListGroup *tlg);
 void timer_init_full(QEMUTimer *ts,
                      QEMUTimerListGroup *timer_list_group, QEMUClockType type,
                      int scale, int attributes,
-                     QEMUTimerCB *cb, void *opaque);
+                     QEMUTimerCB *cb, void *opaque,
+                     MemReentrancyGuard *reentrancy_guard);
 
 /**
  * timer_init:
@@ -423,7 +426,7 @@ void timer_init_full(QEMUTimer *ts,
 static inline void timer_init(QEMUTimer *ts, QEMUClockType type, int scale,
                               QEMUTimerCB *cb, void *opaque)
 {
-    timer_init_full(ts, NULL, type, scale, 0, cb, opaque);
+    timer_init_full(ts, NULL, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
@@ -485,6 +488,8 @@ static inline void timer_init_ms(QEMUTimer *ts, QEMUClockType type,
  * @attributes: 0, or one or more OR'ed QEMU_TIMER_ATTR_<id> values
  * @cb: the callback to be called when the timer expires
  * @opaque: the opaque pointer to be passed to the callback
+ * @reentrancy_guard: A guard set when entering @cb to prevent
+ *    device-reentrancy issues. Optional; NULL for no guard.
  *
  * Create a new timer with the given scale and attributes,
  * and associate it with timer list for given clock @type in @timer_list_group
@@ -507,10 +512,12 @@ static inline void timer_init_ms(QEMUTimer *ts, QEMUClockType type,
 static inline QEMUTimer *timer_new_full(QEMUTimerListGroup *timer_list_group,
                                         QEMUClockType type,
                                         int scale, int attributes,
-                                        QEMUTimerCB *cb, void *opaque)
+                                        QEMUTimerCB *cb, void *opaque,
+                                        MemReentrancyGuard *reentrancy_guard)
 {
     QEMUTimer *ts = g_new0(QEMUTimer, 1);
-    timer_init_full(ts, timer_list_group, type, scale, attributes, cb, opaque);
+    timer_init_full(ts, timer_list_group, type, scale, attributes,
+                    cb, opaque, reentrancy_guard);
     return ts;
 }
 
@@ -532,7 +539,7 @@ static inline QEMUTimer *timer_new_full(QEMUTimerListGroup *timer_list_group,
 static inline QEMUTimer *timer_new(QEMUClockType type, int scale,
                                    QEMUTimerCB *cb, void *opaque)
 {
-    return timer_new_full(NULL, type, scale, 0, cb, opaque);
+    return timer_new_full(NULL, type, scale, 0, cb, opaque, NULL);
 }
 
 /**
diff --git a/net/slirp.c b/net/slirp.c
index eea12e79816..298695a6766 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -212,7 +212,7 @@ static void *net_slirp_timer_new_opaque(SlirpTimerId id,
     t->cb_opaque = cb_opaque;
     timer_init_full(&t->timer, NULL, QEMU_CLOCK_VIRTUAL,
                     SCALE_MS, QEMU_TIMER_ATTR_EXTERNAL,
-                    net_slirp_timer_cb, t);
+                    net_slirp_timer_cb, t, NULL);
     return t;
 }
 #else
@@ -222,7 +222,7 @@ static void *net_slirp_timer_new(SlirpTimerCb cb,
     SlirpTimer *t = g_new(SlirpTimer, 1);
     timer_init_full(&t->timer, NULL, QEMU_CLOCK_VIRTUAL,
                     SCALE_MS, QEMU_TIMER_ATTR_EXTERNAL,
-                    cb, cb_opaque);
+                    cb, cb_opaque, NULL);
     return t;
 }
 #endif
diff --git a/tests/unit/ptimer-test-stubs.c b/tests/unit/ptimer-test-stubs.c
index da46dda32d2..2f18d626b37 100644
--- a/tests/unit/ptimer-test-stubs.c
+++ b/tests/unit/ptimer-test-stubs.c
@@ -37,7 +37,8 @@ bool qtest_allowed;
 void timer_init_full(QEMUTimer *ts,
                      QEMUTimerListGroup *timer_list_group, QEMUClockType type,
                      int scale, int attributes,
-                     QEMUTimerCB *cb, void *opaque)
+                     QEMUTimerCB *cb, void *opaque,
+                     MemReentrancyGuard *reentrancy_guard)
 {
     if (!timer_list_group) {
         timer_list_group = &main_loop_tlg;
@@ -48,6 +49,7 @@ void timer_init_full(QEMUTimer *ts,
     ts->scale = scale;
     ts->attributes = attributes;
     ts->expire_time = -1;
+    ts->reentrancy_guard = reentrancy_guard;
 }
 
 void timer_mod(QEMUTimer *ts, int64_t expire_time)
diff --git a/ui/input.c b/ui/input.c
index f40a9883701..846b936ba40 100644
--- a/ui/input.c
+++ b/ui/input.c
@@ -431,7 +431,8 @@ void qemu_input_event_send_key_delay(uint32_t delay_ms)
     if (!kbd_timer) {
         kbd_timer = timer_new_full(NULL, QEMU_CLOCK_VIRTUAL,
                                    SCALE_MS, QEMU_TIMER_ATTR_EXTERNAL,
-                                   qemu_input_queue_process, &kbd_queue);
+                                   qemu_input_queue_process, &kbd_queue,
+                                   NULL);
     }
     if (queue_count < queue_limit) {
         qemu_input_queue_delay(&kbd_queue, kbd_timer,
diff --git a/util/qemu-timer.c b/util/qemu-timer.c
index 6658e5e623d..946c3dab13d 100644
--- a/util/qemu-timer.c
+++ b/util/qemu-timer.c
@@ -352,7 +352,8 @@ int qemu_poll_ns(GPollFD *fds, guint nfds, int64_t timeout)
 void timer_init_full(QEMUTimer *ts,
                      QEMUTimerListGroup *timer_list_group, QEMUClockType type,
                      int scale, int attributes,
-                     QEMUTimerCB *cb, void *opaque)
+                     QEMUTimerCB *cb, void *opaque,
+                     MemReentrancyGuard *reentrancy_guard)
 {
     if (!timer_list_group) {
         timer_list_group = &main_loop_tlg;
@@ -363,7 +364,7 @@ void timer_init_full(QEMUTimer *ts,
     ts->scale = scale;
     ts->attributes = attributes;
     ts->expire_time = -1;
-    ts->reentrancy_guard = NULL;
+    ts->reentrancy_guard = reentrancy_guard;
 }
 
 void timer_deinit(QEMUTimer *ts)
diff --git a/rust/util/src/timer.rs b/rust/util/src/timer.rs
index f8e65c9a0ac..9533b34deb8 100644
--- a/rust/util/src/timer.rs
+++ b/rust/util/src/timer.rs
@@ -85,6 +85,7 @@ pub fn init_full<T, F>(
                 attributes as c_int,
                 Some(timer_cb),
                 (opaque as *mut T).cast::<c_void>(),
+                ::core::ptr::null_mut(),
             )
         }
     }
-- 
2.43.0


