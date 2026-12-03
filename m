Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C70606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0sicScDe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyn1-0002aj-Hh; Wed, 02 Dec 2026 23:51:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYymz-0002Zs-Ps
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:25 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYymy-0002Aa-3m
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:51:25 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so2577409a91.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273483; x=1796878283; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Xh1jitVEqCbJVJiuGeHW3IsH6CDjWiMiMRIZ1NNIps0=;
 b=0sicScDeIWnnNjvB/ujZnf65ylSHHoFfNhVtutl5oGQ3A/fAj2/qsaqQuSA5B9JXhk
 zs7dAu3dvTUMQfsPrqXqePjezdzLRgi7vkeEMo2J1aMiF/rGp6Wbzu6EA0fY0ON3kvSg
 eFz7wsUDioiqQOS4EjNSglattB3HFviToohuprqJJ5BMEAab+WsQ4cssNuP3aizzEhbu
 ppTWFgn04TV7WiExBKKpboXeHC2W/W+f+cY24wwetkTHVvemL23BFh7MtCI6sxNMPs2L
 lv/JCv1sxAr/SRTpRMdefK/DPnADWUGHycAOPHEJRXkfF7AtLjwR1ZcZPoZ3yST4q0bv
 D0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273483; x=1796878283;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Xh1jitVEqCbJVJiuGeHW3IsH6CDjWiMiMRIZ1NNIps0=;
 b=i203WCLp4bsnlJX+64zUKBpBaYy6Z3qzETQFrhXLggqoHWUbfNZNaD/2n8WY4vecTQ
 hWeJxJJrHVmQ8jC1L94EFcdlTdzxLaffndez1l6L26hWH2sUKCjEB8HUcxymnrDE/HSt
 TIJ7Mb7nmzYpTjjglB4EhwxdidZ5F1cfHF4er/XasxtNoFtUo37LLtTq+4z5EOg36wd1
 HicZagefuP/fjK6G42Y5Zk30iLV/S+we6VqZZKs8jb+hWkNbb40iNzOj9/RHvSjfEUFY
 3wjjaz6aS0k4JTFwQx19LQcmiio0lSf9wGGGlK8TCTGUsXUlYFKTC0sf0peHiy3x2Wfg
 W1vg==
X-Gm-Message-State: APuU4Z/gcDzC3l0gpz1HfjtgT2Gk87ei8OruwL6zpl+HHDXBmPGY0SCh
 e/fi4APCd7umsse4EwqBTcBE5Qu1VwcknTjenLz+FFmv4l3Na4E/X0fx
X-Gm-Gg: AZFdTZcmvBQsty/eMULk1dy/c195+XCY6bqcQt/ZesmyEZNXh4KKgwgyp2Wu8HETaek
 3BXsI0gef/nvUyLojwSvjPmNC2h4ta+n1a3FuAP+xIKdNr1y/z2ZZ91aKouDAMZw858VTslSJJo
 YnAhJG6O0l3wJbrvuxdeeyriDWtCNAXPDfqW2ZxpAZEMPCgr22/BG0CUnEkDawTOpUpiQEjyqZQ
 Q4bgoH834oygErxn03VJJmZ/gn6CAkHsY/MRbDofEWDDuLWxwbIzEg43KyKpxT8CsJDmcMPWkFk
 T01pqBov4B6WOMzkO3givGhhYDxnZWkXoUZ6IkTlNc8R5lGL14iaZWAkONOmKyTn8nPZr8aG7GO
 sctjAvK+qFL4601a4xCw3Ghx2WbAjXFQc8KBNjh+E6FXMzC/9sTkrROJk7oFbPL7+DloAOYdrie
 8KIki5gBkZpS7D3LuoDZEo9FEWD7w5mv8Uog4NQOrWA0v57LpJufdN0iuj4xOJmUkItOIUNH/NB
 cJddok9koQvn4kYrfjLlzmy7gP8q9CdkJdBeGSKolt0VDMSwrfgUJkI1ZeX1SCFMkT5XAXR561j
 vPAhYTGaHLNWfxCGQbqsgYDGnYgfA1f7XcXGPjjrY/v1YEsXPrn19sDtXJ8cgN8egRAQnv+z2Yh
 AaNUQ1Ur6CboyAENXxfvuHXGzGXo3IHw=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr40395215a91.37.1796273482563; 
 Wed, 02 Dec 2026 20:51:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e6d1sm2274344a91.5.2026.12.02.20.51.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:51:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/timer: Migrate non-ARM timers from legacy_reset to
 Resettable
Date: Thu, 03 Dec 2026 04:51:13 +0000
Message-Id: <20261203-reset-timer-nonarm-v1-0-67415f7726c7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTsJLYjEqxgXtfzImFDMTDUmh
 LtbZfkt3lvJoAKjc7WS4i0mSypwh4riFNIdLEMx+dp3ztcNKwyZs8xQTksKOnM4xrZH2zen0VE
 Jn4pRPv/p5brbXrcHYv6daNu+9XR98nYAAAA=
X-Change-ID: 20261203-reset-timer-nonarm-a5c48e4837f1
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Yoshinori Sato <yoshinori.sato@nifty.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102e.google.com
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

This series migrates the remaining non-ARM timer devices (HPET, Ibex,
SiFive PWM, GRLIB GPTimer, SLAVIO timer, and Renesas CMT/TMR) from the
deprecated device_class_set_legacy_reset() interface to the three-phase
Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/timer/hpet: Migrate from legacy_reset to Resettable
      hw/timer/ibex_timer: Migrate from legacy_reset to Resettable
      hw/timer/sifive_pwm: Migrate from legacy_reset to Resettable
      hw/timer/grlib_gptimer: Migrate from legacy_reset to Resettable
      hw/timer/slavio_timer: Migrate from legacy_reset to Resettable
      hw/timer/renesas_cmt: Migrate from legacy_reset to Resettable
      hw/timer/renesas_tmr: Migrate from legacy_reset to Resettable

 hw/timer/grlib_gptimer.c | 7 ++++---
 hw/timer/hpet.c          | 9 +++++----
 hw/timer/ibex_timer.c    | 7 ++++---
 hw/timer/renesas_cmt.c   | 7 ++++---
 hw/timer/renesas_tmr.c   | 7 ++++---
 hw/timer/sifive_pwm.c    | 7 ++++---
 hw/timer/slavio_timer.c  | 7 ++++---
 7 files changed, 29 insertions(+), 22 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-timer-nonarm-a5c48e4837f1

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


