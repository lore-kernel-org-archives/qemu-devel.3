Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38516606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7hl8op9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SHfd/Mq8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar1p-0000f6-GO; Tue, 08 Dec 2026 03:58:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1W-0000aK-BL
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1T-00074J-Cq
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:10 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B868aT62547881
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=M4uumWYTPS7
 IgwrKtvhTdf1mlrVTd2AkXlyBVszFigE=; b=K7hl8op9wbEWQGqXedIPH2TPsv9
 11aG6t5X5wfaguOcj8YbUkqjyFDfJj/blA8b1AVRPS1vLoMNy5mIuNGFLcwRGsTf
 EvbYTKzjtQyXnqbtFbywN67sfFB+6SldVh4/3gIXeHbrVeAHSvxitCu/xwNkFonH
 RqBECsxm9NfAhuJH5hMh4fQzz82GzB7VU0VVNlrsBJj7FXhHs15wiDsZoA2JxsGH
 1nL7yVJeyl4wi9IeFfX5U9sHor/tyE+s0cmuofWaBQws4VOJgWs08yQzjkHUpNDa
 D6RgRoaIefaIXlhuiepcDeUlscD11uP+vO3nPtg3zhGiRtIlLz7Vgz4Z6Ng==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3avka-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c4e8b81eso456918eec.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720285; x=1797325085; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M4uumWYTPS7IgwrKtvhTdf1mlrVTd2AkXlyBVszFigE=;
 b=SHfd/Mq8FK1BmfoBfj03dP5bLhBj/qS6j9Yiwt6nEQwsyGx/0uJg+YjGS3d6IqsCrK
 KFuq0CS8p1iBkzI6kgf5atSmiwR8J8x3m3tuFqIRyf5cdADZjwl/hy89Bh1TtOyQYOnp
 eV/H04H9+D929+vF8D9LLw+pV0tKm2hEXM5hyWdCJNuokAvX9HulYed0TTGvp+bMmiVY
 91S8sZwihuH+qKiXHDP0u56yHWU9J6gz0aUSZATc+1pKK9w+2BArsNIjhsE0q5mQ9xrp
 oBF9XwyjN+FLeLQc8hWDLnBuoLy/e9u1IVDjpjCHXiFF8cbB0vKshaqogzrooUmnfYTD
 ZLfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720285; x=1797325085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M4uumWYTPS7IgwrKtvhTdf1mlrVTd2AkXlyBVszFigE=;
 b=R7OKJU8f4mGRg5qjR0jVq789udhJayEgpWrvF22xRQJXTmXITRBLcoRL8i+ovzIh/f
 Os5T8Qzsyth03cIW2/RYCe0AgbMaGnJsyq1A1HV9qWfiyVfGITlDLfgo5PZtEAr3nlP5
 PlyVz+cTN2gNYPpRnGIJsASunWb69Fp39x9hPo8TG2Z9yKCv6rx+JyYclfwVFgGplq6b
 ifKaN1zt1vuhLLrFf7yUcpLHr8VMVtvVQN2vbjrLRhRVvqbgbvJBT+b+ccRkzYyz9v5c
 MIUeTtL4ITJBe5ZV0RnbOtUZd6JFvjXMNEYY+5KO6BeFDURtLEh/YHmqgqaYOMdbs4wW
 B6pg==
X-Gm-Message-State: AB4q+uGowMBC4q/HoKlHzA8tuaPZAh8Sg5+m1CX2JO8201H3IpRlwrhd
 YZKncnxM1DVs/me4ogNl6MxQ34nboTc+vqbIpO+dyzaHo7pukGSAE2ce8M8/H/H0DNj2UBBOaWu
 t1NZiQ5/vQwwk5jw40qGzy0nQXRwXdZR/cnEnMzYdnnV7eodoo4XqijPxETq0UrLkPA==
X-Gm-Gg: AZFdTZeWsL35satKTfmBM/8rybq2KL01z66gMp/o+o2SrYGd4tVgF6KLPErpwbPffof
 atH05Z6taXhwQBKIarxISb/88bBK9BxNCWFD3rZeL3T05GC8zZeWbnGwueVrpvOgSmJDkmY/QbZ
 39IEFHMgNnbh7Z7ptuT3NUTNdGoz/kf01P7VIybKvpMF3fiNg8sMROnDj6xP4H3FDUR2FqOsdwX
 4lmotcj1qg1c5WhA8WnRCifJ2/6yWd5Ix8rBRrl74eipN9slHzmCfBKNhQTRAddntwTfQVX7Ism
 d7tTrg2A3wFTEKcdXCpWbHRCpLxBdck/L1TKpDWBbg18PMqeM7Err6R1yJ94LYtNM6s5BXkvIND
 KMCm06N5CPUm6SboBCsGmL8aLMmpAxO2GiR0pGRBUDFsj0UesC5slwniiQskfRHO2G6Ac5Nk4sM
 rp3BZ2CQqoqMNbxSm2ao9+3RxSTLdI09B4lY3NY7ZLeAF9X+b0iKhgx1mlErP2urr9Oy6rmfV/5
 5qQjqhlBWuzmLhTTQ9OYZbv+9cia25kfEc0zPYL0NRnROtnragXILysC0GszjC6MQ==
