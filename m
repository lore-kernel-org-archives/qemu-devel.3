Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D474606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aiD2tmG+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdkn-0003nL-8j; Thu, 10 Dec 2026 08:00:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkj-0003hG-Vs
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marcandre.lureau@redhat.com>)
 id 1xbdkg-0004Gh-Oc
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796907602;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xcaL3eR82FrkBjGLFpjEJg/kdwugZQX01518yQIx9hM=;
 b=aiD2tmG+nZqVOmEvwDHzPkbi3DrYgIWPFSOJY+J8g/pnvbXEQ0Fiz+dwViyWVyXdIV4GMq
 s4L/38SXPWZkUr6L/FloKUu2zl81JCywpK+l9+ssIsJhJRBQm2WDHf9Z/LI0e+5zH13xFq
 MRSwEUKlY9jZWFVg+ov/2N2LjoVY+hs=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-324-75o9hGPDPyyyj1vuDeoyGg-1; Thu,
 10 Dec 2026 12:59:57 +0000
X-MC-Unique: 75o9hGPDPyyyj1vuDeoyGg-1
X-Mimecast-MFC-AGG-ID: 75o9hGPDPyyyj1vuDeoyGg_1796907596
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A19B21800540; Thu, 10 Dec 2026 12:59:56 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 798461956056; Thu, 10 Dec 2026 12:59:55 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:07 +0400
Subject: [PATCH v8 11/22] docs/interop/vhost-user-gpu: document socket lifetime
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-issue-4848-v8-11-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1739;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=RrJcCVVxxvfFEwvKTtX5Lcsr+JzfC7I72DKxGImBBgg=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIku4t+ZlymCEFUavIUu8brdoP+3pQmMP4uk
 iJxjhgPxLSJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5WfzD/49Vpl/mFyJPBoJsCjlZu0KgnqkE7JEBufjriYRYClTyIAq4Pv+DFtiABWeTtwq/FPwtEk
 FSVq//3sBmglitQlkUgQt/YgPnbTIGMSUwYzF/nmDkpdmAuG2Rssf8YX1gv2GL7apjzECWhtm3J
 hUN7P4OqoenjY7CwJ86COfZKsqA/e9iHOj+J7Ao9NvJG94sbPtSRW37/aPKIIjfVAUY1LMCEotv
 Twn9KsZmfnReZT3UJov3SVRPftRSnWuVtt99fIi7LzkFCynEIfOTDSUBKi/IqlLeNmpxkG595SI
 uwmwHUZJ6Tk00KOFu3MHiaGVdM/72omC9G4Pdhtd5c+ncIBEaK3TbJlmi1awKwB9cz+HpPLneGf
 dONgY/o9YcnOIO5T90ydDiFawxtYD3R0LRRUqhE19iqwi1CV19HU1skHGspiDfr75UfhKOzag7p
 2dNDr+FQCgg4UxyjsJm4wYr910CjkM9lmdc6qJhpeK+6Y3Soau1WHdFfu+K5DzHclRLuEdNmxNG
 x08beMV56h9thhLdKw5Tznc/N+zOpVIKhT/MJ6JD63WT/3iytK4A7Ehi+lEpCkKDtvR2AV4MYyr
 rQs5UKU2kJrY3d71x72rIUiGUlnzwzmYIWVK+kI5/FSB0WXrQqIoyYQwiiNZwJJYbJT085YoH5g
 k1aS9SB9VKIJ72A==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124;
 envelope-from=marcandre.lureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
more than once, nor what happens to outstanding replies when the device
stops. QEMU sends a new socket on each device start, and a front-end
may also keep the socket across a restart, so the back-end has to
replace the socket and discard stale replies.

Document both cases.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 6e65a1b78741..0c9aafb1b46e 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -187,6 +187,24 @@ New messages and communication changes are negotiated thanks to the
 Communication
 =============
 
+Socket lifetime
+---------------
+
+The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
+for example on each device start. The back-end must then stop using the
+previous socket, including any reply it was waiting for.
+
+A new socket resets the protocol state: no protocol feature is
+enabled, and the scanouts, DMABUFs and cursor set on the previous
+socket are dropped. The back-end must negotiate the protocol features
+and set the scanouts again on the new socket before updating them.
+
+When the device is stopped, the front-end may close its end of the
+socket or keep it for the next start. If it keeps it, replies to
+requests sent before the stop may still arrive after it. The back-end
+must consume and discard them, so they are not taken for the replies to
+later requests.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3


