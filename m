Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1307C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXQTZeZ1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLWM-0004eF-CW; Fri, 04 Dec 2026 00:07:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWD-0004cb-4H
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:38 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWA-0002DR-Mc
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:07:36 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so260307b3a.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360851; x=1796965651; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KvLJPKq7EhbXOoAHvf6wHlcromIlTc+yNoJQtTsmJRk=;
 b=YXQTZeZ1Fr7TNW4VKmQRVbRN4anK6GNyH4YzMj5zK71t/pYpwvmCYmXQQaPAxYYJbI
 S35MuLfSWpBPzuYqODKc0rZ/kUuBswt+RYG3k3ujhJfZ8uvIudgQF6QBjnUMWDHCaPMx
 4/tGSsrT92UYKQxJdXssyMkBGX7YlGBt5XP5igzssmZiNjxuaakQZ+ex2BMg2/87GCFj
 ITkfpFykVC5v6XIwyKvlGbl9qf4aKWpi/QdEpzALieCu4tDhq/O/GOx8iBtcMu5XuvJp
 +XGk+UY7EBNmluvQThOYfgxkegt5P2rvMHcpESqPUOdNgRRVAvm1CryXUUDMkOwVkx1t
 OXxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360851; x=1796965651;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KvLJPKq7EhbXOoAHvf6wHlcromIlTc+yNoJQtTsmJRk=;
 b=DQmXM6VPWdeojahjl/J4pmVISMSJrKMEpeGa9bkWf4JVP6W2lFfvTEYMnNUa9vRuZ8
 OzUHgwXw16YLqfb9QOxIX85s7YpZCA+TOH5LYgulOfDiFXqysRJgCVzwz/qo7Dl7eUPM
 M6dxs4cmiGhQEHGJrLHU/888u5H2JhsHz3Yj1ufkpJ1yuzZ+ZH7dAYljmtzX+eoi3DLH
 X0bRQ2zYXYYZyyRONdxE5lqstsps0iIPdD93Kvlp0bCZiwyuXY9YpvopbTN8TRM446F7
 H5xv7HkazmWTXz7Nl4rohJ+MVFRoeTFedQm/HFEG/slloecDxV1Q0ZSmHce46QAOVM/5
 IeVg==
X-Gm-Message-State: APuU4Z8hsU58A3g5BgBSW694hCItFJnAbJK8LSwvJj1uNlBe26JIzz0i
 rh91xaFeD6CNfmiAdxlGcE7t28u2LqX/7GTqucnfobBCn7M7mxo0NbTlyFxMKQ8g4dk=
X-Gm-Gg: AZFdTZd/cjwalhvr59s+BJrnH4D/uNdgEo+6S3gwHiaY77mB+DXmyD/3x9aDQP9pmSK
 PxL8p/8MjzJbDaHIjAvwbBGGNtWH+CBAGuGENkstyQBUs6ZT5GMUu9F0CvCT5D24lhPKDV3zj5V
 gXgCW3u+Btu+hWRWWMfmW0Etu1stcSI7wwchgK7+7w1mwiAi5yvLrqbdjtBaKWC6YB539ZbE+L3
 X1+S/AlPPyd76VSoYClO4Y8sZDnQSu6Wz7psSAzZx7tpEU3JzofhDwt3QdJA8B15TaQZYjDQQ13
 lQXJbPY83G1Luzg3Bh5UUSUqgpmfYzZfkwxKbjkjxNtSkd9nvJf2aMyQHgQKDpE/mMh7uSiPc7O
 WUtTJNAVCVj8aQ6GMF/H9XW2Zh9nf7l4xCu969r3IZqLvwy7a76UB+4SItZss85+d52CZRyFVVy
 P+1LxBCPYTZYyiz3NRgxlx6pcKQZ9TTnfM1v1J+2VpLegdT3bD7uh+2SkfpGGbmGVD7wCWParlP
 2elY0yr1Lrarief2S84IlCp0J28vtSXFgnxMt40R+wX0CMVUJd7ynk9zZ7AzXkMDmEkzV9YFMWk
 XLUZuXJkOQAbI/xYs13Adw0K2Xpu4uTQ4zdF7roQFPiJ2dURVEGCS8AyTed846BYdf3vEMv+Sso
 3ri/TMlrwRCvqAjJRzATw7/GIlY/p4rGD
X-Received: by 2002:a17:90b:5868:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b5e067e843mr701327a91.41.1796360851139; 
 Thu, 03 Dec 2026 21:07:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/13] hw/misc: Convert ARM and TrustZone devices to
 Resettable interface
Date: Fri, 04 Dec 2026 05:07:25 +0000
Message-Id: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQxFCoVxEXafqnjtgqM1GE0
 rsb7fJbvLeSQQVGp2YlxVtMHkuFOzSUrnGZwDJWk29953wbeBZLrDCUEoc7OOrMLvcBeQz9sUt
 Uy6ciy+d/PV9222u4IZXfirbtC6H8eHh3AAAA
X-Change-ID: 20261204-misc-resettable-arm-1f94efd4936c
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42b.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert standalone ARM, ARMSSE, IoTKit, MPS2, nRF51, and TrustZone
peripheral devices in hw/misc/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (13):
      hw/misc/a9scu: Convert to Resettable interface
      hw/misc/arm_l2x0: Convert to Resettable interface
      hw/misc/arm_sysctl: Convert to Resettable interface
      hw/misc/armsse-cpu-pwrctrl: Convert to Resettable interface
      hw/misc/armsse-mhu: Convert to Resettable interface
      hw/misc/iotkit-secctl: Convert to Resettable interface
      hw/misc/iotkit-sysctl: Convert to Resettable interface
      hw/misc/mps2-fpgaio: Convert to Resettable interface
      hw/misc/mps2-scc: Convert to Resettable interface
      hw/misc/nrf51_rng: Convert to Resettable interface
      hw/misc/tz-mpc: Convert to Resettable interface
      hw/misc/tz-msc: Convert to Resettable interface
      hw/misc/tz-ppc: Convert to Resettable interface

 hw/misc/a9scu.c              | 7 ++++---
 hw/misc/arm_l2x0.c           | 7 ++++---
 hw/misc/arm_sysctl.c         | 7 ++++---
 hw/misc/armsse-cpu-pwrctrl.c | 7 ++++---
 hw/misc/armsse-mhu.c         | 7 ++++---
 hw/misc/iotkit-secctl.c      | 7 ++++---
 hw/misc/iotkit-sysctl.c      | 7 ++++---
 hw/misc/mps2-fpgaio.c        | 7 ++++---
 hw/misc/mps2-scc.c           | 7 ++++---
 hw/misc/nrf51_rng.c          | 7 ++++---
 hw/misc/tz-mpc.c             | 7 ++++---
 hw/misc/tz-msc.c             | 7 ++++---
 hw/misc/tz-ppc.c             | 7 ++++---
 13 files changed, 52 insertions(+), 39 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-arm-1f94efd4936c

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


