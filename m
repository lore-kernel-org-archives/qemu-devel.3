Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27E6606A33E
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdpcSPCy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfoAf-0006z4-D9; Mon, 21 Dec 2026 19:56:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9j-00053G-9w
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:07 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alistair23@gmail.com>)
 id 1xfo9h-0003eJ-7q
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 19:55:07 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8f24950ad78so145558b3a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 16:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797900904; x=1798505704; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lUWP9MVal9p8BLlNXhvduRWRmt7OlIZ86jBNNnyPPsM=;
 b=IdpcSPCyHMS/iYuvTPyYMn4WFfZQtqrBS28bvTdcPIX3h4XVFUmsHNvjyb35ZQfmds
 PLdR9YgN5jDolLsmB7sa5PbTU+d5cDkjUBooa2kgD4I31XPKfXCaVPs4ZSm37MD37ckZ
 a20w+cKMVCuVBLE02IJo4DywH77AfFcFWFToon9MiGirKbnHI7aWitPfW0dNJ4JJYr78
 eZjAiuUQKIbdo8LWD2aIQx01dzl602vJF9jlV2t60uFwkg5dtPkcDKAllRBkmvVsv2C8
 CAqoXUFMnTqwC1m+1TPHiA7Hp3oTMQECAvmmypc24iJIx6tkrxXtvbau75DCWeFox1my
 rd/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797900904; x=1798505704;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lUWP9MVal9p8BLlNXhvduRWRmt7OlIZ86jBNNnyPPsM=;
 b=NbaDYEHdmhtLut5QRc7k+z1Q5zxhk+kWHh/3Qa/c62ZEFpa/prG63LxEOIG/oQhk7T
 T2lSWDcmUVlulhwV1S78xpqsdKG55+4fpLS6xgzhGQxUegC3EKV6kZyVzGtHQ6jrXoB6
 Jl8pWKhL7mc9/WE/viFWApuiEEKbOlcX3Lu64VwzoZx0u5urLxTVFJsuXVn4XgCJUAbg
 efEgRqqAYD9S0ELu8WX8OqSPghxpkqfHeLROeeEl1oXWyrXrMDmlrhPyK45aT1T12O/j
 Y0EMmDKY5OOpUvP1yyosnMQvxzeV2kKSQwYbOmKpF0L0mVaTIvrYQFzlHGBaSmfInVOs
 fpOg==
X-Gm-Message-State: AB4q+uEX8lAKd1J1OwIID0N+UKlW1esT0/SPV+/s67j6L0J0KOU84Nuj
 okTfNkQwubJ5TrwGN1EdpTWOlHePekTVtQiKrlEYLzkqrFvaEZl6up5tlnKDZf0m
X-Gm-Gg: AZFdTZflYl7JkzgX7AqyF5YKsNW0zFwG1yGejaLBuTiOMh2XDTU/e6pNwXMQ4qoW3CV
 zppuCEfp6k1hFq4WfgQTqEzSXxyZNRt/9vUsMBD/ytUwxtNmhLwFXwr4ZSSrJnxuoBR/c/kKi73
 WsOeCqWHdwKicCiEi8bgikh5HdRB254PQjbWcwLh8WAABCDwuZo2bew1BdhfkC0iotXUXo7eflm
 aNH7NsAbXxsqw0p79AgKtjmId6OIbvp7YHQko6NDXwSd95aSEM+m2/Oo6FaqLXSwQEoaKimUZhn
 KDIcSKIQUuugVG+mhnVUeLC3fERDgN035YUGexxtu40fALr8jfnrm4zcUm8K/GwmrJJdhgRwMO6
 2nnBw4AOcrde6cLFigSkaEQ5WzkhKfyl+ILiwU/dr43QlFmDymBGz8dS/onr3NWq1GNd3XOAWr3
 1460OY3TN+esoMifMcNlWTr0CZPozGIyGdLAqTjA8tBZsXcsOQaVNRG9exmJQWSdkktlMsTA5/c
 Wbw/tPSY7LDigmzUKsYpaxlUL6q4CujPwP4mMTLDcmc10wnYTkijpfJn4y6/n7AY5aHu6Qh04Ir
 4/Ab7y6FY1XGUhwyJmgav5nkcazTmAvUS5o2EWCRTD3bAaRn7HygdQv3EkJYxMLlCQW5wLmrEc4
 Zo+hfcZ+F4P8LUg==
X-Received: by 2002:a05:6a00:21ca:b0:8f2:3b31:7617 with SMTP id
 d2e1a72fcca58-8f274bc832cmr306354b3a.4.1797900903711; 
 Mon, 21 Dec 2026 16:55:03 -0800 (PST)
Received: from toolbx.alistair23.me ([159.196.41.205])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm6735806b3a.28.2026.12.21.16.55.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 16:55:03 -0800 (PST)
From: alistair23@gmail.com
X-Google-Original-From: alistair.francis@wdc.com
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>
Subject: [PULL 30/91] hw/riscv: allow machines to set 'hpm-counters' for
 riscv-iommu-sys
