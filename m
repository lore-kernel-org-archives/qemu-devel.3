Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF937606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i+YDAR5W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ajxHcDZt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar1s-0000gi-OV; Tue, 08 Dec 2026 03:58:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1c-0000bX-5Y
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1a-0007gH-3q
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:15 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B886wtd1745666
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=A25a1tquyEn
 sGdOZ2SyDDy9KKsKog8lfL+CEFGZryBk=; b=i+YDAR5W+K46HJruPfj9nyOWgve
 8owMkemfa0zFW/c1T+QKDx2NspZTjpsfI8u9USilzxm+Mm78yBS8WjXHbf1JHwMF
 E/Xxrw6WopR+DOnbpiTCQo0DeFpNbKFDE2UYSZGiUcpwInSi8ahCvVU26sM+ff1n
 sW3YPRM9QJORgqQ9tZjw/uRoSykaoOPH/ftNw6qhMEZ6XehN9y0TIwkgNE14rKJd
 /rhZLcEisQBsOqeXBs++qNseivs9ig1jfqtuodsn6Bb1erq339zrMnH7MTPl0AH+
 zaLx2B5gCZ7qdivyV1cJIJ5gzjRjjJZFHz6WIpmYhF0jAYyhewRDS+3ZSOA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er68a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-30c58d35c0aso588823eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720292; x=1797325092; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A25a1tquyEnsGdOZ2SyDDy9KKsKog8lfL+CEFGZryBk=;
 b=ajxHcDZtRjr6/rniMtVIx5bscXpM2nFPLChr4g3nVv3pU0/3u1cEfIKN6KiAVfdslG
 YYO544Gi6ig0FStb51wOQbyhG+6Rp88OI9/6kTwCABeDPOGtzuroRob3OCIiSOa+5Ua/
 TWw8DVqv11pZ+bcRDuh5yJxdi7DAF8yyChwjsevM70m9S9RAfyos43LX4k/7Z5itZ3ns
 8JqyMvohNXZR4rsHIo739yofYzdafzRUEjK8AQI2D6CoQqpPbDWqLVQyuI4y/D5vmYfC
 xkFlOXvyGxrJ0QCqwvQXbF827OgEKiav0Pl+1sgUS3MDKKEgMnkpcdUAiwgPTpTdestD
 iB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720292; x=1797325092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=A25a1tquyEnsGdOZ2SyDDy9KKsKog8lfL+CEFGZryBk=;
 b=heoInfRW1aoB3oAbgk5vvL9KGkQs9OtnmbnZAa6rSCmOUfMsw6qjbITfVNCrha2BtX
 nV3bplJnF9FkLoGufu8qdkbIRFPVs2tSmCjy/Hu/8+tnvdx/zbQgEaoVnNKh84cMAofe
 JMlTiPDGIOF1y3yFZw2tjklFUwkJj7+kADs1JB7xwBkQ4n4CzG/SH07Q8Q3PDY4Y+THV
 yVQhLv5B6DCXExqtxCEJkdxX6ljVkmIM3v7rL0z+suPL7elYIjXFO66kilfqOnov831+
 wo0+JTnJQfkeVJ7awKTSnO6grgOcdFXFcYJke7CZp8MppraaYM1to/zTTnBCIrU/WExU
 1V2A==
X-Gm-Message-State: AB4q+uGaxNNVa0H142WO9Td3VBel5C8N5FEKkIbhnFcDyWW10Y1vKyOX
 AdgGyE1LG01X5kktU3EKs0A0SNnoUQcJeLgzFp7EM8+fy1ubZl/tIQtYkuIyHj6Y51JD/cDsBUQ
 R5TsacXK0O4c9vX1GamsP6PuMGRvUM0zdFUWMbvC9jy/zlbpSB+6N28D5IpA1qbUPjA==
