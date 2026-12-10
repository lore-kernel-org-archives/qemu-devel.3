Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C7E606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f76qSjL+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdfo-0006oz-W9; Thu, 10 Dec 2026 07:55:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfk-0006jl-5e
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:56 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <puranikyashaswinsharma@gmail.com>)
 id 1xbdfi-0003xr-9F
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:54:55 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso4458780eec.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796907293; x=1797512093; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=irTx0jKjlqDuZKROCzhNF/OI3xN8izDy4CXusStD8rQ=;
 b=f76qSjL+JffAZj2AScBCBwcdoUhSbvlA8fyfTVEgefyIKORTKVg4aNAgRdm1s5amkU
 R0sQK8VDvyqkPVmNtu1Ga7YL5oy2qfVN64+kjNAVGkETNqTsnWsMKrFKOOUypNvTDvaJ
 Y3WN/mGsfDJAtG5tMmGz/FRGElU05MelQrljgb2IRu7BcUPv6esgdp6/p5lnbQhI9U1n
 AOZTHrJFfbgUJubzA+9lt2+Jyta2e8JPxTA4g1ALRTaKl3FEpu24UlacFFdVcAML/Ahg
 KT/X7+MjIYZVU3QuilPk5urjDOQYx4ZRy/jhS4RvkyHm1U0/Qds1pqUYECn5pnXFWiyH
 6jxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796907293; x=1797512093;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=irTx0jKjlqDuZKROCzhNF/OI3xN8izDy4CXusStD8rQ=;
 b=CqM093c65dMl/b/Hh33fCApawXDVoAuC+OR9AcfAKwss+NnWvdjj45qZys5tVGN/Nx
 8g23Rl06FMPSZA59TUNQ5XuG3cPgfT8XMBBTtTiSqGjnlUI1Mab8Jgu8OMGli71AS5Aa
 AKn10m9hl5GJZJKzEmDx9tOkknhOvYsxMIIQd5Djz/+57uS7O1bv2KD+F1VOvA7suT0J
 GP05Wjk5nnBeScA9sHrzkb8wEzZb1AuMqzrntTkRXr4/iSBZW3azRq3nvIPZoe7Dr7k0
 arkWy2bzhfeIVBWT0lxeIt6EuovL9xxuNhSUadcqKQJWZzmEKgidJGyxc3j9b4ajLGlI
 G69A==
X-Gm-Message-State: APuU4Z9y+2HnCrDL4AiikotNAwAVezLpmn7lZbDlNuwJrDDPWR+TEfzL
 qVdw4Z2LcrOf/aIAafBrreLhV0lQEp2zdrql1l9NPBcXuNkUmnwzlv0Fk3ZeaSNc
X-Gm-Gg: AZFdTZfP+iqr2qTIYwGGFbrFW55SL5eMgqeMh1lIhLL0Vhc9q/CHvUsVyTgbz30BXbB
 rwFCM/jbH2L1MgX1zTzymLi/cycu/uSbmpjTgK3A8MwKGAn5yV+/MZy6HZYCH/JMR7ek7oSGFrR
 p47RvPe4B/bCa7byPuQy+NDKjSXPga/2SGtTQwe+xT/ACCV83p/eLYE+zHYRX00UZdbcCYc/LAg
 kFY+RNAaGAo/5pl7+fOfsunFSmpeKjlc6Iq9XdXar7rnHURCEXjmDpspZoE4++EbBkyWo37wWOW
 CflN9GKp87lDlDWTykvFSdbngx8t7glbkecZCtzK/5aLpKX1+fKoWWGaGraQW16wMkOb7FfIUCO
 RBylXNdx9H3DZa62BZ9NB3oaRhz2046Bv9VFEFm03dzJNOvHqLMJdpXix+fXyMI8sKRl3CXPxVL
 AmK6lDczdKj0Lge3fAA3jLDEPORtrGlx6BgHh2k4yCgKleGqOdDE+9QpPyU19nGu6UJlQq4YjEF
 AHkwcd98EVhwsKRsGZD06dnSNspQYHa1kKZjZ2ol7qxvbLDysvaqSc4WIAWP+jM7Br0aXfe8lGC
 mIx0Ivv23v4kZxzgVpCtOyJ4D/FXWG92fN+6UBV+qswsyqdrM2oZph1O/aWP1Q4UHWUbrt6tP15
 YLrYr7ATIKk5K0vlND8ND4e6JVlHRqXtcCdWj4xonS+SyUgCaVnBoMjLPH95KVMtm1ftIQ7GvQG
 +1IZ7oO27KPhifVA6qURWVB8omaHQoyeXcwr6/ha57+I/zak0Lb+dMD5d4gHpeJ+ha/SqCDqs8D
 kk=
