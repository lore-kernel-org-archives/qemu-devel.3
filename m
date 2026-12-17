Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B66C606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeiFvVB2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe3t9-0007Wp-9M; Thu, 17 Dec 2026 00:18:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xe1Lm-0004Kr-8k
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:36:10 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xe1Lj-00054Q-TZ
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:36:10 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3869f03af6aso218524eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797474966; x=1798079766; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d2SosmqKAVxM0xflUR1Nt/YyXQMC/qWqSCxxcAH0oyA=;
 b=KeiFvVB2LmIkmq5fTAqqQbo9z25BsRIgjg8oJVqALf1CQyiydefdHt840Bvppzcwps
 hGFMPQUem0VeyQXW6fh08N2Uiy9zt5TkWG2Dqz+gF94BOiYYdWZOQcIm+ymWu6gwC5vg
 FCX+Y5adikJjT/LpQOwR6T2nbbTUZfbo9aYX2RPKAf4SWAm2CNBqHYVfcM6viUzWOllu
 4CDd17FZkfuOPPpIVTTnn28rCTRAfo429v7Tfas9tDk+l1TJsGBxnbglt3dnMADL/fdi
 NDUHhRhJhcDExxlGUAJAjvfHDr9aUAhI+nTNBnRlTwvmPhhO+l6Xl4D6rEXMoO5i7Jw9
 gzsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797474966; x=1798079766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d2SosmqKAVxM0xflUR1Nt/YyXQMC/qWqSCxxcAH0oyA=;
 b=gFHJoXvjiaDuFXnFtf/jOQnvXqEVmULmdmTwd1puHUIUWkymwA/udybUwMKVqRt3o7
 8/XEu14DzSlCWGln3d0EalgVQfx2mdHDT9flZ4ZO87GABone0ZAQ/ikh3MF+EOWgIbiy
 Hi0CsxJ2BMXhCaSRXUZP8cOb1FQGAU7mr3fg5q6bN6/rE7fLirj+TXr+Z85D6YSex3cG
 BXZImfi4hmXaXd02ABLT7o+/KzTpEHO1UEVbNrFatG3hEr5yTjXi0MDGbmU7QpB8zYmz
 fTkBOf5f8BvPvOZg04YlnZ0nyBVq1uL7DPgBfCQJzYPWIJ2cQ+kEizthcCfPlgAetigO
 L5tg==
X-Gm-Message-State: AB4q+uFb1k1vsJ3xKZjb4ZuyqP1iWomk2vegmOJ+xOSdWxFac0aWRAwu
 wbOp97a8vtcySikS/VjKxKPaZYVzilgvVYG7Lu5moATH2NIrsj3s8Jk3zqkXFg==
X-Gm-Gg: AZFdTZcs6f2REdNl8re8Pn9leno8bRVXaKrb7ZO4Nc6QYqeCv6FZu1KdJIJgAI+kA2k
 R5z+3zY1oD54arF/HqZL0dchJcajDidczg/uMWFUoXPBWbxnCrTNF8Rq3EmSJLBmbpzT97rKbLO
 H+3cXNjdQXrCDpvAF0i2BoU6+B4e8wdME4BB8/M6sOIEZUCUR9syutpvWMeqFKFSyQj3FuL8RfU
 hhM8uXMwFHfGXt/UMQhHzuK0Fb8jtBPlyp+rKl1kVR5RNY9Suy7w5QvGLzaVNcPHSa9F0Wh4IKW
 Y8A8VFUANFD9/pJjrJwkaDz1RKVI/HT86eCcY37TBZKT+yygM+YNGJkXyBIjBsk/aXa03LTtUjx
 ScWA+fSndGwpTe2ZH2My4+riDsjG4fbFVzvWhUedcCwEKvWdsOcdXETaxBKv02uj+ItjJje93EC
 H5e2rMmSNt9sgFFXf4fPgunflq47dsK5ygHn7b5mtg6dqxeNGujEKsnsA2jsJ5sHko8FzGUXrwM
 bQHsqXmMbG+7gB9uH6lZl6fIocMc/LRVcdzxtAvAivLkIA0JK+f4Vv6gudJnsTHRnWYTuOl5QeT
 K8dVCX1lvd6rptqhrwnDWtRH/dKQfffZPT96SzPl9iTkgigVFyzLrDK1dPcl9KCigrP81xYCAh9
 kPR7PpYozIPxzLIs=