X-Gm-Gg: AZFdTZf/glgouQhpj2vdW/4fsKzZ3l5OQ4qE8rzD60JY/DUz7M1VNYr2z6vDEP8hCK5
 qOp/W18ueSZE458Ooys4g1J3nR6nwAP1OYoHG07H7Ug5K7O//O7kT9SUjlOdpHeQdhhc7Mf9QBT
 MUlD+vVnrBr6THrc4fuRdxE+LjZpIT1YsF94jUf9EAWHY4FN1gh+s7ZxxSbpL5PqH7jhP77VRn3
 1UaxObKIEvwxAlp9jcSiPTG9347TrtrqMAqjrEo75GfmMA+EU9kGqGomjcuXRNZYVDn2/60qDYz
 SdI9hFdaksfwvW0WF/xjf87ybVSyXqUXIlCGf98pSCdMCLJULIrG1K5sM+Jul7ESrFjjcJeD/0j
 9dSq86m9SVXkKjI0P4h77PTx9l3t+Fk+lRgpH1e1vSm90/+G3y5ZTXSjE9klikABM3EDxDDbdad
 5jeWjYInndWuUQwFcZxZYNojjiddKDGMakhSIkXxiAgfRjzEoBFsn1WNrOVchc8H0OFVCwF0KFc
 x6e8MjducKVnXRS3VXW76gIF6C7ueVicKwSmPASJxfTLO2mTXRzpqoRN4pEBtQzfA==
X-Received: by 2002:a05:7300:2a9c:b0:387:556f:93a6 with SMTP id
 5a478bee46e88-38760710bf2mr15530122eec.1.1796720291921; 
 Tue, 08 Dec 2026 00:58:11 -0800 (PST)
X-Received: by 2002:a05:7300:2a9c:b0:387:556f:93a6 with SMTP id
 5a478bee46e88-38760710bf2mr15530072eec.1.1796720291190; 
 Tue, 08 Dec 2026 00:58:11 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.58.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:58:10 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <dbarboza@ventanamicro.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 4/7] hw/misc: add RISC-V RPMI logging service
Date: Tue,  8 Dec 2026 14:27:41 +0530
Message-ID: <20261208085744.1072270-5-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: qy-hVJ8vV9z-bR5ADM2ynkVm0QUWfM-b
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c6a5 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=7zI0c2rJ_v--7RnB85AA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX42jkd7dewL/V
 oHkLGLmml6fvq0EdL0nuWaj2wwfUdeP9FvejwQklD9HWYrovULE2NTGvJRN827aBQY7g71Sg93K
 QhUUD6KHaQ1OH2r6j0sebmEJKvUufc4=
X-Proofpoint-ORIG-GUID: qy-hVJ8vV9z-bR5ADM2ynkVm0QUWfM-b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXzYLhSIFgHybF
 QOmT/H3BNcrVQ6F6Ukw8QjyZmg68U+C/Knn8LU2ccTJzth89JHReK4gxvFfo1F25oWiVe157eEq
 aSCiJkhC3sRLPlc7W4GuGeVTDiXlToRCfxmQ6LIwc/bk2Lf71UASCX/iF3C83uUuL4eVDHthnLs
 lxL4tBEFOKXs7nJ1QDy4DBs5ZvAUEbeM3FVdtXKGkXDfC1OjLw3i5/21K7NJ+ZGXijZRBOFcK5j
 RXSRCieNLQtMgQyaBTuWLiJ+IhtBfDgex90tNASPdNuUuBCEX5j8FYmw5sLEUX29ixhlfUBX1Iy
 mQan3r/nzKtQfScNSPf2zyY5T14o0GogntUXl3sKuer7DX7T2Rf09CuxD0i4yGYLGly9GXTrktX
 1B7L4UQnriaiKEDKEsIwU9A2Ex95FC4pRWdp6jxFYvbPcmloRVpVzIgOLlPYn0fRWsOvDjGVTnA
 U8PZKpOSyINu1vKqLtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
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

Add the RPMI Logging service group to the virt RPMI backend.

The service creates a librpmi logging group, wires it into the RPMI
context, and records the latest LOG_DATA request in device-owned state.
This lets firmware exercise the RPMI logging service while keeping the
implementation self-contained in QEMU.

Advertise the service in the virt RPMI service topology when rpmi=on.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 hw/misc/meson.build            |  1 +
 hw/misc/riscv_rpmi.c           |  4 ++
 hw/misc/riscv_rpmi_internal.h  |  3 ++
 hw/misc/riscv_rpmi_logging.c   | 86 ++++++++++++++++++++++++++++++++++
 hw/riscv/server_platform_ref.c |  5 ++
 hw/riscv/virt.c                |  5 ++
 include/hw/misc/riscv_rpmi.h   |  6 +++
 meson.build                    |  6 +--
 8 files changed, 113 insertions(+), 3 deletions(-)
 create mode 100644 hw/misc/riscv_rpmi_logging.c

diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 4df10e1d39..d7d55fdf63 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -190,6 +190,7 @@ system_ss.add(when: 'CONFIG_RISCV_RPMI', if_true: [files(
   'riscv_rpmi_cppc.c',
   'riscv_rpmi_sysmsi.c',
   'riscv_rpmi_clock.c',
+  'riscv_rpmi_logging.c',
 ), librpmi], if_false: files('riscv_rpmi-stub.c'))
 specific_ss.add(when: 'CONFIG_RISCV_RPMI',
                 if_true: [files('riscv_rpmi_syssusp.c'), librpmi])
diff --git a/hw/misc/riscv_rpmi.c b/hw/misc/riscv_rpmi.c
index fd44beaf25..2f89e4bdf7 100644
--- a/hw/misc/riscv_rpmi.c
+++ b/hw/misc/riscv_rpmi.c
@@ -241,6 +241,10 @@ static const RiscvRpmiServiceOps riscv_rpmi_service_ops[] = {
         .service_group = RPMI_SRVGRP_CLOCK,
         .add = riscv_rpmi_clock_add,
         .remove = riscv_rpmi_clock_remove,
+    }, {
+        .service_group = RPMI_SRVGRP_LOGGING,
+        .add = riscv_rpmi_logging_add,
+        .remove = riscv_rpmi_logging_remove,
     },
 };
 
diff --git a/hw/misc/riscv_rpmi_internal.h b/hw/misc/riscv_rpmi_internal.h
index 0148900b39..428eed0c4b 100644
--- a/hw/misc/riscv_rpmi_internal.h
+++ b/hw/misc/riscv_rpmi_internal.h
@@ -60,4 +60,7 @@ void riscv_rpmi_sysmsi_remove(RiscvRpmiState *s);
 bool riscv_rpmi_clock_add(RiscvRpmiState *s, Error **errp);
 void riscv_rpmi_clock_remove(RiscvRpmiState *s);
 
+bool riscv_rpmi_logging_add(RiscvRpmiState *s, Error **errp);
+void riscv_rpmi_logging_remove(RiscvRpmiState *s);
+
 #endif
diff --git a/hw/misc/riscv_rpmi_logging.c b/hw/misc/riscv_rpmi_logging.c
new file mode 100644
index 0000000000..2e76673cf7
--- /dev/null
+++ b/hw/misc/riscv_rpmi_logging.c
@@ -0,0 +1,86 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * RISC-V RPMI Logging service.
+ *
+ * Copyright (c) 2026 Qualcomm Technologies, Inc.
+ * Author:
+ *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
+ */
+
+#include "qemu/osdep.h"
+#include "riscv_rpmi_internal.h"
+
+static enum rpmi_error riscv_rpmi_logging_log_data(
+    void *priv, rpmi_uint32_t log_type, rpmi_uint32_t num_words,
+    const rpmi_uint32_t *words)
+{
+    RiscvRpmiState *s = priv;
+    size_t data_len = num_words * sizeof(*words);
+
+    if (num_words > sizeof(s->logging_data) / sizeof(*words)) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    s->logging_type = log_type;
+    s->logging_data_len = data_len;
+    memset(s->logging_data, 0, sizeof(s->logging_data));
+    if (data_len) {
+        memcpy(s->logging_data, words, data_len);
+    }
+
+    return RPMI_SUCCESS;
+}
+
+static const struct rpmi_logging_platform_ops riscv_rpmi_logging_ops = {
+    .log_data = riscv_rpmi_logging_log_data,
+};
+
+static bool riscv_rpmi_logging_create(RiscvRpmiState *s,
+                               struct rpmi_service_group **group,
+                               Error **errp)
+{
+    *group = rpmi_service_group_logging_create(&riscv_rpmi_logging_ops, s);
+    if (!*group) {
+        error_setg(errp, "failed to create RPMI logging service group");
+        return false;
+    }
+
+    return true;
+}
+
+static void riscv_rpmi_logging_destroy(RiscvRpmiState *s)
+{
+    if (s->logging_group) {
+        rpmi_service_group_logging_destroy(s->logging_group);
+        s->logging_group = NULL;
+    }
+}
+
+bool riscv_rpmi_logging_add(RiscvRpmiState *s, Error **errp)
+{
+    struct rpmi_service_group *group;
+
+    if (s->logging_group) {
+        error_setg(errp, "duplicate RPMI logging service descriptor");
+        return false;
+    }
+
+    if (!riscv_rpmi_logging_create(s, &group, errp)) {
+        return false;
+    }
+
+    s->logging_group = group;
+    if (!riscv_rpmi_context_add_group(s, group, "logging", errp)) {
+        riscv_rpmi_logging_destroy(s);
+        return false;
+    }
+
+    return true;
+}
+
+void riscv_rpmi_logging_remove(RiscvRpmiState *s)
+{
+    riscv_rpmi_context_remove_group(s, s->logging_group);
+    riscv_rpmi_logging_destroy(s);
+}
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index 88b1fbb390..d55e84ed4a 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -338,6 +338,11 @@ static const RiscvRpmiServiceConfig rvserver_ref_rpmi_services[] = {
         .has_mpxy_channel = true,
         .mpxy_channel = RISCV_RPMI_SBI_MPXY_CLOCK_CHANNEL,
     },