X-Received: by 2002:a05:693c:8808:10b0:389:9ecb:135c with SMTP id
 5a478bee46e88-3899ecb177cmr7156544eec.0.1796720284346; 
 Tue, 08 Dec 2026 00:58:04 -0800 (PST)
X-Received: by 2002:a05:693c:8808:10b0:389:9ecb:135c with SMTP id
 5a478bee46e88-3899ecb177cmr7156510eec.0.1796720283526; 
 Tue, 08 Dec 2026 00:58:03 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.58.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:58:03 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <dbarboza@ventanamicro.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH 2/7] riscv: add RPMI SysMSI service
Date: Tue,  8 Dec 2026 14:27:39 +0530
Message-ID: <20261208085744.1072270-3-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6WcIlV1y0FwJ
 LkK3wB7FdgEyOIQXZdTTFayFNHsZEI54XRZz57eaMCoplCQ4ci057p9p5JAhLAwNfdPWZWXh8yz
 73/0mx4n2Xdu5VB7AuK4q7cbexd865YxPUmBw1nBhIE+CFOXtrR4f8x0jXmWuWwaqlq3y5DiMOR
 4XKVYbVjcVemMBBdtEzuoeQd/W0WEXs0WLNdFS4Vv4FXjYAvRanNF53uvfMgMxf7SBoOD5gPzre
 OPverGK8ZFGw1mC7MiwcnM5ITkk7tj2R/1VBMmMzkjRMO/zK3hw8k4paEp4I2WlwOUagTO1RMOZ
 qoVdwHeXMhyoQ4cHQE0pfo0KGM/WDRCuoqtCEwLvC9q5eD7f45OcS3E1CNkcgBRlU1ZBxkC+nX1
 KAr2UxbSxls9G+0wgwAoOs5vVNLXIZUxijKwoOzOw30zBmCMWymh8ATiowt4gFco0QVIfdG9lZD
 Ez2wjRqyRfc0dP42aWA==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17c69d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=4AoWAeyhZj0Rw4IT4q4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Qu-UuJz8Mfgf8eGvYsfD-4u0pUXNaTEr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4VW8emTrjVdK
 I+6Z5VZcDgD5BRJEtksaRfaNCpl3ydm5bJ0HFwM92bzNkeOnFaRynb5nwrhNXdUfU4JUjoGuxrC
 EL9NLfwOYrhhgM5R8w4AhRRZgHuPxRA=
X-Proofpoint-GUID: Qu-UuJz8Mfgf8eGvYsfD-4u0pUXNaTEr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=subrahmanya.lingappa@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the RPMI System MSI service group for RISC-V virt.

The service validates guest-programmed MSI target addresses against the
S-mode IMSIC window and names the standard shutdown, reboot, suspend,
and P2A doorbell MSI slots. QEMU powerdown and suspend notifications
inject the corresponding System MSIs through librpmi after the guest
enables them.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 hw/misc/meson.build            |   1 +
 hw/misc/riscv_rpmi.c           |   7 ++
 hw/misc/riscv_rpmi_internal.h  |   5 +
 hw/misc/riscv_rpmi_sysmsi.c    | 165 +++++++++++++++++++++++++++++++++
 hw/riscv/rpmi-fdt-stub.c       |  19 ++++
 hw/riscv/rpmi-fdt.c            |  69 ++++++++++++++
 hw/riscv/server_platform_ref.c |  20 +++-
 hw/riscv/virt.c                |  31 +++++--
 include/hw/misc/riscv_rpmi.h   |  15 +++
 include/hw/riscv/rpmi-fdt.h    |   9 ++
 10 files changed, 333 insertions(+), 8 deletions(-)
 create mode 100644 hw/misc/riscv_rpmi_sysmsi.c

diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 8cc692b7c6..351b011b51 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -188,6 +188,7 @@ system_ss.add(when: 'CONFIG_RISCV_RPMI', if_true: [files(
   'riscv_rpmi_sysreset.c',
   'riscv_rpmi_hsm.c',
   'riscv_rpmi_cppc.c',
+  'riscv_rpmi_sysmsi.c',
 ), librpmi], if_false: files('riscv_rpmi-stub.c'))
 specific_ss.add(when: 'CONFIG_RISCV_RPMI',
                 if_true: [files('riscv_rpmi_syssusp.c'), librpmi])
diff --git a/hw/misc/riscv_rpmi.c b/hw/misc/riscv_rpmi.c
index b151b6d2ce..3d11360ac8 100644
--- a/hw/misc/riscv_rpmi.c
+++ b/hw/misc/riscv_rpmi.c
@@ -233,6 +233,10 @@ static const RiscvRpmiServiceOps riscv_rpmi_service_ops[] = {
         .service_group = RPMI_SRVGRP_CPPC,
         .add = riscv_rpmi_cppc_add,
         .remove = riscv_rpmi_cppc_remove,
+    }, {
+        .service_group = RPMI_SRVGRP_SYSTEM_MSI,
+        .add = riscv_rpmi_sysmsi_add,
+        .remove = riscv_rpmi_sysmsi_remove,
     },
 };
 
@@ -265,6 +269,9 @@ static void riscv_rpmi_configure_base(RiscvRpmiState *s,
     if (riscv_rpmi_service_enabled(s, RPMI_SRVGRP_CPPC)) {
         riscv_rpmi_cppc_configure(s, cfg);
     }
+    if (riscv_rpmi_service_enabled(s, RPMI_SRVGRP_SYSTEM_MSI)) {
+        riscv_rpmi_sysmsi_configure(s, cfg);
+    }
 }
 
 static void riscv_rpmi_init(Object *obj)
diff --git a/hw/misc/riscv_rpmi_internal.h b/hw/misc/riscv_rpmi_internal.h
index bab44f88ff..4ead6f001c 100644
--- a/hw/misc/riscv_rpmi_internal.h
+++ b/hw/misc/riscv_rpmi_internal.h
@@ -51,4 +51,9 @@ void riscv_rpmi_cppc_unrealize_fastchan(RiscvRpmiState *s);
 void riscv_rpmi_cppc_reset_fastchan(RiscvRpmiState *s);
 bool riscv_rpmi_validate_cppc_config(RiscvRpmiState *s, Error **errp);
 
+void riscv_rpmi_sysmsi_configure(RiscvRpmiState *s,
+                                  const RiscvRpmiConfig *cfg);
+bool riscv_rpmi_sysmsi_add(RiscvRpmiState *s, Error **errp);
+void riscv_rpmi_sysmsi_remove(RiscvRpmiState *s);
+
 #endif
