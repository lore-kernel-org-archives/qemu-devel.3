Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD81D606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A7a4m560
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSOn-0004Zv-7e; Tue, 01 Dec 2026 13:16:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYSOe-0004ZO-SF
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:16:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYSOc-0008DP-VD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:16:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796148966;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=FyIDDfF32bPVeAm6TeCoD8AaDRZSPZK29Vo0DvtyVTk=;
 b=A7a4m560L426ajD3K4QrmaYI2mwUT+KNXwe3yCxzaomCq37TNX6ZEYxkl/b1yLObgx4R1l
 SDPuTvSkRZgoFYHlNcOMvyWw9yFz8UJG9yLf5nP6wNB+HbHiQHxwA6k5fFlIv9v3xSXrtI
 w47GrAS1XpLBY7eQ3hkoyrVdaS/KvqA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-576-KtVo1caNM3OSSfqjbt-Ilw-1; Tue,
 1 Dec 2026 18:16:02 +0000
X-MC-Unique: KtVo1caNM3OSSfqjbt-Ilw-1
X-Mimecast-MFC-AGG-ID: KtVo1caNM3OSSfqjbt-Ilw_1796148962
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id BA46F19774EE
 for <qemu-devel@nongnu.org>; Tue,  1 Dec 2026 18:16:01 +0000 (UTC)
Received: from berrange.csb (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 0756830002FA; Tue,  1 Dec 2026 18:16:00 +0000 (UTC)
From: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH for 11.2] io: fix busy-wait when uncorking
Date: Tue,  1 Dec 2026 18:15:59 +0000
Message-ID: <20261201181559.3015655-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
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

If we have corked data pending on the TLS channel, when uncorking
if we don't make progress sending any data, the code currently
busy-waits as it mistakenly expects QCRYPTO_TLS_SESSIONERR_BLOCK.

This return value is never set by the uncork method, as that will
always return the amount of outstanding data. IOW, to detect this
situation we need to look for the amount of corked data being
unchanged.

The busy-waiting would allow a lesser privileged, but none the less
authenticated & authorized, network client to create a denial of
service attack on the whole VM which can be owned by a user with
high privileges.

Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5027
Fixes: CVE-2026-141376
Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
---
 io/channel-tls.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io/channel-tls.c b/io/channel-tls.c
index 5b0524e68dd..1da9cd08ef0 100644
--- a/io/channel-tls.c
+++ b/io/channel-tls.c
@@ -462,7 +462,7 @@ static ssize_t qio_channel_tls_writev(QIOChannel *ioc,
      */
     while (tioc->corked) {
         ssize_t ret = qcrypto_tls_session_write_uncork(tioc->session, errp);
-        if (ret == QCRYPTO_TLS_SESSION_ERR_BLOCK) {
+        if (ret == tioc->corked) {
             if (done) {
                 return done;
             } else {
-- 
2.56.1


