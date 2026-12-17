Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BF3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+vXqFwQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKJB-0006Xl-4e; Thu, 17 Dec 2026 17:50:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIgr-0000cc-9I
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:07:23 -0500
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xeIgh-0006Q1-Dx
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:06:58 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 980D4442D8;
 Thu, 17 Dec 2026 21:06:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28C71F000D9;
 Thu, 17 Dec 2026 21:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797541611;
 bh=/HvKrcpndKAS3f+OGNePdq6P17UmF+IYKvFtjkKpum4=;
 h=From:To:Cc:Subject:Date;
 b=Y+vXqFwQ+nGuecBBsWOL9BEGiXH+n/0W3H3h9FrbkntfX2AGbbCotqxL+W62UCrLh
 tQU50G3FqAt8PkwpHfoko964Ni0btKHJAqSB6JEjFpjzT6zDjKDwAOGdlFeXPjsnkl
 72XZnfEznvT7aVyXNeT1p0pLK3/5M8BtG6ymlMxRflxrrKbL2JuODZfdvvYmMco83q
 /0tGIGfkUk21UUiGMB/k8gHb3df+m39aw091iK6kuzNTF3DH0itSr8ta6dPvq5xL1w
 +ZY+ImjKb5qoNJSTO16peAYGjij7ZMYq/lhQ99FJNb8EE/e/8SbWnglK+g/fOC3yHb
 AgK2AKh1l0ZQA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Keith Monahan <keith@techtravels.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>,
 Mr Lalley <mr_lalley@yahoo.com>
Subject: [PULL 0/7] Hppa 715 updates patches
Date: Thu, 17 Dec 2026 22:06:41 +0100
Message-ID: <20261217210648.5270-1-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c0a:e001:78e:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=sea.source.kernel.org
X-Spam_score_int: -53
X-Spam_score: -5.4
X-Spam_bar: -----
X-Spam_report: (-5.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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

The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:

  Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)

are available in the Git repository at:

  https://github.com/hdeller/qemu-hppa.git tags/hppa-715-updates-pull-request

for you to fetch changes up to 827ec0f4cba50150c54ae6fc9ec5d6e725baddd7:

  hw/misc: Harmony sound registers now handled by harmony driver (2026-12-16 19:45:08 +0100)

----------------------------------------------------------------
HP-PARISC machine updates

Improve the emulation of the 716/64 machine, by:
- added Harmony sound emulation to LASI controller on 715 and B160L machines
- let hard disc show up as SEAGATE ST12400N to ease HP-UX 9.05 installation
- CPU will show up with 64 MHz instead of 250 MHz clock

Thanks to Keith Monahan who contributed the Harmony sound card emulation and
idea for the Seagate hard disc, and to Craig Lalley who provided the patches
and ideas around the CPU clock improvements.

----------------------------------------------------------------

Helge Deller (3):
  hw/hppa: Use realistic CPU MHz speed per machine
  hw/hppa: Emulate SEAGATE ST12400N hard disc drive on 715
  hw/misc: Harmony sound registers now handled by harmony driver

Keith Monahan (3):
  hw/audio: Add HP Harmony audio (LASI audio function, CS4215/AD1849
    codec)
  hw/audio: Wire up the harmony driver in meson and Kconfig
  hw/hppa: Add harmony sound card to HP 715 and B160L machines

Mr Lalley (1):
  hw/hppa: Add machine property cpu-mhz for the interval timer rate

 hw/audio/Kconfig           |   3 +
 hw/audio/harmony.c         | 896 +++++++++++++++++++++++++++++++++++++
 hw/audio/meson.build       |   1 +
 hw/audio/trace-events      |  10 +
 hw/hppa/Kconfig            |   1 +
 hw/hppa/machine.c          |  90 ++++
 hw/misc/lasi.c             |  12 +-
 include/hw/audio/harmony.h |  76 ++++
 target/hppa/cpu.h          |   2 +
 target/hppa/op_helper.c    |  10 +-
 target/hppa/sys_helper.c   |  29 +-
 11 files changed, 1109 insertions(+), 21 deletions(-)
 create mode 100644 hw/audio/harmony.c
 create mode 100644 include/hw/audio/harmony.h

-- 
2.54.0