diff --git a/hw/misc/riscv_rpmi_sysmsi.c b/hw/misc/riscv_rpmi_sysmsi.c
new file mode 100644
index 0000000000..a4dceefe8a
--- /dev/null
+++ b/hw/misc/riscv_rpmi_sysmsi.c
@@ -0,0 +1,165 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * RISC-V RPMI System MSI service.
+ *
+ * Copyright (c) 2026 Qualcomm Technologies, Inc.
+ * Author:
+ *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
+ */
+
+#include "qemu/osdep.h"
+#include "riscv_rpmi_internal.h"
+#include "system/runstate.h"
+
+void riscv_rpmi_sysmsi_configure(RiscvRpmiState *s,
+                                  const RiscvRpmiConfig *cfg)
+{
+    s->sysmsi_msi_base = cfg->sysmsi_msi_base;
+    s->sysmsi_msi_size = cfg->sysmsi_msi_size;
+}
+
+static rpmi_bool_t riscv_rpmi_sysmsi_validate_addr(void *priv,
+                                                     rpmi_uint64_t msi_addr)
+{
+    RiscvRpmiState *s = priv;
+
+    if (!s->sysmsi_msi_size || msi_addr & 0x3) {
+        return false;
+    }
+
+    return msi_addr >= s->sysmsi_msi_base &&
+           msi_addr < s->sysmsi_msi_base + s->sysmsi_msi_size;
+}
+
+static rpmi_bool_t riscv_rpmi_sysmsi_mmode_preferred(void *priv,
+                                                     rpmi_uint32_t msi_index)
+{
+    return false;
+}
+
+static void riscv_rpmi_sysmsi_get_name(void *priv, rpmi_uint32_t msi_index,
+                                       char *out_name,
+                                       rpmi_uint32_t out_name_sz)
+{
+    static const char * const names[RPMI_SYS_NUM_MSI] = {
+        [RPMI_SYS_MSI_SHUTDOWN_INDEX] = "shutdown",
+        [RPMI_SYS_MSI_REBOOT_INDEX] = "reboot",
+        [RPMI_SYS_MSI_SUSPEND_INDEX] = "suspend",
+        [RPMI_SYS_MSI_P2A_DB_INDEX] = "p2a-db",
+    };
+
+    if (msi_index < ARRAY_SIZE(names)) {
+        g_strlcpy(out_name, names[msi_index], out_name_sz);
+    }
+}
+
+static const struct rpmi_sysmsi_platform_ops riscv_rpmi_sysmsi_ops = {
+    .validate_msi_addr = riscv_rpmi_sysmsi_validate_addr,
+    .mmode_preferred = riscv_rpmi_sysmsi_mmode_preferred,
+    .get_name = riscv_rpmi_sysmsi_get_name,
+};
+
+static void riscv_rpmi_powerdown_notify(Notifier *notifier, void *data)
+{
+    RiscvRpmiState *s = container_of(notifier, RiscvRpmiState,
+                                     powerdown_notifier);
+
+    if (s->sysmsi_group) {
+        rpmi_service_group_sysmsi_inject(s->sysmsi_group,
+                                         RPMI_SYS_MSI_SHUTDOWN_INDEX);
+    }
+}
+
+static void riscv_rpmi_suspend_notify(Notifier *notifier, void *data)
+{
+    RiscvRpmiState *s = container_of(notifier, RiscvRpmiState,
+                                     suspend_notifier);
+
+    if (s->sysmsi_group) {
+        rpmi_service_group_sysmsi_inject(s->sysmsi_group,
+                                         RPMI_SYS_MSI_SUSPEND_INDEX);
+    }
+}
+
+static bool riscv_rpmi_sysmsi_create(RiscvRpmiState *s,
+                              struct rpmi_service_group **group,
+                              Error **errp)
+{
+    *group = rpmi_service_group_sysmsi_create(RPMI_SYS_NUM_MSI,
+                                              RPMI_SYS_MSI_P2A_DB_INDEX,
+                                              &riscv_rpmi_sysmsi_ops, s);
+    if (!*group) {
+        error_setg(errp, "failed to create RPMI sysmsi service group");
+        return false;
+    }
+
+    return true;
+}
+
+static void riscv_rpmi_sysmsi_attach(RiscvRpmiState *s,
+                              struct rpmi_service_group *group)
+{
+    s->sysmsi_group = group;
+    if (!s->powerdown_notifier_registered) {
+        s->powerdown_notifier.notify = riscv_rpmi_powerdown_notify;
+        qemu_register_powerdown_notifier(&s->powerdown_notifier);
+        s->powerdown_notifier_registered = true;
+    }
+    if (!s->suspend_notifier_registered) {
+        s->suspend_notifier.notify = riscv_rpmi_suspend_notify;
+        qemu_register_suspend_notifier(&s->suspend_notifier);
+        s->suspend_notifier_registered = true;
+    }
+}
+
+static void riscv_rpmi_sysmsi_destroy_group(struct rpmi_service_group *group)
+{
+    rpmi_service_group_sysmsi_destroy(group);
+}
+
+static void riscv_rpmi_sysmsi_destroy(RiscvRpmiState *s)
+{
+    if (s->powerdown_notifier_registered) {
+        notifier_remove(&s->powerdown_notifier);
+        s->powerdown_notifier_registered = false;
+    }
+
+    if (s->suspend_notifier_registered) {
+        notifier_remove(&s->suspend_notifier);
+        s->suspend_notifier_registered = false;
+    }
+
+    if (s->sysmsi_group) {
+        rpmi_service_group_sysmsi_destroy(s->sysmsi_group);
+        s->sysmsi_group = NULL;
+    }
+}
+
+bool riscv_rpmi_sysmsi_add(RiscvRpmiState *s, Error **errp)
+{
+    struct rpmi_service_group *group;
+
+    if (s->sysmsi_group) {
+        error_setg(errp, "duplicate RPMI sysmsi service descriptor");
+        return false;
+    }
+
+    if (!riscv_rpmi_sysmsi_create(s, &group, errp)) {
+        return false;
+    }
+
+    if (!riscv_rpmi_context_add_group(s, group, "sysmsi", errp)) {
+        riscv_rpmi_sysmsi_destroy_group(group);
+        return false;
+    }
+
+    riscv_rpmi_sysmsi_attach(s, group);
+    return true;
+}
+
+void riscv_rpmi_sysmsi_remove(RiscvRpmiState *s)
+{
+    riscv_rpmi_context_remove_group(s, s->sysmsi_group);
+    riscv_rpmi_sysmsi_destroy(s);
+}
diff --git a/hw/riscv/rpmi-fdt-stub.c b/hw/riscv/rpmi-fdt-stub.c
index 0de006bd47..1a32011677 100644
--- a/hw/riscv/rpmi-fdt-stub.c
+++ b/hw/riscv/rpmi-fdt-stub.c
@@ -22,3 +22,22 @@ void riscv_rpmi_fdt_add_service_node(void *fdt G_GNUC_UNUSED,
 {
     g_assert_not_reached();
 }
+
+void riscv_rpmi_fdt_add_sbi_mpxy_mbox(void *fdt G_GNUC_UNUSED,
+                                      uint32_t *phandle G_GNUC_UNUSED,
+                                      bool has_msi_parent G_GNUC_UNUSED,
+                                      uint32_t msi_phandle G_GNUC_UNUSED,
+                                      uint32_t *mpxy_mbox_phandle
+                                      G_GNUC_UNUSED)
+{
+    g_assert_not_reached();
+}
+
+void riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(void *fdt G_GNUC_UNUSED,
+                                        uint32_t *phandle G_GNUC_UNUSED,
+                                        uint32_t msi_phandle G_GNUC_UNUSED,
+                                        uint32_t mpxy_mbox_phandle
+                                        G_GNUC_UNUSED)
+{
+    g_assert_not_reached();
+}
diff --git a/hw/riscv/rpmi-fdt.c b/hw/riscv/rpmi-fdt.c
index 0ca1f69546..1ec2147929 100644
--- a/hw/riscv/rpmi-fdt.c
+++ b/hw/riscv/rpmi-fdt.c
@@ -42,6 +42,8 @@ void riscv_rpmi_fdt_add_mbox(void *fdt,
     qemu_fdt_add_subnode(fdt, name);
     qemu_fdt_setprop_string(fdt, name, "compatible", "riscv,rpmi-shmem-mbox");
     qemu_fdt_setprop_cell(fdt, name, "riscv,slot-size", RPMI_QUEUE_SLOT_SIZE);
+    qemu_fdt_setprop_cell(fdt, name, "riscv,p2a-doorbell-sysmsi-index",
+                          RPMI_SYS_MSI_P2A_DB_INDEX);
     qemu_fdt_setprop_cell(fdt, name, "#mbox-cells", 1);
 
     if (cfg->p2a_req_size) {
@@ -90,3 +92,70 @@ void riscv_rpmi_fdt_add_service_node(void *fdt,
                               service->mpxy_channel);
     }
 }
+
+void riscv_rpmi_fdt_add_sbi_mpxy_mbox(void *fdt, uint32_t *phandle,
+                                      bool has_msi_parent,
+                                      uint32_t msi_phandle,
+                                      uint32_t *mpxy_mbox_phandle)
+{
+    g_autofree char *name = g_strdup("/sbi-mpxy-mbox");
+    uint32_t mbox_phandle = (*phandle)++;
+
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "compatible", "riscv,sbi-mpxy-mbox");
+    qemu_fdt_setprop_cell(fdt, name, "#mbox-cells", 2);
+    if (has_msi_parent) {
+        qemu_fdt_setprop_cell(fdt, name, "msi-parent", msi_phandle);
+    }
+    qemu_fdt_setprop_cell(fdt, name, "phandle", mbox_phandle);
+    *mpxy_mbox_phandle = mbox_phandle;
+}
+
+void riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(void *fdt, uint32_t *phandle,
+                                        uint32_t msi_phandle,
+                                        uint32_t mpxy_mbox_phandle)
+{
+    char *name;
+    uint32_t sysmsi_phandle = (*phandle)++;
+
+    name = g_strdup("/rpmi-system-msi");
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "compatible", "riscv,rpmi-system-msi");
+    qemu_fdt_setprop_cells(fdt, name, "mboxes", mpxy_mbox_phandle,
+                           RISCV_RPMI_SBI_MPXY_SYSMSI_CHANNEL, 0x0);
+    qemu_fdt_setprop_cell(fdt, name, "msi-parent", msi_phandle);
+    qemu_fdt_setprop(fdt, name, "interrupt-controller", NULL, 0);
+    qemu_fdt_setprop_cell(fdt, name, "#interrupt-cells", 1);
+    qemu_fdt_setprop_cell(fdt, name, "#address-cells", 0);
+    qemu_fdt_setprop_cell(fdt, name, "phandle", sysmsi_phandle);
+    g_free(name);
+
+    name = g_strdup("/gpio-keys");
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "compatible", "gpio-keys");
+    g_free(name);
+
+    name = g_strdup("/gpio-keys/key-power");
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "label", "Poweroff Request");
+    qemu_fdt_setprop_cell(fdt, name, "linux,code", 116);
+    qemu_fdt_setprop_cells(fdt, name, "interrupts-extended",
+                           sysmsi_phandle, RPMI_SYS_MSI_SHUTDOWN_INDEX);
+    g_free(name);
+
+    name = g_strdup("/gpio-keys/key-restart");
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "label", "Restart Request");
+    qemu_fdt_setprop_cell(fdt, name, "linux,code", 0x198);
+    qemu_fdt_setprop_cells(fdt, name, "interrupts-extended",
+                           sysmsi_phandle, RPMI_SYS_MSI_REBOOT_INDEX);
+    g_free(name);
+
+    name = g_strdup("/gpio-keys/key-suspend");
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "label", "Suspend Request");
+    qemu_fdt_setprop_cell(fdt, name, "linux,code", 205);
+    qemu_fdt_setprop_cells(fdt, name, "interrupts-extended",
+                           sysmsi_phandle, RPMI_SYS_MSI_SUSPEND_INDEX);
+    g_free(name);
+}
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index d49c88f6eb..50c0e9ccec 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -331,6 +331,13 @@ static const RiscvRpmiServiceConfig rvserver_ref_rpmi_services[] = {
         .compatible = "riscv,rpmi-cppc",
         .service_group = RPMI_SRVGRP_CPPC,
     },
