Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5B8606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stgolabs.net header.i=@stgolabs.net header.a=rsa-sha256 header.s=dreamhost header.b=S+mSEX4Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZGIq-0002UW-8t; Thu, 03 Dec 2026 18:33:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZGIl-0002Tn-Pa
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 18:33:24 -0500
Received: from puffin.cherry.relay.mailchannels.net ([23.83.223.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dave@stgolabs.net>) id 1xZGIj-0004EH-PL
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 18:33:23 -0500
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
Received: from relay.mailchannels.net (localhost [127.0.0.1])
 by relay.mailchannels.net (Postfix) with ESMTP id A556940365E;
 Thu, 03 Dec 2026 23:33:19 +0000 (UTC)
Received: from pdx1-sub0-mail-a245.dreamhost.com
 (100-96-9-252.trex-nlb.outbound.svc.cluster.local [100.96.9.252])
 (Authenticated sender: dreamhost)
 by relay.mailchannels.net (Postfix) with ESMTPA id 5B73B401BE1;
 Thu, 03 Dec 2026 23:33:19 +0000 (UTC)
X-Sender-Id: dreamhost|x-authsender|dave@stgolabs.net
X-MC-Relay: Neutral
X-MailChannels-SenderId: dreamhost|x-authsender|dave@stgolabs.net
X-MailChannels-Auth-Id: dreamhost
X-Average-Scare: 52acd8a96923765c_1796340799506_3288368562
X-MC-Loop-Signature: 1796340799506:919870853
X-MC-Ingress-Time: 1796340799506
Received: from pdx1-sub0-mail-a245.dreamhost.com (pop.dreamhost.com
 [64.90.62.162]) (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
 by 100.96.9.252 (trex/8.0.2); Thu, 03 Dec 2026 23:33:19 +0000
Received: from offworld.tailf5af7a.ts.net (unknown [76.167.199.67])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 (Authenticated sender: dave@stgolabs.net)
 by pdx1-sub0-mail-a245.dreamhost.com (Postfix) with ESMTPSA id 4jgWCL33Fmz1055;
 Thu,  3 Dec 2026 15:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=stgolabs.net;
 s=dreamhost; t=1796340798;
 bh=hSpgsyp9Jfh9ae5z0ISpFzGpnyW7CLRCzg9bFVXFpfI=;
 h=From:To:Cc:Subject:Date:Content-Transfer-Encoding;
 b=S+mSEX4ZUrKaWCFAhTG/NHW02lWG3wEOF6ncDOWc+Olk8tw5/TEeE02eWEUFzOut4
 uiLDXvSreTwOpi9wGqYNa4j3eD+ICv6mJzHJgHNCfjgqrH2nOyte6fS7ROgMf7XAVW
 qj8SE6J6prMsgFwG3NYNPXpDSzVfAYJSip48Eim1Ci6u1ThXa/cBz6CvbJ6PIreqaK
 9WTFDkyrDxh5XyBis288stDmaIo/Z9+fRwmCr2TPxW+zL7Bl7XKEML7JmntRBePgRG
 m1uhMMT0ZNz5BhnvW1xBi0ghoqGuhAtkiQc6ZcYazrTJ3bHcqMm4fXeiSXbWh0Hnh5
 uvkI9yGByZhHQ==
From: Davidlohr Bueso <dave@stgolabs.net>
To: mst@redhat.com,
	jic23@kernel.org
Cc: junjie.cao@linux.dev, anisa.su@samsung.com, qemu-devel@nongnu.org,
 linux-cxl@vger.kernel.org, dave@stgolabs.net
Subject: [PATCH -qemu 0/2] hw/cxl: Component State Dump Log
Date: Thu,  3 Dec 2026 15:32:52 -0800
Message-Id: <20261203233254.301767-1-dave@stgolabs.net>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This adds the Component State Dump Log (CXL r4.0 8.2.10.5.2.3),
mostly as a way of testing Populate Log in terms of background
command testing coverage.

Patch 1 adds the log along with Get Log Capabilities and Populate Log.

Patch 2 adds Clear Log, for the same log.

Tested with the kernel's background command series[1] and its tests[2].
Linux only lets userspace clear the Vendor Debug Log, so patch 2 was
tested with a hacked kernel that removes this restriction, just to
exercise the codepaths introduced here.

Applies on top of the mailbox fixes[3].

[1] https://lore.kernel.org/all/20261202154404.4016305-1-dave@stgolabs.net/
[2] https://github.com/davidlohr/cxl-bg-tests
[3] https://lore.kernel.org/all/20261130154517.3480390-1-dave@stgolabs.net/

Thanks,
Davidlohr

Davidlohr Bueso (2):
  hw/cxl: Add Populate Log and Get Log Capabilities
  hw/cxl: Add Clear Log

 hw/cxl/cxl-mailbox-utils.c  | 230 +++++++++++++++++++++++++++++++++++-
 include/hw/cxl/cxl_device.h |  23 ++++
 2 files changed, 247 insertions(+), 6 deletions(-)

-- 
2.39.5