X-Received: by 2002:a05:7300:b90b:b0:386:6c8e:b4f7 with SMTP id
 5a478bee46e88-38a7263a5f1mr418031eec.12.1797474966263; 
 Wed, 16 Dec 2026 18:36:06 -0800 (PST)
Received: from sjc-mpif4.attlocal.net
 ([2600:1700:38c1:3ae0:7886:a5cb:2b9a:bbe2])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a30a7csm15613343eec.17.2026.12.16.18.36.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 18:36:06 -0800 (PST)
From: Chakravarthy Arisetty <arisetty@gmail.com>
X-Google-Original-From: Chakravarthy Arisetty <carisett@akamai.com>
To: qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: [PATCH 2/2] qapi/tpm: add query-tpm-health command and
 TPM_HEALTH_CHANGED event
Date: Wed, 16 Dec 2026 18:36:01 -0800
Message-ID: <20261217023601.32726-3-carisett@akamai.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217023601.32726-1-carisett@akamai.com>
References: <20261217023601.32726-1-carisett@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=arisetty@gmail.com; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 17 Dec 2026 00:18:41 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the TPM backend ping check over QMP via a new query-tpm-health
command returning health status and round-trip latency per backend, and
emit edge-triggered TPM_HEALTH_CHANGED events when an emulator backend
transitions between healthy and unresponsive states.

AI-used-for: code, docs
Signed-off-by: Chakravarthy Arisetty <carisett@akamai.com>
---
 backends/tpm/tpm_emulator.c | 16 ++++++++++-
 qapi/tpm.json               | 55 +++++++++++++++++++++++++++++++++++++
 system/tpm.c                | 37 +++++++++++++++++++++++++
 3 files changed, 107 insertions(+), 1 deletion(-)

diff --git a/backends/tpm/tpm_emulator.c b/backends/tpm/tpm_emulator.c
index 6c7cbd519b..9beb0c22d8 100644
--- a/backends/tpm/tpm_emulator.c
+++ b/backends/tpm/tpm_emulator.c
@@ -47,6 +47,7 @@
 #include "qom/object.h"
 #include <poll.h>
 #include "chardev/char-socket.h"
+#include "qapi/qapi-events-tpm.h"
 
 #define TYPE_TPM_EMULATOR "tpm-emulator"
 OBJECT_DECLARE_SIMPLE_TYPE(TPMEmulator, TPM_EMULATOR)
@@ -94,6 +95,7 @@ struct TPMEmulator {
     QEMUTimer *ping_timer;
     bool ping_timer_enabled;
 
+    bool is_healthy;
     bool pending_stale_ping;
 };
 
@@ -315,13 +317,24 @@ static void tpm_emulator_ping_timer_cb(void *opaque)
     TPMEmulator *tpm_emu = TPM_EMULATOR(opaque);
     TPMBackend *tb = TPM_BACKEND(tpm_emu);
     Error *local_err = NULL;
+    int ret;
 
     if (!tpm_emu->ping_timer_enabled) {
         return;
     }
 