X-Received: by 2002:a05:7300:ff44:b0:387:4332:d3d1 with SMTP id
 5a478bee46e88-389bc5e852amr5676772eec.41.1796907292544; 
 Thu, 10 Dec 2026 04:54:52 -0800 (PST)
Received: from localhost.localdomain ([2405:201:c40a:d06d:1455:d45:64e8:2744])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befa229dsm20759025eec.17.2026.12.10.04.54.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:54:52 -0800 (PST)
From: Yashaswin Sharma Puranik <puranikyashaswinsharma@gmail.com>
To: qemu-devel@nongnu.org
Cc: Pavel Pisa <pisa@cmp.felk.cvut.cz>,
 Francisco Iglesias <francisco.iglesias@amd.com>,
 Vikram Garhwal <vgarhw@gmail.com>, Jason Wang <jasowangio@gmail.com>,
 Jiri Novak <jnovak@fel.cvut.cz>,
 Jan Charvat <jancharvat.charvat@gmail.com>,
 Michal Lenc <michallenc7@gmail.com>, Ondrej Ille <ondrej.ille@gmail.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 0/2] hw/net/can/ctucan: OR the interrupt lines of the two cores
Date: Thu, 10 Dec 2026 18:24:44 +0530
Message-ID: <20261210125446.9703-1-puranikyashaswinsharma@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=puranikyashaswinsharma@gmail.com; helo=mail-dy1-x1329.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

the two cores of ctucan_pci share one INTx pin. In the model each
core drives the pin from its own state alone, so a core with nothing
pending lowers the pin while the other core still has an enabled
interrupt set. I think this differs from the card, which ORs the two
cores. Please correct me if I read the card source wrongly.

Patch 1 is the fix and applies on master. Patch 2 adds two test cases
to tests/qtest/ctucan-test.c, so it needs my v5 series.

Based-on: <20261210125407.8581-1-puranikyashaswinsharma@gmail.com>

The card: https://gitlab.fel.cvut.cz/canbus/pcie-ctucanfd, master
bbd016c339, db4cgx15_pcie_ctu_can_fd.vhd:

  257  int => irq_vec(k),
  302  irq <= '1' when irq_vec /= irq_vec0 else '0';

Observed on master 1774f2209b91, RBNEI enabled on both cores, one
frame from core 0 to core 1. INTx is the Interrupt Status bit of PCI
STATUS.

  step                          core 1 STAT / ENA   INTx
  frame arrived at core 1       401 / 400           0
  a write to core 1             401 / 400           1
  core 0 clears its INT_STAT    401 / 400           0

The other direction and the i386 target give the same result.

The fix gives each core its own qemu_irq. A handler in ctucan_pci.c
keeps the two levels and sets the pin to their OR, in the way
can_kvaser_pci.c handles its line. ctucan_core.c is not touched, and
no vmstate field is added.

Results:

  - v5 + patch 2, no fix: the 12 old tests pass, the first new case
    fails.
  - v5 + both patches: 14 of 14 on x86_64 and i386. No build
    warning. checkpatch 0 errors, 0 warnings. The same on master
    7223ad1c9b (11.2-rc4) with v5.
  - One migration to a file and back on the same build, with core 1
    pending: INTx was 1 after the load and stayed 1 after a clear on
    core 0. That test is not part of the patches.

Not run: a Linux guest with two channels up, a stream from an older
QEMU, a big-endian host, the q35 machine, a real card. That a guest
can miss an interrupt on one channel is my reading of the driver. I
did not see it in a guest.

Yashaswin

Yashaswin Sharma Puranik (2):
  hw/net/can/ctucan: OR the interrupt lines of the two cores
  tests/qtest/ctucan-test: check the INTx pin that the two cores share

 hw/net/can/ctucan_pci.c   |  24 ++++++--
 tests/qtest/ctucan-test.c | 116 +++++++++++++++++++++++++++++++++++++-
 2 files changed, 133 insertions(+), 7 deletions(-)

-- 
2.56.1


