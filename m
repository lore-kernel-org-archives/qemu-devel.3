Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45C2606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9oVmWra
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf8Rz-0002xS-Us; Sat, 19 Dec 2026 23:23:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf8Ry-0002wt-AZ
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:23:10 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xf8Rw-0007N6-Nl
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:23:10 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6D6C260093;
 Sun, 20 Dec 2026 04:23:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157771F000D9;
 Sun, 20 Dec 2026 04:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797740586;
 bh=/lpmUPupuv+585izFZ+yGUySQXoNLrIwlGkCBOVc6/8=;
 h=From:To:Cc:Subject:Date;
 b=g9oVmWraP7ATpTG3PG0cXYr8JBW83N1IEcAGHfNAvsR8DmrmmlikOis95wnsToqh5
 8O4JUxYwPNkqQjJdPm6vsZNBXnfcxLLUWEPPIF/fcvljRpuyv7E5YS1hLVlL92Qb8C
 lfUuuoS8ubZCO1SGRA3bdWEnP8zouopo4wlGLPSUsUEg0i6KmLmM3NoHKI/leROZXi
 8OTOZvtMb0Ysa1ohnSGKywzO6KpeY+rcR75Y84+l9qWyFZQclO6nW8kA4+JO5EYofN
 ifvo7XNlUmUXNzrKLkzXmbe2/2l2ewWSOQAd3WZDuLA6ShC0wKVcIf5gX59jUucAQu
 TqIJBqjjgOP8w==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
Subject: [PULL 0/1] Harmony fix
Date: Sun, 20 Dec 2026 05:23:03 +0100
Message-ID: <20261220042304.5127-1-deller@kernel.org>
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
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.272,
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
X-Spam-Status: No, score=-25.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Helge Deller <deller@gmx.de>

The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49:

  Merge tag 'mkulke-pull-20261218' of https://github.com/mkulke/qemu into staging (2026-12-20 13:22:04 +1100)

are available in the Git repository at:

  https://github.com/hdeller/qemu-hppa.git tags/harmony-fix-pull-request

for you to fetch changes up to af5b7419dc4dddfa826159edc3b50a6ffe48709b:

  hw/audio/harmony: don't fail without a sound card (2026-12-20 05:12:14 +0100)

----------------------------------------------------------------
harmony regression fix

The new harmony driver introduced a regression in the CI for s390x.
Warn if the voice can not be connected instead of erroring out.

----------------------------------------------------------------

Keith Monahan (1):
  hw/audio/harmony: don't fail without a sound card

 hw/audio/harmony.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

-- 
2.54.0