+    {
+        .node_name = "logging",
+        .compatible = "riscv,rpmi-logging",
+        .service_group = RPMI_SRVGRP_LOGGING,
+    },
     {
         .node_name = "sysmsi",
         .compatible = "riscv,rpmi-mpxy-system-msi",
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index be48092c51..dbf1789a5c 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -514,6 +514,11 @@ static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
         .compatible = "riscv,rpmi-cppc",
         .service_group = RPMI_SRVGRP_CPPC,
     },
+    {
+        .node_name = "logging",
+        .compatible = "riscv,rpmi-logging",
+        .service_group = RPMI_SRVGRP_LOGGING,
+    },
     {
         .node_name = "clock",
         .compatible = "riscv,rpmi-mpxy-clock",
diff --git a/include/hw/misc/riscv_rpmi.h b/include/hw/misc/riscv_rpmi.h
index c45f5833e3..f7a04fbe8c 100644
--- a/include/hw/misc/riscv_rpmi.h
+++ b/include/hw/misc/riscv_rpmi.h
@@ -27,6 +27,7 @@ enum rpmi_servicegroup_id {
     RPMI_SRVGRP_HSM = 0x0005,
     RPMI_SRVGRP_CPPC = 0x0006,
     RPMI_SRVGRP_CLOCK = 0x0008,
+    RPMI_SRVGRP_LOGGING = 0x000e,
 };
 #endif
 
@@ -45,6 +46,7 @@ enum rpmi_servicegroup_id {
 #define RPMI_SYS_MSI_SUSPEND_INDEX  2
 #define RPMI_SYS_MSI_P2A_DB_INDEX   3
 #define RPMI_SYS_NUM_MSI            4
+#define RISCV_RPMI_LOGGING_DATA_MAX 64
 #define TYPE_RISCV_RPMI "riscv-rpmi"
 OBJECT_DECLARE_SIMPLE_TYPE(RiscvRpmiState, RISCV_RPMI)
 
@@ -142,6 +144,10 @@ struct RiscvRpmiState {
     struct rpmi_service_group *sysmsi_group;
     RiscvRpmiClockState *clock_state;
     struct rpmi_service_group *clock_group;
+    struct rpmi_service_group *logging_group;
+    uint32_t logging_type;
+    uint32_t logging_data_len;
+    uint8_t logging_data[RISCV_RPMI_LOGGING_DATA_MAX];
     Notifier powerdown_notifier;
     Notifier suspend_notifier;
     bool powerdown_notifier_registered;
diff --git a/meson.build b/meson.build
index 0049a36986..b73ab9fa5d 100644
--- a/meson.build
+++ b/meson.build
@@ -2031,13 +2031,13 @@ if not get_option('librpmi').auto() or have_system
   librpmi = dependency('librpmi', required: get_option('librpmi'),
                        method: 'pkg-config')
   if librpmi.found() and not cc.has_header_symbol('librpmi.h',
-                                                  'rpmi_service_group_syssusp_create',
+                                                  'rpmi_service_group_logging_create',
                                                   dependencies: librpmi)
     librpmi = not_found
     if get_option('librpmi').enabled()
-      error('librpmi support requires the RPMI system suspend service group API')
+      error('librpmi support requires the RPMI logging service group API')
     else
-      warning('librpmi lacks the system suspend service group API, disabling')
+      warning('librpmi lacks the logging service group API, disabling')
     endif
   endif
 endif
-- 
2.43.0