-    if (tpm_emulator_ping(tb, TPM_EMULATOR_PING_TIMEOUT_MS, &local_err) < 0) {
+    ret = tpm_emulator_ping(tb, TPM_EMULATOR_PING_TIMEOUT_MS, &local_err);
+    if (ret < 0) {
+        if (tpm_emu->is_healthy) {
+            tpm_emu->is_healthy = false;
+            qapi_event_send_tpm_health_changed(
+                tb->id, false, error_get_pretty(local_err));
+        }
         error_report_err(local_err);
+    } else if (!tpm_emu->is_healthy) {
+        tpm_emu->is_healthy = true;
+        qapi_event_send_tpm_health_changed(
+            tb->id, true, "swtpm responded to PTM_PING");
     }
 
     if (tpm_emu->ping_timer && tpm_emu->ping_timer_enabled) {
@@ -883,6 +896,7 @@ static int tpm_emulator_handle_device_opts(TPMEmulator *tpm_emu, QemuOpts *opts)
         goto err;
     }
 
+    tpm_emu->is_healthy = true;
     tpm_emulator_ping_timer_start(tpm_emu);
     return tpm_emulator_block_migration(tpm_emu);
 
diff --git a/qapi/tpm.json b/qapi/tpm.json
index 6d94be656a..5df6c943a6 100644
--- a/qapi/tpm.json
+++ b/qapi/tpm.json
@@ -177,3 +177,58 @@
 ##
 { 'command': 'query-tpm', 'returns': ['TPMInfo'],
   'if': 'CONFIG_TPM' }
+
+##
+# @TPMHealthInfo:
+#
+# Health status of a TPM backend.
+#
+# @id: The TPM backend ID (e.g., "tpm0").
+#
+# @healthy: True if the TPM backend responded within timeout.
+#
+# @latency-ms: Round-trip ping time in milliseconds (when healthy).
+#
+# @error: Error description if @healthy is false.
+#
+# Since: 11.3
+##
+{ 'struct': 'TPMHealthInfo',
+  'data': { 'id': 'str',
+            'healthy': 'bool',
+            '*latency-ms': 'int',
+            '*error': 'str' },
+  'if': 'CONFIG_TPM' }
+
+##
+# @query-tpm-health:
+#
+# Actively ping all configured TPM backends and return health.
+#
+# @timeout-ms: Optional timeout in milliseconds (default: 1000).
+#
+# Returns: A list of @TPMHealthInfo objects.
+#
+# Since: 11.3
+##
+{ 'command': 'query-tpm-health',
+  'data': { '*timeout-ms': 'int' },
+  'returns': ['TPMHealthInfo'],
+  'if': 'CONFIG_TPM' }
+
+##
+# @TPM_HEALTH_CHANGED:
+#
+# Emitted when a TPM backend changes health state.
+#
+# @id: The TPM backend ID.
+#
+# @healthy: Current health state (false on timeout, true on recovery).
+#
+# @reason: Diagnostic message explaining the state transition.
+#
+# Since: 11.3
+##
+{ 'event': 'TPM_HEALTH_CHANGED',
+  'data': { 'id': 'str', 'healthy': 'bool', 'reason': 'str' },
+  'if': 'CONFIG_TPM' }
diff --git a/system/tpm.c b/system/tpm.c
index 903b29c043..844e3acd1b 100644
--- a/system/tpm.c
+++ b/system/tpm.c
@@ -13,6 +13,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/timer.h"
 
 #include "qapi/error.h"
 #include "qapi/qapi-commands-tpm.h"
@@ -210,6 +211,42 @@ TPMInfoList *qmp_query_tpm(Error **errp)
     return head;
 }
 
+TPMHealthInfoList *qmp_query_tpm_health(bool has_timeout_ms,
+                                        int64_t timeout_ms,
+                                        Error **errp)
+{
+    TPMBackend *drv;
+    TPMHealthInfoList *head = NULL, **tail = &head;
+    int timeout = has_timeout_ms ? (int)timeout_ms : 1000;
+
+    if (timeout <= 0) {
+        error_setg(errp, "timeout-ms must be greater than 0");
+        return NULL;
+    }
+
+    QLIST_FOREACH(drv, &tpm_backends, list) {
+        Error *local_err = NULL;
+        TPMHealthInfo *info = g_new0(TPMHealthInfo, 1);
+        int64_t start_ns = qemu_clock_get_ns(QEMU_CLOCK_REALTIME);
+
+        info->id = g_strdup(drv->id);
+        if (tpm_backend_ping(drv, timeout, &local_err) == 0) {
+            int64_t elapsed_ns =
+                qemu_clock_get_ns(QEMU_CLOCK_REALTIME) - start_ns;
+            info->healthy = true;
+            info->has_latency_ms = true;
+            info->latency_ms = elapsed_ns / 1000000;
+        } else {
+            info->healthy = false;
+            info->error = g_strdup(error_get_pretty(local_err));
+            error_free(local_err);
+        }
+
+        QAPI_LIST_APPEND(tail, info);
+    }
+    return head;
+}
+
 TpmTypeList *qmp_query_tpm_types(Error **errp)
 {
     unsigned int i = 0;
-- 
2.50.1 (Apple Git-155)


