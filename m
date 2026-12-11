Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1885606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=PPVJHoV9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc47O-0006SQ-FM; Fri, 11 Dec 2026 12:09:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc47K-0006LZ-OS
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:09:11 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xc47I-0004Cq-QJ
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:09:10 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b10d24345dso11282137b3.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797008947; x=1797613747; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cue/fjfBOBvZ2KBdgeEzWqCAc6bez7sb951FDTxTTec=;
 b=PPVJHoV9WMF3Swu9nJWnEAy/vpEi1fudrsPY1tJW0/KxX8rfFevHqXZoSFzKpdlXIn
 UjsDaVvNJojDE2SgIjUAD00L1T0RwmPuY4g0teGalzIP/Rwq6atwPcMQuRPmVwguOMZD
 jxu7uVTlC9NWVnPgL020BODNE+HAn9H6JYMubbEikoMVq2s4H+Gq5+pK2QLG/lNeI7vX
 5OsMAIVnimsWCqsVfK2VW7PHJxTyBOEwPkRkBU5D5JHBrQJ+hBX62SkD12nHpX3AYW+g
 XDKbvRKEu8a/jFlXyvCEon0xVYgk/U7nNaxmtJg1LGHwrhuZzDv/jgeRMiz2o2sZwocx
 cXxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008947; x=1797613747;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cue/fjfBOBvZ2KBdgeEzWqCAc6bez7sb951FDTxTTec=;
 b=H7qRsUl/I9U7w6EWpllqMEgBAfH7rmIMN7iWEjLeOFAKgOYVEjemjcr1LjOwtc1cXR
 mGtHrPFTQmEEYTjMoKwi30vOxZf1mxPkXBKEkuWDBAsbO6oOeeo6vcfbo/ft1x9QlZvt
 9ocDQ+UjH03SDrMc1xMmj5Ip7oAAPyvgMO93yVzRmsYOJLmlVKdRkdOcuodVJJt0PSFQ
 /+BDQJcgPftB5tbgirR4+d3b+uIghdEYHy6ODy6xInJKhSog3WSUrVgdvg6OFVrniTa/
 azRjzptygpvURF8BddB8pYZXy4dl8tjDkNx36fZEKvnEg6xj357NrRC1T30/5Ga19JhB
 L/2Q==
X-Gm-Message-State: AB4q+uHLHOFh2v+LgiNlIrJyWS2XwhIRSWFoC3FX7GKeghWVnozB0G48
 x/Z5aHWrrML4cEBFCYWU0nNL8f5Q6DCiRf/2gPjvAuxafr53U2ckQvamzfZicUEP7CI=
X-Gm-Gg: AZFdTZeoke/ZcI8XZtiJmVRgKDhZmnCFA6M+5WVzZz/wHaDv2isj0ODPCjQt0r6TI4C
 bxEi3bsBPI0+wp3GZBLh04j+8YBq2uQ310ZLb5O99TDvte07PNo0cIF4AUux79ejDfWBQK8VXGE
 SBWkIaNFIvIftkXTlEqDSUYbSndRHM1QDD34Px3jGLNQvyQz9d+6z7mtQZJ/JPSKWefWwkP+eDj
 eMghdx4g4bzvxyKYpxosgdyPRlZ+jhspkOsujhteed+88vO5kRbIjQb8HgA8xv8iruoPdLRf7Ue
 9K0wVKg6sids//qwueWmppcC3S7oPizxhtzPxvWewqm2es2NPJWC7amsvsO202WKIFQ7bhl+Za4
 yJtLeb/ebwgCWme9brA69HsM8z4sHYVKgz77eWEfasIrczJxNDAv3JmA4rJijqoQlyhUs6T6mU1
 T6wKLCKZ1uig8zwujJzKQZkDE008AlqKSQBrBqi0mHibfwweGbd8DNkaIjB73wwmu0NoBh3oYC+
 suscj46hwGgo/PbA2INUh4zKqtzsffI+2+OklSq/jp6FsLxRo0KsdHpZ7nJqh5Raek7W2n+mP+q
 exrCZ8KhT1mKpK8lTsZyCIkZzwMC6jCXgXXe3FtvZhxnExlBtMZTHbTEHFP0w5FhucEXlI9QE0T
 MXrWk282J
X-Received: by 2002:a05:690c:60c4:b0:8b7:5eb7:973f with SMTP id
 00721157ae682-8b75eb7988emr22172577b3.29.1797008947271; 
 Fri, 11 Dec 2026 09:09:07 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:56e6:da5d:515b:6300])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b75ebffd57sm12885477b3.38.2026.12.11.09.09.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:09:07 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Subject: [PATCH v2 0/2] Implement some missing UFS Functionality
Date: Fri, 11 Dec 2026 11:08:48 -0600
Message-Id: <20261211-ufs_fixes-v2-0-ca94b09a3f76@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACAuHGsC/22Nyw6CMBREf4XctSW0KAgr/8MQ08dFamJregvRE
 P7dFrcuT+bMzAqEwSJBX6wQcLFkvUsgDgXoSbo7MmsSg6hEw7no2DzSbbRvJGakkCdu1Fl1NST
 /FXAPkn4dfkyzeqCOeSAbk6Xow2c/W3j2/u0unFVMm6aV7VFxifXFE5URXS4HdLHU/gnDtm1fJ
 VrzTr4AAAA=
X-Change-ID: 20261129-ufs_fixes-da2a51db8b93
To: qemu-devel@nongnu.org
Cc: Jeuk Kim <jeuk20.kim@samsung.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 qemu-block@nongnu.org, mps@arvanta.net, tgamblin@baylibre.com, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Changes in v2:
- Add a check to reject num-lanes==0
- Use STALL state instead of SLEEP in phy fsm
- Link to v1: https://lore.kernel.org/qemu-devel/20261129-ufs_fixes-v1-0-cd67a74b1ae3@oss.tenstorrent.com

---
Anirudh Srinivasan (2):
      hw/ufs: Make num rx/tx lanes reported to the guest configurable
      hw/ufs: Add minimal model for M-PHY TX/RX FSM states

 docs/system/devices/ufs.rst | 11 ++++++++---
 hw/ufs/ufs-pci.c            |  1 +
 hw/ufs/ufs-sysbus.c         |  1 +
 hw/ufs/ufs.c                | 28 +++++++++++++++++++++++-----
 hw/ufs/ufs.h                |  2 ++
 include/block/ufs.h         | 10 ++++++++++
 6 files changed, 45 insertions(+), 8 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261129-ufs_fixes-da2a51db8b93

Best regards,
--  
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>


