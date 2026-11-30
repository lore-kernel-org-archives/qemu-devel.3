Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A69606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=dAOpw6K/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzKu-0001X4-0A; Mon, 30 Nov 2026 06:14:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xXzKm-0001PA-LW; Mon, 30 Nov 2026 06:14:13 -0500
Received: from 2.mo508.mail-out.ovh.net ([5.135.90.177])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guillaume.vincke@ovhcloud.com>)
 id 1xXzKj-0001T9-DO; Mon, 30 Nov 2026 06:14:12 -0500
Received: from DAGFR11EX3.OVH.local (unknown [10.110.0.169])
 by mo508.mail-out.ovh.net (Postfix) with ESMTPS id 4jdLxX2WY5z7tDV;
 Mon, 30 Nov 2026 11:13:52 +0000 (UTC)
Received: from ovhcloud.com (109.190.254.61) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 12:13:47 +0100
From: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
To: <qemu-devel@nongnu.org>
CC: <qemu-block@nongnu.org>, Eric Blake <eblake@redhat.com>, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, Kevin Wolf
 <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, Markus Armbruster
 <armbru@redhat.com>, Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Subject: [PATCH v3 0/2] nbd: Add an unstable query for the client state
Date: Mon, 30 Nov 2026 12:13:25 +0100
Message-ID: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CAS4.OVH.local (172.16.1.4) To DAGFR11EX3.OVH.local
 (172.16.2.113)
X-OVH-CORPLIMIT-SKIP: true
x-ovh-tracer-id: 6516708662225093048
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEGJ76nj+ZcUNpvX8/1g2p5+7+cJ4WBlfo9u7NAgx3pzmhj/Plk+WbteN9IHfP0PhxtMK69ZZcD7XtAP90oZyv7k+4lcsKNEvlios2+JDxzyVfNZMCBljwOS0yvJGXfz/ySrqLWpK/5H+5x2nZeUWsLOhsJuJqwZnncwVTe0+2EwR2QIsuXudTSWkSpQtw7jzerxYgWAdil15Fn6ji8PVzb+JFGGJ7xXuvqwoedDrj8bj/8hk1NUocnJYVvSez54e+uuF42LvKOeNu6BbzxBYZ/AbCmBJLX9Ss3frx8xdbdXT5tj93eKZpXf8Q2NQYz7Aq1ThAeGLczj2No+qI4E6T3J9W6ferpFXik6oVxAYz5sRR4Mx7ShCdCxMq9YDsB41cle9IxJDQ+c8cghi8Xj56mgdYiPHuTv3vF96pODuTJHcWA3gajcuUTa0L2lCt6vmsHM7q/m8z5pUxchrhsj20O4NIRXoQ1BrVcczH/ckFZkj6HHJ89YcVilYLTMvk0NgHfn4y56n4s6oMmzvTkqt53F28rpkKP+H80YTdrqSmXJOTcdbSAMPMXSAyacJXYNaHEBnltwHnOYZX2v2cCfRek3mQDvUPAXyKUMcr/E4uxmS1pdRZZiHz8fez5HDuNbWSzxBdrFrCUcxIIbVpATlSlrMSz0P9uc56OIMHA2Jbuaw
DKIM-Signature: a=rsa-sha256; bh=mOMBxnRLTMM4tUfk389oWXXxmti+Mut1PW33+sMyVYs=; 
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout;
 t=1796037232; v=1; 
 b=dAOpw6K/ZoKzWPGXv3yWC9SKR6cAFE+kliABfJZoixB2RVq0M71BQeUTou5yS1F/438SmwkC
 OajqCVeFmORYzg+KCbMgE/ZUjFov+lCYIWCfqL6rP90/Kq8XZBL1Ub/XJ10cyaSElAJJqwH2fNH
 HrD54N2lEIq/zm/EwA+HhPzI=
Received-SPF: pass client-ip=5.135.90.177;
 envelope-from=guillaume.vincke@ovhcloud.com; helo=2.mo508.mail-out.ovh.net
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

Guillaume Vincke (2):
  nbd: Add an unstable query for the client state
  iotests: Add coverage for x-debug-query-nbd-client QMP command

 qapi/block-core.json                          | 87 +++++++++++++++++++
 include/block/nbd.h                           |  9 ++
 block/nbd.c                                   | 57 ++++++++++++
 nbd/client-connection.c                       | 22 +++++
 tests/qemu-iotests/tests/nbd-client-query     | 73 ++++++++++++++++
 tests/qemu-iotests/tests/nbd-client-query.out | 13 +++
 6 files changed, 261 insertions(+)
 create mode 100755 tests/qemu-iotests/tests/nbd-client-query
 create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out

-- 
2.43.0


