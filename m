Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D556606A322
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6pIeRmw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSIw-0006dt-KA; Tue, 01 Dec 2026 13:10:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIq-0006WS-Tu
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:09 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIp-0008AA-CK
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:10:08 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso7095007a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148605; x=1796753405; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dkLW+kiR2PnjKjRp3IdLaQK8FC2biNdhVvaNmR6VACA=;
 b=q6pIeRmwRVCT4gxJ85JCJMTSF/GalCX03t25fOsZdSVVSHQpoOcCULd3EzzCtPhItP
 z/r4euQwytV70yHYYZZurxw9PYt//sOPXXs4fSZ4ZwO9Vq9xj/qe2VIjCrMgF8Msox+A
 DMIh/AmFtyjJ3FgT71OJ2Wvv50DDiFqF4N6F+2yW5RxK5mkiyaWI9Zh/8U1rArDSHAW7
 Df0dL3Ph51ZPkEEah5+Dx1ha9W2yEwsxnzK5Y0fdkuZD8kfbxGjAgtXz+ak/9XtadV7q
 N4M+SrWQu+HQMcUoWtqk59EOCVQIwS3l5+tTkaLrPHBIcUw5l56C/Ritwl9oeZ3CT33L
 4hmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148605; x=1796753405;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dkLW+kiR2PnjKjRp3IdLaQK8FC2biNdhVvaNmR6VACA=;
 b=BVkqQdBU7OTPXA4gyivWlKZ6Bx+CV/8L0PFfp3JAcMcakXA6wiYMLPFj2mzyINr1D9
 AKDBunGyWwonnZ0rJtX+/dhj02khcmwDIbmK5q29WNxa5cg/2oQNL5AadkxC9KvlExlA
 d7+cqbo5ZVTfpadtO+DjGpZ+U+JVt+UiorkrevW7+48XEnv1idJmPFVjv35TlrYxUjX8
 bd1MYha69pndW0pvEHWbo4nPr4YVTPrINEQaMG8cVTdhE2d99Hr4T7NdX1t2zwO5CiBV
 bdLgYvI98yCgG3+hcy+hJ+4cPeGF4JNR3qtf633gepO4AV87BMqmZXE3um/5XMjX6H/v
 k0Yw==
X-Gm-Message-State: APuU4Z8agv8W6UTcDZnb0fbEOq3cQgXnMsH7nJ/ZuwBU1NWRGenoR2+3
 5vcbSK9tja2KNDrJpfkLSZf2My8GkSYFmVpV8zPJ5XdXQ2N8aTf7CR6y
X-Gm-Gg: AZFdTZdW+bUHiF1aPl4uGwAI9q/wWFCFZk3asDgSSOogEAUgkmayieyBTPld65iN/44
 X57hoUqdfj9IBsio3LQdD8xQ9OEirnKuqlYsum7MW+iJfevHuvzxR5VGW0sm5Z+w8letb09pcUc
 z0H9sJmFJdAbVhCixZVYXmgT4HPPgsh7xOTF2SO9UdlrAGxHR6Vu5FqgTGy0JkjfT/zhYxFn1HP
 2m/XSiA6ipvzWugpE2H9eyJJ0h003jCHR/paQMmJ5RDqQ9TpyupRyNO17Gt9IDKxU+l10LqNZk/
 MRH3MnICFnKiN2RvJifRjIJoDG//jNg2US5eApm2qu3dF3YI7yPy8dDGNIQUhN09XUeksdk47Ix
 gybGJLoSGilcfGzXhox0T92EDzVFnmYUQglwKhZzfbtht0Ht9bXEVnRgTtREbjXERvhluJ0t5f5
 jgeomS0o9Ul5u2dSLysb9cpu2aoeZzgfWF6xnksNJk9fa0rF8dghh3kw3GKS/xVLoZ5t85Iz2oh
 EZizaGn/fhiEpr8x6l2nIiHbPqRYJyxeTlrB49daDUWPKohpBuPVh7a6C2tLnaGE5dnRw/3LhOE
 zDICu4Pxy80bCHFjELNzAvDxJueprBrodKwlX78hiMu/zrxp+OzcygBa+S4XtCCc8PKoSGpGkkp
 AQLHIhxZBLfdiosqd3Jv30z6/+p63rJoeoCkpp1dPpC2K/gXQmEQR
X-Received: by 2002:a05:6a21:6b0d:b0:3fb:6e73:ce42 with SMTP id
 adf61e73a8af0-4014d56b3f9mr40882637637.74.1796148605445; 
 Tue, 01 Dec 2026 10:10:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/10] hw/dma: Convert DMA devices to Resettable interface
Date: Tue, 01 Dec 2026 18:10:02 +0000
Message-Id: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdOENgSRqxgWLfOrYxRMpxATw
 t0tsPwW762kiAKlrlgpYhGVacywZUHD048PGOFscpVrrKus4Y83EYqUfHjD8LWFrQMHvrSUo2/
 EXX7H8Naf1jm8MKT9Qtv2BzlqtjxyAAAA
X-Change-ID: 20261201-dma-resettable-d98e14bdbd78
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x534.google.com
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

Convert the remaining DMA devices in hw/dma/ away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass interface
(hold phase), moving towards removing the legacy_reset callback from
DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Note: hw/dma/xlnx_csu_dma.c is excluded from this series as it was
already submitted separately.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (10):
      hw/dma/sparc32_dma: Convert to Resettable interface
      hw/dma/xilinx_axidma: Convert to Resettable interface
      hw/dma/xlnx-zdma: Convert to Resettable interface
      hw/dma/xlnx-zynq-devcfg: Convert to Resettable interface
      hw/dma/xlnx_dpdma: Convert to Resettable interface
      hw/dma/bcm2835_dma: Convert to Resettable interface
      hw/dma/i8257: Convert to Resettable interface
      hw/dma/pl080: Convert to Resettable interface
      hw/dma/pl330: Convert to Resettable interface
      hw/dma/rc4030: Convert to Resettable interface

 hw/dma/bcm2835_dma.c      | 9 +++++----
 hw/dma/i8257.c            | 7 ++++---
 hw/dma/pl080.c            | 7 ++++---
 hw/dma/pl330.c            | 7 ++++---
 hw/dma/rc4030.c           | 7 ++++---
 hw/dma/sparc32_dma.c      | 7 ++++---
 hw/dma/xilinx_axidma.c    | 7 ++++---
 hw/dma/xlnx-zdma.c        | 7 ++++---
 hw/dma/xlnx-zynq-devcfg.c | 7 ++++---
 hw/dma/xlnx_dpdma.c       | 7 ++++---
 10 files changed, 41 insertions(+), 31 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-dma-resettable-d98e14bdbd78

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


