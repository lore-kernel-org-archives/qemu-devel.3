Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67245606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmZr0myr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoBD-0001th-Cz; Mon, 21 Dec 2026 19:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoB6-0001WL-PJ
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:32 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfoB4-0006vr-Sa
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:56:32 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ce1a8387e58so198946a12.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900989; x=1798505789; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kQd1crRl5FOQE88xEgJPqOt9bDf3aZUCk130jY4fJmY=;
 b=zmZr0myrPtXK1c/vHx0qQGJXu5hhY9CdkRJzgEv5rMS1qs2Fh5aNVfwstFr0GyYgm0
 kL4sxRPKfyhDOwVCWDczjC3J9SJ3hUVIezNp9Eg7zyUiy2NkkVHRjzZazD71qVYOgC0A
 ijvgETkRPtnENWcF0vD/2LS6I3d4XmMEkqACljxJPDedhTsoCMBQfLyaqmnve4oHncQR
 ySA0hxUU5w+tLc31y/pZxaEHqNmsF/cmZypn4OW4lx6vEzIxgB4Ehi4p8g5723n3MIOg
 lHpH0hg2oMBOMEvl1uOg4HRCsub+5yzreyNNxAYeAUsqKXwA/8Km3wUQP/HeZ8PEVzPO
 0dNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900989; x=1798505789;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kQd1crRl5FOQE88xEgJPqOt9bDf3aZUCk130jY4fJmY=;
 b=SSrdVmbI//sDFf6KkwwFdXWXac/lSS8+Zsr0/i1HiNZjWEzcXSnMRIfso6PlGaeecm
 61DA2yjFDJKEVHNNM4u5j566QGuVnfaBTxBY4KoHuULa5x0PDjGAEphKGkbEW1FfLjIb
 3VtmX8DpzS8tI3Om9ZxalxCskqzHov0gWNLB8Fkd9/C1+7dUvjxExmMMQTrS6RO/ipOu
 yDcCy4ZwtGiN1LmQwyW2tQTFPsPb1IImfub1ZfyG/eQA5BXkKxZdAahs8wjwG9mxeHKH
 nIWNuVGLC/A6LHYBrlXOjzxS7x2vGJzYq1eI/XNMw6ghn+8QLyNXiGeYmP0K2AAWp3MF
 DeVA==
X-Gm-Message-State: AB4q+uE7xrMvynnX9LOkVPimc+X8HxHglw2uqGZdGPMKhz5yrQElYJ/n
 IBFfjm5H4aH3Fx08XmDk4xjvVQdGcj6HZHyaVTTJOWvWGd8CiV1fYTnebRaoBw==
X-Gm-Gg: AZFdTZc0V+wREGlbRIsKA7DbiO+jTFyTVaTQtPWHn03HlMnS9B9/RTkPUOngUA9gxZn
 piXFcrL3ELFfP9t9G8Nx9z6n3y92sqAAbf1YZgNgJA8QgB49xK7WmfnBTq4FxYUkCVfkjvkGMv6
 FdssudY2vt4JPBev+biQlfzOhSHPh/y06VvyjoucLKqzGtf3+1w/rtWJd/KKIvjlpXP7i5sI5XL
 x+RUtJmBViMbPuu/MxsivELaocKkQrCaIJovws9oGDxJMt5yZdlfYqDK59Jr8Ea3LgMBgg+KLKM
 b8XopGXNToEsIm7mAKxEfLAEqhgS6E0axArgSBL0yXEPQn3LGMc+WFpB+OWf18mjnhE8d6gLsk2
 CZ6Kt41hBCVeZGJ/V3GjdKXMpyhftdGRSqoSL84cmZXBL3DGPgp05zI6j+UmnC3nnQWtA5BGuCz
 H13nit601RCsRqOmBYce5MkeaLcHea8wFwc4AV1jWFpYhmTexLOE7yKgTBTTNtO3cO6fTyQ+1ub
 iIyY141GgcAJp8qs2FSdeG9JS1f42u8aLgpu13kbyA3WcaTjQ6ZO8TzXsYQgsRDQ1TmNx48fGoZ
 dvgMfJEARrhFV4FPzVK8bHdL8obS/G3m4EiOTyRqcCiKOO//mN1HEqNYjacnAhII5Dv4
