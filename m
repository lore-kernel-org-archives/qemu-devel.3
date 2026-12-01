Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB78606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rILoYvl5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPcR-0006Hx-U2; Tue, 01 Dec 2026 10:18:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbK-0005rL-Lv
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:17:04 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPbA-0003fr-N6
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:16:58 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cdb2dfcca94so5126782a12.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138210; x=1796743010; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iSByj0uWhmxrrqdbAqFp1u8Sl0vrDmtA0EA2bZLAKrY=;
 b=rILoYvl5iD2dwKvHGaSDb7NNJenv6EyzWdohR69mRpdYNVtby8AWnLufjqow/lJXza
 jZKWS8WpAcnK+WQh74/EKgDazwEwMOHc3wlaCt7i05hyf4YL65C5EB14BjgJKNDbXb/H
 BFYSqel6ZIap94XbkXh2V5mycg06EUTGPSlZH7eMDwtB4OO+CIRSTNAcPjn3i/8H3EJB
 ua/bFz5mKiXmmXuWJ8/FvHmdg7Uqe39myYKvXFi0dpfOFa28EfpZBKbO3Q917BVUTiPN
 yqCuSKpl0PzuKSw5b2qEn8+1XiNkv4bHoRhCIcbjQ3GuZ8+QHriczCQBt+niCRME6+TY
 dpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138210; x=1796743010;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iSByj0uWhmxrrqdbAqFp1u8Sl0vrDmtA0EA2bZLAKrY=;
 b=kWK/b7yFEL3ZEbrU0+F+La4LK9s5PYAP6+mxc7s9vmEVrTvjRQQ/wPlmDF6L5ZIsDA
 FVD72e+PWy2uXgMMl+SpVegXFINkqYub58QF6eJ/I9btwW8/UrSMtaTKDRI/kBG86sJg
 w7nelKG+iYVwrlfmgEeYoMztf4MzTZvWKpv/5ouqyXQeAsPGfVofQA2xwarA6bE8+ncA
 4KRhX4/SnXruBhE83b3iXinlNAFQlEFICKb5TvEbjrHMfqUPq0/RW91fmBq2SB1oU7Fb
 7FdzB5fxRUsbNemjw8EM3OkrewpQm5GaWwZepA0tVZNAVl/V6mAN59T2mM7b8SfcLI6x
 //Xw==
X-Gm-Message-State: APuU4Z+e5LjuvBqug6/FrYrJcK1Eia49ANlaESfhztFfZTj723GIVMCY
 IF/Wzf7zPqOTZEiZVFx4kK+JVISmJdGyXhLO8Gno5jLX469zmK2K8w68
X-Gm-Gg: AZFdTZd2TEM7t+lzYGE00cZEUbBz3sEGVPIRsaE7Y/g4B56PihI1wVAd6fgjo6+Q3mS
 np7JeakXYwSFsDHhcbV39SR+TK99pDQMuNMA+vKtpmygPtI9jTcwAwkuT2iJki7Xj8/RWaY5FVs
 02MoZUa+UZ9fJxejz+S/iEECEaqTZ4cCuFIEgDATWNbclUwpiAgj+afFUDRsNsuKnCndlaa3ji0
 Z3KnXub5AMd70iLtXi7xQmrePlXRtxLPk4fQDBGWooH/D6fLWaRBZGsTQZU5mgcIKIMqJWg3fmh
 JcTUv8y2yoxSTj6NCcYefVORwAMCkrBsDDrTTFYwX36fFehND8OEnnnTyQTODCJerPP1YOHSiQx
 l3aTKRlqKOcvqCHC5mW+ty8JRwD7xu5H+0rC4RHTRuVOgKtsjoHqpsuKs6zyOnlhn4m81hnRepq
 klzROGEN6iQydktiGCpBXZQ6i92IZBFfht9RDF0Vv69xf1Z97BIAe0Icdg7hE1+RH46M+szpGZQ
 LwAXZ821sWUy3s67ynIch0VTj6Hz2gFCGM6BZvnDDE8m8utdbspkdymUjVJTPNSpv/wxxYqnuV+
 CruHOM+SpHVp9XL38tSHDpaeWxSBaa7yG8jqLFR//Sk3Dms+n97F8pMc0Vzt4+5kLGNCvhU3/g4
 YwUdd/nP7PKVkHl9Aox/oqMaoM1W4GP8=
X-Received: by 2002:a17:90b:4d10:b0:3ac:a1c7:20fd with SMTP id
 98e67ed59e1d1-3b41c7ac351mr36026682a91.4.1796138209581; 
 Tue, 01 Dec 2026 07:16:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b0f482bdsm42865699a91.14.2026.12.01.07.16.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:16:49 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/sensor: Convert I2C sensor devices to Resettable
 interface
Date: Tue, 01 Dec 2026 15:16:47 +0000
Message-Id: <20261201-sensor-resettable-v1-0-497c3be8ae80@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA2YUGvxKsVFjH/aKSWWmbQUx
 Lsbdfkt3ltIIQylvlpI8GPlORXYuqLw9OkBw1MxucZdrWusUSSdxQgUOfvxDdPFLob2houfApX
 uI4j8P5734bR+xxdC3ke0rhtvmyBjdQAAAA==
X-Change-ID: 20261201-sensor-resettable-7f7fc58e4adc
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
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

Convert the remaining I2C sensor devices in hw/sensor/ away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/sensor/dps310: Convert to Resettable interface
      hw/sensor/emc141x: Convert to Resettable interface
      hw/sensor/lsm303dlhc_mag: Convert to Resettable interface

 hw/sensor/dps310.c         | 7 ++++---
 hw/sensor/emc141x.c        | 7 ++++---
 hw/sensor/lsm303dlhc_mag.c | 8 ++++----
 3 files changed, 12 insertions(+), 10 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-sensor-resettable-7f7fc58e4adc

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


