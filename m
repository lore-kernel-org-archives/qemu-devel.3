Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14D1606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfZmDt8/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyZa-0006mp-Ie; Wed, 02 Dec 2026 23:37:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZX-0006lj-B2
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:37:31 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZV-0003VK-66
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:37:30 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f04b676219so75647395ad.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272648; x=1796877448; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g9qRAMTC/IRLGRqR/IFAK+YudRkw6iYjFTERYchrAgU=;
 b=OfZmDt8/bQuarnP1j/K5g9aA0OGuY1Med1kbsPVDXFcFj8f2yrzS7Bvm03aofRtF7H
 owEMVwDsVxiHjw+CTVRuRHE6VSAi/ZZt2F1PS09cyLJBf2rcX62j8ydV9W99KDS4nviB
 avnXks4Tw2eBaQ0rXnHqNeqQn/SoRdzlvhr4x7DtPi0J6DYWbBKFPyEtc1O0Ij6ps8BV
 untkqcHGptfTbmJ8HzIEQOoErJKeA82X/wBFeh6YxISIgvxX5nShLtY9lRQGRSI+Ay+n
 IszKzRziXFtVzy86TgSGkvcHJ6JPSmxGA4BSCUbXYgoC8VE2yq19b4Hg6TopDqPYZ7nm
 urFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272648; x=1796877448;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g9qRAMTC/IRLGRqR/IFAK+YudRkw6iYjFTERYchrAgU=;
 b=DrJQ4AV+n0pLt+r20O3Pk0u/QlCOuRenGOra7WLIfSUgyvlEueqTpudHJT5cE90o0d
 yRHkbo7YUi4T2+e+B4wg90IGfzii0dw1PnVZ/93BZjtS+WEYmSKJYB7K8ZqEAjSJCs74
 EdgloVIo2WKzaxnnYT6gRS9xozZl3yMz5wNx45jygJahqYhGOXFgxbabdUnmavGqwdcZ
 aPg9KtWb4bvvgxl6gdF+3TuBeU5DvM7D4lIePVeCkwSj/vY3eljpRGc+PBJQqZi4ow/e
 djGJIz1Vjw9s/XvkIlmMwZqSZely8iKtOY8L0cz87MbnY8qkAFBh4wyXTO1WORbSVcjX
 2k4A==
X-Gm-Message-State: APuU4Z/uk2rv8Slbz2NLPaATWqEmt31EnkjKQIWrft4I5tB72P3eDTCL
 TM34XWJosmNF4mi1TKPjIqhVHlCaapXxBcteQieTsMccRR2eNsYnneFR
X-Gm-Gg: AZFdTZcOieqBl81+wfcDY7ECLMkgm3oBAXODrfkmt1pG9R6E3PqX5kPKtCl3YanmycA
 2tranBzx+mVa4xC+4V11Z2gV8u9732OGgnnJ+tiLUKImd30ijMfqQkwbxbYVOkwQ0gZGx2UNBUg
 D2n0uouW+PKjnIwGTxIaRONCDOj/uMjxq6dzLlOZ69uMqjNpwI/7Ulc7CLoPHNy3U8x9hEZPBAm
 5atRknuv40jFy0X5VLAYcPGOxH3o+yqeMCE6YWPn+5EHbg5E3yW9x0keNWTlwkdZRbHEry0V8kN
 dGbBtueF2G4qG+6mf6dP7Gk8EBpgpP0CMeC3QC4cKjv/I0WVLporhs68RxE1JzOWI6uVtNxQpjE
 iyo8Ue8PRKUUMr2/0S6uFYSqv5/oCKZGLMu78K5YyymG00zyL+S+VF/CRVduYbrYFJ0uL3CQAKm
 81aplgctOQg8/cRN+HeDQY71moBj3ZCqYm8OJR/AkSbcuckhzN030MNmzSrAwep82BtZzF3BW/D
 5W/eOKWcCn7tREtd7UobSU7mEW6JCMSjIoNW7y8thTAHAmRxZ+KTPZL+WUrrrg9aKahGA4hXh7u
 2gPWU+yyMZUXRjwn3lRvM/5j4gEF69qTHeMqsY3u2+OfFM99UB/iAt55BX6Ykhr5p1VeBSExes1
 Ibw2YfQcPMfDmAtlupVvuLSytNNnf/8g=
X-Received: by 2002:a17:902:cf0b:b0:2f0:25ea:8fa7 with SMTP id
 d9443c01a7336-2f03f18a1a5mr434203985ad.38.1796272647679; 
 Wed, 02 Dec 2026 20:37:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1276c5sm221629735ad.67.2026.12.02.20.37.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:37:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/2] hw/timer: Migrate i.MX timers from legacy_reset to
 Resettable
Date: Thu, 03 Dec 2026 04:37:25 +0000
Message-Id: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrDugsYS2VyldxPirU9CWmSiCe
 PemuvwW721kUIHRo9hIsYjJZ8qoLgXFIUw9WNpscqXzlStrVhgSJxmhLOPKobmG+823PsaOcvV
 VdLIex+frtM3NGzH9N7TvP8g92DhzAAAA
X-Change-ID: 20261203-reset-timer-imx-ab4a986d6ccf
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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

This series migrates the i.MX timer devices (EPIT and GPT) from the
deprecated device_class_set_legacy_reset() interface to the three-phase
Resettable interface, implementing the hold phase.

In both devices, software-triggered resets via the control register
(CR.SWR) preserve specific control bits and continue to use their
internal soft-reset path, while hardware device reset is wired to
ResettableClass::phases.hold.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (2):
      hw/timer/imx_epit: Migrate from legacy_reset to Resettable
      hw/timer/imx_gpt: Migrate from legacy_reset to Resettable

 hw/timer/imx_epit.c | 7 ++++---
 hw/timer/imx_gpt.c  | 7 ++++---
 2 files changed, 8 insertions(+), 6 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-timer-imx-ab4a986d6ccf

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


