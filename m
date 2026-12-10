Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6C9606A32F
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVzMTbgp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkO2-0003Nm-Vi; Thu, 10 Dec 2026 15:05:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yshukron70@gmail.com>)
 id 1xbi3Q-0005Di-E3
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:35:40 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yshukron70@gmail.com>)
 id 1xbi3O-0001YY-Ul
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 12:35:40 -0500
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-55d2f5f1e26so9878651cf.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 09:35:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796924133; cv=none;
 d=google.com; s=arc-20260327;
 b=gC68ETISP43pFHMQlVMXBLMDLCLU/NHhAwrkS70YTu2IbDVh4ayEezQCQ8mW9r9heH
 7+zHQixdf7FiUSJ63U1RC3ogQ8hs50kIKmkqNP+kJTfiKczMWwUyCj6jFIItEZkZcvZJ
 1BAVudaYgD0JQvtNNAmQto8S/KXLqm/1oW1GTRxw4Fz3VJgW06c0Uma+fS2hBDYhbdpk
 Y/tahm93mXn8uWxsIBcdeMhKWfBBIOpSNVJ9DHROd/DJgbCxZP3x1cctCJWXa51rCP6b
 voi2wmoAjBHEb9vAyvc7AZEP587Um1vX/lsRTKnm/O+68y/mgSO67UyG9Gv33wTAKWma
 DTDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=p794QISl35bGcWonCjpiYp7KfjZOBDAaDR29gD7gPs4=;
 fh=BTQj4wDSbIWq43vNrDCXMfHPcw7jj4XRNi7fDFuMk4E=;
 b=cXBJUoS0RHKfgynHknAb3nrWQ2JrDK46st9NUgV9YDbEFd6gXCB3N+ztB9OOR5RR9+
 Cm859fe3rRczefPwCbsIfT3fyJiz4vOLwgD+s88idn9fqyw4eQFxaSCsLgMjOT+6Jrlb
 pZ2DeMOqm9GanobLdMB94KqBnD1YUFfk9rJYEePt4+FJIUpORo6bdB1XHjoA+PfLVpPI
 myCA7CJKjT3iky1q2uPWkHL2K+x562K98WhGuqUwjJ4XWqJ1MYrE1KUBeMV+sDtAitTW
 U32FcJENhU5iPV5dTP0dmrOjzHhkDZx8CJymZyHR/rHAQn7BMEYO7Y4eU4KduEXWuWvy
 Q6zQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796924133; x=1797528933; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p794QISl35bGcWonCjpiYp7KfjZOBDAaDR29gD7gPs4=;
 b=DVzMTbgpxFLecginXw9Xw9sBxzOg+XapghMoveFEYMOmzt0QHn3nJwM1VAmSX5p5K8
 ZeGPy+IdKRExSBchXgVPku5nl6jsvr0F68gw//3LPRNjWH/WPnjkw9NC2BmmMeHFDnBl
 iv3nGSfXHq2raUtTNHTKc4tmwn4seFOiZywFMBEclQBvcFRC+lUoOmI2ZehkxdZvPFD0
 AWJ4FubDXyMXkKHFY66hiX6wiqYEPVZ0mXHvv5V/PdfIx9olm2T1WUyWy+WnPc9539IZ
 NYZyiJOpukC3D4q2gZHprSbokx3iGRhleetAcgPrR3809G3hw1QC3kXpDryVwLx+I7JQ
 l/6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796924133; x=1797528933;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p794QISl35bGcWonCjpiYp7KfjZOBDAaDR29gD7gPs4=;
 b=m/jqWHgVFEcAIltu1+xvy8MyhOfVW8pLwc5hxpUWsfNiCr6IMCuuFYq3ULV6cAxZsw
 PcpWaJgLGq3gnalpQukYpHr9nQvvWi9ffjuRTepugWajtzoHDm2Fg779P09EE07wcifC
 uYRGFnF3PFtIkMu1hR6dZt6aa70EngZQkKJMnB46f53MJ1VXT88t9OFvnwSvovf+N/2c
 g/Z8aSowcqd050015fL7Hus3sbw3ZvQKYHsg8Kh6WVzcxjV+qpcinnQaATyhcnbWEDlg
 2WF+THC6KRWuOdxgMPln2lZYLsoSmaKNqrI7JpiTJAKafMATOfqqtTI/1D0AP/AOT4Jv
 PukA==
