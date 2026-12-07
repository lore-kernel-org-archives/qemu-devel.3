Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38874606A335
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=TqmUERfU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaaxo-0002lL-5J; Mon, 07 Dec 2026 10:49:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xaaxO-00029v-KN; Mon, 07 Dec 2026 10:48:57 -0500
Received: from 2.mo508.mail-out.ovh.net ([5.135.90.177])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xaaxL-00043w-Cm; Mon, 07 Dec 2026 10:48:50 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.37.60])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jjmjG47Y2z7tCq;
 Mon,  7 Dec 2026 15:48:34 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 16:48:33 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>, Guillaume
 Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v5 0/3] nbd/client-connection: Fix client returning a closed
 channel
Date: Mon, 7 Dec 2026 16:47:46 +0100
Message-ID: <20261207154749.2403703-1-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 15371348481582711228
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFBGMyEQOvNfleLGV4hQCHKP3Lr5vFSicsu7jl1phwTWGaLN+rqMqHwhBkMWWimAOIgQ23309EuLuvFh0zQQ63cXnA4Jhd/j0R34YSIKukl2rhqRT2IbMeD2vro1txmMaxTQwSqMVR8utn/K30sPXUZAa1qqo9mCvSar/GKLatJcjVNYFH+rKyLRyAu7/9YKSBnOuW89eYD7n5QNEygrLHTgqYDUXrU2yo2ZrjUQ+obaHMviDep9lMApycBF/Hg+2rcLZG/VVIHCTD+sFHx1DPcpYQid/EwZKcYRAGTZkx+s/bQriGMNYGuxbGfFEgS2c1jQaW4+vvcz3tDquj4UEDKbZi4POPqyImyiIjIrpDDowkkd7TUzgqaeKuCIsLz+kYBsZoV+jc/TvnPy1y2mERMOZAtnBV3pmgzsN/fTDRe1ilyDeajRpC9Bm3lC749ayoc0/+vom9LKaDn1aLhzZLJaODG2AmZZ+DlKw1XOU2jeAhDc2UqgKj2i8Y7ezrRheOSXddmulV+PMqtW9/mYZJfuvGEAkbsbaCscHL6qkOf2BB78FAUTg5Qeo2bG4B9JQaKab4ejg2dWhBaNlnfMsRBb3dup70X9CGFG4p//cx1F8qOUWdFdL4eK8yR61RBmc/um4XNL8T4m0+3ECZrp2zGaWQeKvJpRctjc1sxPxMMzw
DKIM-Signature: a=rsa-sha256; bh=qzywvM8EVwmWUjMyO1dPPjxGGKFYVipxmnM8pcBBthQ=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796658514; v=1; 
 b=TqmUERfUrp25CrzP7KKF4AwPyLVaBEn8lG3orsMOO8GY9X/0cgJ27NVCOPHNOTfLuLSP/v2h
 EUhVKaiVeq+9DoXi9sSKpZZWUAHrmu+IsLurY08YxDvTaqXHogRFM5EEmj8UtlXyd/76oDFYaPG
 9ERwiGkW7h6VHSRlSPu0HvHA=
Received-SPF: pass client-ip=5.135.90.177;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo508.mail-out.ovh.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: guillaume.vincke@ovhcloud.com
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261203122016.133818-1-guillaume.vincke@ovhcloud.com>

NBD client relies on lazy reconnection on error. There is a case where
nbd_co_establish_connection() will hand back a channel disconnected by
its peer. This leads to the request running on the dead channel. When
reconnect-delay is set to 0 (the default), this bug prevents the
nbd-connect thread from running on the first operation. This patch set
addresses this specific case.

Found while searching for a way to force client reconnection to simplify
the resize of idle nodes which will be the subject of another patch set.

v1: https://patchew.org/QEMU/20260925155346.357703-1-guillaume.vincke@ovhcloud.com/
v2: https://patchew.org/QEMU/20261016084136.233836-1-guillaume.vincke@ovhcloud.com/
v3: https://patchew.org/QEMU/20261105164124.249395-1-guillaume.vincke@ovhcloud.com/
v4: https://patchew.org/QEMU/20261130124444.256725-1-guillaume.vincke@ovhcloud.com/

v1 -> v2:
- patch 1: Pick up Eric Blake's formatting changes.
- patch 2: Start the connect thread after the NBD server so the test no
longer depends on the 1s connect retry, which made v1 fail in CI. Raise
the connect wait to 1s.

v2 -> v3:
- patch 2: Restrict the test to qcow2. The luks CI failure was the
missing key-secret and the parallels failure was the dirty-image repair
message. Neither was timing.

v3 -> v4:
- patch 1: Add Eric Blake's Reviewed-by.
- patch 2 (new): Detect closed TLS channels. A server may send
  close_notify before closing, which the raw socket peek reads as data.
- patch 3: Wait for the connect thread to park with
  x-debug-query-nbd-client instead of sleeping. Add a TLS test with
  a minimal NBD server that sends close_notify.

v4 -> v5:
- Change approach to detect a closed socket, as suggested by Daniel
  P. Berrangé.
- Merge the plain and TLS fixes into patch 2.
- Drop all Reviewed-by and Tested-by tags, as the code and tests
  changed.
- patch 1 (new): Factor out the channel hand-over, so the next patch
  removes the watch in one place.
- patch 2: Watch the channel with qio_channel_add_watch instead of
  peeking. Watch both G_IO_HUP and G_IO_IN to support UNIX sockets and
  TCP. G_IO_HUP alone does not catch a TCP peer FIN.
- patch 3: Add nbd-stale-connection to the auto group. Use a
  pre-computed fixed key instead of generating one every run. Add a TCP
  case to the nbd-stale-connection test.


Guillaume Vincke (3):
  nbd/client-connection: Factor out channel hand-over
  nbd/client-connection: Fix client returning a closed channel
  iotests: Add coverage for NBD connect thread start delay

 nbd/client-connection.c                       | 141 +++++++++---
 tests/qemu-iotests/tests/nbd-stale-connection | 101 +++++++++
 .../tests/nbd-stale-connection.out            |  36 +++
 .../tests/nbd-stale-tls-connection            | 208 ++++++++++++++++++
 .../tests/nbd-stale-tls-connection.out        |  14 ++
 5 files changed, 470 insertions(+), 30 deletions(-)
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-connection.out
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-tls-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-tls-connection.out


base-commit: fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e
prerequisite-patch-id: 9b7291be995e856af6befe3c861cff88d532b501
prerequisite-patch-id: 9f1c0763744767d827c12633bc8c083ecb892356
-- 
2.43.0


