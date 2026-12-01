Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A63606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sycwch23
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYTQ4-0003bw-Li; Tue, 01 Dec 2026 14:21:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPv-0003WJ-R0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:21:32 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPs-0003k9-Di
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 14:21:31 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b567ae3c66so1632915a91.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 11:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152886; x=1796757686; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ZReQittvX2Gm15i2BJavQa2UWo6nFvs2WLtWm3qu/3Y=;
 b=sycwch23ZILWs5ts1Fjkyj5QVY1RrkUWWUvQI2SMMBQLdTJau4rDUDypfXli86CZ9f
 3CT56kzKMeabb4brSu5FYqjHPPl834IU9eRp1z36IydhkD2/kUgWMqaRPoc8maddcNLW
 nG55wimIQjKvI+FvcOcgeDmTTMSrS4XcMm59loCMeqOv94ihIuqngO0nYjZy434VRuYO
 IwckQxQhpSxkA//tkTwDm9QP75iXM4JL31pACUd4X1A1hKEkNmUjpeZIWi6znU9Fnr+K
 JquOOIyIwlhF6v62mR6l7TqRxjSbgCzXXdQzZASCmvQEhAzB9QW8Qm6spS9HA8vtNsaz
 /VvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152886; x=1796757686;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZReQittvX2Gm15i2BJavQa2UWo6nFvs2WLtWm3qu/3Y=;
 b=FeDeaXpp7MsCr04SSDs3vcRr8kVvLUb1L5y7zEHx4Zc0VDRN588ezEFpkx7V1OCRY7
 //AkqxV8r2mlYSbl9hNqx/wv3iAire6k4ezPkxuPvhwFicjmSrALYPNCGHJjgfx8kX2g
 G6uRVJqADenpowAhV2AZX7kzkHdoK1PxopCkG1gg1YAPAX06sxSpfYEY1IWjGOLfBKaA
 iqqRzT7crPx5m5uaH7cp84XeYTtGXleS7MTNHVekAVydGkB2MMOe91+Oif/ziHhB4hp6
 2fKfExEnEC9efR5HbP6W/3BeogzbQXvjWiEi2psPxaPycGebmGKbd1TfeGORtSX1tUoX
 8hOA==
X-Gm-Message-State: APuU4Z91FMEh5pnLnzMcIAU++mHJeBaLM2ZYKeCCDwB+CZrSb+5h0dLD
 xSQGELtXejM7lsroySrjxFQhwqIE3pSMohZxe3xMiHLw8mnLUQUz04IN
X-Gm-Gg: AZFdTZcgnQT7koJtwlJMZtxNWo/odvyQ8J0B1DLWlCGf55eGqzkPvKO6BjWuE6EyDO4
 Qr/5MDHz8wU0t/718qCBN6wy4vJr0S5ZYDQ6u0g7Ie2lcMjDiOEw7j23l1DWbxmzdU8b8YGKlCL
 IQLikVFn2DSP4J78kSU0TFpNJRceQYV6yiZjfFV3N7HoAiByqu3BUfsBjQ+BI4SMC5uMs3wy0yj
 CHeQVXYVkvf/ZBDVgPs47y0cej8o919G3fgXdDggWyJU0aErkK2rd/Y6AvCwDYXGj030kDHMYkH
 LwHq9NeEYKHceNLOX2snTf2Xv4dZ2Sa3TQxn4eTyKtBmKG5tY2lD1OHhTNz8TspyvHhL5euoWb1
 Oju5porXiVvDmdVuDdgWsJhqjKbilcKkewA8cT2CcpEO5o/AvvydG+Yr+YScH0AvryW4ozl6+aj
 OwWXtXX024QUBuxUDwhPW7zZBomOP5cWPY29xANQ1Oqfp1HJSAWc5dIqPgg7DEObhTSpLTmEUJj
 n0CgbS901JPEJdS9NAeclzVGCe3/bPnsMZS6Fym4pyzTJiChAhAmYVxcAGeLo4dojXbiI6pXYRE
 utErSvCExH16fhAO61QiWDDO9Dp8mAPrO8s4rRC/tQx43AUsHJhQNMBaSdf6rO7ueRsDWbXnhi8
 OTA7iNnvk6asJ2elAFed5l4TaVUXhTTM=
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3b41c95b0cdmr35696548a91.41.1796152886440; 
 Tue, 01 Dec 2026 11:21:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/rtc: Convert RTC devices to Resettable interface
Date: Tue, 01 Dec 2026 19:21:22 +0000
Message-Id: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBswASN4FelCJ791RGyZSUUQ7
 960XX6L904yqMCoq05S7GLy3Ar8rSKeh+0BJ6mYQh2iD7V3mtkpDDkP4woXJySOLafkGyrRSzH
 J8Rv297/tPS7g/L3QdX0AT46h/3IAAAA=
X-Change-ID: 20261201-rtc-resettable-6fedc67cdd15
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert all remaining RTC devices in hw/rtc/ away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass interface
(hold phase), moving towards removing the legacy_reset callback from
DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/rtc/allwinner-rtc: Convert to Resettable interface
      hw/rtc/exynos4210_rtc: Convert to Resettable interface
      hw/rtc/goldfish_rtc: Convert to Resettable interface
      hw/rtc/ls7a_rtc: Convert to Resettable interface
      hw/rtc/m48t59-isa: Convert to Resettable interface
      hw/rtc/m48t59: Convert to Resettable interface
      hw/rtc/xlnx-zynqmp-rtc: Convert to Resettable interface

 hw/rtc/allwinner-rtc.c   | 7 ++++---
 hw/rtc/exynos4210_rtc.c  | 7 ++++---
 hw/rtc/goldfish_rtc.c    | 7 ++++---
 hw/rtc/ls7a_rtc.c        | 9 +++++----
 hw/rtc/m48t59-isa.c      | 7 ++++---
 hw/rtc/m48t59.c          | 7 ++++---
 hw/rtc/xlnx-zynqmp-rtc.c | 7 ++++---
 7 files changed, 29 insertions(+), 22 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-rtc-resettable-6fedc67cdd15

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


