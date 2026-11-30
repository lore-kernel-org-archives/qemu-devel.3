Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7BF606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DslJkpQ9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2EJ-0004L7-1I; Mon, 30 Nov 2026 09:19:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EH-0004Hl-FI
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:41 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2ED-0002Lk-8N
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:19:41 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso49438345ad.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048375; x=1796653175; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iuQCd2NDqAqh/15q7znq19EShBiwepm5KFeZ/4vlkaA=;
 b=DslJkpQ9bYmfUSLuz9fcz/uX88ruor7OsSQNv16eRduBkEYTiXm9aU/RDBPL+CBtsn
 YuQOu3uOzgBICh+uxfo2tO6TqqN8YFS5wczOHmeBk/5UHrmEU3e4K5EEUqvan0gcP6KM
 DPsBg2Up43xGK1IC0kuZglrHmtHV/mTTcEPkhsKA81MOrzxUyvEz/I7r8B9jf/xtb9DT
 OVOiWtb5Jg5W7gbaDabOzgV1Wb4oln0lMZ8E9LlTD+H3S8EqNS6PHHQvkwKw7tNjY8yH
 E8VOIV/3wrO4zpHC44s3w1647kyeujxUExlWoTK1OFCgkswdhb6587DVCnIQbL4wO2bF
 HSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048375; x=1796653175;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iuQCd2NDqAqh/15q7znq19EShBiwepm5KFeZ/4vlkaA=;
 b=VoNtzUUTfslNYqyhxJZuuxMNpkQ+oTisrhuijoh3qlyb4QHmhYNcw5uYYLnS2VUiNP
 rDSOUZIfIv/y+CNk/hcgxVCn7D9bUGBvCEf9pmldk//mnCxXtFqeWWtiKVOTDtfRsFXd
 NfLX77+OBH9HEkca/w4dbhADzyxYJlpP0itK78JGmpru4PCEDE/1Ji9xtH+BGblwztro
 FmWtwoFa8zGKE4zKZm5LfiixQRwGoAf9XRuZwyZvb2B/KN//DRvzSoEVOx6tYDp5OmLb
 iyriSqmUWZfa+Bu/kPCdM1VLAwMzeJ+XtKgnoHcKVRnLLLR9tVpNDP6L3dTCEpa+Hsh8
 4p6g==
X-Gm-Message-State: APuU4Z8mxQgXLm2JWD9w+5xvQpg2GSvVj+B15cT0NYar1iuEJ2KnRfyP
 JR0ZZgkV2Xce/7gkUg23+oOCi6Y3yFx0pugG717Up34lu2fCiFZm7Z8w
X-Gm-Gg: AZFdTZfsp7PVvCQy1zkZueMhQKGYV9Gc3WXEl6u0NhUAufSi/h/2rmscmrRCa2NWIHQ
 mHXc80tW/39mNFaIFHhHxanZ0D346+39aTArkvIoh7wgTlOp8x+QZDZZm4Gj6Nc1nE0Y3WhPuuo
 feU0HMRRw25cl/tfdZ0lXpXlbvVffN2OSp4KEz4jxwuFX7JtCMt7IMUzFJgIXxVrRBht7J/RLje
 Fw3gZfSN+/+dbRx9Bgzv6s6luVuK9fyXy0g435iSTBYB81MGqKfXjK4dtBqZtq8mLHro7HIh8Fi
 MVRoVsRQVmzCmOsDnSIGvUdm34CNcHYKlauO7A6KVs0BrqPGrZR9Z99RIEC54lGwqFBGt/stquc
 U1VwbO0FJQlEcFQ0c8P8QSDfdUXLe5Yr0XFKo0H8Z0OB+/ylYh1QEEjZREYxns2q6uTZd6XzRYa
 WqqF2IJ2MAj47A960KCFUvLcRP9Q3zegI5X5QZiEk8l+a7VUHNEFaubPMSk2lR1g05JYF5uTQTy
 uhPs5NU4QQNNEg201ua0kKKqP94USS4IrolXEcXy1LLFIVE9CNnU8wSCupuSxKjwRM/nxMUq8rc
 hgkxw39PE2lBFrSoBOgcu5jjua3FDAWgq1z/1lxe/kAXD/By9ZnOlcLQXttNoaWXQWoScRkUBhY
 sRDbDSrpqhNjS8POwipN1LltGzlRRduY=
X-Received: by 2002:a17:903:2b0f:b0:2ef:e5a3:e5c2 with SMTP id
 d9443c01a7336-2f03edef68dmr317833715ad.0.1796048375571; 
 Mon, 30 Nov 2026 06:19:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/sd: Convert SD/MMC devices to Resettable interface
Date: Mon, 30 Nov 2026 14:19:30 +0000
Message-Id: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA1kIhb0KuIimt92imjJxFIQ7
 26sy2/x3k6KKFBqi50ivqKyLhlcFjS+/PKEkZBNzroHc2WNBhOhSMkPM0xwDbPnqbZVQ7n5REz
 y+/+6/rZuwxtjuiZ0HCfyxuHqcQAAAA==
X-Change-ID: 20261130-sd-resettable-d2911a1f5039
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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

Convert all remaining SD/MMC host controllers and card devices in hw/sd/
from the deprecated device_class_set_legacy_reset() interface to the
Resettable interface (hold phase).

Where internal paths (MMIO soft-reset, card insertion, or CMD0) trigger
a device reset, extract a helper routine so the Resettable phase
method is not called directly, per docs/devel/reset.rst.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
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


