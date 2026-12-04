Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C70B606A33B
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=spacecubics-com.20260707.gappssmtp.com header.i=@spacecubics-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H5vIXP6N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQao-00038x-9h; Fri, 04 Dec 2026 05:32:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xZQam-000388-R5
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:32:40 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maxz@spacecubics.com>)
 id 1xZQah-0008Jf-BQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:32:40 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so1126145c88.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=spacecubics-com.20260707.gappssmtp.com; s=20260707; t=1796380353;
 x=1796985153; darn=nongnu.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LJNaa2SzI6sCFOv4E0Lr07Dm8pNgeV0+PtbafP7wuNI=;
 b=H5vIXP6NYsKl73hpIrFFUa13yqZJbIUr7V72vKK/pYp+Wvm+yvEsct03Puuc+/lAvP
 Qww4phUPcHVGyNT+DROzEUsWtUlNKO5auwqh51LOCU1lFGccmtWIiOfWmJv2JvMVNXYU
 sd68pxpDW99vfiU136wg/GjJb0qVFBXMcd1kNVSus6eb0/n6gqEutdfL1IK7VISWBKs2
 Zf2M68D4YSH6U8fx0nTEpNgEa0uPBm1N1nvHQmpUG38IvTxFPCrqQLXJyVGoK8b7Paf3
 52RNNgU/G6hEEJE3VEnIpb/cAXcIj2o155xuEx7F3WO1n19hr7qQZ4JaeHJuWlSVwv2o
 GSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380353; x=1796985153;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LJNaa2SzI6sCFOv4E0Lr07Dm8pNgeV0+PtbafP7wuNI=;
 b=eZBIKR9Pl/L8K3RuJRuoM21/2qL9spjPdgZvnoH00f6zxHuabeebIOLqKvJghjjYkK
 vrtW9XcDpQlmFjqax+r0exN5wll8u/xApfFzgae7D2rpiPOaqIdvM1wlhfIQikZP4grZ
 Hld/Ed55IhUzJOgLxZu6U7cexmmS4vuxvUKIsj1+HPGoQSuSaQC/A0MK4kC976h8oQfp
 UC/l5yCThFjr90NQlN6AL8Mr1ptr9WgDZ03IpqSipe74zVxZrT+Ofl8n6oIXnRIyQtlh
 vTfWqhlAsWjvQu/JY5sa4C/Na3dg7GJn8sK/8SUL/Ej79G+31ZzVCQnAjFcuPuBMK5X7
 80pQ==
X-Gm-Message-State: APuU4Z8Du0xKmTDyLvmYL4OMVgm76TkzUYMiDtKC199AnOrY1xqdEDRP
 sm+1D3I2pBZ6Z5P6Yy4BYVywfv+VMpcKn+jfvakpEqjCM7c4hlyIYPqKh7Zo3jsM5Z4=
X-Gm-Gg: AZFdTZfgqSwatvkMIaXet4Z0dhLf/iiJ61z2jKSKL53Qg2zqoCg8j76ryMkRfapqugL
 hqnnEpJ8wBD9Lj/4RmAzXz5bAQBBXTVqCEbAzeluzGU6DfNWmXdBjjUzC3Tu758SSrSD6ce0Cb1
 OyR9jsdHos5M/vFwyXpNnpqm6JAlbiQ2IFXnTMFBY48dSEut69raIZvNW8HA3AMioBmCIH6eEKu
 sdIRPI+H72hYOrCyNpHLksnbM/mU0rpKyB0wSpnUww5sZgeTuiOoS9A/gCNc/Wb7s2bd5o8ENua
 rCRGQQB4yl4Q4HE85x4Svj8MCnpUpUmoEpDwlrsdx1bZAJ14cfjjKexG+74i8Gh7pk+sESL7pz0
 WCFMvGEv+G/zPGpNfbaQc+QP+dQp8B0gDjuoV8syM/GaEPpFj/iz9L5xx2TNreRt1XUvTdvHN8k
 dnkacPCFkvu68tjw91sA+qfOByIldGZpc2hlIFZigP7TXMYhlyZ2kw0PG9GW1GQlBcOQzomd6Sv
 H302mWeSlCEGoJMa4iUf+U/itp6V6yura7kPQ2TxXIYoiLuk4MV3hWvaROApVI7S3cvN5KLL3mt
 1OZR2jKno7eM3MsK5rBfZg5azJzeTFLGGy3BMeadY3tGHAm6of7YLILSsn+6ct2qi2lK9wlL6uh
 oJX8pN98LXqSjy39hPFQG
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id
 a92af1059eb24-1b5d71035b9mr1494443c88.10.1796380353039; 
 Fri, 04 Dec 2026 02:32:33 -0800 (PST)