Date: Tue, 22 Dec 2026 10:50:21 +1000
Message-ID: <20261222005122.284896-31-alistair.francis@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=alistair23@gmail.com; helo=mail-pf1-x42c.google.com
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

From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

The riscv server soc requirements [1] dictates in rule "IOM_200" that
the IOMMU must have at least 4 event counters.  As it stands today we're
creating an iommu-sys device with RISCV_IOMMU_IOCOUNT_NUM (31) counters.

Following the design of setting just the minimal spec requirements, set
hpm-counters to 4.  We're doing that by adding a new argument in
riscv_create_iommu_sys().  In case more IOMMU parameters need to tweaked
in the device we might consider a different approach, but for now this
suffices.

The hpm-counters value used in the 'virt' board is default val from
riscv-iommu, i.e. there's no change in 'virt' board configuration with
this patch.

[1] https://docs.riscv.org/reference/server-soc/v1.0/server_soc_requirements.html

Signed-off-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Message-ID: <20261112121553.485439-2-daniel.barboza@oss.qualcomm.com>
Signed-off-by: Alistair Francis <alistair.francis@wdc.com>
---
 hw/riscv/riscv-iommu.h         | 1 +
 hw/riscv/riscv-iommu-sys.c     | 4 ++++
 hw/riscv/server_platform_ref.c | 2 ++
 hw/riscv/virt.c                | 3 ++-
 4 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/hw/riscv/riscv-iommu.h b/hw/riscv/riscv-iommu.h
index e9c520981a3e..fc5b010aa27c 100644
--- a/hw/riscv/riscv-iommu.h
+++ b/hw/riscv/riscv-iommu.h
@@ -110,6 +110,7 @@ void riscv_iommu_notify(RISCVIOMMUState *s, int vec_type);
 void riscv_iommu_fault(RISCVIOMMUState *s, struct riscv_iommu_fq_record *ev);
 DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
                                     hwaddr addr, int base_irq,
+                                    int hpm_counters,
                                     bool is_32_bit);
 
 typedef struct RISCVIOMMUContext RISCVIOMMUContext;
diff --git a/hw/riscv/riscv-iommu-sys.c b/hw/riscv/riscv-iommu-sys.c
index f849b7a7634d..cc1c2b8cae61 100644
--- a/hw/riscv/riscv-iommu-sys.c
+++ b/hw/riscv/riscv-iommu-sys.c
@@ -297,6 +297,7 @@ static void riscv_iommu_sys_init(Object *obj)
 
 DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
                                     hwaddr addr, int base_irq,
+                                    int hpm_counters,
                                     bool is_32_bit)
 {
     DeviceState *iommu_sys = qdev_new(TYPE_RISCV_IOMMU_SYS);
@@ -315,6 +316,9 @@ DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
                              is_32_bit ? 34 : 56,
                              &error_fatal);
 
+    object_property_set_int(OBJECT(iommu_sys), "hpm-counters",
+                            hpm_counters, &error_abort);
+
     sysbus_realize_and_unref(SYS_BUS_DEVICE(iommu_sys), &error_fatal);
 
     return iommu_sys;
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index 22b3149ee8e8..fb770cf6fbb7 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -67,6 +67,7 @@
 #define SYSCON_POWEROFF                        0x2
 
 #define RVSERVER_PLATFORM_BUS_NUM_IRQS         8
+#define RVSERVER_IOMMU_HPM_COUNTERS            4
 
 #define TYPE_RISCV_SERVER_REF_MACHINE MACHINE_TYPE_NAME("riscv-server-ref")
 OBJECT_DECLARE_SIMPLE_TYPE(RISCVServerRefMachineState, RISCV_SERVER_REF_MACHINE)
@@ -641,6 +642,7 @@ static void rvserver_ref_machine_init(MachineState *machine)
     }
 
     riscv_create_iommu_sys(mmio_irqchip, s->memmap[RVSERVER_IOMMU_SYS].base,
+                           RVSERVER_IOMMU_HPM_COUNTERS,
                            IOMMU_SYS_IRQ, false);
 
     s->machine_done.notify = rvserver_ref_machine_done;
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index 019a6acabd2f..f61f77bcfa55 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -954,7 +954,8 @@ static void virt_machine_init(MachineState *machine)
 
     if (virt_is_iommu_sys_enabled(s)) {
         riscv_create_iommu_sys(mmio_irqchip, s->memmap[VIRT_IOMMU_SYS].base,
-                               IOMMU_SYS_IRQ, riscv_is_32bit(&s->soc[0]));
+                               IOMMU_SYS_IRQ, RISCV_IOMMU_IOCOUNT_NUM,
+                               riscv_is_32bit(&s->soc[0]));
     }
 
     s->machine_done.notify = virt_machine_done;
-- 
2.56.1


