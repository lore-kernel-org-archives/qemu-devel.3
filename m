Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC4D606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=sw9WMedv;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=KeORDCzr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=mhffi6HTQJ6HZPDqUp0xlRsDxDXqDjkiGDdHn9iKfa0=; b=sw9WMedvf6vzbl0H954h
	VAaj1xvj+4KmIfqAodl8T56BIXjl5wMt1hDNfr5iBcXAff1LrnrL8pJHpMxRTrGkcMKtFY4JTTqL9
	/2xwa/s3e33i8JbvYIjNlBt0Kij3xFAyiISMKyYzf3LI34RuunAx6H7+KYc/Kk+UfOCfXlqxwNbkL
	4cgrivUqhRB6HkJKEvvfRfqLjk7B8uNydVEXBuK7qPzPeDvdOnRjV+MY921Tps6+hdJqUyCtqB7fn
	8eRckZFlTSG6wU2h8iNoutsjmAuJF/1lR4kPn9QiDiI7ts07+aiQAIvMMjSQ0LK7ZGdrgQiKqZCHN
	UblsVLScCVJmqQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwg-0004wq-Rn; Fri, 04 Dec 2026 05:55:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104504530cdcab47000207a0-myPnMq@rts-flowmailer.siemens.com>)
 id 1xZQwe-0004wD-JP
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:16 -0500
Received: from mta-64-225.siemens.flowmailer.net ([185.136.64.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104504530cdcab47000207a0-myPnMq@rts-flowmailer.siemens.com>)
 id 1xZQwb-0005Lj-5H
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:16 -0500
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id
 20261204104504530cdcab47000207a0 for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=mhffi6HTQJ6HZPDqUp0xlRsDxDXqDjkiGDdHn9iKfa0=;
 b=KeORDCzr1aZgJLo4xxyI44bWYR086NkyRKlb90cJN96PKgQIwTlVGlZPGOR5CvYlEivGjx
 xk7GBy8HkLCIzLNKx3SzjTplaDGoj2VjsHEyZAqwI2C4buK1pd+DIZMl3WUssMgdc9axVhQa
 r7NjF6BluHBEuFlrQ+Xpxxy+gK3yerJb49IMHgViZSNacg17SKI90DFTePelSiK1HXUyA3G2
 GJl+lvWB9/E6iQwbp/96hhyCa2v9bJG3/Ay7G37jxqSeC1tX0S02YpY84/aeGnZ1JW/G6L9i
 M1Dj9aMS79cYy2RvTQltB6GJGNYwjmUWS9uyybe+O4CGwc5i/uY1Yh5w==;
Date: Fri, 04 Dec 2026 11:45:01 +0100
Subject: [PATCH 09/16] net/slirp: move the libslirp < 4.9 compatibility
 defines up
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-9-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.225;
 envelope-from=fm-1329275-20261204104504530cdcab47000207a0-myPnMq@rts-flowmailer.siemens.com;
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

slirp_os_socket and the other compatibility defines for libslirp
versions before 4.9 are defined in the middle of the file, right before
their first user. Move them up, after the includes, so that the
following patch can use slirp_os_socket in SlirpState.

Pure code motion, no functional change.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/slirp.c b/net/slirp.c
index 452b5f2fc0..c566b0d269 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -53,6 +53,13 @@
 #include "migration/vmstate.h"
 #include "migration/qemu-file-types.h"
 
+#if !SLIRP_CHECK_VERSION(4, 9, 0)
+# define slirp_os_socket int
+# define slirp_pollfds_fill_socket slirp_pollfds_fill
+# define register_poll_socket register_poll_fd
+# define unregister_poll_socket unregister_poll_fd
+#endif
+
 static int get_str_sep(char *buf, int buf_size, const char **pp, int sep)
 {
     const char *p, *p1;
@@ -247,13 +254,6 @@ static void net_slirp_timer_mod(void *timer, int64_t expire_timer,
     timer_mod(&t->timer, expire_timer);
 }
 
-#if !SLIRP_CHECK_VERSION(4, 9, 0)
-# define slirp_os_socket int
-# define slirp_pollfds_fill_socket slirp_pollfds_fill
-# define register_poll_socket register_poll_fd
-# define unregister_poll_socket unregister_poll_fd
-#endif
-
 static void net_slirp_register_poll_sock(slirp_os_socket fd, void *opaque)
 {
 #ifdef WIN32

-- 
2.56.1


