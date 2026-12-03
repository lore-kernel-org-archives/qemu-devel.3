Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C73606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 20:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=Z8UOFKz9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZDfI-0001Vw-7K; Thu, 03 Dec 2026 15:44:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfE-0001US-MF
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:26 -0500
Received: from puffin.cherry.relay.mailchannels.net ([23.83.223.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZDfC-0005mq-W7
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 15:44:24 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id BC8063E32BC;
 Thu, 03 Dec 2026 20:44:19 +0000 (UTC)
Received: from pdx1-sub0-mail-a228.dreamhost.com
 (100-96-5-150.trex-nlb.outbound.svc.cluster.local [100.96.5.150])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id 38E323E347D;
 Thu, 03 Dec 2026 20:44:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Illegal-Cellar: 33cc11cb128fa802_1796330659580_2855317514
X-MC-Loop-Signature: 1796330659580:2179330607
X-MC-Ingress-Time: 1796330659580
Received: from pdx1-sub0-mail-a228.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.5.150 (trex/8.0.2); Thu, 03 Dec 2026 20:44:19 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a228.dreamhost.com (Postfix) with ESMTPSA id 4jgRSL498kz12b; 
 Thu,  3 Dec 2026 12:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796330659;
 bh=vOBWcZYEYawXuVlAT681/lUiWB8wpsqSo79Vlva50EY=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=Z8UOFKz9dcv6K8aBn/YCgNxx4BEd7X+sE1FbJdrS8NgW008iVoEuMBAKNVun1H34q
 Ct7rGkdrBt2M0p6J8PCl84P+Ayrtm7K6InY3bah7hYFgaOS2J2DmmdUhmD08NjZFGN
 RAqMyODQLPWTTACRVaXVAEBsbCqz8Kv1OqG6+GQiR0/u7TPc083isnpDYdRJgCbbvo
 e3Lszhf5P7u2kwp+0wZ1RRYqnInDPez7ADEhm07XJbahX/NICdbU/hwLofKtQz4de/
 ciIa2dfQTb9dsp5HFa7cLPJbc52uBeG63NzjPk0IUKk6MqW0plFANseSfHeHh22orP
 zKFwiM5irCgfA==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net
Subject: [PATCH v2 -qemu 0/4] hw/cxl: Mailbox fixes
Date: Thu,  3 Dec 2026 12:44:07 -0800
Message-Id: <20261203204411.4126019-1-dave@stgolabs.net>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: softfail client-ip=23.83.223.216; envelope-from=dave@stgolabs.net;
 helo=puffin.cherry.relay.mailchannels.net
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Changes from v1 (https://lore.kernel.org/all/20261130154517.3480390-1-dave@stgolabs.net/):
  - Rewrote the changelog of patch 4 to tell the two issues apart (Anisa).
  - Mention in patch 1 that Background Operation Status uses runtime too (Anisa).
  - Picked up tags.

A few fixes for the CXL mailbox emulation, found while testing the
kernel's handling of background commands. Patch 3 depends on patch 2,
the others are independent.

Patch 1 fixes the Background Operation bit of the Mailbox Status
register, which reads as set from reset until the first background
command completes.

Patch 2 fixes the positions of the CEL command effect bits from bit 7
onwards, which are off by one.

Patch 3 sets CEL[11:10] Valid for the FM DCD commands, which report a
configuration change after a Conventional and a CXL Reset without it.

Patch 4 fixes Get Log for the CEL. Found while adding support to
Component State Dump Log (for further testing of bg cmds).

Thanks!

Davidlohr Bueso (4):
  hw/cxl: Use runtime for bg cmd running semantics
  hw/cxl: Fix CEL command effect bit positions
  hw/cxl: Set CEL[11:10] Valid for the FM DCD commands
  hw/cxl: Fix out of bounds read of the CEL in Get Log

 hw/cxl/cxl-device-utils.c    |  5 +----
 hw/cxl/cxl-mailbox-utils.c   | 14 +++++++++-----
 include/hw/cxl/cxl_mailbox.h | 11 +++++------
 3 files changed, 15 insertions(+), 15 deletions(-)

-- 
2.39.5


