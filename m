Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77B1606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuKmDIGs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdSnQ-0006A2-Hl; Tue, 15 Dec 2026 08:42:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1xdPZq-0004IW-No
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:16:10 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luca.boccassi@gmail.com>)
 id 1xdPZo-0004dr-Ec
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 05:16:10 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so4323975e9.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 02:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797329766; x=1797934566; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5I0PrXJ/FMjOMI/+qMoIxUtKoewaFioG5/F09qRblSE=;
 b=LuKmDIGsbAuJU1QtjQ46ji+cikjkgiFPEh4OIFxxQU+ne4kG/xDkWZJYpzCmzgOCC3
 lDS0bxUyMFk7ArZ37v/S3gdmukLD0XUTpKlWcbJdvyImK5+rvxEroaZqT2yF5fppdzXt
 EuTB9YpM8oP191Ptf9kSsGe4ebaegjigjA5yUn5kJr6XfFi5H40DvAZt2SwIxpbEasU9
 B866lXlnJ/ZqpdnNyJiqcALXVcXrYkBIq3MMk9VAuLNXRUeaE3nDIl81GApaqduQUmhi
 eFA/a9uba0paFDtFJ9Wu3ve00gl3aKU4rnPR0GYgacE9ulIdXti2BiXlY8zLQwY5J4/s
 sYig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797329766; x=1797934566;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5I0PrXJ/FMjOMI/+qMoIxUtKoewaFioG5/F09qRblSE=;
 b=df1oiq0W89dVEiZLT4NAeFcb/0TPYTkUT+oCqMI81x8Iw7xurEO8R+TQQgagM6lzSn
 UuL7R+u7OosNyPH/uW6Jrf+vNVFWOXVulOoXIIuyYBua5rqDnVA4QB3+oCEBFo/T1Co+
 3aA9oayXLbCzLMnseWj+SPfSHjr/QoGoiiZzO2CgsU8/dPqmtFf1LY3IWEINLJVtsypj
 ZUJkIoHsNPk0+1GR8QUQukRVEqdLVqc2lLyl255TLX/0GgPSyVZvwGBUu45Xctqa2CqD
 b8gUSX6XnCEDQXf1fuH/EVJPj2ehTaYAQFCybHXH5B0KxRPHUEh9I+YlerSBQVLC8bOW
 uqnw==
X-Gm-Message-State: APuU4Z9AiJEaVa+BITGIyZg/hBch08Sz4UK/BujvCeXj5Zv+dZ7zlWTh
 yDEtBs6WqCjsL+/boqkLkDTyDzuOEFamqrVejOPhTCmkjWPESeZQYf9B8mnUtQ==
X-Gm-Gg: AZFdTZeeGiwI5JcItlxIZTGyzyK+e02zF7Aq5k4WbhlQ7oywgFpAiQ72dD75wOgENdN
 LwjdHkycDii+0Q2j4DS2d5sY3IgbD/++8qAczG4J5OTfH6QvH1/yiYoALLJDAtUt0zbBrby55ls
 UNbCDrjOQFH4jAGFHPc9xbQWpVIJqjFxavB1fpl+9eqF6ulMyPKXYqjPDqiPVUN5iJ78wY8oOrE
 F28DmD3RrlqtqYug7i9sFaK6ACMozCdDM7wgufYGubI444sdrcmu4pZVTnAjUx2UFee/D9q3WML
 M1uxAnJcpxDSM2OMQy6SMNe8MnR078qf1PD4bRQsmcBjGqA8ye/Iefi2zQ0twMFhdUohyOJGyJ0
 yD2iad1d9VGQMSUd1bNIILRXwPXxraZegE7eJFHVrFIBh3csr+HsohiVveoqwLoRB0UkATVW1+5
 GiaE6zADuaYVxKXog9k16ZZuFQoz/MS4ITVeZixWXilV1YXHilNeObQG4XMMvaGhxOCCph1BGqd
 CzbLUKEJaVSg/xBk8l+QXnkCok9vc6ysLPu6AwgJWhRWrle3l5xtlymyP3ZfeXgYNDwE0Wf/230
 RBo1xslokArz5Ud7MsD1ewgY0ZX6OFWk/vjpRhLCT9Q18tAC7QjZs1iJ
X-Received: by 2002:a05:600c:4f43:b0:4bc:3399:c9ad with SMTP id
 5b1f17b1804b1-4bd8c2eeb82mr32076055e9.13.1797329766026; 
 Tue, 15 Dec 2026 02:16:06 -0800 (PST)
Received: from localhost ([2a01:4b00:d036:ae00:bd11:2c39:5c67:8d42])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc2144sm37132455e9.8.2026.12.15.02.16.05
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:16:05 -0800 (PST)
From: luca.boccassi@gmail.com
To: qemu-devel@nongnu.org
Subject: [PATCH] aio-posix: rearm io_uring watches when GLib is polling
Date: Tue, 15 Dec 2026 10:15:23 +0000
Message-ID: <20261215101559.1887252-1-luca.boccassi@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=luca.boccassi@gmail.com; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:42:08 -0500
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Luca Boccassi <luca.boccassi@gmail.com>

In the systemd CI we are seeing guests running QEMU+EDK2+swtpm hang in
the firmware while measurements are taken in roughly 1 in 20 runs,
across all distributions. With trial and error, the issue became
unreproducible once the io-uring backend was disabled via seccomp,
forcing QEMU to fallback to polling.

This seemed to match other reports in the
https://gitlab.com/qemu-project/qemu/-/work_items/4581 issue.

