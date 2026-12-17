Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E02606A321
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 05:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N22zrLI5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe3t6-0007U4-6l; Thu, 17 Dec 2026 00:18:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xe1Ll-0004Ki-P9
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:36:09 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <arisetty@gmail.com>)
 id 1xe1Lj-00050m-GH
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:36:09 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so362508eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797474966; x=1798079766; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GAwn9MqUMC5lVu8N3idaVGltCNcrE7JL9Hvxo4Xo1yY=;
 b=N22zrLI5IOSEAfNuAKYKat6Tbq1jdKxitw69f0JxNlf0gwRKdAq5kK6dJCisHZh1Ny
 zVFJ0dkKNlKWVZwUv2M1w/hFPOfKNYcJ++k7bU9gVtJMzJlDJxd8yfp39h2psQdj6nt5
 6iMYkItULgFe4KA+eK7dFuavYxXu4h1IvEgqv3gbdct/skJkatz+/47YTHj0LW2G+zgA
 +Rm8Cu14zuMbzB9EG8dZoDuEfq4MCHWwiw5u/j31Cyz/WXvw6EbiEHVYYrk1KbOwfPvo
 yJejWTBUNwNGrzTQBpxLWvRWP0BwM85J2vpGtYGVRoYEgleKUytw6HnD8b1Qh7l7oxpU
 h46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797474966; x=1798079766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GAwn9MqUMC5lVu8N3idaVGltCNcrE7JL9Hvxo4Xo1yY=;
 b=QpnBOyTu5pwE77RVNLzAhiPAQX7kGSytOauYSXgcm2938U76z+fBw9qZ0JnVWnwzNq
 ucCVSr1v6+WkBwfm5nR29j9o+RVEcaSvQgM+psWAd0uawC4J9Gjx4rAxNPRVhqWl5vPc
 OgdDff4o4FOlXirLD71QShj+JNCmp5cj7CXMH40PoELMRMg1Ju0oLYFa7woUII0BWpJ8
 yc3TzgGMasxUBq2oA+IyEh3WXTdK5lIO3ryPIPIatQwAXqwG157cDhJ0yae9Cc4pHS3K
 u+Pq2QB/l6b+KsdxUye4sQw3UazTFqkC/Qw9laCdtc3dro+xYGiJzeCiF7zTI8HAgyLo
 qXsg==
X-Gm-Message-State: AB4q+uEAdIH2E08iPueLyaz2o0SW+Osu5g/Mn0G4YvxS2peoYYzrXro5
 JAXx38M1lioZtYF4Rm7lllSQVeR7gS+I1r4pihypw93/SSrhtJ6EXmfbndsdtQ==
X-Gm-Gg: AZFdTZcgwbEYy+d8jvFJybC9DuNpyS8H/Esh+PN0MmtfMYkRU524qaEbq1qUwbP3tVA
 x+ABiDCz7PqACciLftK0dHrMoet00y4QchTTSWllHYeM/BSE1K9K2ecCBjiheuXosBshbK5TpcZ
 4tgOZCmDKCMQuDQELq37xRDDhleH3a9xTzj9AElgV0xbvGYDFPXWpZHoHymlpc+gCLlxsnmXqHb
 9daEBU+xi880U4EbCK1PBhLZvWnd8AbKIzR2IodaIRid0BpYru6H043hE+FC5MG6geDlEFUuYp+
 1gjB8ZHFamCtSktuNSzEhDV33qhIsvrBp6Xgm+8hLnrMaHyJqPfz2E3Njcx3sqEhN+k5E6Hbr+6
 CqaG9OucwUMnK5PLgoi0SiaX32IKMXTRLU76VgNXI5Qk5Bf15JOuMx+3pNseyeLmnnI3rUFi+E9
 uTIKsveI/cYZErEgI1cF21wErKfZpa7jZGZZ/QSFtyzhk2u9Qq1YX3FEqI3yji6nHergyw4wsTi
 8rADF9sEHPRmZLE4RkT3CQZVU3j01Un5kdghn2qkFBOCoIUuYsb4EGSp9qVLsOrX2YcJXt4dTos
 GkNUHlF2Fg3cUjZKCfDOnPf/PV1mf4zQTqYGjAHCW/62gUF+hmXWYDrEvfhQBLE1AGA0sszd0sz
 yw5LXN2jQnbTP4QaG