Received: from 184.0.42.10.in-addr.arpa (58-189-220-39f1.hyg1.eonet.ne.jp.
 [58.189.220.39]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d644171bsm6195699c88.7.2026.12.04.02.32.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 02:32:32 -0800 (PST)
From: Maximilian Zimmermann <maxz@spacecubics.com>
Subject: [PATCH v2 0/3] hw/arm: Add Space Cubics SC-OBC Module A1 board support
Date: Fri, 04 Dec 2026 19:30:35 +0900
Message-Id: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBBFr0K6dkynKBBX3sOwaKeD1ERKOkA0h
 LsLGHcuX/L/e7MSToFFXbJZJZ6ChNitYA6ZotZ2d4bgV1ZGmwLRFGC9B6HoCCyCizZ5sE2eI+s
 G6VSp9dgnbsJrl97qL8voHkzDZtoWbZAhpvdenXDb/QLlv8CEoMGdS2Mq7ckzXqW3xDS6QHKk+
 FT1siwfX226pMwAAAA=
X-Change-ID: 20261126-add-scobc-a1-board-af331e0f1c48
To: qemu-devel@nongnu.org
Cc: Maximilian Zimmermann <maxz@spacecubics.com>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
X-Mailer: b4 0.15.2
Received-SPF: none client-ip=2607:f8b0:4864:20::122f;
 envelope-from=maxz@spacecubics.com; helo=mail-dl1-x122f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SC-OBC Module A1 is an on-board computer module for CubeSats made by
Space Cubics. Its processing system is implemented in an Artix-7 FPGA,
which hosts a Cortex-M3, 4 MiB of main memory (HRMEM) and a set of
peripherals. The module must be mounted on a base I/O board. This machine
only models Rev. 2 of the module and not the base I/O board.

The default FPGA image provided by Space Cubics contains so-called
mission bus peripherals, which are user definable via an FPGA image and
live in the range 0x5000_0000 to 0x6000_0000. This is the only image this
machine models.

The board is already commercially available and in upstream Zephyr
as scobc_a1. To make development and CI easier we want to add it to
upstream QEMU as well.

Currently only a small subset of hardware is modelled, mainly the CPU,
memory map + mirror, console UART and 6 mission bus UARTs. They are
register compatible with Xilinx UART Lite, hence the existing device
implementation is reused. Other devices are mapped as unimplemented
devices and are planned to be implemented in further patches.

The hardware is publicly documented and can be accessed via the
following links. The memory map and interrupt page are partly
in Japanese only at the moment, but should be understandable to English
speakers as well:
- https://docs.zephyrproject.org/4.5.0/boards/sc/scobc_a1/doc/index.html
- https://docs.spacecubics.com/scobc-a1/latest/key-specs
- https://docs.spacecubics.com/scobc-a1-ja/latest/fpga/memory_map
- https://docs.spacecubics.com/scobc-a1-ja/latest/fpga/interrupt
- https://spacecubics.com/en/products/scobc_a1/

I added a small functional test, checking that the provided Zephyr ELF
boots and "hello world" is printed. The ELF is an unmodified
samples/hello_world from Zephyr v4.5.0 and hosted on
downloads.spacecubics.com.

The board and possible future additions will be maintained by me.

Signed-off-by: Maximilian Zimmermann <maxz@spacecubics.com>
---
Changes in v2:
- Patch 1: added Zephyr board documentation link to
  docs/system/arm/scobc-a1.rst
- Patch 1: Added small annotation to the docs, that this models
  Rev. 2 only
- Patch 3: added build config/manifest and Zephyr commit hash alongside
  binary
- Link to v1: https://lore.kernel.org/qemu-devel/20261127-add-scobc-a1-board-v1-0-b572280dcde1@spacecubics.com

To: qemu-devel@nongnu.org
Cc: Maximilian Zimmermann <maxz@spacecubics.com>
Cc: Alex Bennée <alex.bennee@linaro.org>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Peter Maydell <peter.maydell@linaro.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-arm@nongnu.org

---
Maximilian Zimmermann (3):
      hw/arm: Add Space Cubics SC-OBC Module A1 board
      hw/arm/scobc_a1: Add mission bus UARTs
      tests/functional/arm: Add SC-OBC Module A1 test

 MAINTAINERS                           |   8 ++
 docs/system/arm/scobc-a1.rst          |  62 ++++++++++++++
 docs/system/target-arm.rst            |   1 +
 hw/arm/Kconfig                        |   8 ++
 hw/arm/meson.build                    |   1 +
 hw/arm/scobc_a1.c                     | 151 ++++++++++++++++++++++++++++++++++
 tests/functional/arm/meson.build      |   1 +
 tests/functional/arm/test_scobc_a1.py |  30 +++++++
 8 files changed, 262 insertions(+)
---
base-commit: 6bf90d4fc5027567cb704d7888f5ec792b4ed75a
change-id: 20261126-add-scobc-a1-board-af331e0f1c48

Best regards,
--  
Maximilian Zimmermann <maxz@spacecubics.com>


