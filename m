Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7683D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=cjl0z7fj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=WISjbtAf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=JKQfhd0oAGPiAbBpB7z6N6R6GPdsq4YjNIvKo+sc0As=; b=cjl0z7fjOH/Z9IZ8AtES
	MpysHJ6axQPpIWQKBkNW44HB3OyJqDvlkthlllUWfX4wU7+xEv30lnadAkZvesOu5HG1u/3C62vxQ
	JAbWuzH1ii30lbzBeRM2KThWGM2V3Kdu75B7Ie3NerZPrBPXu3XtFvBkdciTJuz7NEBrIZlSWpV05
	bkZ1lZb0B0MgaRIvYzblmYzoM7bhJ9q280T8XaqmfFPgQcZ+dcRW3pOh+VcZDH/E4yyd/9Kvl/Val
	9zsho7wk0A+c2Jyubrr5JaS5wv9WXBk7MrwbO/+gs4xakMqcLmXDQbov+IpW9Di+1HfqDVwpDEYMi
	UW7pcq6rrug0Wg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeD0t-0005RS-NF; Thu, 17 Dec 2026 10:03:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451434f13ecaa66000207a8-Akhelp@rts-flowmailer.siemens.com>)
 id 1xeCzg-0005K6-CB
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:15 -0500
Received: from mta-65-227.siemens.flowmailer.net ([185.136.65.227])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-202612171451434f13ecaa66000207a8-Akhelp@rts-flowmailer.siemens.com>)
 id 1xeCzZ-0002kP-On
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 10:02:06 -0500
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id
 202612171451434f13ecaa66000207a8 for <qemu-devel@nongnu.org>;
 Thu, 17 Dec 2026 15:51:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=JKQfhd0oAGPiAbBpB7z6N6R6GPdsq4YjNIvKo+sc0As=;
 b=WISjbtAfhSfTI186huFg/GqA0TB93WcmSghwNhimWSw0BI+FY1zuekuTQi/fgsWuVkxMmO
 eIq7u2yD+H4VxQ7iVah/l1wZfWfVT1/jgN0YSKqgERzR4YsT7+Lqfk4yw8P3BaHSgwR+6uBB
 adVcgJ/2i9Mk1PwkMPJPNziibDEJjZ0MJs0hMacNtLYCUlAttT17CwJ1gDvjVbU/if07vppK
 81mY+VDVs2MVjZSYLW7CYk63jmvUGf8kSpFEd2P8EOCMnjI28I31z+wq6ZNsV1K4d4FkP45S
 5RoTarVemn9rs0jl0D7L6YInfaflzqE7MXVbVohPRX+1RQcGof9ULZyQ==;
Date: Thu, 17 Dec 2026 15:51:40 +0100
Subject: [PATCH v2 11/16] net/slirp: record the effective host address of
 host forwarding rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-adrianf-netdev-user-hostfwd-v2-11-6351528cfae7@siemens.com>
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
Received-SPF: pass client-ip=185.136.65.227;
 envelope-from=fm-1329275-202612171451434f13ecaa66000207a8-Akhelp@rts-flowmailer.siemens.com;
 helo=mta-65-227.siemens.flowmailer.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

A rule with host port 0 makes the host pick a free port, which is the
race free way to forward a port. So far the picked port can only be
found by parsing "info usernet" or x-query-usernet.

With libslirp 4.10 or later, add rules with slirp_add_hostxfwd_bound(),
which returns the address the host socket is bound to, and record that
address and port, so that the recorded rule holds the effective ones.
With older libslirp the requested address and port are recorded,
i.e. a host port of 0 stays 0.

Suggested-by: Marc-André Lureau <marcandre.lureau@redhat.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/net/slirp.c b/net/slirp.c
index 71e00381c7..e47d6002c8 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -984,6 +984,10 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
     g_autofree char *rule = slirp_hostfwd_str(fwd);
     SlirpHostFwdAddr host_addr;
     socklen_t host_addr_size;
+#if SLIRP_CHECK_VERSION(4, 10, 0)
+    SlirpHostFwdAddr bound = {};
+    socklen_t bound_size = sizeof(bound);
+#endif
     struct sockaddr_in guest_addr = {
         .sin_family = AF_INET,
         .sin_addr = {
@@ -1048,7 +1052,12 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
 #endif
 
     errno = 0;
-#if SLIRP_CHECK_VERSION(4, 5, 0)
+#if SLIRP_CHECK_VERSION(4, 10, 0)
+    err = slirp_add_hostxfwd_bound(s->slirp, &host_addr.sa, host_addr_size,
+            (struct sockaddr *) &guest_addr, sizeof(guest_addr),
+            fwd->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
+            SLIRP_HOSTFWD_UDP : 0, &bound.sa, &bound_size);
+#elif SLIRP_CHECK_VERSION(4, 5, 0)
     err = slirp_add_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
             (struct sockaddr *) &guest_addr, sizeof(guest_addr),
             fwd->protocol == NETDEV_USER_HOST_FWD_PROTOCOL_UDP ?
@@ -1075,8 +1084,16 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
     if (host_addr.sa.sa_family == AF_INET) {
         InetSocketAddress *inet = &fwd->host->u.inet;
 
+#if SLIRP_CHECK_VERSION(4, 10, 0)
+        /* e.g. the port picked by the host for a host port of 0 */
+        if (bound.sa.sa_family == AF_INET) {
+            host_addr.in = bound.in;
+        }
+#endif
         g_free(inet->host);
         inet->host = g_strdup(inet_ntoa(host_addr.in.sin_addr));
+        g_free(inet->port);
+        inet->port = g_strdup_printf("%u", ntohs(host_addr.in.sin_port));
     }
 #if !defined(WIN32) && SLIRP_CHECK_VERSION(4, 7, 0)
     if (host_addr.sa.sa_family == AF_UNIX) {

-- 
2.56.1


