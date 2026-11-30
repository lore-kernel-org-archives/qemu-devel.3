Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8BD606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckkX3NhY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY35X-000439-PK; Mon, 30 Nov 2026 10:14:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35Q-0003zO-R2
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:38 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35P-0004AX-1b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:14:36 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b40d23e1adso6917460a91.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051673; x=1796656473; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jB298QpVEtpc0YonoV5nwPc8fTW0rT5GKShpqe12UUs=;
 b=ckkX3NhYrQvvQ1s++ZHt61b2u6FAOe5gbqM9knUmeRoohLf64PNGdgqcTVA0SCb7z+
 K1CxL5XnVrB3aT4Y8IKLz9mpfUxCQllxsIA5JvUC8jCYFPkvUVB7XRSRH+n6ASUTY2LZ
 gLGSe75BfHiN6fQDZDGC1I/mhMHvz1BbSNeLm7il0lMVHLe9BOOHdXhWKBIPHPTaF1IM
 a0J1vfQcs0tXfdCrekWU63SejkwszMQOm4HS+dxEAc0kqz+0G7Ym+0k7Q/NwVoeFwFnv
 VeX2kymrOrsb78/e9DdA08kB6I9QkxCsJs4d7BFM+49KT4VgsBGf6JrMqktX4smF+WLy
 kA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051673; x=1796656473;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jB298QpVEtpc0YonoV5nwPc8fTW0rT5GKShpqe12UUs=;
 b=oiwxGVgBH8NbJKFkyTBshFXQ/LmBb1v4QryB/w6VZktHmvwrzM7UZ3SB/Ldb6xGjdg
 ETbp7JAKNGfByEh5rjCMSEz2fUJ5khxJ2BLbKtUinDq8CQgnyrpSc1h2+RieUR10bE7j
 GlWx62I/xGPysUO4Knj+ouyOSWItuyZoHGfPguTri3KrnOTMhJvTVe3e2QgARucURclW
 kHdAnpn1r0NisRwJWxoHNUe2Wv7VSqs2P/B8OATff8l4r8ofIjrRdWz5JKS2FA+mQHzd
 MLqKJK+Aj8FmHJFkYBK6oQdp8Qd+Ynmzty6TXIkI63JEa50QrcePVUY8QuOouIKG2cPj
 JF3w==
X-Gm-Message-State: APuU4Z/7FuDjXEG/p+sTa5SEj7OTUsi+Hb0+lrp7K9vsUGRynb4Ab4sL
 P17xXG12+DA2GJrAcAwV/cQLECmqtNmpsZHwHfKNcBJSJXHhCT5cjhH9
X-Gm-Gg: AZFdTZdDog1PlGBlE5pkkvVnJSyxysHjGOS+NWZkXIz2hka6o0r7jZr5bePkBpaV6W0
 wbgj3kWJ9fhXPnUSEAnk/+owAvhCo3SGDQKP5KXu9p6/PX1l8AFFF29icjtwEFiXYxZglXMjqiD
 YvKAbTWMtAZbJ4Xzj4ihK9YRZt4byg6ESssMcVDIDn8nO+RvfRl23pB7G6JaHd8Qq8XmCAxb2R9
 oLGO5u4xaLgKRqVeHbHUybNTA6Yr/Z46g9BbBkmSydrBixUslcHZV5Ih6y4Orm4+VJx2upz0+qX
 ujP/UqiFSWgboRriyDn2Ru9IJxneiST4U096serKneKVE7/EbG3ufREc5+EXcBvhnAMN6UynaGo
 8m1F6D2Hg2rKDYuo+kJu5eAaGp4wBH/xK157LxDmStVhcjgRDtf+EQaL1N4gnzoKr666dndTbcC
 XlFjbj+0pHiZTx6xF22yqYUGwu33bdXtk7PuK2kgdq/pNMoUGF3DZAcHp+SGlbVKV0rX1VcPcEt
 auuUhHYPxtzlVpa9T6ODuAmitcvKG/IQ1Ey0BUlE87k3b6FifuF6b45bZeaxh77MbmSoq6P4cNy
 vwup5ul8nMNQbmhix7XQxev89A0ICRVr+wHYpa2XwK9pDcqUeItB5djKDwOjdixB2zdWrC1IECQ
 U1LhJKbhEy603SzmJTsW0K1MPtrc1a7k=
X-Received: by 2002:a17:90b:4ec5:b0:3b3:adea:4b04 with SMTP id
 98e67ed59e1d1-3b41c948521mr30999434a91.36.1796051673276; 
 Mon, 30 Nov 2026 07:14:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v2 0/8] hw/sd: Convert SD/MMC devices to Resettable interface
Date: Mon, 30 Nov 2026 15:14:01 +0000
Message-Id: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2po+AIMr/8OwaOkAY3iYTiUaw
 r9bcO3yJOeeuwJjIGS4ZisEXIhpnhLoUwZNb6cOBfnEoKUulTJSsBcBGWO0bkDhdaWUVW0hTQV
 p8wzY0vvo3esf88s9sIl7ZDd64jiHz3G4qN37116UkMKUxuWFyy9l5W/daGk4N/MI9bZtXznc+
 fC8AAAA
X-Change-ID: 20261130-sd-resettable-d2911a1f5039
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert all remaining SD/MMC host controllers and card devices in hw/sd/
from the deprecated device_class_set_legacy_reset() interface to the
Resettable interface (hold phase).

Where internal paths (MMIO soft-reset, card insertion, or CMD0) trigger
a device reset, extract a helper routine so the Resettable phase
method is not called directly, per docs/devel/reset.rst

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2:
- Use direct (SDHCIState *)obj cast in sdhci_poweron_reset_hold() so
  sdhci-pci does not fail QOM type checking (Bin Meng).
- Pick up Reviewed-by tags from Bin Meng on patches 1-6 and 8.
- Link to v1: https://lore.kernel.org/qemu-devel/20261130-sd-resettable-v1-0-363b45b4769d@gmail.com

---
Oscar Alejandro Sánchez Lucero (8):
      hw/sd/allwinner-sdhost: Convert to Resettable interface
      hw/sd/bcm2835_sdhost: Convert to Resettable interface
      hw/sd/cadence_sdhci: Convert to Resettable interface
      hw/sd/npcm7xx_sdhci: Convert to Resettable interface
      hw/sd/pl181: Convert to Resettable interface
      hw/sd/sd: Convert to Resettable interface
      hw/sd/sdhci: Convert to Resettable interface
      hw/sd/ssi-sd: Convert to Resettable interface

 hw/sd/allwinner-sdhost.c |  7 ++++---
 hw/sd/bcm2835_sdhost.c   |  7 ++++---
 hw/sd/cadence_sdhci.c    | 14 +++++++++-----
 hw/sd/npcm7xx_sdhci.c    |  7 ++++---
 hw/sd/pl181.c            |  7 ++++---
 hw/sd/sd.c               | 14 +++++++++-----
 hw/sd/sdhci.c            |  7 ++++---
 hw/sd/ssi-sd.c           |  7 ++++---
 8 files changed, 42 insertions(+), 28 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-sd-resettable-d2911a1f5039

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


