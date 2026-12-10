Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA55606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG7eTYoO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkry-0001aD-Ul; Thu, 10 Dec 2026 15:36:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xbkrw-0001Zi-Ut
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:36:00 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xbkrv-00058C-3C
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:36:00 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 832AA61D1E;
 Thu, 10 Dec 2026 20:35:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416341F0092B;
 Thu, 10 Dec 2026 20:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796934950;
 bh=Cw+nQsZB5dBZXbKifcrwLjRIyeyR4dcTH3ZYY68aA+I=;
 h=From:To:Cc:Subject:Date;
 b=KG7eTYoO/bPLhRxhM5qs8ezN5o1uOwkcE9Nfwb8WT60h6+qloLAs0hvTPcncw0chq
 vaqRdty0B+zs4tygVC4+4I7SEh2MFAApAZwt1FSs4I7rPzoLp+Kj4NHg/t/DOQrSrl
 cuYxG5L1lBI3VBtj0DrfIOyfC+gDm6e4QP2BFXgKZMH7yu5ew8F/V1fGyIqjnTcRL6
 R3xB82oUdX6Qc76gFfMslsI5iryGC9BRj5gmvxr/+jDA9laN9OqXKfgkNBE1vjdvnf
 UP3+EMPtyac2ewwEea03LlgeMahrGicdNXXrKt96UyWx+EsA9wZkZS4Vcs2xUW8Ydr
 FH7sZn3QMnFEw==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PULL for 11.2 0/2] HPPA target basemod fixes
Date: Thu, 10 Dec 2026 21:35:45 +0100
Message-ID: <20261210203547.10393-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The following changes since commit 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746:

  Update version for v11.2.0-rc4 release (2026-12-11 07:06:08 +1100)

are available in the Git repository at:

  https://github.com/hdeller/qemu-hppa.git tags/hppa-basemod-fix-pull-request

for you to fetch changes up to d204ae41d616ca021012f6ac4eef56a11d9f12c0:

  tests/tcg/hppa: Test base modification of prefetches (2026-12-10 21:23:23 +0100)

----------------------------------------------------------------
HPPA target base modification fix

A patch for the hppa target which adds the missing base modification
for PA 2.0 prefetch instructions.

----------------------------------------------------------------

Matt Turner (2):
  target/hppa: Fix base modification of PA 2.0 prefetches
  tests/tcg/hppa: Test base modification of prefetches

 target/hppa/translate.c    |  9 ++++-----
 tests/tcg/hppa/meson.build |  1 +
 tests/tcg/hppa/prefetch.c  | 38 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 43 insertions(+), 5 deletions(-)
 create mode 100644 tests/tcg/hppa/prefetch.c

-- 
2.54.0


