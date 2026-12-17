Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C057F606A329
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=AUMB0bCc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=gs7yuUFa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=DYr//zE+vvaDb8pk9e88OHv4Uy1Of0OPfu49inEuKHc=; b=AUMB0bCcZMjlj6/gc1cv
	j1GNZjRMdYbMgzzw5IzBrUcgh4qYkAtdROPDEUEuREUWxAKSit9HVwR9DJfTiCXetuiY/LKCC2t1R
	ZY8YblsyoqgYDHl1Ko7qIXFYMVHI5LLxUvSuLPZPveVNT5pqSEdwLsBuu9dPaVKqCtM9PVcj27jBS
	SHLnzsc+8LEHHHTLH/ZLLt0msFNaVVZt630cDFEwlyhOaT7rfIcq/U6/AVkHjmgfTtZkeYsWUtqJy
	pqk6RH3ncBIC+eTQtSq22lw17rly5U6i72n0eFDxMkGVDe1mzR/OqaEz2xsjarChhnpku2xPfSD4N
	Xy6H5AEq9u29NA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD1G-0005pv-RC; Thu, 17 Dec 2026 10:03:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145141fe98ae17e80002071d-deLEyT@rts-flowmailer.siemens.com>)
 id 1xeCzg-0005K1-8P
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:15 -0500
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261217145141fe98ae17e80002071d-deLEyT@rts-flowmailer.siemens.com>)
 id 1xeCzZ-0002jr-On
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:06 -0500
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 20261217145141fe98ae17e80002071d for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=DYr//zE+vvaDb8pk9e88OHv4Uy1Of0OPfu49inEuKHc=;
 b=gs7yuUFaN1rdrdj4H/idqAVOMVlfzBE6+fZiKFcULrSirXXj+y20bhWEz7SRvIPiMFqop3
 +qsKP5R7Fecx6+6UxW3A+Wt5lA3CuNh3hJMxDnYOfCMXflY7G+1+x5IJl5P0sdfssj46WHx5
 v6Z/5sRjTv5nMKkgHq6Q3FwSGRsr5TIaTUKiInfrYarynNjLjd4yYgPpbHmFML3rO5a+ZQhE
 UKUj8LsDhgYyUbB5+rwuE2q1kbrwEX2JIpFAaMODnr7IYpM/rvU3XJgdRIZVVeFIrEFTTw21
 DvrAs4pWXY/yO4Hwvapw02QKFM2cxzJoMgHlANvxC1pYk9R9FGzRQhCw==;
Date: Thu, 17 Dec 2026 15:51:31 +0100
Subject: [PATCH v2 02/16] net/slirp: report why a host forwarding rule
 could not be set up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-2-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.225;
 envelope-from=fm-1329275-20261217145141fe98ae17e80002071d-deLEyT@rts-flowmailer.siemens.com;
 helo=mta-64-225.siemens.flowmailer.net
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
index f0242961cb..3286598b59 100644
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


