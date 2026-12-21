Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89279606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=MUNzJfXm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=GmkzNoY8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=3GQ/3c8/Kul4spQbwr/ZV/2CUzoJ5gbJRktszgDfXF8=; b=MUNzJfXmPWrUmiwkPLKC
	RYxice8VZNE4Xfr0EoKKD2A4/T9pf61EDKErionuTWbEH1kzlu/pPMldcmfY+SJiE66Eq1g4/O0ad
	AFS/K09Upbxe/fdLivi/4b9rxiDTZsZVX09XUfZ/YSA1e5UPuXMz4Ja0O/AMDmHLHijTooHCS4I1m
	YcndZ9rm75gE0GEcfMa7/fDQaziaCIaaTthOSmf0BdxFRiWWR8+FXuOgRmzD8zngMwds/WdkF+IcT
	2wVg5EgeJuCCioswncYFweRSeLsb0goMC7Qawed7SodSIw77SWF3dFeVQB51sjWDj3vwQKPSCiOy9
	JiZR2DvjbcIjhQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffeV-0002Hd-DT; Mon, 21 Dec 2026 10:50:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261221153933adedda3b9900020771-V5e6eC@rts-flowmailer.siemens.com>)
 id 1xffe2-00024f-5j
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:59 -0500
Received: from mta-65-228.siemens.flowmailer.net ([185.136.65.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261221153933adedda3b9900020771-V5e6eC@rts-flowmailer.siemens.com>)
 id 1xffdz-0003yU-96
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:49 -0500
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id
 20261221153933adedda3b9900020771 for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=3GQ/3c8/Kul4spQbwr/ZV/2CUzoJ5gbJRktszgDfXF8=;
 b=GmkzNoY8uIp9PF8DvBsHtY+l/oER93gFb6aGEjpM0+BdRtPaj+N4ylglqjRJD9VHyUJN5O
 Y0hKKzd2zTXUaW3U8u9O4qoxZJuxHfgv2IsA0gpYTLBKvRaj9UQXQfdUB5ZkyE+Ap3mlhzN6
 gESz/Xw8uyAqSXt5ejzThgUsSR6Y/uGphVqljEizWwvbCB5/6ufcxRQWpJ/mbxkjH40U/LFa
 3C2iY3pl/8Ds8sWQBQVp3QTGxJuYdjMge3f0zowRyNpioVODG8HnyzXXbWMfubvekQ4xH0b1
 NsXqFQi+MwC5hCZS0LQI7mjObTc8g7URVi5R8b7mbRBe39JPzySx5Jqg==;
Date: Mon, 21 Dec 2026 16:38:57 +0100
Subject: [PATCH v3 03/16] net/slirp: move slirp_lookup() and
 hmp_hostfwd_remove() down
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-3-4a1c4364d9ac@siemens.com>
References: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
In-Reply-To: <20261221-adrianf-netdev-user-hostfwd-v3-0-4a1c4364d9ac@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.65.228;
 envelope-from=fm-1329275-20261221153933adedda3b9900020771-V5e6eC@rts-flowmailer.siemens.com;
 helo=mta-65-228.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move slirp_lookup() and hmp_hostfwd_remove() below slirp_hostfwd(), into
the CONFIG_HMP block of hmp_hostfwd_add(), so that the HMP host
forwarding commands are next to each other and can use helpers defined
after slirp_hostfwd() in later patches.

Pure code motion, no functional change.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Reviewed-by: Markus Armbruster <armbru@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 184 ++++++++++++++++++++++++++++++------------------------------
 1 file changed, 91 insertions(+), 93 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 8778103327..58e698fdf0 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -702,99 +702,6 @@ error:
     return -1;
 }
 
