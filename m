Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F128606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mbm9UUVv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdwrL-00046P-RI; Wed, 16 Dec 2026 16:48:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdwrI-00045D-Sf
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:25 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdwrH-0005aj-Dd
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 16:48:24 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B996661FDE;
 Wed, 16 Dec 2026 21:48:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A92E1F01562;
 Wed, 16 Dec 2026 21:48:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797457701;
 bh=eMsrsVauhkct2tCCAtWCqlHOc8SfI/no/xR0c25zdEI=;
 h=From:To:Cc:Subject:Date;
 b=Mbm9UUVvrB5Fl1ar1qgQqI4iDO8BCov3l6DHVDzZmiypzyiEx/I7rGWTqG5X8oTbu
 HgxQrbW0p5ouRbR8JWOsiS4qaMrmbcI025/vNfZfb+14VKdHUV+KmVTuET4MLuJ86a
 TaqJBk7yqCtsko7EGj5dON1svwLMAPTHXHqHiMLgTlBibufCx7MWMEQvlvyUfRxthM
 K/EJD/4Ax6o/pNTY7aZ2BC7YZYq7mAzROiGHJlU7Dr0QkWdKIQ6c3Ww8BPIvs48tSu
 P5sDCqfCDPoOR/P3/cxRiYg+PgIrZtC547tBfpghfk8KJE4iWEwffZxhNG3nSrKC32
 wGRN0fsoQMHvA==
From: Helge Deller <deller@kernel.org>
To: Alexander Bulekov <alxndr@bu.edu>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>, qemu-devel@nongnu.org,
 Fam Zheng <fam@euphon.net>, Stefan Hajnoczi <stefanha@redhat.com>
Cc: Craig Lalley <mr_lalley@yahoo.com>, Jens von Bulow <jens@tnt.co.za>,
 deller@gmx.de
Subject: [PATCH 0/2] lsi53c895 driver fixes
Date: Wed, 16 Dec 2026 22:48:15 +0100
Message-ID: <20261216214817.24679-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

Two fixes for the lsi53c895 driver which were found while testing
HP-UX and MPE on the parisc target.

Craig Lalley (2):
  hw/scsi/lsi53c895a: ISTAT0.SRST resets the controller, not the SCSI
    bus
  hw/scsi/lsi53c895a: sync DFIFO, read SFBR, model GP timer and Select
    STO

 hw/scsi/lsi53c895a.c               | 184 ++++++++++++++++++++++++++---
 hw/scsi/trace-events               |   4 +
 tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
 3 files changed, 307 insertions(+), 14 deletions(-)

-- 
2.54.0


