Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE69E606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=KgPi57hG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXrdv-00078W-Dp; Sun, 29 Nov 2026 22:01:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXrdc-00077J-53
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:01:17 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXrdX-0002Ta-9o
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:01:05 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67921b515a7so10047968d50.2
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796007661; x=1796612461; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=FzkkzXod/+pvwAWkL0dx7+boB3af8tok5G8ldGQ+Cbo=;
 b=KgPi57hGLDti6g1DNbJ5pFo3twRCKivNmuvaAtQTXYAYOzInROkSo8/EuGeUxD4vqY
 DGJPEwknXcKrYeTYju70uefMjdxcbBJaL0kSczdclT7LaHsT5ZJ4eT+VYg2kU+7X6TO8
 180QyRNXlflTPHTVxz1rejCktxjpTszOXuI9imJY1NAWXWzvrQ0iCMKS/AcwhL4LVM/9
 Ql+AxVAikDrfF3sLqxbYiWPBjjxH/rr53xq7uHw/sbBqOsFdAzDmRMbsQeVQRrZnDnF7
 Z1dDUQj2RKbjeSBuvZm/Y0P2gT4UpAopNXIEaneN9uRD+uhWPluaX6tHwAnB9FP5vIcc
 fNcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796007661; x=1796612461;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FzkkzXod/+pvwAWkL0dx7+boB3af8tok5G8ldGQ+Cbo=;
 b=nEMyqyceUb5vmEupU5su5KMaAWys2zNU51+gNnuaK1bSbKuNGQ0n0qsfLsSNiu/LG6
 prki7jbe99GRkr3Cm5/zFXb/BLgL/gPzfKhQzqiCnWTnOtnWLziITPrf3ykH7/iTDEag
 eDkhT3/bH6r8MN8bpkHeg5y/cYwOEPsvmjK6DkDXGLRY0sj7Otfu3s092jXBWpXMyamV
 HEA8vXBu7XRgXNVVqE4a/Vr/2lDZHFtLzKMDduPgK7nDpdIT/1Sk55z51nC5+lAFeqRE
 f+UEMwVp7Bm7jNpXKQptMQxkomojeI/r5I+UsxZZYvYq+0uIWwT6Xp0HkRP4nl+na7AF
 hdmw==
X-Gm-Message-State: APuU4Z+O+C/z9J3kvGoef6e4ADmW8WfrchKyxIxQZ2r5Psg6bOjevi4J
 BVhDXFw2czVJacUvMMy7W8de3sS0fPdHOrrA8f78fkHlmzUwlc3woe178X2sPQwvcrM=
X-Gm-Gg: AZFdTZeMBI56O6NL/Axqa65JfYbvuL5cK/HNJHtRXHQdVz7QKSpQryKkAnsqrBL2cCn
 a3Pq8wsY8I6kh+rg938z7zR31t0GdpIweLnLDfUOy5dENQqckr88prmTOdM3Unx82QF8szRDfsg
 gUGPIavYEN64swaqVI4RL8aqQd43GAM2vVkKeSyZLKXvNMhZmXt/i0O9dj2Nh2WGifWQ4hhuib/
 xeZ10ey5Xylr4FflSqCS8fJ/F+RhczQboRI39daXhLNgrF2wV/NnLBbJjOUPImofEaNlnXKCteA
 QGP84JS5AHVqH9MrkQw5qwKA80WGZkgd8DdExk543WNu3aHOsEbF3bterqROwQAz0aiF3gJ09wY
 5Iz7QbAckudSgxtN/2niQcYFmCouybpUgTa6JxxpqeAEHXuy0MQbazeQT4+g04b1F/zBXAOKZqq
 XMOIiTr8IcjPteTtNTg6HJp6ZOAqpNPdDOwqAs85dd1OhriRAUukHySZWsRoVC0qnzkNhy/DKLd
 +fwy4awiXlYWP1dZ8xLdepJ8y0kStio/1TGHCnc1w0vS8XXqHiI0SEkCO9dcfjbeBb+w188K529
 ckrdNJPe1XOLNZOhTSSq5VXRGOKIdEmlF+ZCxjFp5SThPLPoBv7tXSIVZtgPAmW2P0HEWKhq88F
 LMxK71fsL
X-Received: by 2002:a05:690e:140e:b0:67d:ba3f:a9a8 with SMTP id
 956f58d0204a3-67df43cb8f1mr14531350d50.17.1796007661425; 
 Sun, 29 Nov 2026 19:01:01 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:eabe:45df:5245:bacb])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67e6aeb61d7sm4305038d50.3.2026.11.29.19.01.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:01:01 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH 0/2] Implement some missing UFS Functionality
Date: Sun, 29 Nov 2026 21:00:33 -0600
Message-Id: <20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANHmDGsC/yXM0QpAMBTG8VdZ59rKJsKrSNrs4LgY7SAl7264/
 PX9+y5gDIQMtbgg4EFMi49QiYB+Mn5ESS4adKoLpXQl94G7gU5k6Yw2uXK2tFUGsV8DfkPMm/Y
 373bGfnsP4L4fJ++HeG0AAAA=
X-Change-ID: 20261129-ufs_fixes-da2a51db8b93
To: qemu-devel@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains 2 patches to implement missing functionality in the
UFS implementation.

Patch 1 adds a qdev property to allow configuring num_lanes reported to
the guest. Linux fails to probe the UFS controller if this value doesn't 
match a corresponding value in the DT. Patch 2 adds a minimal
implementation of M-PHY FSM states that are to do with entering
hibernation. This is needed to surpress repeated error prints in Linux
while the device is in use.

Both these patches are needed to get UFS working in Linux on the
spacemit-k3 QEMU machine, which is under review [1]. UFS works in linux
on this machine after adding the 2 patches in this series, plus this
small fix to the machine to set num-lanes for the UFS controller to the
correct alue.

diff --git a/hw/ufs/spacemit_k3_ufs.c b/hw/ufs/spacemit_k3_ufs.c
index 03a631e45f..addca022bb 100644
--- a/hw/ufs/spacemit_k3_ufs.c
+++ b/hw/ufs/spacemit_k3_ufs.c
@@ -64,6 +64,7 @@ static void spacemit_k3_ufs_realize(DeviceState *dev, Error **errp)
                        K3_UFS_VENDOR_BASE + K3_UFS_VENDOR_SIZE);
     sysbus_init_mmio(sbd, &s->container);
 
+    qdev_prop_set_uint8(DEVICE(&s->ufs), "num-lanes", 2);
     sysbus_realize(ufs_sbd, errp);
     memory_region_add_subregion(&s->container, 0,
                                 sysbus_mmio_get_region(ufs_sbd, 0));

[1] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
Anirudh Srinivasan (2):
      hw/ufs: Make num rx/tx lanes reported to the guest configurable
      hw/ufs: Add minimal model for M-PHY TX/RX FSM states

 docs/system/devices/ufs.rst | 11 ++++++++---
 hw/ufs/ufs-pci.c            |  1 +
 hw/ufs/ufs-sysbus.c         |  1 +
 hw/ufs/ufs.c                | 27 ++++++++++++++++++++++-----
 hw/ufs/ufs.h                |  2 ++
 include/block/ufs.h         | 10 ++++++++++
 6 files changed, 44 insertions(+), 8 deletions(-)
---
base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
change-id: 20261129-ufs_fixes-da2a51db8b93

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


