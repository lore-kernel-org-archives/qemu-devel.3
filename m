Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0987F606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=ibn3joXy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ5ob-0008GK-Sq; Thu, 03 Dec 2026 07:21:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ5oY-0008Ax-J1; Thu, 03 Dec 2026 07:21:30 -0500
Received: from 1.mo15.mail-out.ovh.net ([5.135.90.178])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xZ5oU-000648-VP; Thu, 03 Dec 2026 07:21:30 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.54.78])
 by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jgDHt1480z3wlp;
 Thu,  3 Dec 2026 12:21:13 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.5) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 13:21:13 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Markus Armbruster
 <armbru@redhat.com>, Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v4 0/2] nbd: Add an unstable query for the client state
Date: Thu, 3 Dec 2026 13:20:53 +0100
Message-ID: <20261203122055.134148-1-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS2.OVH.local (172.16.1.2) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 6825768187632173496
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEOd1XTTILEYBvhajEkXgUnhauG4d/GgEre4i0HYBkBAyaWASGldi/GI65sZJehG6aGjwaUPfN21y2op+MTIyo6mdkr9M7ez0KLYOU0rYHkYdIzmj9tbOg8L/Sj+HQo7aWT4rNZs3EM7QZE2bbSwqDi7IF7K1uTdz+U0iIKD8Jr+6ChjKGjuHcbimRV+JEgqk6dC3w3J4ARRWAGMjZL9h7RYZcXq5yZjkjul322uxoxmTo2wm6VwKAAUCaEPzXE/ts2nP/WQ1W2JdORtuhD7QPQO+onGGLhIMrhQo/wPkBZAvRhPzjltHzz61e4PAWVJx9IK5C6Bwz3qdiMfJYWkWtMVSgA150esU/K+PMXRtXh3KNM0IFnFmdMoFmMdWDa2MUUyxCx04Gt1RbZU/L1nO5S6Tn+APlTVhp7/Ywv/b58aLymjeLG+0AiBYuAeHyp8TYzE8GAi+lwVPtg2zIJUYQslCkNszEUxDgm4wApEle7C1WQZKG7qmSC2OaFnY+7laOkrXEMmGjnHLU7COYhZOcKKSboMMXsx+MP1LUtvcev6Vo9fD+QE+WkQQxbbyz1sgBt8Ly4qSF8FLTmGgtyXeocUeesC7EN4j3RkkbY9wlSdiC5wEdc27U9nnO9c1QXX3cBdN7Gd7AveuysA1ITlhn7ICq91moI+7VGpxxNnd0Kyg
DKIM-Signature: a=rsa-sha256; bh=SPSPGZjD+cxU1bts4q8zNQOR4ROzgtAo2F6iXWxJxE0=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796300474; v=1; 
 b=ibn3joXynfo167vOPykW3VUw1g+IgBPxVrI0e/DAHt9z9MzxUudWUF+In6IH93FXYuvtGcXo
 p7Qu1ZAQaWSgYrd/TAbJl2g0NVSNvKbuKY/YHAUBQV+32/Qf1SAAi8Ap8JIQnEjAA5Zmt3qbxqq
 al6MsCWUeSI+Hx3UTHA4lNvg=
Received-SPF: pass client-ip=5.135.90.178;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=1.mo15.mail-out.ovh.net
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, MXG_EMAIL_FRAG=0.1,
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MXG_EMAIL_FRAG,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These changes follow the discussion on:
https://patchew.org/QEMU/20261105164124.249395-1-guillaume.vincke@ovhcloud.com/#au4tsMuhKjq62dVB@redhat.com
Even though Eric Blake suggested a query for NBD server state,
considering the nbd-stale-connection test we are trying to make
deterministic relies on qemu-nbd, which does not have QMP, this
patchset adds a command to query the NBD client state.

The created QMP command output lists the client internals. The
connector field is used to give the NBD client connection thread
details, i.e. when idle, running or when a channel is ready to be
picked up. Other fields such as in-flight or negotiated size can easily
be added at the top level while others like the connector's last error
would be added into the connector one.

Considering this command accesses the client's private state, it is
implemented in block/nbd.c where BDRVNBDState is defined.

v1: https://patchew.org/QEMU/20261109160609.1434289-1-guillaume.vincke@ovhcloud.com
v2: https://patchew.org/QEMU/20261113140852.702959-1-guillaume.vincke@ovhcloud.com
v3: https://patchew.org/QEMU/20261130111327.178850-1-guillaume.vincke@ovhcloud.com

v1 -> v2:
- patch 1: Connector is now always present, with an idle state. Read
  client and connector states under the same lock. Add the NBD state
  information to the QMP documentation. Fix documentation wording and
  version number.
- patch 2: Simplify the connector lookup using the new QMP command
  output.

v2 -> v3:
- Break dependency on <20261105164124.249395-1-guillaume.vincke@ovhcloud.com>
- patch 1: Add Markus Armbruster's Acked-by
- patch 2: Replace the integration into an existing test with a new one
  covering the command capabilities. nbd-stale-connection changes move
  to its own v4 patchset.

v3 -> v4:
- patch 1: Drop the XDbg prefix from enum types and use them
  internally. Kept Markus's Acked-by as he validated the change.
- patch 2: Yank the node to move the client into the "quit" state.

Guillaume Vincke (2):
  nbd: Add an unstable query for the client state
  iotests: Add coverage for x-debug-query-nbd-client QMP command

 qapi/block-core.json                          | 87 +++++++++++++++++++
 include/block/nbd.h                           |  4 +
 block/nbd.c                                   | 84 +++++++++++-------
 nbd/client-connection.c                       | 22 +++++
 tests/qemu-iotests/tests/nbd-client-query     | 78 +++++++++++++++++
 tests/qemu-iotests/tests/nbd-client-query.out | 15 ++++
 6 files changed, 261 insertions(+), 29 deletions(-)
 create mode 100755 tests/qemu-iotests/tests/nbd-client-query
 create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out


base-commit: fbb87b0d358a3e8ab11d59bcdf80ac34c97f6e3e
-- 
2.43.0


