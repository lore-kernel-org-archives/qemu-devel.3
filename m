Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C5D606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JH2YKfqO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdVFn-000885-1M; Tue, 15 Dec 2026 11:19:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fuad.tabba@linux.dev>)
 id 1xdVFe-00084P-Ep
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:19:45 -0500
Received: from out-45.mta1.migadu.com ([2001:41d0:203:375::2d]
 helo=mta1.migadu.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fuad.tabba@linux.dev>)
 id 1xdVFY-0005ii-Nj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 11:19:42 -0500
X-Envelope-To: qemu-devel@nongnu.org
DKIM-Signature: a=rsa-sha256; bh=7rPKN93JDBCNSehTiY16GCWVrpHgVtuX45QgnAEaA/0=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797351571; v=1; x=1797956371;
 b=JH2YKfqOmRNNomhRAMuM/DKL48hptH96Oeg9OEfPbwzVX/3kSlsfQmPzv8gldoxkJSZLAkf6
 0Pgb5t3CdK2J3cTx2r2wj6GtNUmPyI3CKM0YBt6rDE6lP4tfcVCzkDk18Qs4z7S1g6tcHDv3cYD
 OMbcHcgBiyQu1x0HevYt6n20=
X-Envelope-To: qemu-devel@nongnu.org
Received: by smtp.migadu.com with ESMTPS id 64d2da49f4e03922;
 Tue, 15 Dec 2026 16:19:30 +0000
X-Mizu-Trace-ID: 64d2da49f4e03922
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Subject: [PATCH 0/2] hw/intc/arm_gicv3_cpuif: Fix the running priority with a
 non-minimum BPR
Date: Tue, 15 Dec 2026 16:19:28 +0000
Message-ID: <20261215161930.243705-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2001:41d0:203:375::2d;
 envelope-from=fuad.tabba@linux.dev; helo=mta1.migadu.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi folks,

QEMU's GICv3 CPU interface records the active priority of an
acknowledged interrupt using the current binary point instead of the
minimum one. A guest that acknowledges an interrupt with BPR above its
minimum can read a higher priority from ICC_RPR_EL1 than the
interrupt's.

This series fixes that for the physical and the virtual CPU interface.
Xuheng Li hit the bug while testing a series that fixes the same bug in
KVM's emulation of the CPU interface [1], and I hit it too while testing
that series.

Based on QEMU master (20c0565dea).

Cheers,
/fuad

[1] https://lore.kernel.org/r/20261206-vgic-v3-active-priority-v2-0-5319af0896d2@cs.columbia.edu

Fuad Tabba (2):
  hw/intc/arm_gicv3_cpuif: Record the active priority at the minimum BPR
  tests/tcg/aarch64: Add a test for the GICv3 running priority

 hw/intc/arm_gicv3_cpuif.c              |  11 +-
 tests/tcg/aarch64/system/gicv3-cpuif.c | 244 +++++++++++++++++++++++++
 tests/tcg/aarch64/system/meson.build   |   7 +
 3 files changed, 255 insertions(+), 7 deletions(-)
 create mode 100644 tests/tcg/aarch64/system/gicv3-cpuif.c

-- 
2.47.3