X-Gm-Message-State: APuU4Z/SHhwbqsQJtBxegvZwUppXX0S+NbA1bKUAh0r9mop/i7CX0ozu
 2kRkBf1oyLaDPn9rckqbSFnwsGsDaz/R7eTk5sLB0i1ZjXGtwcUVkgT8KRKOhzFu7h4pwrCDVLj
 gIp2fY3zRIBWqvpOdb3RqsRqap1qybLHEaSky2q4=
X-Gm-Gg: AZFdTZdz+9iNicD+nF7wtbuOWcynxIisJ1IvVpOhhexUih72NdU5zpU4oYH88VKasaZ
 T5zz947FvfpryoVKIpdJTmEdqzEnAdmxiPHaeohw7tz6EhM/KEQjMbJcQ+Hs3BWbN1+mOl5Yl4c
 rAAdibsFeD6XdXq0Z7NqtUtt8oMeYO4UcAibh3pj+upMtD62biXVgJOGQJYmAoPfaBghlXNQg1m
 7KCZ3GLj1Hc+ry9R3foj0IQalEX0omVO0Nu+CU1JyGei65ydLNq4ytvNWyG+Ok3XvEYd0mCxtrS
 TFhKPp8kHdVBPIE3CaNfhzMe4gCQIp933WHXZKcRzZLTDfrg/SNCX74VzQA4k3Sprp1Bu6JSRt9
 N+8I2SPUb9tEligLM8Cq00m3ap6kxmfE7lQop9xtXvMyb65imXtdiWEs6/6dzKLnwW00m8wo=
X-Received: by 2002:a05:622a:64f:b0:55e:3466:b68b with SMTP id
 d75a77b69052e-55e9908fb4fmr6649321cf.16.1796924133207; Thu, 10 Dec 2026
 09:35:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Yossi Shukron <yshukron70@gmail.com>
Date: Thu, 10 Dec 2026 11:35:22 -0600
X-Gm-Features: Aa3M54qPkgiKrRWVe1MQfoEOqw-LMZwvbgCEu3uE7J94V_iGQ2zsquva-B0ZqrM
Message-ID: <CAEcR=VC5Pkv8xhuZYjrzPCp_58WRGeoeSwwPNGdW+Y3KYAP0YQ@mail.gmail.com>
Subject: [PATCH] hw/arm/npcm8xx_boards: fix flash device part number
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, kfting@nuvoton.com, wuhaotsh@google.com, 
 peter.maydell@linaro.org, peter@pjd.dev, chyhuang0417@gmail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=yshukron70@gmail.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 15:04:44 -0500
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Delevoryas <peter@pjd.dev>

Set the NPCM845 EVB boot flash to the correct device model.
We did not have this NOR hardware on Poleg NPCM7xx; it is new for NPCM845.

Signed-off-by: Peter Delevoryas <peter@pjd.dev>
Signed-off-by: Lyon Huang <chyhuang0417@gmail.com>
Signed-off-by: Yossi Shukrun <yshukron70@gmail.com>
---
 hw/arm/npcm8xx_boards.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/hw/arm/npcm8xx_boards.c b/hw/arm/npcm8xx_boards.c
index 4b3af16503..db2ac6f2f2 100644
--- a/hw/arm/npcm8xx_boards.c
+++ b/hw/arm/npcm8xx_boards.c
@@ -196,3 +196,4 @@ static void npcm845_evb_init(MachineState *machine)
     npcm8xx_load_bootrom(machine, soc);
-    npcm8xx_connect_flash(&soc->fiu[0], 0, "w25q256", drive_get(IF_MTD, 0, 0));
+    npcm8xx_connect_flash(&soc->fiu[0], 0, "mx66l1g45g",
+                          drive_get(IF_MTD, 0, 0));
     npcm845_evb_i2c_init(soc);
-- 
2.43.0

