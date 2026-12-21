Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAAA606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=uD79lpLp;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=VuZ+nTyf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=yCj9EMeyZSGg8x/LGaLWy8ZMHlJndKvO3eaYO8Hq3AQ=; b=uD79lpLpAA8oxaU1mIBZ
	W7GZBTRktFhIM/jYugayKQ9eUUCOxGCe2BJS/QU+fBb8ll8SQ+/Y8d5yJpo5tv6VH/T/FavN3l8+P
	12unnn8xzxjxz60QAxWBRluU25HPPWEg+aKtW6RDGLqfRCuS3MYgsbeUDWQPrKZusLq4gbHxb3IgW
	UsPWw1uupqYLBVJP3eNDHkUFARHwu0k422ImfaK9+fHdgj95EeIvaCdDSvrQmz7tkDwnIEPUSwp2z
	DkNhpvbNkuBAyTrY+sWeiS2/FDdpaJBqXjNKY1xbtlaE0yt5OBZVA4NBymBBQ6sT3+FT+sUzWRoqG
	8LHLUNY97MKd3g==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffeh-0002JV-IA; Mon, 21 Dec 2026 10:50:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612211539325b25533d5400020709-FcMrKH@rts-flowmailer.siemens.com>)
 id 1xffeB-00025F-6G
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:50:04 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612211539325b25533d5400020709-FcMrKH@rts-flowmailer.siemens.com>)
 id 1xffe2-0003zc-LL
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 10:49:55 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 202612211539325b25533d5400020709 for <qemu-devel@nongnu.org>;
 Mon, 21 Dec 2026 16:39:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=yCj9EMeyZSGg8x/LGaLWy8ZMHlJndKvO3eaYO8Hq3AQ=;
 b=VuZ+nTyfjtHF2uBbvzfmoV99JzTDUAtVYTx8a2lmlnYkZWsuZSXuOrTYogGEkLc6iEXXff
 RTNzIIbZc9yUBk59bWlefAY8dvaSOaYGcBpoL54L7yDYE3xLkSayCyzeAlCjVe0p2HiII1UA
 V6XZ4xgnjqcZVZ35+ZpouTq2mjNXrO7WvoTAAd4P0VfsMZQLc3ubsdBEL8g/CT2MMyjWzFDm
 jikAPkCL49McCjcF6IHDOP49gCKB4FzyWqpCv3B88ANGQu2e5I5zTjUU3PxM0BrGV2xxc80m
 6/6ZWuxKGYzL/YLvfYt/dyON0zNgLc+ewg6qdld7BBzpCDWv4QQARkRA==;
Date: Mon, 21 Dec 2026 16:38:55 +0100
Subject: [PATCH v3 01/16] net/slirp: don't set the error twice when
 unlinking a Unix socket fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261221-adrianf-netdev-user-hostfwd-v3-1-4a1c4364d9ac@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-202612211539325b25533d5400020709-FcMrKH@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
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
index 298695a676..f7cb730162 100644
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


