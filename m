Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5277606A326
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoivlfQW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaFiN-0001nX-0B; Sun, 06 Dec 2026 12:07:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFiJ-0001mm-AO; Sun, 06 Dec 2026 12:07:51 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cassel@kernel.org>)
 id 1xaFiH-0008G3-G8; Sun, 06 Dec 2026 12:07:50 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6874D609D0;
 Sun,  6 Dec 2026 17:07:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D9B1F0093B;
 Sun,  6 Dec 2026 17:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796576867;
 bh=v78h2HI4CyU3ec8i/jDH7gxB/Jx39EVqiG4IDyfbsxI=;
 h=From:To:Cc:Subject:Date;
 b=OoivlfQWGVrAM7joNx706kq/uTLkzD4xzK++dh6MZhU/9XRTxBd+anFpE1lXEYvi7
 CbfOKi0AqMFysusPozZOza5cLNV0N4Yg/Rh4jyOeuygbi/+dVsQiF8EgcqujpY2JA4
 fUg8+ksAN0WUCFJTpHQ7hk8gmM4rvjX7EWLKFSyl76fcgbcccFKqrndU+eJ+BYCvum
 w2nkOXiNVX6hNpg0LHdDsCeqdeok6izhbsK9cufl2AylPZB+ZkTFK3zJQATS3DNPQi
 Wuh3IGNf7zIlnhEEqquQb4b1GTKnUL3zIiN15Fj2B2CttCWswl75vAmWU1tSfEmaN+
 5zw3EX2IDZNNw==
From: Niklas Cassel <cassel@kernel.org>
To: John Snow <jsnow@redhat.com>, "Denis V. Lunev" <den@openvz.org>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
 qemu-block@nongnu.org, qemu-devel@nongnu.org
Subject: [PATCH v2 00/13] hw/ide: add missing features required for SATA
Date: Sun,  6 Dec 2026 18:07:26 +0100
Message-ID: <20261206170741.2686220-1-cassel@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=cassel@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements mandatory features that should be implemented by
a SATA disk:

-Sense data reporting
-General Purpose Logging
-NCQ Command Error log
-SATA NCQ Send and Receive log
-Serial ATA page of the IDENTIFY DEVICE data log

All these features are added so that we eventually can add ZAC (Zoned
device ATA Command set) support, which requires all this to e.g. report
sense data unaligned write command when not writing at the write pointer.

However, all patches in this series are unrelated to ZAC and can be
accepted as is. E.g. this series adds a range check and reports sense data
LOGICAL BLOCK ADDRESS OUT OF RANGE, if the user tries to read or write an
LBA outside the LBA range.


Kind regards,
Niklas


Changes since v1:
- Picked up Reviewed-by tags from Damien.
- Patch 1: set each bit of word 85 separately in ide_identify_word85() (Damien).
- Patch 8: mention in the commit message that REQUEST SENSE DATA EXT also
  discards the sense data (Damien).
- Fixed typos in commit messages (Damien).


Niklas Cassel (13):
  hw/ide: report the SMART state in IDENTIFY DEVICE
  hw/ide/ahci: stop processing commands after a fatal error
  hw/ide/ahci: clear a stale error status when an NCQ command is queued
  hw/ide/ahci: complete unsupported NCQ commands
  hw/ide: add General Purpose Logging (GPL) feature set support
  hw/ide: add the IDENTIFY DEVICE data log
  hw/ide/ahci: add RECEIVE FPDMA QUEUED support
  hw/ide: add Sense Data Reporting feature set support
  hw/ide: implement the NCQ Command Error log (10h)
  tests/qtest/libqos: skip some checks for commands expected to fail
  hw/ide: report out-of-range accesses as ILLEGAL REQUEST
  hw/ide/ahci: check the LBA range of NCQ commands
  hw/ide: report ACS-6 compliance behind AHCI

 hw/ide/ahci-internal.h    |   8 +
 hw/ide/ahci.c             | 219 ++++++++++--
 hw/ide/core.c             | 702 ++++++++++++++++++++++++++++++++++---
 hw/ide/ide-internal.h     |  44 ++-
 hw/ide/trace-events       |   2 +
 include/hw/ide/ide-dev.h  |  22 ++
 tests/qtest/ahci-test.c   | 709 ++++++++++++++++++++++++++++++++++++++
 tests/qtest/ide-test.c    |   5 +
 tests/qtest/libqos/ahci.c |  40 ++-
 tests/qtest/libqos/ahci.h |  18 +-
 10 files changed, 1696 insertions(+), 73 deletions(-)


base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
-- 
2.56.1


