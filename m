Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3177A606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=tY8qsSNM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=QVDvPNkF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=fGRafeifGaEGQ89pvi6iPBT+0S77YV8+ooyWPspdRiA=; b=tY8qsSNM6VkdIqYlfAQ5
	lk5XQWbzctvsrbG1HS8B7j9Xo/hyYy+IhJ1XQt6R6drRE1KbbaB043lhIvjTdxovqQ7nIGf4OyBe4
	LzdFlABfNkDXDLvl34conv0fTzShfcP3xoEc26gB7Nj7XgSxL0V2OFB+ZhkAxtVV8AGsSCQmCbJYy
	rxDkZE5A+MMH+JHMwisT9F3x+CeUp8W8jefzj7620gbBQq4TlUnlC4x8HkPyVe55N/+gIaKgbl3O6
	z1+ce+xWmui2OHBxbL5NCu4Axil/9G0BkrU3sJWRxewnO8M8ObgZBGfgOhpOXyaCnkeQWRa0rUHtc
	X5FK0wd8dExncg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD1D-0005dT-AJ; Thu, 17 Dec 2026 10:03:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451410461bc5df80002074c-zFLm59@rts-flowmailer.siemens.com>)
 id 1xeCzp-0005Kh-Ff
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:31 -0500
Received: from mta-64-227.siemens.flowmailer.net ([185.136.64.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451410461bc5df80002074c-zFLm59@rts-flowmailer.siemens.com>)
 id 1xeCzj-0002jR-Bx
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:16 -0500
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id
 202612171451410461bc5df80002074c for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=fGRafeifGaEGQ89pvi6iPBT+0S77YV8+ooyWPspdRiA=;
 b=QVDvPNkFa1oea/FTuqJej7Hxja4ZFEbNc2ew/A+Odi8ER/oCDPb2OU6GfJ0H/OT927hKxK
 PGEd6NeVUQq6R2ngxaJp4KqXLCy3U72G9/2BvLRbylvmNpBlIEdN+V8gbxm7FlPLTN5qxtI3
 qJVnXq/SMv/URHLA4t+brYvDl3ez1h8q2C+BJviRTlEbMNJz+uNGVhgAcCytRXdH0zqmGmi/
 8yiVQAOKpMuxp9NUgZBTF0bK5Xws+tZOub41UUa7zV+91C6pPO+0/6Tt6+nZMQWjAs0v/9IO
 e46dymz0SIHNeHYoTHGsGRwNWRMoSwLhJRwGa92jZ9RnslPXD3g5+xHA==;
Date: Thu, 17 Dec 2026 15:51:30 +0100
Subject: [PATCH v2 01/16] net/slirp: don't set the error twice when
 unlinking a Unix socket fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-1-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.227;
 envelope-from=fm-1329275-202612171451410461bc5df80002074c-zFLm59@rts-flowmailer.siemens.com;
 helo=mta-64-227.siemens.flowmailer.net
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

If a stale Unix domain socket of a "hostfwd=unix:..." rule can't be
unlinked, slirp_hostfwd() sets an error and then jumps to fail_syntax,
which sets another one. error_setg() asserts that the error isn't set
yet, so QEMU aborts instead of reporting the failure.

Return right after setting the error instead.

Fixes: 6d10e021318b ("Add a feature for mapping a host unix socket to a guest tcp socket")
Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Reviewed-by: Markus Armbruster <armbru@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/slirp.c b/net/slirp.c
index eea12e7981..f0242961cb 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -872,7 +872,7 @@ static int slirp_hostfwd(SlirpState *s, const char *redir_str, Error **errp)
 
             if (unlink(buf) < 0) {
                 error_setg_errno(errp, errno, "Failed to unlink '%s'", buf);
-                goto fail_syntax;
+                return -1;
             }
         }
         host_addr.un.sun_family = AF_UNIX;

-- 
2.56.1