-#ifdef CONFIG_HMP
-static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
-{
-    if (id) {
-        NetClientState *nc = qemu_find_netdev(id);
-        if (!nc) {
-            monitor_hmp_printf(hmp, "unrecognized netdev id '%s'\n", id);
-            return NULL;
-        }
-        if (strcmp(nc->model, "user")) {
-            monitor_hmp_printf(hmp, "invalid device specified\n");
-            return NULL;
-        }
-        return DO_UPCAST(SlirpState, nc, nc);
-    } else {
-        if (QTAILQ_EMPTY(&slirp_stacks)) {
-            monitor_hmp_printf(hmp, "user mode network stack not in use\n");
-            return NULL;
-        }
-        return QTAILQ_FIRST(&slirp_stacks);
-    }
-}
-
-void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
-{
-    /* TODO: support removing unix fwd */
-    struct sockaddr_in host_addr = {
-        .sin_family = AF_INET,
-        .sin_addr = {
-            .s_addr = INADDR_ANY,
-        },
-    };
-    int host_port;
-    char buf[256];
-    const char *src_str, *p;
-    SlirpState *s;
-    int is_udp = 0;
-    int err;
-    const char *arg1 = qdict_get_str(qdict, "arg1");
-    const char *arg2 = qdict_get_try_str(qdict, "arg2");
-
-    if (arg2) {
-        s = slirp_lookup(hmp, arg1);
-        src_str = arg2;
-    } else {
-        s = slirp_lookup(hmp, NULL);
-        src_str = arg1;
-    }
-    if (!s) {
-        return;
-    }
-
-    p = src_str;
-    if (!p || get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
-        goto fail_syntax;
-    }
-
-    if (!strcmp(buf, "tcp") || buf[0] == '\0') {
-        is_udp = 0;
-    } else if (!strcmp(buf, "udp")) {
-        is_udp = 1;
-    } else {
-        goto fail_syntax;
-    }
-
-    if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
-        goto fail_syntax;
-    }
-    if (buf[0] != '\0' && !inet_aton(buf, &host_addr.sin_addr)) {
-        goto fail_syntax;
-    }
-
-    if (qemu_strtoi(p, NULL, 10, &host_port)) {
-        goto fail_syntax;
-    }
-    host_addr.sin_port = htons(host_port);
-
-#if SLIRP_CHECK_VERSION(4, 5, 0)
-    err = slirp_remove_hostxfwd(s->slirp, (struct sockaddr *) &host_addr,
-            sizeof(host_addr), is_udp ? SLIRP_HOSTFWD_UDP : 0);
-#else
-    err = slirp_remove_hostfwd(s->slirp, is_udp, host_addr.sin_addr, host_port);
-#endif
-
-    monitor_hmp_printf(hmp, "host forwarding rule for %s %s\n", src_str,
-                       err ? "not found" : "removed");
-    return;
-
- fail_syntax:
-    monitor_hmp_printf(hmp, "invalid format\n");
-}
-#endif
-
 static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 {
     union {
@@ -953,6 +860,97 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 }
 
 #ifdef CONFIG_HMP
+static SlirpState *slirp_lookup(MonitorHMP *hmp, const char *id)
+{
+    if (id) {
+        NetClientState *nc = qemu_find_netdev(id);
+        if (!nc) {
+            monitor_hmp_printf(hmp, "unrecognized netdev id '%s'\n", id);
+            return NULL;
+        }
+        if (strcmp(nc->model, "user")) {
+            monitor_hmp_printf(hmp, "invalid device specified\n");
+            return NULL;
+        }
+        return DO_UPCAST(SlirpState, nc, nc);
+    } else {
+        if (QTAILQ_EMPTY(&slirp_stacks)) {
+            monitor_hmp_printf(hmp, "user mode network stack not in use\n");
+            return NULL;
+        }
+        return QTAILQ_FIRST(&slirp_stacks);
+    }
+}
+
+void hmp_hostfwd_remove(MonitorHMP *hmp, const QDict *qdict)
+{
+    /* TODO: support removing unix fwd */
+    struct sockaddr_in host_addr = {
+        .sin_family = AF_INET,
+        .sin_addr = {
+            .s_addr = INADDR_ANY,
+        },
+    };
+    int host_port;
+    char buf[256];
+    const char *src_str, *p;
+    SlirpState *s;
+    int is_udp = 0;
+    int err;
+    const char *arg1 = qdict_get_str(qdict, "arg1");
+    const char *arg2 = qdict_get_try_str(qdict, "arg2");
+
+    if (arg2) {
+        s = slirp_lookup(hmp, arg1);
+        src_str = arg2;
+    } else {
+        s = slirp_lookup(hmp, NULL);
+        src_str = arg1;
+    }
+    if (!s) {
+        return;
+    }
+
+    p = src_str;
+    if (!p || get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
+        goto fail_syntax;
+    }
+
+    if (!strcmp(buf, "tcp") || buf[0] == '\0') {
+        is_udp = 0;
+    } else if (!strcmp(buf, "udp")) {
+        is_udp = 1;
+    } else {
+        goto fail_syntax;
+    }
+
+    if (get_str_sep(buf, sizeof(buf), &p, ':') < 0) {
+        goto fail_syntax;
+    }
+    if (buf[0] != '\0' && !inet_aton(buf, &host_addr.sin_addr)) {
+        goto fail_syntax;
+    }
+
+    if (qemu_strtoi(p, NULL, 10, &host_port)) {
+        goto fail_syntax;
+    }
+    host_addr.sin_port = htons(host_port);
+
+#if SLIRP_CHECK_VERSION(4, 5, 0)
+    err = slirp_remove_hostxfwd(s->slirp, (struct sockaddr *) &host_addr,
+            sizeof(host_addr), is_udp ? SLIRP_HOSTFWD_UDP : 0);
+#else
+    err = slirp_remove_hostfwd(s->slirp, is_udp, host_addr.sin_addr, host_port);
+#endif
+
+    monitor_hmp_printf(hmp, "host forwarding rule for %s %s\n", src_str,
+                       err ? "not found" : "removed");
+    return;
+
+ fail_syntax:
+    monitor_hmp_printf(hmp, "invalid format\n");
+}
+
 void hmp_hostfwd_add(MonitorHMP *hmp, const QDict *qdict)
 {
     const char *redir_str;

-- 
2.56.1


