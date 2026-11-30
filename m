Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E781606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=Bsdk4DUm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY0kt-0003pF-UD; Mon, 30 Nov 2026 07:45:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xY0ko-0003lC-UW
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:45:11 -0500
Received: from 1.mo508.mail-out.ovh.net ([5.135.90.176])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xY0km-0002Lr-IE
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 07:45:10 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.37.118])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jdNyn4F2jz7tD1;
 Mon, 30 Nov 2026 12:45:05 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 13:45:04 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Guillaume Vincke
 <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v4 0/3] nbd/client-connection: Fix client returning a closed
 channel
Date: Mon, 30 Nov 2026 13:44:41 +0100
Message-ID: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 8057221211236679975
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGrF5fQh1ENopPxGIn31pcsB3SDsYq1X3WeSGrlKZxeUfdCWgek830wxF/zVZ+HH7vUFx1n3Y+PQtUb08hoT8m7z+apd28iGnKUzGBxUIEwkpBs1rY0CmEK1hVkGQesg3SQ776I1GG8fzv4Nd9B3/g2/JSy5JIZLfuWH897eDFzYK2N59U9PCmmVGn0dz8kdIwJtJm4cSp+d6riMn1tvleOnfSELmLNDHDUeIsfmQP7DJMh2j6h4UcUrmfiVIIBrbbh5VRm+jC9sakE8dkkmhXjN8Wq43yMhYo48PLFuOdMguOPDESNYI8j6t+pZiCzc+/Vd6XVVEiHWbU45UjvU2WQV1xa6KvX7KOLh8jlKtqpNTY5D+RnHeD8SD6fmE9Jgnv+SQdTvbuQY1H5hLL3ErzVPRIEbghsBBlijb6NeD7pEAAzQddUCES2/DQ7eM1K14+ARdCdKc5RwZrElfLZhI7Yv3rgqkrtVzij9T1SeNvuo3VP84SLAsOjbIXKosIpka3LfvJb215A8gJ2wgeAmeuSRjrOh1iji0St9RlXiXdPl239/wv10fa2dCibe8d+aP7O0jN4Uf7JXDL+T/rt8POWh5EJAiAaaijwKmJrbrIoJ72uFUF9iagqB9hEVN6WtYdgVisBS/H9+pqcfuRs5td7inBwuFr5jToO/aP0UdeDWQ
DKIM-Signature: a=rsa-sha256; bh=G4DVFZwhNoVJJhOhRzlxpf2TKRX3tBEMgW9yN7nWp+0=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796042705; v=1; 
 b=Bsdk4DUm3QGjpJ/YVELlqY0DljCWXwErht2Ysi2MyAhe4E2T8KKMZVqaT4jNudi/dCGPWUim
 SjRinPo89pHTE/gq9OxCM3J+LcLFlIwHNqLJlKuOzhQ2r4Zdj4iwm6248XJJlH7FUIe358KDzxn
 wJFG+VKbh5SN3S7elKRf7dUU=
Received-SPF: pass client-ip=5.135.90.176;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo508.mail-out.ovh.net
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>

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

Guillaume Vincke (3):
  nbd/client-connection: Fix client returning a closed channel
  nbd/client-connection: Fix client returning a closed TLS channel
  iotests: Add coverage for NBD connect thread start delay

 nbd/client-connection.c                       |  84 +++++++
 tests/qemu-iotests/tests/nbd-stale-connection |  70 ++++++
 .../tests/nbd-stale-connection.out            |  17 ++
 .../tests/nbd-stale-tls-connection            | 205 ++++++++++++++++++
 .../tests/nbd-stale-tls-connection.out        |  14 ++
 5 files changed, 390 insertions(+)
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-connection.out
 create mode 100755 tests/qemu-iotests/tests/nbd-stale-tls-connection
 create mode 100644 tests/qemu-iotests/tests/nbd-stale-tls-connection.out

-- 
2.43.0


