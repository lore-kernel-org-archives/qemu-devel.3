Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638E8606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCU+Kj/H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM0g-0004qo-IE; Fri, 04 Dec 2026 00:39:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0e-0004qV-KV
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:04 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM0c-0001TP-Ku
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:39:04 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04f61282dso3587615ad.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362741; x=1796967541; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RKkE2IFvLWo68IxegCTOfveT7fIV5FjDOjUYYda+MBQ=;
 b=jCU+Kj/H1+4GhDYsMtmiyAJGn71flNiZaV1Uz3KxCtr5cB51Vs/ooBlR5c2uzbk9sc
 kPqi3cgM3jn5Rt/rofEk5I3mvMv12a20sB0/pr+yjdLvJC4uNTfW8qLdENzhJLJDK82Y
 CqRTFsOvVSDBY0Mf9iAxWr64ZKqWZAP3okEvVrj2edcQfsagKLDbp6cx1eDPwKeGNuKp
 LZkdp4Z0o+V+tvk8M8JV0NnVJMk1oOQ2yK7pRNcaO5yB007o9id4zxzxe6ie5MPpQTIr
 mXbqzn+y907e3tyUozEp5TahVG/oYRvl2jF8Ng8VLyZxeag9LeOOAJU4KVYX73QIFRrB
 q9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362741; x=1796967541;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RKkE2IFvLWo68IxegCTOfveT7fIV5FjDOjUYYda+MBQ=;
 b=OwiXpI4gV1lVCxY7XlSYY/kpAAUhtP8iL5rzjDsn0shfLqwbtsU1uU2kUWmMtsI5Ej
 HTrYvlwVyVCzpQD8kiD1J2KTpRmeszpgNeqai69QcjFonbFdZT0USyBxHSj/d9Y7gTlr
 x6JERUldhmshImIWL4kQ/5aIOdH1BO6TfmcM7/etBbbYGLYFM+cLj4Gp509aaKe8nNYn
 aTpbGeR8ViiST67zKabmzZnO76mHu04ic2HdlvWrH1OEuwkX6I+Rd3AVK9B4+2crdm6g
 vxHduDREEGjHH/mDdnW0sMaxP2qF2gj+xRqTkmvjfeAnFO6H8W+1iOZtc/Qf17v7r9xo
 h0uQ==
X-Gm-Message-State: APuU4Z+Z6OBzv1ihAnsoysHPbjO8KNqFiZkKXYvfySNYNxodEHW8cIG0
 3AZrPPdJ8B025nWsmzf7CsLerR8Edko5IJvPS3pOuLnO+X3D+Gm9LhSXeGzfjrv9gcg=
X-Gm-Gg: AZFdTZf6/gC+1nvPLE1NSh9lkOT758acN66h94weUEvhEAVgrPxPm1eZM1qo+6MRwoP
 QTgo3ypmngOgFm1EdRn7OodzsXnXO4YGekQ9IQZDEsuC5sTujeFTOT3eV1vWqoaXjCw9xg4xX+l
 if+rGo/qGT282rOkSUJBUbmTfq6kh8cEUralBfpkhp6nSQbyeMhEBX+5XaPgWg5dk/pFsyKuYPa
 s8vctXt5vWO+zPRG2INM3VqEk0a8WoHW1p+AyDRqsQNSTaBzxVx+bWPEbx/0v82d9yhQlaiPubX
 3pGSqgBlzLpBnlDsIo7qQBMHv3xL3AJA6rkhbRoD80Lfpm91SZqKhkfSRDUGUnqZgKColmO9kzE
 qdy1MfWsKawW2necsJTRPDxGt3LR7P00D3tPXXC+N//unYyQeoGX0hVgM2RNCHkGi1IqLBaG93F
 DaeMX4GL/65gzs6irFhDtnYWmEpmgBv2apL3lw9U05JpxjIf6owr++tRvyyZ7zJlYM8DF/ZG6Pt
 7vFXvymQB0GpdIqYLGBVgrOCc03dVPRHcWDUSEwOswxpUog8yvc/tPltwHbzPfSIbTpVhTc0c5g
 arqMHmOd1myILGNTWxCsEifgILVy2lfCVkNOe7QnnVeYK6+zRI3ShUF4TavVGd0hVexpYNUrW3F
 tHGIMSjtjw8xeIlXijuBLG4l9Vhzrto8=
X-Received: by 2002:a17:902:d507:b0:2f0:7f99:e46b with SMTP id
 d9443c01a7336-2f1ba1f3069mr8855225ad.47.1796362740635; 
 Thu, 03 Dec 2026 21:39:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b791d29dsm4914605ad.37.2026.12.03.21.38.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:39:00 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/6] hw/misc: Convert SPARC, PA-RISC, AVR, and m68k devices
 to Resettable
Date: Fri, 04 Dec 2026 05:38:57 +0000
Message-Id: <20261204-misc-resettable-sparc-legacy-v1-0-3a86120ae537@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAwF0KuUrA3MDLWCVxEX0/itkVpLMopSe
 ndHXb7NW8hhCqd9s5Dhqa73qSJuGpJLngawnqophdTFFFq+qQsbHKXkfgT7nE14xJDlzSlgF6V
 rtyEmqsVsOOvr1x+Of/ujv0LK96R1/QBcpiNugAAAAA==
X-Change-ID: 20261204-misc-resettable-sparc-legacy-20e71c645012
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Michael Rolnik <mrolnik@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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

Convert SPARC, PA-RISC, AVR, m68k virtual controller, and Apple SMC
peripheral devices in hw/misc/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (6):
      hw/misc/eccmemctl: Convert to Resettable interface
      hw/misc/slavio_misc: Convert to Resettable interface
      hw/misc/lasi: Convert to Resettable interface
      hw/misc/avr_power: Convert to Resettable interface
      hw/misc/virt_ctrl: Convert to Resettable interface
      hw/misc/applesmc: Convert to Resettable interface

 hw/misc/applesmc.c    | 7 ++++---
 hw/misc/avr_power.c   | 8 ++++----
 hw/misc/eccmemctl.c   | 7 ++++---
 hw/misc/lasi.c        | 7 ++++---
 hw/misc/slavio_misc.c | 7 ++++---
 hw/misc/virt_ctrl.c   | 7 ++++---
 6 files changed, 24 insertions(+), 19 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-sparc-legacy-20e71c645012

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


