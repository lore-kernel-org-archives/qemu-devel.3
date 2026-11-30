Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2707E606A325
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwuHE8NN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzRO-0005HZ-Mp; Mon, 30 Nov 2026 06:21:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzRC-0005GC-Ew
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:50 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzR9-0001gH-7P
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:20:50 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so5831112a91.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037644; x=1796642444; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ya/tPcEvus5sVBHlfDS72blt7XgMulDuFJgMSpldUjk=;
 b=YwuHE8NNuBGi/YG8wGdz39dnQ+3FrCLiKHJo4FjYZdh1GfYIftpjFA48ozQkKQi7i1
 /iRYNA+l/oEFXbKj3Qyf0O3Q3STs/qR3WjOVxq4MY2iWB2rRqOPcZKAaA1CuOfS6O8q5
 z4MsQsVDqca0J4YMOn54SAa2h2FwKiykFp7z/yK2TdbNWcWLoo9qxzeWsL1wPQfXBLCZ
 DaOzy9LNSSPEOh071sXEeD0TxcF/R33BfgZS3L7QIZFHZW9t736DrhAB+Wa27DKPGnHf
 2fGAFsEvwKUjY+vG83SYetzTQN5rtVqGllMIF7KDqVFgH0sgtJ/g6d9im6GdAE+llFiX
 xaYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037644; x=1796642444;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Ya/tPcEvus5sVBHlfDS72blt7XgMulDuFJgMSpldUjk=;
 b=m1aClPKjHNs2skYkbUuBEYBeoRDw/Y7zbg/ucYyA5A7joDelSgcrviwwnxmc+9ms4i
 35GCDvpn88DnWC7NpONEfRqigacb1bG3KCvLNHMZFzXdyr/ZFrIxE6NBocmTvWJPfFos
 VCIDc/h0fWx8uQmE7FnF4eKhj8Pl14JWtTtSTiqyTnyuKzzeVFlfFaELYyZCMrnbZMcK
 +ow/tJD+ApJ1I5tNJBcJAyk3G4bJJAtgYGzu9SW+V/JEZp/Lxj/RDFRSN4vp7sVE6x3b
 qByAN/E7EZOzmMDn8lI6G8x1S/zb94dIXZKf2DUILhCL149y0kp4lGuC6o+MIqQrw2L5
 t9aA==
X-Gm-Message-State: APuU4Z+1clwOgb2IWMGXsOGSDNsmntjxeBJImADUseq3fZtvolasxv5P
 pzZAaWRpBymVl4KjxYwGGG4ZQOu1DU3ix3OV4jpUVurJ4+/6fokfjUwzHEx0z7iL
X-Gm-Gg: AZFdTZelZ/yve8XtzdIdcrm92q0PwQRgzRI1oJj4pMdyJNJPkY0HBSuAvamzaVuzz31
 2Hd95zdodGdk3gBQiy2pdn5iEJj7s47LMHU+gBoiX2ivxSOv/GC8nRQzbKxU16VPZ21YtshWtB7
 Pc3y9ilm6ThE8aIAx0zGySVn/B/3kijwi4Gho8n0OIs4CW1SnjCIjm67vKBj6my/FBObnwdpi9q
 wsNC95m7qsiFk4ill8WAACi7fm64OQkYontCOD4iSZaEP6l0jmRHpKLywkKtqFvw0wWD3PWt+Ys
 bbIPM6P+JJqkZAONC7XNGQ8N4R9SESVt0dl1S+ZBGLluhIeXiRThJjQydWNoExf1e9CJUdogYhm
 mJUtAi6Z3L5e7dBTtqnnkka52x4UizsKH3SWK5cElB3qCmlMKc+knWa5gnrPJe6dnvYqlQejTNk
 gmXursLXhttb6mrAXKQrq69mb0q0GRjSi9RG4UYAeL4xqd2GHcDRgDO0zKluRjJDfiV2BFTgNXo
 vi4QIgG07cwL+2gxyWdmttGtUCNMFvFzdX3KW4wC/SMdkeGPFOpkI6wd2Wzvr27oCBayLiKJzGb
 /fDMhvj6gzubdsO18gXGmv6H1i26RFm6GK+J5m9bdmYFUBg9bHvWdRn/aiGCno6Rnrph83clkwx
 44xHTA4csoOsu69TklKMS6tFQcm+iYYA=
X-Received: by 2002:a17:90b:180e:b0:3a4:f8da:2478 with SMTP id
 98e67ed59e1d1-3b41c9e4a2dmr34565480a91.29.1796037643960; 
 Mon, 30 Nov 2026 03:20:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfc8829sm17847014a12.8.2026.11.30.03.20.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:20:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/5] hw/watchdog: Convert SysBus/ISA watchdog devices to
 Resettable interface
Date: Mon, 30 Nov 2026 11:20:38 +0000
Message-Id: <20261130-watchdog-resettable-v1-0-e6616b35ad64@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDQBBF0a1IjW2wFDRkK+KgP0+tEFS6Oh8Q9
 26bDM/g3p0UUaB0L3aKeIvKumRwWZCf7TLBSMimuqpb5qYyH5v8HNbJRChSsu4Jg5Fd2wVubp2
 jXG4Ro3x/1374W1/uAZ+uFR3HCYgY0XN3AAAA
X-Change-ID: 20261130-watchdog-resettable-ef1b67d1387b
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the SysBus and ISA watchdog devices in hw/watchdog/ from the
deprecated device_class_set_legacy_reset() interface to the Resettable
interface (hold phase).

In sbsa_gwdt, extract a helper for the timer expiry callback so the
Resettable phase method is not called directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (5):
      hw/watchdog/cmsdk-apb-watchdog: Convert to Resettable interface
      hw/watchdog/k230_wdt: Convert to Resettable interface
      hw/watchdog/sbsa_gwdt: Convert to Resettable interface
      hw/watchdog/wdt_ib700: Convert to Resettable interface
      hw/watchdog/wdt_imx2: Convert to Resettable interface

 hw/watchdog/cmsdk-apb-watchdog.c |  7 ++++---
 hw/watchdog/k230_wdt.c           |  7 ++++---
 hw/watchdog/sbsa_gwdt.c          | 14 +++++++++-----
 hw/watchdog/wdt_ib700.c          |  7 ++++---
 hw/watchdog/wdt_imx2.c           |  7 ++++---
 5 files changed, 25 insertions(+), 17 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-watchdog-resettable-ef1b67d1387b

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


