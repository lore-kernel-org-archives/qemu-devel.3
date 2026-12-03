Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC16606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/uxqdRD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYuM9-0003iK-AF; Wed, 02 Dec 2026 19:07:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM6-0003hf-1n
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:23 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYuM4-0004uR-3Q
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:07:21 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f045b921caso79060765ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796256438; x=1796861238; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5MIUORnw8CTX+doBTZ/2JyMsyVwcAIorgOgN26SRnsI=;
 b=Y/uxqdRD+aVyK4HeIkHzXPw6Yz5qk06JsQuAOHYhR0IbzZpDwNJdUukjWk2uOvYCxw
 7fGpHQnHa0gXeKSDqpGVhSPSIbmcRV9L7ZecIpo+RdmtApLl64mcec+RCsd7+Tg6bzOk
 8LIduZXcAC4T0vDr48AUUyJX1y2JWJrmkJcW+EOqVHNlHXJnwzlyurTMsdVD33Fm8191
 QoGwjXsbBl7mYJevc6FPvR23RbgeFhvFNF+SUs9tyowpVEQ0Qso9WTTd81yMvDUVgFRS
 CVak8FRnBSRDc3fFZStLLYmH1vNNZXPcmh2vZtZm73CirlWYCZyYzlciFBLzhzTcUJmW
 uYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796256438; x=1796861238;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=5MIUORnw8CTX+doBTZ/2JyMsyVwcAIorgOgN26SRnsI=;
 b=J72cqVv5BGVnG5w44EKPqtX8YcUb1dc33ctnL2r5gTTp0DowWvtylZ6wCwMzIUA9bP
 KZVVF8GLFPvHPwDart9AGNpImwWAcmBw3v6S3X9Pvr263thUhdeTGuBJsotd0RTCFw73
 oJwkZeD4mkFrF6c76wHfkkA69MaWoaTKPhjXyrXmpJFhR20DK2WC87AFwgDbJeRATe+4
 Ktl38xTxyMhc3Ut5SR/G0haILE06hexgPNBKDs8lpGw7S66JbwALmjnCgsNbFfA2NQGn
 2Q0iiW/XS8AJgKGb3VxE+RokZQjklbjI1sRcm0xLYSxXlcvE0pLy68qabUhJdKNvSu0h
 l5mA==
X-Gm-Message-State: APuU4Z9ypIjkR7u+sJfFA23JD0CL8bzdqJPPxHmpApoOWw61UttsdEqu
 AirRiA6sMKYXiQjJQyqL/v6hre2lkC0SsdcTXZ99f4zqDOmPAd6zNt+YlsE8z2qc
X-Gm-Gg: AZFdTZfixsNONSQ9Y6Q22iEF6R5Z1xefgDq5IO5tysXIps4fPSkmOg2ArB+OR4yQ6KQ
 hjfNl7RX4jtbO7w2pqgEByiZPHmGAgcBL8mZeBvQVQ8ip4GdhFLyvxGlqf7nOhP+7xEuSfVBJPs
 ZoR65AgF6Gc/+onCLW5pAn7d1eWAOR9SbUruxDYcdybkOqpGj6/QwJvRKJryqVQ80XpmmBzAQGL
 DJFeKHq82dnzfJ4sXrkYmyCCPZJM+RTGOiOIQrHkw0O2eAVeyMfVCVUqGKHndtN14QKgKdLE1BB
 r/5F4hMXUIzr0QNePLNbzoyyV7iw3uLaKb2s7iTDVFujX7ddBihsN0Ddsj4yNaSnJpW8kLH/oik
 QscJtNtKI++VNsXMQoTjWraDxVQgmbH8heMqcPuQnEQXMpEY/uU27ksXBiN9yhwvLXeeCtaa0P3
 rT86zhPQdV3BZLj3mGhuh9OrGpmZYz/1Em26D9jsFLtq7DKNtXGQAxacxgZEctSfHLNp1TVAydj
 koL8QyA3zl584Ud66uYraUKYXXk85PIrrSmRoC7LS/TNt+xmsQU78OXY+ol+2GV9Mnv8YtxCFaz
 /zdbEe+sNolcGSh5L0GS+KpZyq4vZytPIJ7Vpdy2GCRfwjXSDeLS2StU3XFk4E9NNCFIMu8tqg9
 FfLLa3jkzlazCFANab946bfLYZ8pnq0HnnSVzEy5aBea72n6d1xMH
X-Received: by 2002:a17:90b:4c0b:b0:3b4:12a9:2e1 with SMTP id
 98e67ed59e1d1-3b41c931d36mr43679404a91.33.1796256438092; 
 Wed, 02 Dec 2026 16:07:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cff4c1asm22727840a12.15.2026.12.02.16.07.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:07:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/17] hw/net: Convert network devices to Resettable interface
Date: Thu, 03 Dec 2026 00:07:11 +0000
Message-Id: <20261203-net-resettable-1-v1-0-ede819bdf74a@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4Vcpe+6CaaFoX0U8bJJRVySVbJRC6
 bs3tZeB7zD/QoasMBqbhTJ+ajqlCtc2FJ6SHmCN1dSdusHV4YTCGYZSxL/Bjp30/hwvEvsgVG+
 fjLvO/+T1dti+/oVQ9g6t6wbqkNJtdAAAAA==
X-Change-ID: 20261202-net-resettable-1-1a3b8d9ad3ca
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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

Convert standalone network controllers in hw/net/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (17):
      hw/net/cadence_gem: Convert to Resettable interface
      hw/net/dp8393x: Convert to Resettable interface
      hw/net/fsl_etsec/etsec: Convert to Resettable interface
      hw/net/lance: Convert to Resettable interface
      hw/net/lasi_i82596: Convert to Resettable interface
      hw/net/msf2-emac: Convert to Resettable interface
      hw/net/npcm7xx_emc: Convert to Resettable interface
      hw/net/npcm_gmac: Convert to Resettable interface
      hw/net/opencores_eth: Convert to Resettable interface
      hw/net/pcnet-pci: Convert to Resettable interface
      hw/net/stellaris_enet: Convert to Resettable interface
      hw/net/sungem: Convert to Resettable interface
      hw/net/sunhme: Convert to Resettable interface
      hw/net/tulip: Convert to Resettable interface
      hw/net/vmxnet3: Convert to Resettable interface
      hw/net/xilinx_axienet: Convert to Resettable interface
      hw/net/xilinx_ethlite: Convert to Resettable interface

 hw/net/cadence_gem.c     | 7 ++++---
 hw/net/dp8393x.c         | 7 ++++---
 hw/net/fsl_etsec/etsec.c | 7 ++++---
 hw/net/lance.c           | 7 ++++---
 hw/net/lasi_i82596.c     | 7 ++++---
 hw/net/msf2-emac.c       | 7 ++++---
 hw/net/npcm7xx_emc.c     | 7 ++++---
 hw/net/npcm_gmac.c       | 7 ++++---
 hw/net/opencores_eth.c   | 7 ++++---
 hw/net/pcnet-pci.c       | 7 ++++---
 hw/net/stellaris_enet.c  | 7 ++++---
 hw/net/sungem.c          | 7 ++++---
 hw/net/sunhme.c          | 7 ++++---
 hw/net/tulip.c           | 7 ++++---
 hw/net/vmxnet3.c         | 7 ++++---
 hw/net/xilinx_axienet.c  | 7 ++++---
 hw/net/xilinx_ethlite.c  | 7 ++++---
 17 files changed, 68 insertions(+), 51 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-net-resettable-1-1a3b8d9ad3ca

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


