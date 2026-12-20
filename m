Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E2606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 16:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SSGdIcZk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfK55-00068g-9k; Sun, 20 Dec 2026 11:48:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <163wangjack@gmail.com>)
 id 1xfK4w-00067m-Kh
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:48:11 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <163wangjack@gmail.com>)
 id 1xfK4v-00050m-0T
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 11:48:10 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f59f770a06so4670445ad.1
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 08:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797785286; x=1798390086; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ghafb29RpOXo959GW+RVCax2mPPoIwwwEDsKTKvwG4k=;
 b=SSGdIcZkhG1LFpz98UWU5LKkLksBWDLozFEyo4lkXbxZfk3w/n03vy8/lglrs+qifN
 y5ukPdNl5x5X7TjxtXJCfGP2GNrsjjhxKfgJ4IPLKb1ZMCXidhEQU26zCiCaJSbS/pt9
 QPsV0VdXHPd/bv7vhO4dzZHQTIZlEZx2a6/Wt/94dUwAHgwk3/mpUk+la4hHy6ut1Xvm
 RGoWKX911B/Epz8alsomlLTmH1V2ibM1s/mCnG0wMvAWp+owYi1xBciipSDfTJnhXE6+
 Y2/ybk44MhiAqSgeYiU7/GeW+WLBHy7e4IADf1uZ51gD+owGb1HDdaf39mDW9dnw6v+Q
 C8LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797785286; x=1798390086;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ghafb29RpOXo959GW+RVCax2mPPoIwwwEDsKTKvwG4k=;
 b=lHyLKXt14Y2TCiM9zfcWAR07uSaFmZtWIvY3EaevmoAXqepsy1vzORRcxkxmWCuwA8
 Yw7lpN1SZj7pKYZ5SWmCTAxgeFp8M3paOmXxUeNXK5Uan9dKJL4lXGfsUdETjeJK7eka
 o7NsX2tiOglvp8VhMbTxPMZq6or0GtML36gIIql2sKub7grUrCUenOBMcqdqma3XSCAg
 U4Oq4hThSyy4F9Zdj+VmWa+EWm7VJJR95nEzui2plM53EP8WczwqxL6GLZruW2OLtjBS
 Fv4KH8cIQ9tUfPibbj9PMbIffFweym5q4FslDQDYUsEE3VTK/EboG9XSqNhcp8JPE15l
 7nfQ==
X-Gm-Message-State: AB4q+uFV6uPqqqWdMdJLHWXqNpc87/qpO7DCvni6KaZKjiDKfJ8RW2Ll
 CVq7aMxLyO6BpeMWFCY/kp6FEIV3znOlXDDGoqFqFINl/fInXKPVIgdziMcHrtip
X-Gm-Gg: AZFdTZcL+IUFjRmcz+L5f+/GaxnIpnlVDOCThF5uACNXhUvpb3POUQTEirKx77F9dAz
 VbpuPGz651fkZ+EJQCL3H0wc123QIo0rSbMZB4NKGLN5xVyGV6HgPjt4S1f2ZHD3WWZKsKKiJxz
 GsUgkBdKtNkLL7J+DsHWSPPnv3e7sZLvjWtjZ6Z/geX6M7jYT9gweiLJuvv5RKr3qOVBw4IuAyR
 jnCpShmMnK0Z6D04IOHqOki0WfoQzTs5nVWXZZX9YNnAIBnvaYnJo/ZIYXfwMOx76xB4si4CwBw
 mM8dB73QmIVdidXLv7mDp554VC/nE4VsWoHCwR7PAaL0Hi4odlY2axJV/0b6BJxNxjgPq1VC4/e
 WR2IeIqboXUZoujwdgbMJsMGcs0cjxIr0MCSwUbQr104MGEuntjtCRHEp2a9/2ze6NMtZTSLQin
 Ismt5PfXGSl21I3DWfiaDEit2uF5gyuzek+s+/LfkdgWM1ogF5s+eyWp944zjOrNoPVSuB1D56p
 6pq87HHtvgBcIOVSAvKEyGnllMYrr7uVaXEfo+2FQXe95FXx8NqjCqujmHmRXHGUY+4qRdmpU6n
 jn3beulgwLXh0lI+DIgLqbev7yWcjQlv8JLruYPunNgh7jEUTaX4bJy36l0VMPZ21wWUSZulmVI
 1D3aMSn3GLw==
