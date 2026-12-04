Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BF0606A338
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=eo/YgkxK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQlw-000862-1W; Fri, 04 Dec 2026 05:44:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQlq-00083B-So; Fri, 04 Dec 2026 05:44:07 -0500
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <BATV+a708d807998bd6fa440a+8503+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xZQlo-0000Ko-KP; Fri, 04 Dec 2026 05:44:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
 Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
 Content-ID:Content-Description:In-Reply-To:References;
 bh=IJciQom3sawxbBBzUfIodKKsIAMFKrHnCPNwBN1G7vw=; b=eo/YgkxKwnPGK9llkJme8TQRon
 LQyxhVJpaAj5YIi7YpBevPl76a1zexF3dnUyliGjZR103BvBsCnHDZ9Fw25f1bxMJdK4oj8XVjO3y
 R/lfinq+5vuXjvgoDO2clNl1j2NbqRTi13rJ44oqilCoLEHW68sqSEkOYdzWFbiSTc0xTAvU4UhbA
 RRBghMkJlW6uiHcfztR9yynCxY1UTJfw3qSpCHsNGz/5gxNiS6DJx3DYDXWrvrlkxS294pyR0yOuf
 OIjRI/mpnANorjavN86X3h+mK3drfIYBKmu7IPquFUEMSWce7lXSeuj22rQ7zJfnxe0aK4cGC6MBT
 vk6qqIRQ==;
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZQli-0000000AMIN-1aCo; Fri, 04 Dec 2026 10:43:58 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xZQlV-0000000EMkG-0qnE;
 Fri, 04 Dec 2026 10:43:45 +0000
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>, qemu-stable@nongnu.org,
 David Woodhouse <dwmw@amazon.co.uk>
Subject: [PATCH 0/5] net: make client cleanup callbacks idempotent
Date: Fri,  4 Dec 2026 10:43:40 +0000
Message-ID: <20261204104345.3422972-1-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

A backend whose deletion was deferred because its peer NIC still owned
it has its cleanup callback invoked from both net_cleanup() and
qemu_del_nic(). For NICs deleted at runtime only one of those paths
runs, but the xen-net-device NIC is deleted from the XenDevice exit
notifier, which runs *after* net_cleanup(): the backend cleanup runs
twice, and for slirp the second invocation walks and frees the Slirp
state again ("double free or corruption"). Trivially reproducible with
a bare -device xen-net-device,netdev=... and quitting.

Patch 1 documents it as a property of the NetCleanup contract that
callbacks cope with being invoked more than once, and fixes slirp —
the one which actually crashed. That one wants to go into 11.2 and the
stable branches.

The rest follow one driver at a time in roughly decreasing order of
reachability: vde and l2tpv3 can also peer an arbitrary NIC, while
passt and vhost-vdpa are restricted by their check_peer_type to
virtio-net and cannot currently be reached twice.

As with the Xen series already merged: written by an LLM-based coding
agent under my direction, reviewed, edited and tested by me, posted in
anticipation of the pending AI contribution policy change.


David Woodhouse (5):
  net: Make slirp cleanup idempotent
  net: Make vde cleanup idempotent
  net: Make l2tpv3 cleanup idempotent
  net: Make passt cleanup idempotent
  net: Make vhost-vdpa cleanup idempotent

 include/net/net.h |  8 ++++++++
 net/l2tpv3.c      | 10 +++++++++-
 net/passt.c       | 18 +++++++++++++-----
 net/slirp.c       | 20 +++++++++++++++++++-
 net/vde.c         |  6 ++++++
 net/vhost-vdpa.c  | 14 ++++++++++----
 6 files changed, 65 insertions(+), 11 deletions(-)

-- 
2.43.0


