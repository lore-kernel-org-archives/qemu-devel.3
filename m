Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C38606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=mLIWrr5N;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qzGL+1Aa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=0X9UwVZG4ak+IcwTYUE1pPJKwhfLbqRXfGAhoSYgz3w=; b=mLIWrr5NWutnBozLlotZ
	RbPZWM/AXJRCSgtTsHY3RlUfLUPvFz5+k7wL6K+ET/WfTIJG0Z1Ku1QHWDBzSlMDPfdTzbN1gqWWZ
	hXmliCACkGNSXQF8+D3e5P2ZmOWgZ5EcIbOccTNc3gUI4iiIGqOwa6auJuCOGC8pB65TIonZxVlv0
	jDnxFh6bqEDQougK1HtJFWRv2YXPFhAU0R2io6TRYBgNZ76+c5hKw3bOf3W2a8DN4MkigrizTPm17
	eyTsKkr/z1qhL3h90YEQ+6M2x4V2AkshOVlxPogqL067+FMbq/MKbu6Ikg6yCqP4u9htVVDUfy6Tq
	DPPz+4+eoYFadQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwk-0004yY-JK; Fri, 04 Dec 2026 05:55:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104502202dcc8c0b000207b4-C6MVox@rts-flowmailer.siemens.com>)
 id 1xZQwf-0004wZ-NT
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:17 -0500
Received: from mta-65-227.siemens.flowmailer.net ([185.136.65.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104502202dcc8c0b000207b4-C6MVox@rts-flowmailer.siemens.com>)
 id 1xZQwc-0005Lb-6t
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:17 -0500
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 20261204104502202dcc8c0b000207b4 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=0X9UwVZG4ak+IcwTYUE1pPJKwhfLbqRXfGAhoSYgz3w=;
 b=qzGL+1Aawz076REVl0DiMUxdAjbVfyr7TbsXD7GJUB0wHPRjd+PADIk7AnGpLtHztOh6Cw
 Vze06cVN3yRospqRFwCqZZCtYJ/2/o7wS8yQV3+g+GehCown97o1EMG6bIbB5T8oQaW8A02Q
 Gze4EK6X+0LeV60zo+3KCnT1KFTbhWsi7tSH0CgV9TxeSQOnLFq/GszFiAPEuxekvw3DnJg9
 59EWcgPn46/UekPK+k6uBj58RAtK0TZXLbYBOzBeHYmLoVLd9DF/ErD1JiWk32mnngMp1cYW
 QQ75sHlsvIKm7syn9AP157svHC2hnH0WpW4J1AuxwKPXeOtFpW7ZLtHA==;
Date: Fri, 04 Dec 2026 11:44:54 +0100
Subject: [PATCH 02/16] net/slirp: report why a host forwarding rule could
 not be set up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-2-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.227;
 envelope-from=fm-1329275-20261204104502202dcc8c0b000207b4-C6MVox@rts-flowmailer.siemens.com;
 helo=mta-65-227.siemens.flowmailer.net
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