X-Received: by 2002:a05:7300:cb85:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-38a725f6542mr405920eec.11.1797474965641; 
 Wed, 16 Dec 2026 18:36:05 -0800 (PST)
Received: from sjc-mpif4.attlocal.net
 ([2600:1700:38c1:3ae0:7886:a5cb:2b9a:bbe2])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a30a7csm15613343eec.17.2026.12.16.18.36.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 18:36:05 -0800 (PST)
From: Chakravarthy Arisetty <arisetty@gmail.com>
X-Google-Original-From: Chakravarthy Arisetty <carisett@akamai.com>
To: qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
Subject: [PATCH 1/2] backends/tpm: add PTM_PING health check over swtpm
 control channel
Date: Wed, 16 Dec 2026 18:36:00 -0800
Message-ID: <20261217023601.32726-2-carisett@akamai.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217023601.32726-1-carisett@akamai.com>
References: <20261217023601.32726-1-carisett@akamai.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=arisetty@gmail.com; helo=mail-dy1-x1335.google.com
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

Add CMD_PING (0x14) / PTM_PING support to the TPM emulator backend along
with a periodic health-check timer and a generic tpm_backend_ping()
interface to detect hung or unresponsive swtpm processes.

Track timed-out pings and drain any delayed response bytes before
issuing subsequent control commands (such as CMD_SET_LOCALITY or
CMD_CANCEL_TPM_CMD) so the control channel stays synchronized when swtpm
resumes.

AI-used-for: code
Signed-off-by: Chakravarthy Arisetty <carisett@akamai.com>
---
 backends/tpm/tpm_backend.c   |  12 +++
 backends/tpm/tpm_emulator.c  | 179 +++++++++++++++++++++++++++++++++++
 backends/tpm/tpm_ioctl.h     |   2 +
 include/system/tpm_backend.h |   4 +
 4 files changed, 197 insertions(+)

diff --git a/backends/tpm/tpm_backend.c b/backends/tpm/tpm_backend.c
index 8cf80043ac..16ade86e8a 100644
--- a/backends/tpm/tpm_backend.c
+++ b/backends/tpm/tpm_backend.c
@@ -174,6 +174,18 @@ TPMInfo *tpm_backend_query_tpm(TPMBackend *s)
     return info;
 }
 
