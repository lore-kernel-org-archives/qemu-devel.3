Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F028606A680
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=m//SwuHM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQlt-00084R-6g; Fri, 04 Dec 2026 05:44:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQlr-00083M-2e; Fri, 04 Dec 2026 05:44:07 -0500
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQlo-0000L1-L5; Fri, 04 Dec 2026 05:44:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Reply-To:Content-Type:Content-ID:Content-Description;
 bh=EjTnIefGfSCSNh8fRNrIOarc7PkDrYQsSlfAOxJr2Xc=; b=m//SwuHMZHf+c3Bx7Dn4vTyMoo
 sfuX7bobuxr2Asa08GNOmNpGSbLhXppQTtWd7x//WJfyIYiwzwyYbhGtpoOQeB2bFXiQbrAvKqFO5
 JDqFcyndbQ7ujdSZmDKjn2UgIFz8XVF3ejq0/G0uN7cRMU/mdDZcSI22SwWl8NnZYibHgGUcMKMHV
 4u+dwDZVHqfOFMHOYLaqY2QD40eqHjq1pQSMJ2hM6/hf0QHekVRrXr9CD6jp26vkjI7hrgl+wd4PN
 +Gto6+YWnnk7md9C6Scc4HkoDlA+CKaz/0QpHDUJ3eASXEorEio8PhzVorDjjXfxARo4o6PbuGtVs
 04/9VKGw==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZQlh-0000000AM72-2E7y; Fri, 04 Dec 2026 10:43:57 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xZQlV-0000000EMqY-1BwH;
 Fri, 04 Dec 2026 10:43:45 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>, qemu-stable@nongnu.org,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [PATCH 1/5] net: Make slirp cleanup idempotent
Date: Fri,  4 Dec 2026 10:43:41 +0000
Message-ID: <20261204104345.3422972-2-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204104345.3422972-1-dwmw2@infradead.org>
References: <20261204104345.3422972-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by
 casper.infradead.org. See http://www.infradead.org/rpr.html
Received-SPF: none client-ip=2001:8b0:10b:1236::1;
 envelope-from=BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org;
 helo=casper.infradead.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

Since commit e7891c575fb2 ("net: move backend cleanup to NIC cleanup"),
a backend whose peer NIC has taken ownership of it (nic->peer_deleted)
has its cleanup callback invoked from both net_cleanup() and
qemu_del_nic(). Normally only one of those runs, but the xen-net-device
NIC is deleted from the XenDevice exit notifier, after net_cleanup():
the backend is cleaned up twice.

For slirp the second invocation frees the Slirp state again, and glibc
aborts with "double free or corruption (!prev)". Trivially reproducible
with:

  qemu-system-x86_64 -accel kvm,xen-version=0x4000a,kernel-irqchip=split \
      -netdev user,id=n0 -device xen-net-device,netdev=n0

and quitting.

Most cleanup callbacks are already idempotent. Document that NetCleanup,
like a GObject dispose method, must cope with being invoked more than
once, and make slirp bail out if s->slirp is already NULL. Also guard
net_slirp_receive(): the NIC owns the client beyond cleanup, and a
packet delivered in that window was a use-after-free. (Slirp's timers
all fire from the main loop and slirp_cleanup() deletes them, so none
can fire after the first cleanup.)

The remaining non-idempotent backends will be fixed in subsequent
patches, in roughly decreasing order of reachability.

Verified with valgrind that runtime deletion (device_del and netdev_del,
in both orders, for e1000 and xen-net-device) still cleans up exactly
once, and that the reproducer now exits cleanly.

Fixes: e7891c575fb2 ("net: move backend cleanup to NIC cleanup")
Cc: qemu-stable@nongnu.org
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 include/net/net.h |  8 ++++++++
 net/slirp.c       | 20 +++++++++++++++++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/include/net/net.h b/include/net/net.h
index c2fd451f17..6394df827f 100644
--- a/include/net/net.h
+++ b/include/net/net.h
@@ -62,6 +62,14 @@ typedef int (NetLoad)(NetClientState *);
 typedef void (NetStop)(NetClientState *);
 typedef ssize_t (NetReceive)(NetClientState *, const uint8_t *, size_t);
 typedef ssize_t (NetReceiveIOV)(NetClientState *, const struct iovec *, int);
+/*
+ * NetCleanup may be invoked more than once on the same client; like a
+ * GObject dispose method it must be idempotent. In particular, a NIC
+ * which has taken ownership of its deleted peer (nic->peer_deleted)
+ * cleans the peer up from both net_cleanup() and qemu_del_nic(), and
+ * for the xen-net-device NIC the latter runs from an exit notifier
+ * after net_cleanup() has already done so.
+ */
 typedef void (NetCleanup) (NetClientState *);
 typedef void (LinkStatusChanged)(NetClientState *);
 typedef void (NetClientDestructor)(NetClientState *);
diff --git a/net/slirp.c b/net/slirp.c
index eea12e7981..bf59639120 100644
--- a/net/slirp.c
+++ b/net/slirp.c
@@ -128,7 +128,10 @@ static ssize_t net_slirp_receive(NetClientState *nc, const uint8_t *buf, size_t
 {
     SlirpState *s = DO_UPCAST(SlirpState, nc, nc);
 
-    slirp_input(s->slirp, buf, size);
+    /* The client may live on after cleanup, owned by its peer NIC. */
+    if (s->slirp) {
+        slirp_input(s->slirp, buf, size);
+    }
 
     return size;
 }
@@ -151,12 +154,27 @@ static void net_slirp_cleanup(NetClientState *nc)
 {
     SlirpState *s = DO_UPCAST(SlirpState, nc, nc);
 
+    /*
+     * A NIC which has taken ownership of its deleted peer
+     * (nic->peer_deleted) cleans the peer up both from net_cleanup()
+     * and from qemu_del_nic(); for the xen-net-device NIC the latter
+     * happens in an exit notifier after net_cleanup() has already run.
+     * Like a GObject dispose method, cleanup must therefore cope with
+     * being invoked more than once.
+     */
+    if (!s->slirp) {
+        return;
+    }
+
     g_slist_free_full(s->fwd, slirp_free_fwd);
+    s->fwd = NULL;
     main_loop_poll_remove_notifier(&s->poll_notifier);
     unregister_savevm(NULL, "slirp", s->slirp);
     slirp_cleanup(s->slirp);
+    s->slirp = NULL;
     if (s->exit_notifier.notify) {
         qemu_remove_exit_notifier(&s->exit_notifier);
+        s->exit_notifier.notify = NULL;
     }
     slirp_smb_cleanup(s);
     QTAILQ_REMOVE(&slirp_stacks, s, entry);
-- 
2.43.0


