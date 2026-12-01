Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9A2606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyUnvUOy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYXAj-0001H6-Cf; Tue, 01 Dec 2026 18:22:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xYXAh-0001GZ-BL
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:22:03 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xYXAf-0004aM-HV
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:22:03 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2868B4387B;
 Tue,  1 Dec 2026 23:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E4E1F01578;
 Tue,  1 Dec 2026 23:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796167317;
 bh=GDXVq/W6EIrABWix0BVwTDGAQ0wyTP6csxQt05TCGXs=;
 h=From:To:Cc:Subject:Date;
 b=KyUnvUOywy6fJrZzLWjP5CUcdH/nfpNYHpPFX8E1KP1BXFsYKHJzt/1nnME/C3UvH
 8zynewakxu6AoLN/mh9Qczhoinfn4lgri0xz32NtbLgdecgiHmUrTDIDg+I5ApHuxu
 MVp85fnJ8j3Edo9lGIX8YHLgidxs1hwj3jimze24MEZ1ouFxRb2QNqta09ObnRFmxc
 VvYECtUN9VVNB+664Pzpgn+U4ifuQinNbUe/CJJvYBlfjdGH3Ah2y66Y24ev+mDxK6
 RdWHsIBmc1LKm31GZH/hxQciEuIhch5BfmxJlxPMIZP1MoV8ESl1ye4CRDkHbv487w
 7Z/EvzY3NfJYA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: "Kirill A . Korinsky" <kirill@korins.ky>,
	Helge Deller <deller@gmx.de>
Subject: [PULL for 11.2 0/4] Hppa fixes patches
Date: Wed,  2 Dec 2026 00:21:50 +0100
Message-ID: <20261201232154.3178-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:

  Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)

are available in the Git repository at:

  https://github.com/hdeller/qemu-hppa.git tags/hppa-fixes-pull-request

for you to fetch changes up to bd107c56027e297358af8a12bf1709472f5a77a4:

  target/hppa: Fix tcg_gen_goto_tb assertion (2026-12-01 22:42:15 +0100)

----------------------------------------------------------------
target/hppa patches

Add the missing FREM asm instruction to fix OpenBSD, and
one fix for goto_tb which prevented boot of some versions
of HP-UX 10.20 on B160L (issue #4835).

----------------------------------------------------------------

Kirill A. Korinsky (4):
  target/hppa: Emulate FREM
  target/hppa: Defer PA7300LC FCNVFF on NaNs
  target/hppa: Defer PA7300LC multiply assists
  target/hppa: Fix tcg_gen_goto_tb assertion

 target/hppa/cpu.h           |   1 +
 target/hppa/fpu_helper.c    | 173 ++++++++++++++++++-
 target/hppa/helper.h        |  12 +-
 target/hppa/insns.decode    |   4 +
 target/hppa/int_helper.c    |   4 +
 target/hppa/translate.c     | 154 +++++++++++++----
 tests/qtest/hppa-fpu-test.c | 330 +++++++++++++++++++++++++++++++++++-
 7 files changed, 639 insertions(+), 39 deletions(-)

-- 
2.54.0