+int tpm_backend_ping(TPMBackend *tb, int timeout_ms, Error **errp)
+{
+    TPMBackendClass *k = TPM_BACKEND_GET_CLASS(tb);
+
+    if (!k->ping) {
+        error_setg(errp, "TPM backend '%s' does not support health ping",
+                   tb->id);
+        return -1;
+    }
+    return k->ping(tb, timeout_ms, errp);
+}
+
 static void tpm_backend_instance_finalize(Object *obj)
 {
     TPMBackend *s = TPM_BACKEND(obj);
diff --git a/backends/tpm/tpm_emulator.c b/backends/tpm/tpm_emulator.c
index 0c9e32f36a..6c7cbd519b 100644
--- a/backends/tpm/tpm_emulator.c
+++ b/backends/tpm/tpm_emulator.c
@@ -45,12 +45,17 @@
 #include "chardev/char-fe.h"
 #include "trace.h"
 #include "qom/object.h"
+#include <poll.h>
+#include "chardev/char-socket.h"
 
 #define TYPE_TPM_EMULATOR "tpm-emulator"
 OBJECT_DECLARE_SIMPLE_TYPE(TPMEmulator, TPM_EMULATOR)
 
 #define TPM_EMULATOR_IMPLEMENTS_ALL_CAPS(S, cap) (((S)->caps & (cap)) == (cap))
 
+#define TPM_EMULATOR_PING_INTERVAL_MS 5000
+#define TPM_EMULATOR_PING_TIMEOUT_MS  1000
+
 /* data structures */
 
 /* blobs from the TPM; part of VM state when migrating */
@@ -85,6 +90,11 @@ struct TPMEmulator {
 
     bool relock_storage;
     VMChangeStateEntry *vmstate;
+
+    QEMUTimer *ping_timer;
+    bool ping_timer_enabled;
+
+    bool pending_stale_ping;
 };
 
 struct tpm_error {
@@ -122,6 +132,39 @@ static const char *tpm_emulator_strerror(uint32_t tpm_result)
     return "";
 }
 
+static void tpm_emulator_drain_stale_ping(TPMEmulator *tpm_emu)
+{
+    SocketChardev *s;
+    QIOChannelSocket *sioc;
+    struct pollfd drain_pfd;
+
+    if (!tpm_emu->pending_stale_ping || !tpm_emu->ctrl_chr.chr) {
+        return;
+    }
+
+    s = (SocketChardev *)object_dynamic_cast(
+        OBJECT(tpm_emu->ctrl_chr.chr), TYPE_CHARDEV_SOCKET);
+    if (!s || !s->ioc) {
+        return;
+    }
+
+    sioc = QIO_CHANNEL_SOCKET(s->ioc);
+    if (!sioc || sioc->fd < 0) {
+        return;
+    }
+
+    drain_pfd.fd = sioc->fd;
+    drain_pfd.events = POLLIN;
+    if (poll(&drain_pfd, 1, 0) > 0 && (drain_pfd.revents & POLLIN)) {
+        ptm_res stale_res;
+        if (qemu_chr_fe_read_all(&tpm_emu->ctrl_chr,
+                                 (uint8_t *)&stale_res,
+                                 sizeof(stale_res)) == sizeof(stale_res)) {
+            tpm_emu->pending_stale_ping = false;
+        }
+    }
+}
+
 static int tpm_emulator_ctrlcmd(TPMEmulator *tpm, unsigned long cmd, void *msg,
                                 size_t msg_len_in, size_t msg_len_out_err,
                                 size_t msg_len_out_total)
@@ -133,6 +176,7 @@ static int tpm_emulator_ctrlcmd(TPMEmulator *tpm, unsigned long cmd, void *msg,
 
     WITH_QEMU_LOCK_GUARD(&tpm->mutex) {
         g_autofree uint8_t *buf = g_malloc(n);
+        tpm_emulator_drain_stale_ping(tpm);
 
         memcpy(buf, &cmd_no, sizeof(cmd_no));
         memcpy(buf + sizeof(cmd_no), msg, msg_len_in);
@@ -264,6 +308,136 @@ static int tpm_emulator_set_locality(TPMEmulator *tpm_emu, uint8_t locty_number,
     return 0;
 }
 
+static int tpm_emulator_ping(TPMBackend *tb, int timeout_ms, Error **errp);
+
+static void tpm_emulator_ping_timer_cb(void *opaque)
+{
+    TPMEmulator *tpm_emu = TPM_EMULATOR(opaque);
+    TPMBackend *tb = TPM_BACKEND(tpm_emu);
+    Error *local_err = NULL;
+
+    if (!tpm_emu->ping_timer_enabled) {
+        return;
+    }
+
+    if (tpm_emulator_ping(tb, TPM_EMULATOR_PING_TIMEOUT_MS, &local_err) < 0) {
+        error_report_err(local_err);
+    }
+
+    if (tpm_emu->ping_timer && tpm_emu->ping_timer_enabled) {
+        timer_mod(tpm_emu->ping_timer,
+                  qemu_clock_get_ms(QEMU_CLOCK_VIRTUAL) +
+                  TPM_EMULATOR_PING_INTERVAL_MS);
+    }
+}
+
+static void tpm_emulator_ping_timer_start(TPMEmulator *tpm_emu)
+{
+    if (!tpm_emu->ping_timer) {
+        tpm_emu->ping_timer = timer_new_ms(QEMU_CLOCK_VIRTUAL,
+                                           tpm_emulator_ping_timer_cb,
+                                           tpm_emu);
+    }
+    tpm_emu->ping_timer_enabled = true;
+    timer_mod(tpm_emu->ping_timer,
+              qemu_clock_get_ms(QEMU_CLOCK_VIRTUAL) +
+              TPM_EMULATOR_PING_INTERVAL_MS);
+}
+
+static void tpm_emulator_ping_timer_stop(TPMEmulator *tpm_emu)
+{
+    tpm_emu->ping_timer_enabled = false;
+    if (tpm_emu->ping_timer) {
+        timer_del(tpm_emu->ping_timer);
+    }
+}
+
+static int tpm_emulator_ping(TPMBackend *tb, int timeout_ms, Error **errp)
+{
+    TPMEmulator *tpm_emu = TPM_EMULATOR(tb);
+    uint32_t cmd = cpu_to_be32(CMD_PING);
+    ptm_res res = 0;
+    struct pollfd pfd;
+    int fd, ret;
+
+    if (!tpm_emu->ctrl_chr.chr) {
+        error_setg(errp, "swtpm control chardev is not initialized");
+        return -1;
+    }
+
+    /* Serialize with PTM_SET_LOCALITY / PTM_CANCEL_TPM_CMD on ctrl_chr */
+    QEMU_LOCK_GUARD(&tpm_emu->mutex);
+
+    SocketChardev *s = (SocketChardev *)object_dynamic_cast(
+        OBJECT(tpm_emu->ctrl_chr.chr), TYPE_CHARDEV_SOCKET);
+    if (!s || !s->ioc) {
+        error_setg(errp, "tpm-emulator: control chardev is not a socket");
+        return -1;
+    }
+
+    QIOChannelSocket *sioc = QIO_CHANNEL_SOCKET(s->ioc);
+    if (!sioc || sioc->fd < 0) {
+        error_setg(errp, "tpm-emulator: control socket is disconnected");
+        return -1;
+    }
+    fd = sioc->fd;
+
+    tpm_emulator_drain_stale_ping(tpm_emu);
+
+    if (qemu_chr_fe_write_all(&tpm_emu->ctrl_chr,
+                              (uint8_t *)&cmd, sizeof(cmd)) != sizeof(cmd)) {
+        error_setg(errp, "Failed to write PTM_PING to swtpm: %s",
+                   strerror(errno));
+        return -1;
+    }
+
+    memset(&pfd, 0, sizeof(pfd));
+    pfd.fd = fd;
+    pfd.events = POLLIN;
+
+    do {
+        ret = poll(&pfd, 1, timeout_ms);
+    } while (ret < 0 && errno == EINTR);
+
+    if (ret == 0) {
+        tpm_emu->pending_stale_ping = true;
+        error_setg(errp, "PTM_PING timed out after %d ms (swtpm hung)",
+                   timeout_ms);
+        return -1;
+    }
+    if (ret < 0) {
+        error_setg(errp, "tpm-emulator: CMD_PING poll failed: %s",
+                   strerror(errno));
+        return -1;
+    }
+    if (pfd.revents & (POLLERR | POLLNVAL)) {
+        error_setg(errp, "tpm-emulator: CMD_PING socket error (revents=0x%x)",
+                   pfd.revents);
+        return -1;
+    }
+    if (!(pfd.revents & POLLIN)) {
+        error_setg(errp, "tpm-emulator: CMD_PING unexpected revents=0x%x",
+                   pfd.revents);
+        return -1;
+    }
+
+    if (qemu_chr_fe_read_all(&tpm_emu->ctrl_chr,
+                             (uint8_t *)&res, sizeof(res)) != sizeof(res)) {
+        error_setg(errp, "tpm-emulator: failed to read CMD_PING response");
+        return -1;
+    }
+
+    tpm_emu->pending_stale_ping = false;
+
+    if (be32_to_cpu(res) != 0) {
+        error_setg(errp, "swtpm returned error for PTM_PING: 0x%x",
+                   be32_to_cpu(res));
+        return -1;
+    }
+
+    return 0;
+}
+
 static void tpm_emulator_handle_request(TPMBackend *tb, TPMBackendCmd *cmd,
                                         Error **errp)
 {
@@ -709,6 +883,7 @@ static int tpm_emulator_handle_device_opts(TPMEmulator *tpm_emu, QemuOpts *opts)
         goto err;
     }
 
+    tpm_emulator_ping_timer_start(tpm_emu);
     return tpm_emulator_block_migration(tpm_emu);
 
 err:
@@ -1072,6 +1247,9 @@ static void tpm_emulator_inst_finalize(Object *obj)
     TPMEmulator *tpm_emu = TPM_EMULATOR(obj);
     TPMBlobBuffers *state_blobs = &tpm_emu->state_blobs;
 
+    tpm_emulator_ping_timer_stop(tpm_emu);
+    g_clear_pointer(&tpm_emu->ping_timer, timer_free);
+
     tpm_emulator_shutdown(tpm_emu);
 
     object_unref(OBJECT(tpm_emu->data_ioc));
@@ -1107,6 +1285,7 @@ static void tpm_emulator_class_init(ObjectClass *klass, const void *data)
     tbc->get_tpm_version = tpm_emulator_get_tpm_version;
     tbc->get_buffer_size = tpm_emulator_get_buffer_size;
     tbc->get_tpm_options = tpm_emulator_get_tpm_options;
+    tbc->ping = tpm_emulator_ping;
 
     tbc->handle_request = tpm_emulator_handle_request;
 }
diff --git a/backends/tpm/tpm_ioctl.h b/backends/tpm/tpm_ioctl.h
index e466311455..f8b45af17b 100644
--- a/backends/tpm/tpm_ioctl.h
+++ b/backends/tpm/tpm_ioctl.h
@@ -306,6 +306,7 @@ enum {
     PTM_SET_BUFFERSIZE     = _IOWR('P', 16, ptm_setbuffersize),
     PTM_GET_INFO           = _IOWR('P', 17, ptm_getinfo),
     PTM_LOCK_STORAGE       = _IOWR('P', 18, ptm_lockstorage),
+    PTM_PING               = _IOR('P', 0x14, ptm_res),
 };
 #endif
 
@@ -339,6 +340,7 @@ enum {
     CMD_SET_BUFFERSIZE,       /* 0x11 */
     CMD_GET_INFO,             /* 0x12 */
     CMD_LOCK_STORAGE,         /* 0x13 */
+    CMD_PING,                 /* 0x14 */
 };
 
 #endif /* _TPM_IOCTL_H_ */
diff --git a/include/system/tpm_backend.h b/include/system/tpm_backend.h
index 01b11f629c..3683d462d8 100644
--- a/include/system/tpm_backend.h
+++ b/include/system/tpm_backend.h
@@ -80,6 +80,8 @@ struct TPMBackendClass {
     TpmTypeOptions *(*get_tpm_options)(TPMBackend *t);
 
     void (*handle_request)(TPMBackend *s, TPMBackendCmd *cmd, Error **errp);
+
+    int (*ping)(TPMBackend *tb, int timeout_ms, Error **errp);
 };
 
 /**
@@ -211,6 +213,8 @@ TPMInfo *tpm_backend_query_tpm(TPMBackend *s);
 
 TPMBackend *qemu_find_tpm_be(const char *id);
 
+int tpm_backend_ping(TPMBackend *tb, int timeout_ms, Error **errp);
+
 #endif /* CONFIG_TPM */
 
 #endif /* TPM_BACKEND_H */
-- 
2.50.1 (Apple Git-155)