+    {
+        .node_name = "sysmsi",
+        .compatible = "riscv,rpmi-mpxy-system-msi",
+        .service_group = RPMI_SRVGRP_SYSTEM_MSI,
+        .has_mpxy_channel = true,
+        .mpxy_channel = RISCV_RPMI_SBI_MPXY_SYSMSI_CHANNEL,
+    },
 };
 
 static void rvserver_ref_rpmi_system_reset(void)
@@ -362,6 +369,8 @@ static RiscvRpmiConfig rvserver_ref_rpmi_config(
         .machine_ops = &rvserver_ref_rpmi_machine_ops,
         .hart_ids = hart_ids,
         .hart_count = hart_count,
+        .sysmsi_msi_base = s->memmap[RVSERVER_IMSIC_S].base,
+        .sysmsi_msi_size = s->memmap[RVSERVER_IMSIC_S].size,
         .cppc_fastchan_base = s->memmap[RVSERVER_RPMI_CPPC_FASTCHAN].base,
         .cppc_fastchan_size = s->memmap[RVSERVER_RPMI_CPPC_FASTCHAN].size,
         .cppc_perf_request_offset = 0,
@@ -373,19 +382,26 @@ static RiscvRpmiConfig rvserver_ref_rpmi_config(
     };
 }
 
