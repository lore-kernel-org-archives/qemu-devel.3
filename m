Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E16606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=VFC4z6Ea;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=lFypzvtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:In-Reply-To:References:MIME-Version:Subject:
	Date; bh=64Q48vTncQL59OfxAujn59ytK/JW71NTHpc/MKrBvOE=; b=VFC4z6EaCsgbPTUkH8Tq
	dZqOEgYnq7JVKhi4Bb0oz1pVbuvyEcaW2+Z1tszLm8QCubEQQRq7oa79QQiD6XjWMZG5Q4bdcMT2J
	JYBNKX6kpXBEelX87CCmtUdL5G7WuIMVH/LfOIVzMN4s12S8Vz7c1uneplp0uQlqoLvJof7IDeOhO
	BILwTK+sHVoXQZu13G/WTni+kBCsj6IA/GBstZo88vUUmpI8lzPJQbjxswFPzrjUgoLAaF27H1xwc
	fVqL5+qonQqeEpVazoFz0dz2aYfhp6AleyKgmTrCsSKVXjLj35KsfjETeuZFKlHZM5WWZ8iGIbC//
	XoxgSbVKjcbQYg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQwi-0004xX-1R; Fri, 04 Dec 2026 05:55:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104504c36dbf11a6000207af-YCkICV@rts-flowmailer.siemens.com>)
 id 1xZQwf-0004wX-Lm
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:17 -0500
Received: from mta-64-228.siemens.flowmailer.net ([185.136.64.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-20261204104504c36dbf11a6000207af-YCkICV@rts-flowmailer.siemens.com>)
 id 1xZQwc-0005LY-1D
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:55:17 -0500
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id
 20261204104504c36dbf11a6000207af for <qemu-devel@nongnu.org>;
 Fri, 04 Dec 2026 11:45:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=64Q48vTncQL59OfxAujn59ytK/JW71NTHpc/MKrBvOE=;
 b=lFypzvtczZz+D2JNb7l4LR9Ps3VNFip2RgDzhJ9FmsnAQY4LECu2XTttRA2gVAtGizIzi6
 anSfDJYwXcvGDs34gPaw6sLTDpCRbwVeOCwMn5dd7Cwiyv2DuIxiN0KnyzpWhKnfVVupUWoe
 RYlKFJ9udeD+qJ+mmTyFe1OvFdaGoJHLYENSvQJ+veD6oQMnUVp9YfjUq2Co7fPVuigdSEwm
 7jrm1SLG1Rer45qpsmx3cT/wqrS176JMAa3RS0ABGd6Qj1otQHdsUqfBchbwMjoerSbd4eEw
 ik2WDRcg1uCesCTRhSLBKrs8lQA4JgNOmrpiNRSACjGKKZmARNzHbVwg==;
Date: Fri, 04 Dec 2026 11:45:02 +0100
Subject: [PATCH 10/16] net/slirp: record the effective host address of host
 forwarding rules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-adrianf-netdev-user-hostfwd-v1-10-4b4c3b50290f@siemens.com>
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
Received-SPF: pass client-ip=185.136.64.228;
 envelope-from=fm-1329275-20261204104504c36dbf11a6000207af-YCkICV@rts-flowmailer.siemens.com;
 helo=mta-64-228.siemens.flowmailer.net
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

A host forwarding rule with host port 0 makes the host pick a free
port. This is the race free way to forward a port and is for example
used by the functional tests. However, the port that was picked can so
far only be found out by parsing the output of "info usernet" or
x-query-usernet.

libslirp does not return the address a rule is bound to, but it
registers the listening socket of the rule for polling before
slirp_add_hostxfwd() returns. Capture that socket while adding a
rule and record the address and port it is bound to, so that the
recorded rule holds the effective ones. If no socket was captured, or
on Windows where the socket handle can't be passed to getsockname(),
the requested address and port are recorded as before.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 net/slirp.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/net/slirp.c b/net/slirp.c
index c566b0d269..dac0a56428 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -60,6 +60,11 @@
 # define unregister_poll_socket unregister_poll_fd
 #endif
 
+#ifdef WIN32
+/* libslirp passes a Winsock SOCKET, not a QEMU CRT file descriptor. */
+#undef getsockname
+#endif
+
 static int get_str_sep(char *buf, int buf_size, const char **pp, int sep)
 {
     const char *p, *p1;
@@ -110,6 +115,10 @@ typedef struct SlirpState {
     GSList *fwd;
     /* active host forwarding rules, as NetdevUserHostFwd */
     GSList *hostfwds;
+    /* listening socket registered by libslirp while adding a rule */
+    bool hostfwd_capture;
+    bool hostfwd_sock_valid;
+    slirp_os_socket hostfwd_sock;
 } SlirpState;
 
 static struct slirp_config_str *slirp_configs;
@@ -256,6 +265,12 @@ static void net_slirp_timer_mod(void *timer, int64_t expire_timer,
 
 static void net_slirp_register_poll_sock(slirp_os_socket fd, void *opaque)
 {
+    SlirpState *s = opaque;
+
+    if (s->hostfwd_capture) {
+        s->hostfwd_sock = fd;
+        s->hostfwd_sock_valid = true;
+    }
 #ifdef WIN32
     AioContext *ctxt = qemu_get_aio_context();
     g_autofree char *msg = NULL;
@@ -980,6 +995,14 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
     }
 #endif
 
+    /*
+     * libslirp registers the listening socket of the rule for polling
+     * before slirp_add_hostxfwd() returns. Capture it to find out the
+     * address and port it is effectively bound to, e.g. when the host
+     * port is 0.
+     */
+    s->hostfwd_capture = true;
+    s->hostfwd_sock_valid = false;
     errno = 0;
 #if SLIRP_CHECK_VERSION(4, 5, 0)
     err = slirp_add_hostxfwd(s->slirp, &host_addr.sa, host_addr_size,
@@ -993,6 +1016,7 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
             host_addr.in.sin_addr, ntohs(host_addr.in.sin_port),
             guest_addr.sin_addr, fwd->guest_port);
 #endif
+    s->hostfwd_capture = false;
     if (err < 0) {
         error_setg_errno(errp, errno,
                          "Could not set up host forwarding rule '%s'", rule);
@@ -1002,9 +1026,17 @@ static int slirp_add_hostfwd_rule(SlirpState *s, NetdevUserHostFwd *fwd,
     fwd = QAPI_CLONE(NetdevUserHostFwd, fwd);
     if (host_addr.sa.sa_family == AF_INET) {
         NetdevUserHostFwdInet *inet = slirp_hostfwd_inet(fwd->host);
+        SlirpHostFwdAddr bound;
+        socklen_t bound_size = sizeof(bound);
 
+        if (s->hostfwd_sock_valid &&
+            getsockname(s->hostfwd_sock, &bound.sa, &bound_size) == 0 &&
+            bound.sa.sa_family == AF_INET) {
+            host_addr.in = bound.in;
+        }
         g_free(inet->addr);
         inet->addr = g_strdup(inet_ntoa(host_addr.in.sin_addr));
+        inet->port = ntohs(host_addr.in.sin_port);
     }
     s->hostfwds = g_slist_append(s->hostfwds, fwd);
     return 0;

-- 
2.56.1


