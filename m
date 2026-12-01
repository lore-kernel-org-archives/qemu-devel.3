Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DEB606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=YNiyegcm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYD5L-0000ya-Qc; Mon, 30 Nov 2026 20:55:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD54-0000nx-A1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:54:54 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD51-0004rm-VC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:54:54 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cdec7d572bdso279885a12.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796090088; x=1796694888; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pI6OqbB2Qrr+AyTbWNzQqSc1b55KiTKFaT2qdbQUV0k=;
 b=YNiyegcmpRhMLnvxKwoUp+22D2pQdBoMtiywuT1Knczv10hknCCZxzYIzq+E2uVEma
 1owCnypaR1PnS6xejMDTn4LaePkXQ55wUptBVaTF1/QDoG9RMcULHodSJ5oRZ/9l8YQh
 0x3art2aAy7G1AwsrRh1dLdcYVCdKgvFh5psahlUo/IYgiYPLkUaMqf+tl13nUwZnnI6
 RCh9jnfLC3nU7Cu+V0SH0zeB3+XX/k+zuqqVps7zGEizo6kgyjL5dv6nBiVTbQkZLGZZ
 RQHYIOhiN392H+WBGftUSC+wLVsXZnNPlXPh6FZmI0Hi9u69P1E9V40Suimxz0NE4Z5d
 ykog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090088; x=1796694888;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pI6OqbB2Qrr+AyTbWNzQqSc1b55KiTKFaT2qdbQUV0k=;
 b=LmAZAR748rujMjOLRkDFf5+tyjSvA6kQPx6SYlm8UxVMVr9H8bBHcGjWj7ulkoQNXW
 6OgHKD/NE0NqTsi1eOyDtF5WqOOXKgfdzZcOWQ1+95hZzD3L7fOBg5buhs3pT2SrF2x7
 WeOIbRPK0rEK/6f7CXQAXijNxc66cYwBoYiOGsUApt652HBGxdYUxNj2ZgbUxrk9eoSt
 xLcGEedh7GgJqMgCuXahc+TWEySvBpeF6ACA0UBGINvJPCsgzjluSRjBppPJnbdZIB1w
 L5Awb54VR+3PZ5JdRPWLpQQBX7d9wlfAGK7ZhkKkI38AYTaQ9CCJd11R3SNK4jz2t3Tc
 yE1w==
X-Gm-Message-State: APuU4Z8z1rtwGJityMzphAg0ntzBLOcEMbIwxykFNkjiMqcgP9hJkdhL
 UbQeyub75kUo8y1PNvPxVXrsgChjro4C6eUYZDzUPqf0GgO9btttL4fkJHFdXjlQvEpdzkwaNaP
 iBLsXEC0=
X-Gm-Gg: AZFdTZfFsc4+cCiS4QL3oZU7osVo41Vwed1ObQ1FjUNZr/QrI7Lqos3w+/wv5V3EY60
 1YhF8W8yF3o/bohwkRyAfSTO2VZWhUkGVwiDB1u5HzyMGctTOe8kzmGU/MUedmX9ysH0+3ItFB6
 BYcMUjcgIv3PprKGSpqx7wJ2hSHkO9zfsQ0UggHpnLvd8J0VNWvvskXFeOJ8XHMyckvc57iPSlZ
 LMCVzxlX4lTcKtq78F/Mg+ffTXPfDIRq3Sv3k/RSFcq1nR7wsjsgnEbYB67Ey4Kh8VxU83YiDu5
 2psQX2KyIVOONOaHXdoXYhS1JdEvdT5mdSROdfnOeTvS2IIy/q/FB04ZMzLYL0jE2pSvGxkqtVB
 uDYkRApoZLM1yIeKgJAaTFLIqve4pmyzF8Du2yRN9IPCybOrTku8hJ9OTPDHj8ere7ycQFZ0HCr
 OMmsUiuKCPwF151+KgNzVKH7xDHHCyDL8Yyqhy3nGwmXwGy2m3sUA8JRdu135DboEEpX70v9naB
 h8g19K/QNqWNfEdk0RQPvKGVdHOueH8N6FPanI65oT59ZdT8aSznoYFym0KM98ayayjBx3UluTt
 wurbjJ0rzFxqejm4eMHapXdnmr4b9usUHGThRtZP7DJH0Q6d4ymnQdHmhMO6mjVFTtuRYtDb2T0
 PPI4kEbF5
