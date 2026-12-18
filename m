Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015F0606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 01:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cavr1k5i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeN03-0004W3-BN; Thu, 17 Dec 2026 20:43:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <filip.hejsek@gmail.com>)
 id 1xeMzv-0004VY-7T
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 20:43:05 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <filip.hejsek@gmail.com>)
 id 1xeMzt-0001Wf-1E
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 20:43:02 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so12890575e9.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 17:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797558175; x=1798162975; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=2m3ZuQpAk3IpkEcuAhdrshVdRNf7mtQn3MPLWAKE7eo=;
 b=cavr1k5ivvnldhBklVeX7184ekDXXvWCEitycFnAxeVvxU60/qz49P0f0DNMzodmPc
 GX/T/gpXHCbpAlLdtmOuIhnpUpjZMdx/kE8PrQJuhdlRLRXJ14Z6QjRprDB62N9v0xdl
 fj87v6BtQgYL2Ef715SVNPVrL/wWRoAQlcT7aTvzfJSGsYnLp4HUjp7lrjFEOR4SJI7c
 /2rUx/ltUWFLnecEXvcSj7kvxTA2YvHK3rXINlca6TszNn+V33ALpFHp2Cc1RxT5b/yb
 u2wNWwNgWh12YJZPUUbgOcDfTey+oXwkfMckGIxN2sEWDkEAf/AgoKFLbp39s148EbMG
 N52Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797558175; x=1798162975;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=2m3ZuQpAk3IpkEcuAhdrshVdRNf7mtQn3MPLWAKE7eo=;
 b=kWWl5PsCWqqLCKmjBFH6KVzUNjGB/lMkOg/92XAHNz82OldBd3uWplFS6I3ytb/jDR
 NlZKx7xfQG7OLc1FcIRWZb9E+D68Ud7Jy0hPpAeHQk/rPK8XTOCN9fkulzqSd88/jOC+
 m2Yf/a9UBc+SE028HKsmLXZKg8hGwR1i5bJQoVGvHjtCZnt6ltVagEXSuxbzMPEeukJf
 wPI4bbtba2mrq5fG+6pEebdpZz4u+WgBKqRB/2kawk98+AG8nkTbOn3I8kphTfYXK0Wu
 HQBawvOiSf9lIiA4o3AGo/SrnhSiscOL5CkiEhDVYjGGgsPG/qp+VIdC+LNx19Rr9l9v
 uNuw==
X-Gm-Message-State: AB4q+uFvZurv5L+XYpaxIc9Di+oScWJdcrNhzLmLlI2fcWPDEAfOuKiZ
 0t8wCIe2YhOPtXIe+mLFel0+pJ7DBHoUhXAYM5hJK3RmRgax4RyICZGY
X-Gm-Gg: AZFdTZefFx/zGAFiBHGXeVtr3L1FwDpP9hR+sEiL3cqvCsmGUQ9DbXx6tBy3Q0H1ct7
 6XGCOafiYqlKKITRFPQXCfmHKXUCTMozkx20Hcq5Cv4ot64Xu7UDw41IumjsSA3oTRyXR6Eb1Nf
 94baXCKIaqUgAYrqlQQnCtzu8Z+js7AaPHCAoJhQE0vA4+VQWLvWkViumS2kpOEjv+y4CE5vQrk
 5+PH0s2IS/Sawdp5h0iWAM4PxTVcRhBUQiGSiT9KzJhkYMcmQUu2YvJbn8XTsdtejnBlJBihoJA
 NhwELX3Cyrj4Tq+tFUIg36h0ur13IzC4eaNG1h5ZspUWplAYI2X/6LnpH3W+IwoubsCQu9iYsef
 nbXeA9FI2+TeThX6IqAWQjMw1MqzjBgumMbDucRm7/2nZAK+CphXUK6kh4VcqUtA8HqUzgNOfqa
 eMtIXMcbQCW7+dTUiE/fQjSaIV+UzB+/1QmD1rkUbUlWOZEIQjUyplVxePTzszY+IXU1T+owNDr
 Q4YQrgg/CxnG1Z9M2RMUYWh62peD6HbNpWbzhYq16mixu/2Gn9Muee3vutZTWFjfj5ZdDjU+mag
 faHx26L1towdna5fvIz3veD72NqcX4avBzIoszIYQffbULy2CLPR5o/k5CkhVbDmjw8Fzw6Rlsv
 fC1Q=
