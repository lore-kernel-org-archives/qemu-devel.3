Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2875F606A683
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VzM24wUE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaW8-0002lf-EL; Fri, 18 Dec 2026 11:09:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVD-00012H-6I
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:21 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaVA-0001wt-L7
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:14 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so16478195e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610089; x=1798214889; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kqc5lfKz1SXuDxPvJsmSV6JSnQ0uxqwMUvs197E+zh0=;
 b=VzM24wUEELnVCHTS3HEyO6+fNEvKDMzQsG/K1Kjnpyf/YYl/8aYv5V5BzdtpUo2C30
 Ekl4hX/Nn4ezr/9aASTZxQyg6jWWUjPZqp0oVsauOLYpEryS4HXm9ES3+CKnPSq7tK4U
 iQZB3WaUH0fXP1SgWbTkXmyyU56RhzTfrIUYzQh4CLRL46DEM1/QtGZrw27imYOSb5QL
 maZiQzkHD4iX+mRk5clwql/Px7T2d2PTp7iWFENs7wKbC4pGELnNRg40L9ouP7hVj9zL
 w1PE0tpNIsjj9yqqM+cqXxmV788eYdn0tjiJUf+u25xEeN7bZpsCU4biNL707GBkje6D
 SD6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610089; x=1798214889;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=kqc5lfKz1SXuDxPvJsmSV6JSnQ0uxqwMUvs197E+zh0=;
 b=w+ISkJQunep/qdDLx0XJ5HuajlvSyedYCFWiEtBf1Bfne2Au/dYN2cuouRtLnlrC19
 BGQaPKihOWMdIYO+xw+drOJuRCZSBh1J//eVXvvQlrBHg8hz3McAe+xdPljobLOUUXFQ
 DKUzsb7YRBU53ULIuJ/h/td8UIf+Wj69zUaDtqDW8qTwDKigbSIeslHhjz/3LZuZ2Td7
 r0oQrYDDgoFivipLTm2jwQECJnfalpDu+Y1q9tIRJuoREg7uG4nHSfiZkoCJsPOzE4CU
 41e7k62RqTuWlpyng1YvUQWKQKYhrCQ/dj2Px1Dc5gkDfCkcF0s3P7o4c8dmVw4P2gGt
 4X6Q==
X-Gm-Message-State: AB4q+uG+cAz1MVbPN6oolgma80kYL1llyssWAbduwmXd3DzbeaZOPzIw
 brM8UE8w7uu0aXy7IpRr0W6HYad5pimfwV713XcZl6kGTry0OjfBY9TK8T2Q17B+zFsYsgXb+17
 xkqIi6Ro=
X-Gm-Gg: AZFdTZdz8ps/HiRsrEZoyc+dkaNTCAjpyroyHN4meboakxvYkQFcYIOaqmQOGh66DcF
 rJvgdPebMIYxX4j5Hu2wAfn6YtPNWP2a6Y+lCBm+aY9kTG5xf1mROEpeC6HScSnDfw4VI8reOyI
 VXvi44cC1qaAsTt3Bkyqf5PRlWPNl60psj3bJDLsxWkO4AWzTE5wkNrLkLbVvpKiCk63XhBP7L6
 DGQ1HCMFiivhN3GdtxbTcCEqvdBGkk5ZvMhIW2hIZ2xxbmv0+uDcnixiYAObJMeZLz9lutUQtjM
 P+b1Z+RPxFgPiblnX/iBVwcIzx/9PT/4okrdm6G2+YG5f3AM2kk+KyMw1Pthxvs6US9ueJBTU7c
 Ix9kMuB1JMLVPosU/SCk2I1IpO89kPRSZqLRM4ZrbWSiFubv5togai5m0cFjK3P0Bgq+VPUmfeQ
 svyN78EuUn2YuNOEqaLGha4/1rpuInhhoqbZ7YF9Tu5bD0L+jQOwRM8O7oLoQZ+mlG/uMehiaGw
 LP6vWKuyqIBIeU9GNcV3/WRnikBBf+1vFMRmohUIrJbnObA/C8jevcO4lGvpHy0l89zzYv83B+R
 FGj2YHutTdDI18f56mfaw3PA7ybpRJd73g2ykBgUnKl/HxRI677sI0lc6VCQs4+FKCGCUlhBdMj
 tf5fI+Sf9RClSaoATSyGyTqSPamBHyXiJGO4zGDDVmC2aTRvGWQ/BoUQ=
X-Received: by 2002:a05:600c:e552:b0:4bb:d58e:eaa8 with SMTP id
 5b1f17b1804b1-4bd9df4b2dbmr86166685e9.1.1797610089492; 
 Fri, 18 Dec 2026 08:08:09 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.08
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:08 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 33/42] util/qemu-timer: Add MemReentrancyGuard to timer_{init,
 new}_full()
Date: Fri, 18 Dec 2026 16:07:27 +0000
Message-ID: <20261218160736.656188-34-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x336.google.com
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
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Message-id: 20261215190627.3850482-4-peter.maydell@linaro.org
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


