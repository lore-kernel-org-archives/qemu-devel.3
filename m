Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66896606A331
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:59:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=it/RCtc6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtGZ-0001sQ-LB; Wed, 16 Dec 2026 12:58:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdtGR-0001nQ-Eq
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 12:58:07 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdtGO-0006RD-0d
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 12:58:05 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 74DF66379A;
 Wed, 16 Dec 2026 17:57:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92F31F00936;
 Wed, 16 Dec 2026 17:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797443867;
 bh=VtxmG0nwJxrtt7H4Yjdu3bZH1+RgUOYN7Xh4YU6s+tM=;
 h=From:To:Cc:Subject:Date;
 b=it/RCtc69WFak4kt0ccJhwQDUxEwUM8Ldq6yME6hZJ6zj0Okhtv24EHJlenI9wHeR
 ds5FjOdjfRsAZNJ0FJyrOUZPX/kc0MmRjMIGUR7LFJV1nP5EJG6N0l+fSDpnQPSlZx
 LB/LIzIpLpcfyZMM6+Mk9mU1Qkvaew3AudjIPtMa75FaDpzo/NXdgQdE0k1Pjtj+AE
 NhXaJ0JqFylc7vuvmvClEQImr+DCvvvgAosfK3q1y99+QQTF8AF12qkXuVM6vsGd56
 zdiKl0iKnY8nPjwRjL3mJsj/X0x/prdVKqA3Tu/pBBoW6/+ftFDuQnszTTS7vnAwSl
 r4AuZdO2gKwvg==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Mr Lalley <mr_lalley@yahoo.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Helge Deller <deller@gmx.de>, Keith Monahan <keith@techtravels.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH 0/7] HP-PARISC machine updates
Date: Wed, 16 Dec 2026 18:57:36 +0100
Message-ID: <20261216175743.19228-1-deller@kernel.org>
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

Improve the emulation of the 716/64 machine, by:
- added Harmony sound emulation to LASI controller on 715 and B160L machines
- let hard disc show up as SEAGATE ST12400N to ease HP-UX 9.05 installation
- CPU will show up with 64 MHz instead of 250 MHz clock

Thanks to Keith Monahan who contributed the Harmony sound card emulation and
idea for the Seagate hard disc, and to Craig Lalley who provided the patches
and ideas around the CPU clock improvements.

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
 hw/audio/harmony.c         | 892 +++++++++++++++++++++++++++++++++++++
 hw/audio/meson.build       |   1 +
 hw/audio/trace-events      |  10 +
 hw/hppa/Kconfig            |   1 +
 hw/hppa/machine.c          |  90 ++++
 hw/misc/lasi.c             |  12 +-
 include/hw/audio/harmony.h |  76 ++++
 target/hppa/cpu.h          |   2 +
 target/hppa/op_helper.c    |  10 +-
 target/hppa/sys_helper.c   |  29 +-
 11 files changed, 1105 insertions(+), 21 deletions(-)
 create mode 100644 hw/audio/harmony.c
 create mode 100644 include/hw/audio/harmony.h

-- 
2.54.0


