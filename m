Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B601E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SapWMjhe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYUNA-0006w3-0J; Tue, 01 Dec 2026 15:22:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMm-0006uA-NW
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:21 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMi-0007rP-Ep
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:22:19 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so918627a91.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156534; x=1796761334; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TbVnG9YWKrNdA0PfVscCUJhu3LlkoJJotSiS0dtC9WE=;
 b=SapWMjheYk7wNFWYhLxAdjv+uW95DBov1Cz1a78G7yAeSuYCI+SEyqPLRj38uYL9rp
 pJBUrQSQxfqXJuiq+t7mG2GPhYrTgJ92CgJ+crpYHW/NtDaXues5hojbphjG/6I94vFz
 svghTrOaEhAlAQTuPbsuhAJcPI26wZS89wifZY/XkHKZ0u7tgsiMywaJd9OJdm4FaKpQ
 /SR5PA0W4AwUer6Ibg+TFz0tfVNLzV4StmEbvn/Lmxy99MuAcPUZRixNkujZJsc0PRQj
 8E29vKDnOzsS6Vs12fkpse0RWgf/zswRCFFMPSXoDjyB6erf8rRCay7Mr3LWHFKsjGz7
 INXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156534; x=1796761334;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TbVnG9YWKrNdA0PfVscCUJhu3LlkoJJotSiS0dtC9WE=;
 b=0hNOu6LOGVzEaZbAZibmeKT4p8IQJ0bz5waclrhqiEcTtWyECY0BCYO1lK404clvWo
 16If/5fkrp6kZt7omiAEN/1T7R08qvJke8yJrtpx8MGUbLn5ct4hIjvrgknXdbgR9EsN
 2ybu38XqMiBGCIxnpPm+nts+ul0gdU5Cn0Y+9HRtiPM1uys9A/e63QNCeJO2Nrz2rmC2
 NF49vsR8R2xnN7/URAQAKCwsuwFivBlZ8gGM0GyCn5VW3TLJp8PQZ6+ph8raGyoOY/LZ
 KElZBTGy2O1qzs8eb/oAu/xICkmmM4HPsdAHwGYp2yo6lK7m+I/ujh7SZWW6u653JzZa
 jPSA==
X-Gm-Message-State: APuU4Z/Vu0FVfaG+HqgCpVNmUiWTkFQrCW5HZ9r0Viog1CQiRXSaju5H
 ZqLGfGydfDYKGwCGgbzAF80xfUFIk+/sh1erulLD0VfSFy2uqIsBcg6d
X-Gm-Gg: AZFdTZcTYppDQg7TIxsReydc1FMeWEVUgA6C6RrPeMM5NZc/wLxGcP8iwbtc79suEw/
 OfDtKDh04UlQzYolDHJQlrznGRiLjc8sjn9UUij6b2EMjLZ2qrO5TCevL7R22RhXNQbEgNC7fQy
 J9R0On4d+yGJW59Q14k1k9L2fWzoOlhVW1R+sUnWBYVdGOglBJbdJKGjUvcF27vIrkXcUhvuw9s
 OGpCgYIqeGjT6r30/sqIiimCZK+z9hZdRCHqwoN17HVHDvlPK5ng2k5Vfy06Vb8HQFsJXT4Cjg+
 OQDkhsGhCvxMuT5Dx8C1WMiXvU9NvqeB9HwltEfLHUMNKPfUpi2J8ruAxGAPLSbEDsZU3Q6ejEM
 Y5uLDH+/yHI6LeQrjRVnjVlWNDXcvgexl5Y0VM9Bquqvi9muK9AiM9L67js/oounFrrZ9jOsmlB
 3z4VY2Vfg99WkWNh0zlbn1X2EOUjsp6Gsr3ZsoHAV8CKolz8gY9dHIXYtHAC1pvsJBLdtuW4tzx
 hgSw2eLssKw0Lj9Be5AIizIpx35DLpgStcxlEYge1FIjiW/tvxuu1muLq7HxtHXWoBajBhBWArA
 12UXn3Ab8JWrPP45VYryLzGnpbM8jPfQK1MMcOBoqYeC8QdIYhy2lf1KQT8xCl9rJJJimgzT0AH
 e71ZLIpayfn/5n1j6i+ISvYqdlWef2nz4hGdUBH5ILeIz3c124oTz
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id
 98e67ed59e1d1-3b4f983e5f7mr16166208a91.5.1796156533747; 
 Tue, 01 Dec 2026 12:22:13 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/pci-host: Convert PCI host bridges to Resettable
 interface
Date: Tue, 01 Dec 2026 20:22:09 +0000
Message-Id: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MBNHiVcRFJ/7alNKWyShC6
 d076vJbvLeSIxucLs1KGW9zm6eKeGhI+256gu1eTRLkFCVEXtS4n71whqOULo3go55FYgpB0VI
 tl4yHfX7X6+1vf6UBWr4r2rYdtJ0vsXcAAAA=
X-Change-ID: 20261201-pci-host-resettable-4c7221b00ce8
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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

Convert the standalone PCI host bridge and MCH devices in hw/pci-host/
from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Note: hw/pci-host/designware.c and hw/pci-host/xilinx-pcie.c inherit
from TYPE_PCI_BRIDGE and are left out of this series until the parent
pci-bridge Resettable conversion lands.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/pci-host/dino: Convert to Resettable interface
      hw/pci-host/gt64120: Convert to Resettable interface
      hw/pci-host/mv64361: Convert to Resettable interface
      hw/pci-host/astro: Convert to Resettable interface
      hw/pci-host/ppc440_pcix: Convert to Resettable interface
      hw/pci-host/q35: Convert to Resettable interface
      hw/pci-host/sabre: Convert to Resettable interface
      hw/pci-host/versatile: Convert to Resettable interface

 hw/pci-host/astro.c       | 16 +++++++++-------
 hw/pci-host/dino.c        |  7 ++++---
 hw/pci-host/gt64120.c     |  7 ++++---
 hw/pci-host/mv64361.c     |  7 ++++---
 hw/pci-host/ppc440_pcix.c |  7 ++++---
 hw/pci-host/q35.c         |  7 ++++---
 hw/pci-host/sabre.c       |  7 ++++---
 hw/pci-host/versatile.c   |  7 ++++---
 8 files changed, 37 insertions(+), 28 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-pci-host-resettable-4c7221b00ce8

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