It seems like a direct aio_poll() can consume a one-shot watch after
GLib prepares to poll, so the main thread never gets waken while the
firmware is waiting for the measurement response to arrive from swtpm,
and everything gets stuck. Submit the queued rearm before returning so
the next event wakes GLib and unstucks the main thread.

Fixes: d1f42b600a50 ("aio: remove aio_context_use_g_source()")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4581
Signed-off-by: Luca Boccassi <luca.boccassi@gmail.com>
---
Rerun the systemd CI that was hanging a couple thousands times with
this change and it doesn't hang anymore.

 include/qemu/aio.h    |  3 ++-
 tests/unit/test-aio.c | 45 +++++++++++++++++++++++++++++++++++++++++++
 util/aio-posix.c      |  9 +++++++++
 3 files changed, 56 insertions(+), 1 deletion(-)

diff --git a/include/qemu/aio.h b/include/qemu/aio.h
index dbc5370eb0..67321029f6 100644
--- a/include/qemu/aio.h
+++ b/include/qemu/aio.h
@@ -136,7 +136,8 @@ typedef struct {
      * @ctx: the AioContext
      *
      * Prepare for the glib event loop to wait for events instead of the usual
-     * ->wait() call. See glib's GSourceFuncs->prepare().
+     * ->wait() call. Also called after aio_poll() if GLib has prepared its
+     * pollfds but not yet checked them. See glib's GSourceFuncs->prepare().
      */
     void (*gsource_prepare)(AioContext *ctx);
 
diff --git a/tests/unit/test-aio.c b/tests/unit/test-aio.c
index b3ca4d8a59..c1a60ca618 100644
--- a/tests/unit/test-aio.c
+++ b/tests/unit/test-aio.c
@@ -445,6 +445,50 @@ static void test_source_flush(void)
     g_assert(!g_main_context_iteration(NULL, false));
 }
 
+/* Ensure glib sees the 2nd event after aio_poll() consumes the 1st. */
+static void test_source_rearm(void)
+{
+    GMainContext *mc = g_main_context_default();
+    EventNotifierTestData data = { .active = 2 };
+    g_autofree GPollFD *fds = NULL;
+    int priority, timeout, nfds;
+
+    g_assert_cmpint(event_notifier_init(&data.e, false), ==, 0);
+    set_event_notifier(ctx, &data.e, event_ready_cb);
+    while (g_main_context_iteration(mc, false)) {
+    }
+
+    g_assert(g_main_context_acquire(mc));
+    g_assert(!g_main_context_prepare(mc, &priority));
+    nfds = g_main_context_query(mc, priority, &timeout, NULL, 0);
+    fds = g_new(GPollFD, nfds);
+    g_assert_cmpint(g_main_context_query(mc, priority, &timeout, fds, nfds),
+                    ==, nfds);
+
+    /*
+     * A vCPU can take the BQL and run aio_poll() after GLib has prepared
+     * its pollfds. Consume the first event through that path.
+     */
+    g_assert_cmpint(event_notifier_set(&data.e), ==, 0);
+    while (data.n == 0) {
+        aio_poll(ctx, true);
+    }
+
+    /* Only the second write should wake the already prepared poll set. */
+    g_assert_cmpint(g_poll(fds, nfds, 0), ==, 0);
+    g_assert_cmpint(event_notifier_set(&data.e), ==, 0);
+    g_assert_cmpint(g_poll(fds, nfds, 100), >, 0);
+    g_assert(g_main_context_check(mc, priority, fds, nfds));
+    g_main_context_dispatch(mc);
+    g_assert_cmpint(data.n, ==, 2);
+    g_main_context_release(mc);
+
+    set_event_notifier(ctx, &data.e, NULL);
+    while (g_main_context_iteration(mc, false)) {
+    }
+    event_notifier_cleanup(&data.e);
+}
+
 static void test_source_bh_schedule(void)
 {
     BHTestData data = { .n = 0 };
@@ -865,6 +909,7 @@ int main(int argc, char **argv)
     g_test_add_func("/aio-gsource/bh/callback-delete/many", test_source_bh_delete_from_cb_many);
     g_test_add_func("/aio-gsource/bh/flush",                test_source_bh_flush);
     g_test_add_func("/aio-gsource/event/add-remove",        test_source_set_event_notifier);
+    g_test_add_func("/aio-gsource/event/poll-rearm",        test_source_rearm);
     g_test_add_func("/aio-gsource/event/wait",              test_source_wait_event_notifier);
     g_test_add_func("/aio-gsource/event/wait/no-flush-cb",  test_source_wait_event_notifier_noflush);
     g_test_add_func("/aio-gsource/event/flush",             test_source_flush_event_notifier);
diff --git a/util/aio-posix.c b/util/aio-posix.c
index df1c213ce5..9dde55780a 100644
--- a/util/aio-posix.c
+++ b/util/aio-posix.c
@@ -755,6 +755,15 @@ bool aio_poll(AioContext *ctx, bool blocking)
 
     progress |= timerlistgroup_run_timers(&ctx->tlg);
 
+    /*
+     * GLib may already be waiting on the ring fd while a vCPU runs aio_poll()
+     * under the BQL. Now that the handlers have consumed their events, submit
+     * any pending one-shot poll rearms.
+     */
+    if (qatomic_read(&ctx->notify_me) & 1) {
+        ctx->fdmon_ops->gsource_prepare(ctx);
+    }
+
     return progress;
 }
 
-- 
2.56.1


