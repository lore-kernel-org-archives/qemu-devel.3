Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D247606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=PEDb6CH/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJlm-0004vo-BC; Thu, 17 Dec 2026 17:16:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeERJ-0008L5-Ge; Thu, 17 Dec 2026 11:35:03 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xeERA-0007mC-FY; Thu, 17 Dec 2026 11:34:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797522937; bh=dvR8FfqQX7qDkd45MjkA7ZMVKOuihjFoneyQ2EyCyJQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=PEDb6CH/T8TF+WLQzLX2a+V5kHOdBtm8LoubaqEC+Jc+A/A9ndsuBGCoPXVrPqoS2
 05gu2nc/hv74MLH/8MIymnEgQoNAyhxaZnARf8rH7Qz0N5oJl9LtMihwfNPP79Oa0l
 IyWXISeeu0L4nntdC8URDRsDJm1YnOUGJVpGmQSGvwBY57eWudW1YM5/P0PFc4l9Na
 oFO8ODc71L1Q7t68siRZO2PqwczwdT1kOO4zLzB2sQXVhuCKbccOHKqAxFxKj/eHjt
 zqsZCU92tt2gyaVM+KUdCXvHjt/IUC0gngjNpBr2SRYmYyYc5VWKj99Q2Melmg4RWl
 pyZEwtAOcL1Lg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 03E431F0A1D;
 Thu, 17 Dec 2026 18:55:37 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id EBCC447BD09;
 Thu, 17 Dec 2026 18:55:36 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id DB4E4F0238; Thu, 17 Dec 2026 18:55:36 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Kevin Wolf <kwolf@redhat.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-10.0.17 09/52] block: Restore fast path for non-serialising
 requests
Date: Thu, 17 Dec 2026 18:54:30 +0300
Message-ID: <20261217155527.2551635-9-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
References: <qemu-stable-10.0.17-20261217183944@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kevin Wolf <kwolf@redhat.com>

Commit 0bd5a1b3d60c added a bdrv_wait_serialising_requests_locked() call
without the fast path for bs->serialising_in_flight == 0, which was
present in the bdrv_wait_serialising_requests() it replaced (removed in
cf4f672c11d6). This causes performance regressions when there are no
serialising requests in flight: Instead of just comparing the counter,
this now has to iterate through the whole list of tracked requests.

Add the fast path back in bdrv_wait_serialising_requests_locked().

Now that all users of bs->serialising_in_flight hold the mutex, more
changes could be made (e.g. it doesn't have to be atomic any more, or it
could be changed to keep a separate list of serialising requests), but
given how late we're in the release cycle, this is left for another day.

Cc: qemu-stable@nongnu.org
Fixes: 0bd5a1b3d60c ('block: Fix corruption from broken RMW atomicity')
Fixes: v10.0.14-41-ge3477f56b4d3 in 10.0.x series
Reported-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
Message-ID: <20261130103501.38910-1-kwolf@redhat.com>
Tested-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Kevin Wolf <kwolf@redhat.com>
(cherry picked from commit 462cfd7b76590043d79f1fa220424fbab67902f3)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/block/io.c b/block/io.c
index 6ffbe26d4cd..90725a65361 100644
--- a/block/io.c
+++ b/block/io.c
@@ -698,6 +698,10 @@ bdrv_wait_serialising_requests_locked(BdrvTrackedRequest *self)
 {
     BdrvTrackedRequest *req;
 
+    if (!qatomic_read(&self->bs->serialising_in_flight)) {
+        return;
+    }
+
     while ((req = bdrv_find_conflicting_request(self))) {
         /*
          * If this request is the active owner of the data blocks it accesses,
-- 
2.47.3