X-Received: by 2002:a17:90b:39af:b0:3bb:7669:2256 with SMTP id
 98e67ed59e1d1-3bbbb7dc1eemr370933a91.52.1797900989344; 
 Mon, 21 Dec 2026 16:56:29 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.56.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:56:28 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 62/91] hw/riscv/atlantis: Create CPU cluster for Atlantis cpus
Date: Tue, 22 Dec 2026 10:50:53 +1000
Message-ID: <20261222005122.284896-63-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=alistair23@gmail.com; helo=mail-pg1-x529.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Portia Stephens <portias@oss.tenstorrent.com>

In preparation for adding the RCPU, put the Ascalon harts in a
CPUCluster. This will allow gdb to properly handle CPUs of different
types.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
Message-ID: <20261201015436.3443-5-portias@oss.tenstorrent.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 include/hw/riscv/tt_atlantis.h |  2 ++
 hw/riscv/tt_atlantis.c         | 13 ++++++++++++-
 hw/riscv/Kconfig               |  1 +
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/include/hw/riscv/tt_atlantis.h b/include/hw/riscv/tt_atlantis.h
index 52b44504aeb6..e5fce1f6755e 100644
--- a/include/hw/riscv/tt_atlantis.h
+++ b/include/hw/riscv/tt_atlantis.h
@@ -15,6 +15,7 @@
 #include "hw/intc/riscv_imsic.h"
 #include "hw/misc/tt_atlantis_prcm.h"
 #include "hw/char/dw8250.h"
+#include "hw/cpu/cluster.h"
 #include "hw/riscv/riscv_hart.h"
 
 #define TYPE_TT_ATLANTIS_MACHINE MACHINE_TYPE_NAME("tt-atlantis")
@@ -40,6 +41,7 @@ struct TTAscalonClusterState {
     MemoryRegion memory;
 
     RISCVHartArrayState cpus;
+    CPUClusterState cluster;
     MemoryRegion bootrom;
 
     uint32_t num_harts;
diff --git a/hw/riscv/tt_atlantis.c b/hw/riscv/tt_atlantis.c
index 867d084e26a2..d632125e58ff 100644
--- a/hw/riscv/tt_atlantis.c
+++ b/hw/riscv/tt_atlantis.c
@@ -51,6 +51,8 @@ QEMU_BUILD_BUG_ON(TT_IMSIC_STRIDE != (0x1000 << TT_IMSIC_GUEST_BITS));
 #define TT_ACLINT_MTIMECMP      0x8000
 #define TT_ACLINT_TIMEBASE_FREQ 1000000000
 
+#define ASCALON_CLUSTER_ID     0
+
 static const MemMapEntry tt_atlantis_memmap[] = {
     /* Keep sorted with :'<,'>!sort -g -k 4 */
     [TT_ATL_DDR_LO] =           { 0x00000000,    0x80000000 },
@@ -552,7 +554,10 @@ static void tt_ascalon_cluster_init(Object *obj)
 {
     TTAscalonClusterState *ac = TT_ASCALON_CLUSTER(obj);
 
-    object_initialize_child(obj, "cpus", &ac->cpus, TYPE_RISCV_HART_ARRAY);
+    object_initialize_child(obj, "tt-ascalon.cluster", &ac->cluster,
+                            TYPE_CPU_CLUSTER);
+    object_initialize_child(OBJECT(&ac->cluster), "cpus", &ac->cpus,
+                            TYPE_RISCV_HART_ARRAY);
 }
 
 static void tt_ascalon_cluster_realize(DeviceState *dev, Error **errp)
@@ -590,6 +595,12 @@ static void tt_ascalon_cluster_realize(DeviceState *dev, Error **errp)
     if (!sysbus_realize(SYS_BUS_DEVICE(&ac->cpus), errp)) {
         return;
     }
+
+    qdev_prop_set_uint32(DEVICE(&ac->cluster), "cluster-id", ASCALON_CLUSTER_ID);
+    /* cluster must be realized after the hart array */
+    if (!qdev_realize(DEVICE(&ac->cluster), NULL, errp)) {
+        return;
+    }
 }
 
 static const Property tt_ascalon_cluster_props[] = {
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 807fcaaf280e..2ae4eca66c7d 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -155,6 +155,7 @@ config TENSTORRENT
     select DESIGNWARE_I2C
     select DS1338
     select TMP105
+    select CPU_CLUSTER
 
 config XIANGSHAN_KUNMINGHU
     bool
-- 
2.56.1


