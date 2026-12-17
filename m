Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543FE606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=k+yYex/C;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=TdO4shBm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=1cHXaKKwY+rPxHdMSjvQkgV80wKPVnIYDUPjYsLsAqQ=; b=k+yYex/Cx2XJTQuJvRlg
	mB/LYNMAkERat6MWZQDDOFHJX7OlggVMYX4CHMZofh2EBpWBBTcxnrJ6ubYfErzzZUunWEbK/gBoP
	8UD1aIAR4CfrFGuCqHQoEx0S59g0z0WQpcmf5FW+FewDvd2PZinfKTXQHkdijCJNa6u9SHpFaA4OJ
	jq66H5aMbC779Kl8I2thbIf7EyRn2V1/FAEcGFf1xW7YH0YznDZFp1PFHtH5T+HREVB722wZbhN1s
	drBB1w22+UZ2yOqqXmwtyMfGvY4iA0vSInqW7prxrkDOnSyR1YhK2moKluJlaA051j0SXwgaSGD9o
	dnXYs/dli1rcOg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD1L-00061K-Bg; Thu, 17 Dec 2026 10:03:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451422a4708dc8200020732-fnls44@rts-flowmailer.siemens.com>)
 id 1xeCzn-0005KV-Jh
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:27 -0500
Received: from mta-65-228.siemens.flowmailer.net ([185.136.65.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451422a4708dc8200020732-fnls44@rts-flowmailer.siemens.com>)
 id 1xeCzb-0002wP-Sj
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:08 -0500
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id
 202612171451422a4708dc8200020732 for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=1cHXaKKwY+rPxHdMSjvQkgV80wKPVnIYDUPjYsLsAqQ=;
 b=TdO4shBmgWoGMWZv72Yv0qcuE+YKBDJafoxZfrOFhrUKX4ciwcOqtLAAxer2oExiN0CVtf
 GgDe9N+imxQsSYC2xObFFNlK5RmK1kNOzfO3LTF+Zm3S5WgipfI/IKPAojHV5q5l1PuLlM+t
 t4qMwL6R/7tDsPJXPugX57ADjVNjk/NCUKp/j4UYqIfBFdb0bohEyUiZ/KqJXgi7Xx9yTAna
 DBrwylJwSrqpJVDbhkvseGQ90EZc9qKNlgxXY3ZU1MChQhiMIvGxdCbIp49VyqPziF+TLlOt
 JvwNRlXKWACrSNQAGdnlL/tf6FbgW+T9WSAEMWH6/12iMyTsVS4mlEfA==;
Date: Thu, 17 Dec 2026 15:51:34 +0100
Subject: [PATCH v2 05/16] net/slirp: remove a stale Unix socket only once
 the rule is parsed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-5-6351528cfae7@siemens.com>
References: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
In-Reply-To: <20261217-adrianf-netdev-user-hostfwd-v2-0-6351528cfae7@siemens.com>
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
 envelope-from=fm-1329275-202612171451422a4708dc8200020732-fnls44@rts-flowmailer.siemens.com;
 helo=mta-65-228.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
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

slirp_hostfwd() checks for and removes an existing socket at the path of
a Unix domain socket rule while it is still parsing the rule. So a
stale socket is removed even if the rest of the rule turns out to be
invalid, and the existence of a file that is not a socket is reported
as a syntax error.

Do it right before setting up the rule with libslirp, once the whole
rule has been parsed. A file that is not a socket is now reported as
"Could not set up host forwarding rule '...': file exists and it's not
unix socket" rather than as "Invalid host forwarding rule '...' (...)",
and the message for a failing unlink() names the rule as well.

This also prepares for splitting parsing from setting up rules: parsing
will have no side effects.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 3adbfb6cc9..776dca7045 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -770,18 +770,6 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
             goto fail_syntax;
         }
 
-        struct stat st;
-        if (stat(buf, &st) == 0) {
-            if (!S_ISSOCK(st.st_mode)) {
-                fail_reason = "file exists and it's not unix socket";
-                goto fail_syntax;
-            }
-
-            if (unlink(buf) < 0) {
-                error_setg_errno(errp, errno, "Failed to unlink '%s'", buf);
-                return -1;
-            }
-        }
         host_addr.un.sun_family = AF_UNIX;
         memcpy(host_addr.un.sun_path, buf, path_len);
         host_addr_size = sizeof(host_addr.un);
@@ -832,6 +820,27 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
     }
     guest_addr.sin_port = htons(guest_port);
 
+#if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
+    if (is_unix) {
+        struct stat st;
+
+        if (stat(host_addr.un.sun_path, &st) == 0) {
+            if (!S_ISSOCK(st.st_mode)) {
+                error_setg(errp, "Could not set up host forwarding rule '%s': "
+                           "file exists and it's not unix socket", redir_str);
+                return -1;
+            }
+            if (unlink(host_addr.un.sun_path) < 0) {
+                error_setg_errno(errp, errno,
+                                 "Could not set up host forwarding rule '%s': "
+                                 "Failed to unlink '%s'", redir_str,
+                                 host_addr.un.sun_path);
+                return -1;
+            }
+        }
+    }
+#endif
+
     errno = 0;
 #if SLIRP_CHECK_VERSION(4, 5, 0)
     err = slirp_add_hostxfwd(s->slirp,

-- 
2.56.1


