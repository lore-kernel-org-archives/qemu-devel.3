Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549E7606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiqUXq7q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPk9-0003dk-SM; Tue, 01 Dec 2026 10:26:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk4-0003am-Jd
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:26:04 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk3-00006z-1H
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:26:04 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b58d6f67a5so5938560b3a.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138761; x=1796743561; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4lwTn5erH2gNWBcjntS0VYWXNphTblbqHZecUGHwu3A=;
 b=wiqUXq7qcbAMh9aqwJMiw6g26lXnyaFDyTbGsxGM+3hQ5yKon86vJB/HlwX92b0vE8
 f54KQeUwVatsDFBDXW2ifl5rXsbEofwItMurJ2bPz0garwZtfgeugotJuHT0Mlx1o4xd
 3B/h9Lq2ABGtyKif1Sp7KbMYlyLI9mt5okLceIZkeGTMBQ56iJwR+nqmuMHPV4MlOjXl
 JEfR8Sy7Q2gebs35I0GYUA/ZIDMcpjTT6uIneYiXevTcBPwMh33WrgHFpjyfTutJ2ubC
 Pus5olUkshfomZ1XEo54HhlSG+E7z09oPPVX2AJtsDuB+K5vbCmV2hscWnzRhN7TSGmA
 AnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138761; x=1796743561;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4lwTn5erH2gNWBcjntS0VYWXNphTblbqHZecUGHwu3A=;
 b=Qh5Fj2SPuYlUeYOPl3R9Cak5bpUQcUQD1xD2ONWTHJfUSP7br91s7QAXeCr7AQrpDU
 Fm/CJcuaz5qfRWsqBeXAjmGzF3NYHAIGgQlmxXGvPZG7ByFAfTbmDWDCSXAzhD9ogIog
 GgP7jI+5OwXvFRl4NV6CpSJqi9iUQT2iSAiTnHpace46/+c6PQsqjum+RaJLkOt+RXxT
 zzTRmnXuEeTtimAe6y65JmiONeeycz4K8tp+iFtmc7O4HvHHSp7mVXAlf/lp/kr/y4MK
 RKelAfUgknrfokRCDHNMfj8FcqKZkIejp9Q1w2iuKoxmsD0yhbWCoWMmATzFZWhxKXHh
 0o6w==
X-Gm-Message-State: APuU4Z+JuYbWNjum8oND739qiADcQZlP3JgznKGh9lT/5RjmGRdHngQr
 wjwQRaflk9NbUKe0JNO9ICLiijF1PM3DjhmDlfsPqbkO7peANf/VX29AzhPmj0RL
X-Gm-Gg: AZFdTZfxgcZ4Tn0yNSIoSnnB+f3lBybttsEnjpP8HND21opnT85swekKEAgnP76O5oO
 q2jSIJgXpppm38BZztguYjH0oYKDWLAXF5SVoLEv4qVa4s20FYMO5j4GuJeaR+YQXdPLs93agHl
 wB4asmhj99IHP94UKPXCa8tWMueLiGwtn+D1MBrloYEE3hILEqyuaz4EZxcTve8sKHBAAm5PbYo
 c6fDIII0dKMVVYT5ayqUQRmHtamIp6uw5Hmq9Uld8iTks6t4ArwLqe0RbStG9RQoDsL5bpYGpAW
 o2TBqF5p+BNcs+sMl2GHO93iKpgDXlrLNAdIf3jWhZ2igcEfCJlxgh2Q0bub7pVXG41fFgvWSAj
 qEdIiYyL/ORjq2fu95D5ktRm0Oa+CdJe0ajuI65FWeX9Djn1jcQV4sDODDpmblF4m5qT120Vfpl
 9EW/yjQCyoJGITlnKejPealFxKSzYnc/+f/0nBUNE172eqn7QDP0TeMILZH1gXsoAfvgtNPGeIB
 RBIMCS03EpBOHYAYZw3YEEsLvF+V4+At8vg9pkUXhlxF/61zqoi0jRJeCjilK1K0cDmUf4jikpo
 yzez90aG1s/SNhYPD5+pSrJtcb17nVvZ5XlCrdQt/ntAxdzfOfheHR2xpNVA4E8ObKi8ApLKSQ/
 NvXBtxOeZOTj5vhmV8zX2+z7sIEigNzM=
X-Received: by 2002:a05:6a00:23d6:b0:89e:8242:f35f with SMTP id
 d2e1a72fcca58-8c87bdb52cemr40822290b3a.13.1796138761479; 
 Tue, 01 Dec 2026 07:26:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm20349983b3a.22.2026.12.01.07.26.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:26:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/adc: Convert ADC devices to Resettable interface
Date: Tue, 01 Dec 2026 15:25:56 +0000
Message-Id: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWduEqUDUqxgWQ/sDYwyaTjUmh
 LtTdfkt3lvJkBRGl2qlhLeaPpYCPlQUZlkmOI3F5Gvfsa/ZSQwuwZCzDHc4xqnp2vNRhCOV6Jk
 w6uc3vPZ/22u4IeTvhbZtB3Zy2StyAAAA
X-Change-ID: 20261201-adc-resettable-1e846593aa1d
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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

Convert the remaining ADC devices in hw/adc/ away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass
interface (hold phase), moving towards removing the legacy_reset
callback from DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/adc/stm32f2xx_adc: Convert to Resettable interface
      hw/adc/zynq-xadc: Convert to Resettable interface

 hw/adc/stm32f2xx_adc.c | 7 ++++---
 hw/adc/zynq-xadc.c     | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-adc-resettable-1e846593aa1d

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


