Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837B0606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyX3KpyF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYzJa-0005yY-6d; Thu, 03 Dec 2026 00:25:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJI-0005ur-NC
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:49 -0500
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJG-0008Ud-Mu
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 00:24:48 -0500
Received: by mail-pg1-x531.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so6994403a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275485; x=1796880285; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=hA3hFf06RrhOMVeLNx3N6N0PiMgyRCw6z/11AOGlAEk=;
 b=KyX3KpyF073Pe65BWnQkbGxW+Ox6o+GUIOY3h1RJWgL4rZlRbnnvhsjnn7yC/VD87S
 i9YoERET4iEAsCoUfH8+sIL98s6DiV/qsVg82ZyQA4DBCa3niU5yzeUk3PO3tHYjCHTN
 Nnv0C6rxPvSSRk/AcyGHw2JbLJzSgmhn9editeo+e0ZV/fbuK5xU9DGN7kX/5KsCzZbJ
 ZbbOJlohBisPQJpqLminm+LMPQVjbT5bKfJVb2ujkQm4xICgFOyEBXdRxyRdF+BAgXbW
 uUD7dOCGPTpqwiR5YKd4V4rc5018/7KQKt0Y6vM03yot+w5+CT/xJU/v4JyIL/Dsyf0N
 Auew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275485; x=1796880285;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hA3hFf06RrhOMVeLNx3N6N0PiMgyRCw6z/11AOGlAEk=;
 b=AN7UF6MoOj90yldikRxRLwv/rM5T3YqfAp769atjuXmz0lLXEchj2QKfjtQcY/1tez
 PUATYgvUzZnPBdzZvYK8jU/rNNM/grF/m+xDo0sFdputvAAeNPL8wCeKEQOjqjwi8MWE
 SYMFvct+ctwvXVuyXWVSsVTlQRnRZxtUBPAS4y/N9vJomYyDUpU7pKroaxjUGhs/qil8
 kBo6f5d/3l4VaM8OjItHxaZJhd7+UzijSSNQ17dM34PSE35j/+l2/6ceegZTmjIcmqBp
 h8YQilsBK8cCKdaUcCL9ZZ7s2tt8rfHwb7Qdd8HOCb38KwxLpwsgrHDQ8ot3q43bLgeC
 pVZA==
X-Gm-Message-State: APuU4Z8kSPYrkpftcUBHjdZpAfI6I22ZmMlFAS9VsSHv1lFSA79DtQ2q
 0lLEDzqbT+u66zOl4fqUNonplquyRbaU34rZ3o+0m137yxl0oxHxRESvHpgezRre
X-Gm-Gg: AZFdTZf2p2sVWGIaNy6iF4nNmVkrDqPMsVP/FeoF4j5/bCgLsPqmKeBVv/MlmfbW8wy
 OZB9a/4FeWVpEpnOje6FZIUtOomzkDl8fGpRblZ6n310h35tR7YEt/KqiBoBLR5O2LHHEVnxdWi
 TrElDqb68fZbLbdtk04oTq+OxMg88NKjVFEgfkTksST3cPihX7/zCJuu73yCbPlE4vYwrcvciw8
 hVgMg0Vim7Zh6f0uiVfYjLH02qMTZjgnfViB5duFt5sp0cor8434kyZKvYMcQrb2w27fxVJLVVO
 y+8Z/Mk7SpvmbRYwEKyQj1tQV+kizUxG7ZwQFCSdWqC3BC/Beq8VCfRaKqzrG75J0/MvAe4jHOj
 4d1LraYTVbxDouwj7vq2HeWAVYyooGPUNHvyEXWzTxkTv+XArW4Kd8DU6jJudr0Jh7GG2oA1Vl7
 lsJpFIZs3BWqS2u0ndsaMfJwM1BQ59jULBUUTbI4GRQVHry6LPSLL/vnWzVuLN3QZQ0s2Yh51T6
 J+TOb75bN/wN9QTQK6eJao1o6ESg1ayHXbZzGnQw/YxNnl/mof/vOi5ieXV9B0KdzGQEBpdOYk1
 Pa4BaOZdDu3l547ttj1Ns/V5JDvhGo3gt2ECMHaSFSn5I49o6MoPrKaWSQL+jlBQ7rxrM3wSzgA
 bh8BJkyWTqyV0v6Ws/N/WXQwq29T8Wyc=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id
 98e67ed59e1d1-3b41c98a389mr38390498a91.12.1796275484775; 
 Wed, 02 Dec 2026 21:24:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/intc: Migrate ARM SoC interrupt controllers to
 Resettable
Date: Thu, 03 Dec 2026 05:24:39 +0000
Message-Id: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTswTaAFryIuavpHRzCVmShC6
 d2Ndfkt3lvJYQqnY7eS4a2uS2noDx2l21SuYJ2bKUgY+iCRDY7KWmriyR7sS2JEiWMUGXOeqYV
 PQ9bPPj2d//bX5Y5Ufyfati9y6TqJdgAAAA==
X-Change-ID: 20261203-reset-intc-arm-soc-e30373007ffd
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::531;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x531.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series migrates the remaining ARM SoC interrupt controller devices
(Allwinner A10 PIC, BCM2835 IC, BCM2836 control, Exynos4210 combiner,
i.MX AVIC/GPCv2, and OMAP INTC) from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/intc/allwinner-a10-pic: Migrate from legacy_reset to Resettable
      hw/intc/bcm2835_ic: Migrate from legacy_reset to Resettable
      hw/intc/bcm2836_control: Migrate from legacy_reset to Resettable
      hw/intc/exynos4210_combiner: Migrate from legacy_reset to Resettable
      hw/intc/imx_avic: Migrate from legacy_reset to Resettable
      hw/intc/imx_gpcv2: Migrate from legacy_reset to Resettable
      hw/intc/omap_intc: Migrate from legacy_reset to Resettable

 hw/intc/allwinner-a10-pic.c   | 7 ++++---
 hw/intc/bcm2835_ic.c          | 7 ++++---
 hw/intc/bcm2836_control.c     | 7 ++++---
 hw/intc/exynos4210_combiner.c | 7 ++++---
 hw/intc/imx_avic.c            | 7 ++++---
 hw/intc/imx_gpcv2.c           | 7 ++++---
 hw/intc/omap_intc.c           | 7 ++++---
 7 files changed, 28 insertions(+), 21 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-intc-arm-soc-e30373007ffd

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