-static void create_fdt_rpmi(RISCVServerRefMachineState *s, uint32_t *phandle)
+static void create_fdt_rpmi(RISCVServerRefMachineState *s, uint32_t *phandle,
+                            uint32_t msi_phandle)
 {
     uint32_t rpmi_mbox_handle;
+    uint32_t mpxy_mbox_handle;
     RiscvRpmiFdtMboxConfig cfg = {
         .shmem_base = s->memmap[RVSERVER_RPMI_SHMEM].base,
         .doorbell_base = s->memmap[RVSERVER_RPMI_DOORBELL].base,
         .a2p_req_size = RVSERVER_RPMI_A2P_REQ_SIZE,
         .p2a_req_size = RVSERVER_RPMI_P2A_REQ_SIZE,
         .doorbell_size = s->memmap[RVSERVER_RPMI_DOORBELL].size,
+        .has_p2a_doorbell_sysmsi = true,
     };
 
     riscv_rpmi_fdt_add_mbox(MACHINE(s)->fdt, &cfg, phandle,
                             &rpmi_mbox_handle);
+    riscv_rpmi_fdt_add_sbi_mpxy_mbox(MACHINE(s)->fdt, phandle, true,
+                                     msi_phandle, &mpxy_mbox_handle);
+    riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(MACHINE(s)->fdt, phandle,
+                                       msi_phandle, mpxy_mbox_handle);
 
     for (uint32_t i = 0; i < ARRAY_SIZE(rvserver_ref_rpmi_services); i++) {
         riscv_rpmi_fdt_add_service_node(MACHINE(s)->fdt,
@@ -421,7 +437,7 @@ static void finalize_fdt(RISCVServerRefMachineState *s)
 
 #ifdef CONFIG_LIBRPMI
     if (s->have_rpmi) {
-        create_fdt_rpmi(s, &phandle);
+        create_fdt_rpmi(s, &phandle, msi_pcie_phandle);
     }
 #endif
     riscv_create_fdt_syscon(ms->fdt, &phandle,
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index ba34739d7f..9762b70db7 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -514,11 +514,19 @@ static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
         .compatible = "riscv,rpmi-cppc",
         .service_group = RPMI_SRVGRP_CPPC,
     },
+    {
+        .node_name = "sysmsi",
+        .compatible = "riscv,rpmi-mpxy-system-msi",
+        .service_group = RPMI_SRVGRP_SYSTEM_MSI,
+        .has_mpxy_channel = true,
+        .mpxy_channel = RISCV_RPMI_SBI_MPXY_SYSMSI_CHANNEL,
+    },
 };
 
-static uint32_t virt_rpmi_service_count(void)
+static uint32_t virt_rpmi_service_count(RISCVVirtState *s)
 {
-    return ARRAY_SIZE(virt_rpmi_services);
+    return s->aia_type == VIRT_AIA_TYPE_APLIC_IMSIC ?
+           ARRAY_SIZE(virt_rpmi_services) : ARRAY_SIZE(virt_rpmi_services) - 1;
 }
 
 static void virt_rpmi_system_reset(void)
@@ -550,6 +558,8 @@ static RiscvRpmiConfig virt_rpmi_config(RISCVVirtState *s,
         .machine_ops = &virt_rpmi_machine_ops,
         .hart_ids = hart_ids,
         .hart_count = hart_count,
+        .sysmsi_msi_base = s->memmap[VIRT_IMSIC_S].base,
+        .sysmsi_msi_size = s->memmap[VIRT_IMSIC_S].size,
         .cppc_fastchan_base = s->memmap[VIRT_RPMI_CPPC_FASTCHAN].base,
         .cppc_fastchan_size = s->memmap[VIRT_RPMI_CPPC_FASTCHAN].size,
         .cppc_perf_request_offset = 0,
@@ -557,13 +567,15 @@ static RiscvRpmiConfig virt_rpmi_config(RISCVVirtState *s,
             VIRT_RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET,
         .cppc_profile = &virt_rpmi_cppc_profile,
         .services = virt_rpmi_services,
-        .service_count = virt_rpmi_service_count(),
+        .service_count = virt_rpmi_service_count(s),
     };
 }
 
-static void create_fdt_rpmi(RISCVVirtState *s, uint32_t *phandle)
+static void create_fdt_rpmi(RISCVVirtState *s, uint32_t *phandle,
+                            uint32_t msi_phandle)
 {
     uint32_t rpmi_mbox_handle;
+    uint32_t mpxy_mbox_handle;
     uint32_t i;
     RiscvRpmiFdtMboxConfig cfg = {
         .shmem_base = s->memmap[VIRT_RPMI_SHMEM].base,
@@ -576,7 +588,14 @@ static void create_fdt_rpmi(RISCVVirtState *s, uint32_t *phandle)
     riscv_rpmi_fdt_add_mbox(MACHINE(s)->fdt, &cfg, phandle,
                             &rpmi_mbox_handle);
 
-    for (i = 0; i < virt_rpmi_service_count(); i++) {
+    if (s->aia_type == VIRT_AIA_TYPE_APLIC_IMSIC) {
+        riscv_rpmi_fdt_add_sbi_mpxy_mbox(MACHINE(s)->fdt, phandle, true,
+                                         msi_phandle, &mpxy_mbox_handle);
+        riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(MACHINE(s)->fdt, phandle,
+                                           msi_phandle, mpxy_mbox_handle);
+    }
+
+    for (i = 0; i < virt_rpmi_service_count(s); i++) {
         riscv_rpmi_fdt_add_service_node(MACHINE(s)->fdt,
                                         &virt_rpmi_services[i],
                                         rpmi_mbox_handle);
@@ -621,7 +640,7 @@ static void finalize_fdt(RISCVVirtState *s)
                             FINISHER_RESET, FINISHER_PASS, true,
                             !s->have_rpmi);
     if (s->have_rpmi) {
-        create_fdt_rpmi(s, &phandle);
+        create_fdt_rpmi(s, &phandle, msi_pcie_phandle);
     }
 
     create_fdt_uarts(s, irq_mmio_phandle);
diff --git a/include/hw/misc/riscv_rpmi.h b/include/hw/misc/riscv_rpmi.h
index 5bd6992e9c..cf81133f62 100644
--- a/include/hw/misc/riscv_rpmi.h
+++ b/include/hw/misc/riscv_rpmi.h
@@ -21,6 +21,7 @@
 #include "librpmi.h"
 #else
 enum rpmi_servicegroup_id {
+    RPMI_SRVGRP_SYSTEM_MSI = 0x0002,
     RPMI_SRVGRP_SYSTEM_RESET = 0x0003,
     RPMI_SRVGRP_SYSTEM_SUSPEND = 0x0004,
     RPMI_SRVGRP_HSM = 0x0005,
@@ -38,6 +39,11 @@ enum rpmi_servicegroup_id {
 #define RPMI_ALL_NUM_REGS   (RPMI_ALL_NUM_QUEUES + 1)
 #define RPMI_A2P_NUM_REGS   (RPMI_A2P_NUM_QUEUES + 1)
 
+#define RPMI_SYS_MSI_SHUTDOWN_INDEX 0
+#define RPMI_SYS_MSI_REBOOT_INDEX   1
+#define RPMI_SYS_MSI_SUSPEND_INDEX  2
+#define RPMI_SYS_MSI_P2A_DB_INDEX   3
+#define RPMI_SYS_NUM_MSI            4
 #define TYPE_RISCV_RPMI "riscv-rpmi"
 OBJECT_DECLARE_SIMPLE_TYPE(RiscvRpmiState, RISCV_RPMI)
 
@@ -80,6 +86,8 @@ typedef struct RiscvRpmiConfig {
     uint32_t p2a_req_size;
     const char *platform_info;
     const RiscvRpmiMachineOps *machine_ops;
+    hwaddr sysmsi_msi_base;
+    hwaddr sysmsi_msi_size;
     hwaddr cppc_fastchan_base;
     hwaddr cppc_fastchan_size;
     uint64_t cppc_perf_request_offset;
@@ -102,6 +110,8 @@ struct RiscvRpmiState {
     uint32_t p2a_req_size;
     char *platform_info;
     const RiscvRpmiMachineOps *machine_ops;
+    hwaddr sysmsi_msi_base;
+    hwaddr sysmsi_msi_size;
     hwaddr cppc_fastchan_base;
     hwaddr cppc_fastchan_size;
     uint64_t cppc_perf_request_offset;
@@ -122,6 +132,11 @@ struct RiscvRpmiState {
     int64_t *cppc_delivered_perf_base_ns;
     int64_t cppc_counter_base_ns;
     struct rpmi_service_group *cppc_group;
+    struct rpmi_service_group *sysmsi_group;
+    Notifier powerdown_notifier;
+    Notifier suspend_notifier;
+    bool powerdown_notifier_registered;
+    bool suspend_notifier_registered;
     Notifier wakeup_notifier;
     QEMUTimer *wakeup_timer;
     bool syssusp_resume_pending;
diff --git a/include/hw/riscv/rpmi-fdt.h b/include/hw/riscv/rpmi-fdt.h
index e74115108e..ba07fb77be 100644
--- a/include/hw/riscv/rpmi-fdt.h
+++ b/include/hw/riscv/rpmi-fdt.h
@@ -15,6 +15,8 @@
 
 typedef struct RiscvRpmiServiceConfig RiscvRpmiServiceConfig;
 
+#define RISCV_RPMI_SBI_MPXY_SYSMSI_CHANNEL 0x1000
+
 typedef struct RiscvRpmiFdtMboxConfig {
     hwaddr shmem_base;
     hwaddr doorbell_base;
@@ -30,5 +32,12 @@ void riscv_rpmi_fdt_add_mbox(void *fdt,
 void riscv_rpmi_fdt_add_service_node(void *fdt,
                                      const RiscvRpmiServiceConfig *service,
                                      uint32_t mbox_handle);
+void riscv_rpmi_fdt_add_sbi_mpxy_mbox(void *fdt, uint32_t *phandle,
+                                      bool has_msi_parent,
+                                      uint32_t msi_phandle,
+                                      uint32_t *mpxy_mbox_phandle);
+void riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(void *fdt, uint32_t *phandle,
+                                        uint32_t msi_phandle,
+                                        uint32_t mpxy_mbox_phandle);
 
 #endif
-- 
2.43.0


