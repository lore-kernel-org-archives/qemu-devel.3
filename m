Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BADC606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=ZmPUD5aI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=YkJe+0Ke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=tQ4wgQWZqX8P8bh2OVPEiKSre8E4oDaNyS/em6BJ8pk=; b=ZmPUD5aIC9tmMiW7c5p8
	juCoutGu+QxQq9jq5uIM7pbAP5HH/Wjc7hxvz0S0mMFhGbPF0xe+3+OfTTVaB0UyGazF2AO1W2LMN
	/1khvF0DzBxKGFwFZh90NEaWiZOmbOJtAFXJ7TeGPMXApJM1e0k6+0nmggV4bnCzinBq1s6l2RoxX
	e/SxwI7tn/Dt9cX6OV/ZtEGBy6Aa7LOA2424ts+dzxXhq5qu5zpXRX5tMf7+vAzg6ntVfk6V+MyCi
	T1m9Q16EQQlLACNbIx7PciwT0kUJmAR5deGrAe3+E5pqapkJmz97QuXKdbUgEsK6XcQnQ3byazsYr
	wxo48TOve40j4Q==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwf-0004wI-0A; Fri, 04 Dec 2026 05:55:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450339bece3f620002075b-Y4WcDE@rts-flowmailer.siemens.com>)
 id 1xZQwd-0004va-7v
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:15 -0500
Received: from mta-64-226.siemens.flowmailer.net ([185.136.64.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026120410450339bece3f620002075b-Y4WcDE@rts-flowmailer.siemens.com>)
 id 1xZQwa-0005La-VY
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:14 -0500
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id
 2026120410450339bece3f620002075b for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=tQ4wgQWZqX8P8bh2OVPEiKSre8E4oDaNyS/em6BJ8pk=;
 b=YkJe+0KeDCMF555glSX8+zbHL0zi0gCSF1D1U/3rNpMR4Pa/5OgoRD4guNMS3zqY4UmnTC
 krLYxIOFDfhf3Ciov6uAs2GSRFaZSfW/DlR5HMEK5GG5yrJHY1gpK0zAFygnfch84YqVesSk
 tnVfWfaB8Ks0RTDQgkgZDHghA4vOCnP1h9Yqa6g9wD4eNi8LgIaPKLo5w/vSYtPt+/DFWJzW
 jAt/YD4D6hpzohScIRX5OFz0LpMlhICwBc6mtSmg5KvfZJQXCKZ+NXz5OS3LCLtrEFhezN9f
 SSmPQmw7JpmzhPSCTQvFXi2zkFnHrYtTtfnBsaJ5Mh1wXD1CWp6jO08w==;
Date: Fri, 04 Dec 2026 11:44:56 +0100
Subject: [PATCH 04/16] net/slirp: remove a stale Unix socket only once the
 rule is parsed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-4-4b4c3b50290f@siemens.com>
References: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
In-Reply-To: <20261204-adrianf-netdev-user-hostfwd-v1-0-4b4c3b50290f@siemens.com>
To: qemu-devel@nongnu.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>, 
 Jason Wang <jasowangio@gmail.com>, Eric Blake <eblake@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>, 
 "Dr. David Alan Gilbert" <dave@treblig.org>, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.64.226;
 envelope-from=fm-1329275-2026120410450339bece3f620002075b-Y4WcDE@rts-flowmailer.siemens.com;
 helo=mta-64-226.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 3ddd6a0fa2..afa2407ff5 100644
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


