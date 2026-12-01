Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA1C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 01:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=RgLTmiDr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYD5Z-00012m-L7; Mon, 30 Nov 2026 20:55:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD5W-00012L-Ih
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:55:22 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <portias@tenstorrent.com>)
 id 1xYD5U-0000EH-S3
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 20:55:22 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8ce9bbf3744so48123b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796090119; x=1796694919; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YmdBmY5XhbHSW5FS7AjjbtdeZmwIsGmxSUPcNN7iTWA=;
 b=RgLTmiDrhjXMU5bm0vYB292lVgjS5dL0dnotDQyl6Fctdb7mJGujEZvVNfmwcfbl/m
 aIhnx6HGXXwmp6v1rlMzPlK8Cvd8r+klfC1zTQYGzQ8ni9JAdsD8s/QVU4RGU/0cia/I
 DDuqUc/eGymko3uj9TchmXZZyoKAaGfH8XnY+rD51CToK3+TcPr7jc2aYyTWF1WXJs4G
 u3IkcHesNm/nTjax+0xf+YTYWLGm4VICTZvh6YQMDzlSz2eOAm9YBkGELemEMmpZ2xCJ
 WxIu8ad939NR8NZCxVRzjwNBKAj0ZzD/Qdwg9Z2AHupjKqTzBH49aiiBLC3Oo+E2RRII
 1wAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090119; x=1796694919;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YmdBmY5XhbHSW5FS7AjjbtdeZmwIsGmxSUPcNN7iTWA=;
 b=bRLDm2d/HLlGuYXvtHbSMpjdQAS4fL0yPkN48UBKdoaVGhA2eqjeO20fFKCDEYVORp
 27a+1wERK9uEH4TuWu0Ms1ioDuuNw4bGuXgLXW/0Ic1OIjKcmkVzTDMCIK1roeSmUkvS
 izMbrmVfQHMiR6g6Qz5N8bZIbOcMlRts6xiIMuDq+MrQwWTzXkntqvMU2hAVDm69Z42R
 DE4ZRXr7FY9ynagd1tk75DrPLSzpJNgmdSHDjgyKgllpP/jOJpJc8CSuaA8rxz+g30kU
 nEYz766oMDb32X98vKsytfUR0RX5Dsld3bREqIyM1K+8HR1YusvfslDTPnbykgRU15H8
 Z0wQ==
X-Gm-Message-State: APuU4Z9PLCbyBE3z+Klkrkx6in+jAlx5HA0UFCgyq/lumf531OOU4V2f
 /LcQiYt6sN6soMjkISrjXw6aZFqSMSFY1lDU8Q97QN7bvB+P8NcJ7u1yVSBIFCT2rhWyqAdQvJT
 Gw08IeKU=
X-Gm-Gg: AZFdTZdRx7btJPHaEMQ4TAYw7vHJx0fTp04CEJtwEaDc5yeNgmiIMJJ7we6MkX8eA+E
 Y2G/Mnok2bSLCxZ+S31xg/HFcWgXXEP12C/MhTot+qlmWnwdVgVCTzpfyPLhPSkzcBIuSykBMQk
 X5wfcqjlJPR3pKY69WDoEwHCAcJmyYeiFi0CIDEZd7pHM1asB8natOHMQRbCoKd/a3fssmZLmeI
 Y5EzdaTCLYrHQWJ6wDZtwLeCPzIw1X5MWOyezO1zElDA6D5+beRMPVJ0txW2Cn/cCWxqt6nMzkz
 XmEQeb6TN8N0SEXtX2khiY4YYU2nOsZf15BVGj/EbS5F8wUnzliFwfYBCEQhCLKVLJLi3qlPGRL
 APeAvDcHEczVs98lvDTNQ9NaqLWjsV9Ag2shKPGS4iAfi9ntvX+YlqZJ6ok5v+QBwbSBqDWwRgQ
 fOqdw+C/iDnC3t8ywDaoMNIQSGhPeFiX7jTcojwRfT+R/+mVN80QlSZvqrKkDrk7Ipo8YVxq4js
 lTOYsIlNOEJQKh9pYAu7s0WtuEmXP0Gp50nFkakLjHfq22gOoi5yP5gL/wKm5ahQ9j9+Qs8E8H/
 aKm9AMH6Gtwv6UOGowgMi1shHDVktvwR+TJsEDKBMSEFCIEQk6TRoSg0D3Oh2hjGM3Fqayv3Ofe
 y1u5NcicBAg==
X-Received: by 2002:a05:6a00:198d:b0:8a0:8822:e6b1 with SMTP id
 d2e1a72fcca58-8c87b9cf815mr54989424b3a.3.1796090119517; 
 Mon, 30 Nov 2026 17:55:19 -0800 (PST)
Received: from lima-default.local.tenstorrent.com ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87353b333sm18566573b3a.40.2026.11.30.17.55.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 17:55:19 -0800 (PST)
From: Portia Stephens <portias@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: Portia Stephens <portias@oss.tenstorrent.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-riscv@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Michael Ellerman <mpe@kernel.org>, Joel Stanley <joel@jms.id.au>
Subject: [PATCH v4 4/8] hw/riscv/atlantis: Create CPU cluster for Atlantis cpus
Date: Tue,  1 Dec 2026 11:54:31 +1000
Message-ID: <20261201015436.3443-5-portias@oss.tenstorrent.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201015436.3443-1-portias@oss.tenstorrent.com>
References: <20261201015436.3443-1-portias@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=portias@tenstorrent.com; helo=mail-pf1-x42c.google.com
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

In preparation for adding the RCPU, put the Ascalon harts in a
CPUCluster. This will allow gdb to properly handle CPUs of different
types.

Signed-off-by: Portia Stephens <portias@oss.tenstorrent.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/riscv/Kconfig               |  1 +
 hw/riscv/tt_atlantis.c         | 13 ++++++++++++-
 include/hw/riscv/tt_atlantis.h |  2 ++
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 807fcaaf28..2ae4eca66c 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -155,6 +155,7 @@ config TENSTORRENT
     select DESIGNWARE_I2C
     select DS1338
     select TMP105
+    select CPU_CLUSTER
 
 config XIANGSHAN_KUNMINGHU
     bool
diff --git a/hw/riscv/tt_atlantis.c b/hw/riscv/tt_atlantis.c
index 867d084e26..d632125e58 100644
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
diff --git a/include/hw/riscv/tt_atlantis.h b/include/hw/riscv/tt_atlantis.h
index 52b44504ae..e5fce1f675 100644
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
-- 
2.43.0


