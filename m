Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E25606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=cubzo99z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=SjQ6KQhD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=fmVbvoW+AA29VGsS7WdqWzV8MC0oowqhyItXPfsB0N0=; b=cubzo99zHBsn1I0+ICR3
	ZqrROGHRSgNzx7XeC9GH4XF6yPz7LOMWGahHu/ICuR89kSzlel/Bqqzs+dAxlBuDZlMmCFGlAbuqT
	FXJEoXgRSh5XZld3f7GzrvTMTRgF2AC0ZJcyerxCCXeKqJ1GOM6SC+vRw0NYw0Pmw1NMWq0iJJtYX
	UVOWkf1GMKx2rhtbVFvTYPvVynde7fV2afZTXqUEG5BRXUStn3WC+nJyqK3nJN5S083Hxb6gSxvFQ
	D9HLmyABa7osdUT4b9+RNP6H2PLzrcidjFJMW4P3ssA4KzlosP8EDWxoyFOnKFxFb97HJYLNQGzhU
	TzAEO3l/gVApbg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwq-00051Q-2m; Fri, 04 Dec 2026 05:55:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104502800d258e8000020757-LFhRd2@rts-flowmailer.siemens.com>)
 id 1xZQwk-0004yX-Dc
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:22 -0500
Received: from mta-65-225.siemens.flowmailer.net ([185.136.65.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104502800d258e8000020757-LFhRd2@rts-flowmailer.siemens.com>)
 id 1xZQwh-0005MA-Ej
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:22 -0500
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id
 20261204104502800d258e8000020757 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=fmVbvoW+AA29VGsS7WdqWzV8MC0oowqhyItXPfsB0N0=;
 b=SjQ6KQhDVh+QG4VjGb+qBXKHI+i/R2Txj4x8QQShe7MpGPJWjWhOm6LiceosZpHnxWSAV7
 5U82nmZGa/QDtSoN8RpliGupxCZNpBLKbbHYmtOjmHcVjsa6vIm+qEZ/5towxrWJ5p1Z1Nmw
 OaBTsFE7o21DSqkvvpy/fiRJt+wISqtbKC85j+RrOW0VZPhqxLVnemu0lOzq4QXeSDa/AXOX
 qM/Ihw2ghQ4Cy5G3xlamhmOAj2PzSS8GT6eBhfTuSjQyFbF+CCQ2p/IBUrFVN4WZZeGV7VnZ
 GSwNfgBGMFzMEqpnTpz+slvbjuij+ta+jlrTJ6o6oBtTXSyrfUmcu+iA==;
Date: Fri, 04 Dec 2026 11:44:53 +0100
Subject: [PATCH 01/16] net/slirp: don't set the error twice when unlinking
 a Unix socket fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-1-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.225;
 envelope-from=fm-1329275-20261204104502800d258e8000020757-LFhRd2@rts-flowmailer.siemens.com;
 helo=mta-65-225.siemens.flowmailer.net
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


