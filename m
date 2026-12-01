Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BA9606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GXIr6tDF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVtx-0002wL-Ue; Tue, 01 Dec 2026 17:00:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYVtj-0002sR-R0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:00:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYVti-0002vi-9F
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:00:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796162426;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=fLSawVySdDCtcR5EggqqaTzuVACXBGf6/3AaaKJ2N2g=;
 b=GXIr6tDFo7GeCcNvGIZ9mENaaopOz8EGb7bT8qLAs0A34sTMBGKqz9fxx/6Jjj+egVOKBr
 OemtCwUSMdsNmkHQVJhBlWjHS09e2W4hywDWYQnigSGjgFYwSC04hWTgkZ99mf5p/rxQ4q
 O1pP21bom74PRRSeBEErDZsBTxPjpMQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-686-rRRnTPWkNqiRHdZZDRQgGw-1; Tue,
 1 Dec 2026 22:00:20 +0000
X-MC-Unique: rRRnTPWkNqiRHdZZDRQgGw-1
X-Mimecast-MFC-AGG-ID: rRRnTPWkNqiRHdZZDRQgGw_1796162419
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 291BA1933E86; Tue,  1 Dec 2026 22:00:19 +0000 (UTC)
Received: from eblake.csb (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id CBBC81954217; Tue,  1 Dec 2026 22:00:16 +0000 (UTC)
From: Eric Blake <eblake@redhat.com>
To: qemu-devel@nongnu.org
Cc: Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 qemu-block@nongnu.org (open list:Block layer core)
Subject: [PATCH] nbd/server: Reject tls-authz without tls-creds
Date: Tue,  1 Dec 2026 15:59:59 -0600
Message-ID: <20261201220009.406226-2-eblake@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qemu-nbd already rejects --tls-authz without --tls-creds on the
command line. However, the QMP nbd-server-start command was silent
when requesting tls-authz without tls-creds, even though
authentication is only possible when coupled with a TLS handshake.
Although this is only a configuration bug on the part of the user, it
is worth being noisy about the inconsistent request.

Reported-by: Kathryn Walker
Fixes: https://gitlab.com/qemu-project/qemu/-/work-items/5028
Signed-off-by: Eric Blake <eblake@redhat.com>
---
 blockdev-nbd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/blockdev-nbd.c b/blockdev-nbd.c
index 696474aea93..e92a76f471e 100644
--- a/blockdev-nbd.c
+++ b/blockdev-nbd.c
@@ -171,6 +171,11 @@ void nbd_server_start(SocketAddress *addr, uint32_t handshake_max_secs,
         return;
     }

+    if (tls_authz && !tls_creds) {
+        error_setg(errp, "tls-authz only makes sense with tls-creds");
+        return;
+    }
+
     nbd_server = g_new0(NBDServerData, 1);
     nbd_server->max_connections = max_connections;
     nbd_server->handshake_max_secs = handshake_max_secs;
-- 
2.56.1