X-Received: by 2002:a05:600c:4f0b:b0:4bc:1bc5:6d72 with SMTP id
 5b1f17b1804b1-4bd9e0b4076mr72013325e9.11.1797558174592; 
 Thu, 17 Dec 2026 17:42:54 -0800 (PST)
Received: from localhost (mem-185.47.220.165.jmnet.cz. [185.47.220.165])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ebb679bb54sm9837770f8f.49.2026.12.17.17.42.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:42:54 -0800 (PST)
From: Filip Hejsek <filip.hejsek@gmail.com>
Date: Fri, 18 Dec 2026 02:42:25 +0100
Subject: [PATCH] virtio-serial-bus: send resize messages only to guests
 that negotiated F_SIZE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-b4-resize-followup-v1-1-999ce613480f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJbSoYr2JcQP0LQwglHVEj4
 e5WWH6L91ZSJIHStVgp4SUqccowp4J830wdWB7ZZEtbGWtqbh0nqHzBIY5jfC8zG3dpXH2GLX2
 gHM4JQT779HY/rEs7wD//J9q2H2gNl+J2AAAA
X-Change-ID: 20261217-b4-resize-followup-148a475e20cf
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797558173; l=2478;
 i=filip.hejsek@gmail.com; s=20250912; h=from:subject:message-id;
 bh=Q5JpWwBh8+YsWXJoxVy/gUzBupdbJXliSqPEIkbAnEw=;
 b=LL+1bFRviS+EUGRKRv2xvfE9B7zs6nUmSaaSYq9aMb65cEP9gH0lPbcZrzYDKntsHr1nypAGl
 vDkvEbYPVJTCtu69aEL9WGSfoFNt1tWILQaWFf0XBfpNtowQgLtTfRX
X-Developer-Key: i=filip.hejsek@gmail.com; a=ed25519;
 pk=nakB8gEK3oi+Q/5dBTMCy/LgZL47NP60z1jeDR6O/WU=
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=filip.hejsek@gmail.com; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of just checking that the console-size property is enabled,
check that the guest has actually negotiated the feature. The VirtIO
spec is unclear on whether this is necessary, but it is the safer
interpretation. Also move the condition out of send_console_resize(),
to make the control flow more straightforward.

The new check still covers all cases the previous vser->host_features
check did: a feature that was not offered cannot be negotiated.

Fixes: d2f8f40f01fb ("virtio-serial-bus: add terminal resize messages")
Suggested-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Link: https://lore.kernel.org/qemu-devel/179251177300.3780647.2268008186453794133.b4-review@b4/
Signed-off-by: Filip Hejsek <filip.hejsek@gmail.com>
---
 hw/char/virtio-serial-bus.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
index cfc48fc1d4..3af3b4b73b 100644
--- a/hw/char/virtio-serial-bus.c
+++ b/hw/char/virtio-serial-bus.c
@@ -275,10 +275,6 @@ static void send_console_resize(VirtIOSerialPort *port)
     VirtIOSerial *vser = port->vser;
     VirtIODevice *vdev = VIRTIO_DEVICE(vser);
 
-    if (!virtio_has_feature(vser->host_features, VIRTIO_CONSOLE_F_SIZE)) {
-        return;
-    }
-
     trace_virtio_serial_send_console_resize(port->id, port->cols, port->rows);
 
     if (use_multiport(vser)) {
@@ -309,8 +305,11 @@ void virtio_serial_resize_console(VirtIOSerialPort *port,
     port->cols = cols;
     port->rows = rows;
 
-    if (port->id == 0 && !use_multiport(vser) &&
-        virtio_vdev_has_feature(vdev, VIRTIO_CONSOLE_F_SIZE)) {
+    if (!virtio_vdev_has_feature(vdev, VIRTIO_CONSOLE_F_SIZE)) {
+        return;
+    }
+
+    if (port->id == 0 && !use_multiport(vser)) {
         virtio_notify_config(vdev);
     }
 
@@ -465,7 +464,9 @@ static void handle_control_message(VirtIOSerial *vser,
          */
         if (vsc->is_console) {
             send_control_event(vser, port->id, VIRTIO_CONSOLE_CONSOLE_PORT, 1);
-            send_console_resize(port);
+            if (virtio_vdev_has_feature(vdev, VIRTIO_CONSOLE_F_SIZE)) {
+                send_console_resize(port);
+            }
         }
 
         if (port->name) {

---
base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
change-id: 20261217-b4-resize-followup-148a475e20cf

Best regards,
--  
Filip Hejsek <filip.hejsek@gmail.com>