X-Received: by 2002:a05:6a20:5187:b0:3e2:3392:540e with SMTP id
 adf61e73a8af0-40145f2c103mr37795924637.0.1796090088268; 
 Mon, 30 Nov 2026 17:54:48 -0800 (PST)
Received: from lima-default.local.tenstorrent.com ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87353b333sm18566573b3a.40.2026.11.30.17.54.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:54:47 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-riscv@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Ellerman <mpe@kernel.org>, Joel Stanley <joel@jms.id.au>
Subject: [PATCH v4 0/8] Add the RCPU to Tenstorrent Atlantis
Date: Tue,  1 Dec 2026 11:54:27 +1000
Message-ID: <20261201015436.3443-1-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=portias@tenstorrent.com; helo=mail-pg1-x52f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Atlantis includes a 32-bit RISC-V core (RCPU) used for boot, low-level
control, and ongoing system management [1]. This series is the first step in
adding the RCPU to the tt-atlantis machine. The RCPU shares access to most
peripherals with the Ascalon cores. However, the RCPU has a different memory view.
This requires a different memory map and a private memory container that the
SoC aliases the shared devices into, at the addresses the RCPU expects.

On hardware, the RCPU is responsible for loading images from the boot medium
into DRAM and releasing the Ascalon cores from reset, via the CPL. This
functionality is not implemented in these changes. The images for the Ascalon
cores continue to be loaded directly into DRAM via command line arguments and
the Ascalon cores start executing at reset.

With these changes, running tt-atlantis with rcpu=on will create a separate
CPUCluster with the RCPU, giving gdb two inferiors. If no bootrom is provided,
the RCPU hart will be held powered off. With a bootrom provided,
via tt-atlantis,rcpu=on,bootrom=, the RCPU will execute the image and console
output is on the second command line serial.

The QEMU tests are updated to test booting of the Ascalon cores with
and without the RCPU modeled. The tests also include testing a simple bootrom
image on the rcpu. The machine properties related to the cpus, smp
count and cpu-type, apply to the Ascalon cluster. The RCPU is an auxiliary
core and is not configurable.

See docs/system/riscv/tt_atlantis.rst for usage.

[1] https://github.com/tenstorrent/atlantis-soc-docs/blob/main/data_sheet/atl_soc_data_sheet.pdf

Changes from v3:
- Wrap CPU_TT_RCPU so it is not enabled for linux-user or non-tcg builds
- Make rcpu machine option x-rcpu
- Write better warnings for the smp confusion
- Remove bootrom machine option and use device loader
- Add firmware image to run on rcpu for testing

Changes from v2:
- Add marchid for RCPU. Use it to check predicate for RCPU CSRs
- Disable user_creatable for cluster devices. This really upset the review bots.
- Use generic create_unimplemented_devices, squash
 "Back RCPU memory region by unimplemented device" into previous patch, it is
 only a single line change now.
- Change default for rcpu to disabled to ensure no change to default smp behavior

Changes from v1:
- Include RCPU in smp cpu count
- Fix incorrect address map naming of PRCM_DDR and DDR_CTRL
- Drop valid_cpu_types enforcement

Portia Stephens (8):
  hw/riscv/atlantis: Update fdt functions to take generic parameters
  hw/riscv/atlantis: Move Ascalon into cluster struct
  hw/riscv/atlantis: Store Ascalon memory in cluster struct
  hw/riscv/atlantis: Create CPU cluster for Atlantis cpus
  target/riscv: Add Tenstorrent Real-time CPU
  hw/riscv/atlantis: Add the RCPU to the Atlantis SoC
  tests/functional/riscv64: Add RCPU to tt-atlantis tests
  docs/atlantis: Update Atlantis documentation to include the RCPU

 MAINTAINERS                                  |   1 +
 docs/system/gdb.rst                          |   2 +
 docs/system/riscv/tt_atlantis.rst            |  65 ++-
 hw/riscv/Kconfig                             |   2 +
 hw/riscv/tt_atlantis.c                       | 574 +++++++++++++++----
 include/hw/riscv/tt_atlantis.h               |  72 ++-
 target/riscv/cpu-qom.h                       |   1 +
 target/riscv/cpu.c                           |  30 +
 target/riscv/tcg/csr.h                       |   3 +
 target/riscv/tcg/meson.build                 |   1 +
 target/riscv/tcg/tt_csr.c                    |  63 ++
 tests/functional/riscv64/test_tt_atlantis.py |  36 +-
 12 files changed, 720 insertions(+), 130 deletions(-)
 create mode 100644 target/riscv/tcg/tt_csr.c

-- 
2.43.0


