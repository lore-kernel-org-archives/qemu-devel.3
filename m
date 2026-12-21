Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A74606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=CpG2ZgIe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=SxupnZPa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=sPXJgJQyACI9tKhlYuI0w0w4OWPwHfrW8D8yXEAPg1g=; b=CpG2ZgIeIRLqPntP+bmo
	7tW5FbZxVAuKs0EaqForxrmZjIcA4xrgVszN2vGQFKrSYfzhpyl/2Zjz4/a3aaoo3dExLKBHag/ve
	kceWMlQgZOfhPzaRbP0RTa3YZ2KZhjHGbBsujwznzK6xNC+kOb7c1d4KMmb16t+KWDIFZL/k99hXr
	Menyc+pYnaNbQe+3/x0f8RCvgh9DqaAWd2RpvG9Z2syk5zXf0BSVnTKNnCfpwnO/TpWkPV4CzKoR7
	Z7uZp/7LDxYutbWM8zR6tp0o1aSRZcPHOIvInTKeCmDwpfknINiNZJjUR88ngHGCw5imVuNUqOyv7
	5iemyrBEy9h8dA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffeL-00029Q-U9; Mon, 21 Dec 2026 10:50:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122115393232948b972c00020711-D1ZYd0@rts-flowmailer.siemens.com>)
 id 1xffe2-00024e-4z
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:58 -0500
Received: from mta-64-226.siemens.flowmailer.net ([185.136.64.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122115393232948b972c00020711-D1ZYd0@rts-flowmailer.siemens.com>)
 id 1xffdz-0003yT-FC
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:49 -0500
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id
 2026122115393232948b972c00020711 for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=sPXJgJQyACI9tKhlYuI0w0w4OWPwHfrW8D8yXEAPg1g=;
 b=SxupnZPa/Ml3XJ3uJ+kImvleG8NKgUWJnzJgzFbuyqASfEGgHz6vxIK0UgkGqv4ED/rB3j
 3t07zQAqM5p6DO4xx88rwx2xnsyfvADIDguhuieZTMYfmzEWKNl9dUeqCjLTR/2Wik6R+2Cj
 Z/+sdxI6Le4VG411Jt723aXd0TpdGIoTziRPop2+LnbfmEwZp4Mn6xnhJ5fUBS89gwg8H2iU
 agx+z72XQGEXmWbV5HYkGmkiaqbekxsEB+3ZCdMSwaG5JL31rXq0qBJq920iQidmTo5dHkbe
 h+ie5613ecZf6sIjrXrBan+MiEQWoMPjgdwKFTMkbQgEl47d/pqt/QsA==;
Date: Mon, 21 Dec 2026 16:38:56 +0100
Subject: [PATCH v3 02/16] net/slirp: report why a host forwarding rule
 could not be set up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-2-4a1c4364d9ac@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.226;
 envelope-from=fm-1329275-2026122115393232948b972c00020711-D1ZYd0@rts-flowmailer.siemens.com;
 helo=mta-64-226.siemens.flowmailer.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.498,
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

When libslirp fails to set up a host forwarding rule, e.g. because the
host port is already in use, the error only says "Could not set up host
forwarding rule". libslirp leaves the reason in errno, so include it,
e.g. "Address already in use".

libslirp does not promise to set errno on every failure, so clear it
before the call; otherwise a stale value from an unrelated earlier
failure could be reported as the reason. If errno is still 0,
error_setg_errno() leaves the reason out.

Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Reviewed-by: Markus Armbruster <armbru@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index f7cb730162..8778103327 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -925,6 +925,7 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
     }
     guest_addr.sin_port = htons(guest_port);
 
+    errno = 0;
 #if SLIRP_CHECK_VERSION(4, 5, 0)
     err = slirp_add_hostxfwd(s->slirp,
             (struct sockaddr *) &host_addr, host_addr_size,
@@ -938,8 +939,9 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 #endif
 
     if (err < 0) {
-        error_setg(errp, "Could not set up host forwarding rule '%s'",
-                   redir_str);
+        error_setg_errno(errp, errno,
+                         "Could not set up host forwarding rule '%s'",
+                         redir_str);
         return -1;
     }
     return 0;

-- 
2.56.1