X-Received: by 2002:a17:90b:35c9:b0:3b4:f648:c41a with SMTP id
 98e67ed59e1d1-3b9b41bdeaemr3328412a91.46.1797785285787; 
 Sun, 20 Dec 2026 08:48:05 -0800 (PST)
Received: from localhost.localdomain ([45.128.223.51])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6afb8aesm8417964a91.3.2026.12.20.08.47.54
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 20 Dec 2026 08:48:05 -0800 (PST)
From: Jack Wang <163wangjack@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, Chao Liu <chao.liu@processmission.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Junze Cao <caojunze424@gmail.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH v3 0/2] hw/riscv/k230: add Kendryte K230 Reset Management Unit
Date: Mon, 21 Dec 2026 00:47:38 +0800
Message-ID: <20261220164741.23720-1-163wangjack@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=163wangjack@gmail.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -13
X-Spam_score: -1.4
X-Spam_bar: -
X-Spam_report: (-1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FROM_STARTS_WITH_NUMS=0.738, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a basic model for the Kendryte K230 Reset Management Unit
(RMU) and wires it into the K230 machine.

Testing: Built with `--target-list=riscv64-softmmu --disable-rust --disable-docs`
on top of current master and verified with:

  - `meson test qtest-riscv64/k230-rmu-test qtest-riscv64/k230-wdt-test`
    (all 10 RMU qtest cases pass: TRM reset values, timing register storage,
    reserved-bit masking, CPU0 write-enable, CPU1 two-step assert/deassert,
    HW_DONE/W1C, repeated resets, flush auto-clear, SW_DONE low/high fields,
    and active-low reset propagation to WDT0)
  - `./scripts/checkpatch.pl` reports 0 errors and 0 warnings on both patches

Overview
========
- Patch 1 adds the K230 RMU device model (hw/misc/k230_rmu.c) cross-checked
  against the K230 TRM V0.3.1 and Linux drivers/reset/reset-k230.c. Reset 
  latency is collapsed to zero while preserving guest-visible ordering.
- Patch 2 wires the RMU into the K230 SoC (replacing the unimplemented stub),
  connects the two watchdogs, updates docs/MAINTAINERS, and adds the qtest.

Changes since v2
================
- Resent with qemu-riscv@nongnu.org properly CC'd (v2 missed the RISC-V list).
- Rebased onto latest master (adapted to recent K230 device additions).
- Fixed PERI0 WDT0/WDT1 reset polarity to active-low (0 = assert, 1 = deassert)
  per TRM SOC_CTL_RST_CTL, and updated the propagation qtest accordingly.

Changes since v1
================
- Switched from legacy reset to ResettableClass::phases.hold (Daniel).
- Moved k230-rmu-test to Patch 2 so each patch is bisectable (Daniel, Junze).
- Removed private Closes tag from Patch 2 (Daniel).
- Added real reset propagation to WDT0/WDT1 via QOM links (Junze).
- Initialized registers to TRM per-bit reset values, enforced reserved-bit
  masks, split CPU1 into non-self-clearing assert/deassert, modelled
  *_RST_TIM reset values/storage, updated MAINTAINERS, and expanded qtest
  coverage (Junze).

Jack Wang (2):
  hw/misc/k230_rmu: add Kendryte K230 Reset Management Unit model
  hw/riscv/k230: wire up the RMU device

 MAINTAINERS                 |   3 +
 docs/system/riscv/k230.rst  |   1 +
 hw/misc/Kconfig             |   3 +
 hw/misc/k230_rmu.c          | 329 ++++++++++++++++++++++++++++++++++++
 hw/misc/meson.build         |   1 +
 hw/misc/trace-events        |   7 +
 hw/riscv/Kconfig            |   1 +
 hw/riscv/k230.c             |  14 +-
 include/hw/misc/k230_rmu.h  |  91 ++++++++++
 include/hw/riscv/k230.h     |   2 +
 tests/qtest/k230-rmu-test.c | 186 ++++++++++++++++++++
 tests/qtest/meson.build     |   3 +-
 12 files changed, 637 insertions(+), 4 deletions(-)
 create mode 100644 hw/misc/k230_rmu.c
 create mode 100644 include/hw/misc/k230_rmu.h
 create mode 100644 tests/qtest/k230-rmu-test.c

-- 
2.53.0


