Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7A3606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G2/9pi5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVG6DyVF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar1r-0000g1-MO; Tue, 08 Dec 2026 03:58:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1Z-0000an-0S
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1W-0007LD-69
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:12 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88Ge1q135916
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=i+pNPnpwGSV
 xOvvUYid1gFsggI7aKjZp6ugtBbqey3U=; b=G2/9pi5cFdXD+O4mn31rRuPbg4G
 OXm1BV/58J9huvdsRtWEgUPenoefR3rXk6cx29zS/ao4VlzHWWOjVCUnEYm3VXkg
 N1bWpxkbg1JszbDfJLbHlddzInPkviqutaEukxRs933k1bTUp74BCJyNH5uzdE6C
 ki6phJPqqDYz2y59FzZSZclobNT5izEOBX2KsQNEW4v7Cm9J/8oGAhtqVHku41LC
 OY7H9V2193rbUE7fLbgFZnI4EWW7mW7YB6bn6oDelNkPp5RIzFcwwBA15lel8HMM
 MEohL80A9AjU5xmz030ut7YMG21Il2HLpjdrtNycHhN6TP1dSEkYsXA4+Cw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee8904v1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:09 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30c58d35c0aso588806eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720288; x=1797325088; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i+pNPnpwGSVxOvvUYid1gFsggI7aKjZp6ugtBbqey3U=;
 b=AVG6DyVFQ0/7gxIqWRIsxnvik7a74IuSs0nB84MKolMxCgAiyuTwuJoWcN1vRBK2wx
 xkyuP8Pm93iVBbonRTFX1gdE34a+eCDAPidpFu7Vxaf+WQkIRMsk7bbeeGviybzojy9z
 TnlEnD8WblaOTHeg8IVAoJbDuMuKUDuioVhSFebCr6vDok3rAIMoLz04epnVQGq81J5Z
 15J6HmXBEfmo/8z02kqs5HEZ1r8HB7Gnjquxf/D3atFuFef9pTWWHnWQpTRY/iXaiUb2
 +BhrqX6ExK8vIf/W+sMn9kkg+vnWHE3yziPs8110aw2nF9rry8uwbaOpt3EL50imhDdJ
 cGrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720288; x=1797325088;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i+pNPnpwGSVxOvvUYid1gFsggI7aKjZp6ugtBbqey3U=;
 b=Mn+hQkUJOzsnOnvKMQc0uUmlX5b76mnZ08/B80HZmYMMeXXJ2oQJsE9AAmKtdVdFYm
 QA5ifzHIqVf3gDqyBd9bVypyJ6EVqLEmG8xyVnNPY79Rn5fT06Lwg1kizJN8PVsUMtgl
 b5Y0hpFiweNC2btI4YqIjevDZFfVzldqHzbvdDxmspli8ODFp3ha3JLCNwVX/4Hskxcq
 EBpnltr7q0aqLSTvIBcQZ3RcqaVO39qlgc3v6sfVoRV97lfMFvQIpTkiEAhmGb60E6iD
 CsBOqWjNZ1ona/s9v2AMi5gtfYUaZdZlp8nJqPyUnZ8bg+Er3BC2Kbxd7JqoiQ1D896k
 11rw==
X-Gm-Message-State: AB4q+uE6w52J2a25/lQO7ka0muFVxfGEM22ZG0sjuTe5RNQjtRXQL1Rp
 asQ25v3NY16YblDQlF0ef85aya1eQaDkeAADbpvGIO07Z85CddkBnQib2IWkApDlAW8BLsXBuUi
 y+rjC5YfYzOvvvfQfH2PNjYTKzP3hEY3uL6RM61obQRkoZihN74UU6wQK9x9b11M5lA==
X-Gm-Gg: AZFdTZcFF0i3hs4hIFpTecb2WCBlwZ+2t/dd5ywfzkSPVLdyZEn3Njnu0zEDR9cWRtA
 9uNgACjoddGtdV7Am7Q2WxrlYwPreLW0ndB4pnurb4jBD8sL/7BcL14HceKuNoILSoRQERMCyCB
 c/H7I6FWS3uOGSSUTCPKS8Y374rOr+zppADDRJ9QR7gT3tWplgydKj3XLs9rrFfu8OCtRwgAAvo
 sSiWhwuerOHQHfMQcXJTZzMIaUDxF5lHjSNXCDGhjb5U/YeloSFvEP9kIKPjb+GT9xVhVnKevV/
 aMVb3bMGLS0qddtZ3iH25OZ/JYRfXPIFwa7fQd4eEkq0uO5o+ab80nNAfjCIHG6Dw619rBnXjz3
 bnLTDKBKuPSOEwhQRyXqwaNQjb7llfXgMxUdPpuuJB5umDAhkTwhLA9wdXgaHGejwLQGz/Gh2Sk
 v6GUuV9Dhl+olzg6dI/0zqL18gRpDRUU5A1tlamwD9stLH+iXpqDvZCVFDzu6/ZRocb59XiveHA
 x1i+JnAwIxieFNeCtFN9q23oq2IfCSYAPNpRQiRw0fQZ9d2LoLBii04AtMEmVuEXA==
X-Received: by 2002:a05:7300:4f26:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-38760849819mr16745900eec.2.1796720287800; 
 Tue, 08 Dec 2026 00:58:07 -0800 (PST)
X-Received: by 2002:a05:7300:4f26:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-38760849819mr16745857eec.2.1796720286898; 
 Tue, 08 Dec 2026 00:58:06 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.58.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:58:06 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <dbarboza@ventanamicro.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH 3/7] riscv: add RPMI clock service
Date: Tue,  8 Dec 2026 14:27:40 +0530
Message-ID: <20261208085744.1072270-4-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: wOAbIu1E3eRv0qAM8B26tlYN4NoSKpoe
X-Proofpoint-ORIG-GUID: wOAbIu1E3eRv0qAM8B26tlYN4NoSKpoe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXzGpgQYMrKTV5
 64aTEsxMAdZm6VBC8pcbMb3wKu390t+cackrm7uBDfg4xs/MCwzJIt/dFevcBYLQ4195fRLeOhl
 wLUT5MI6J3IEMEe1j5Cb9DFFlSaDyJgCALY9YyXlS/Rm+fhWqIn2C8IxwHn98QaGlctC7ZpT+s3
 NGFbY/iqzmpugEv+H7z230rxudGxO743GvigxvXKSR1tIUpPPkB/EBpMHqLUS8hf0Yer0xO17/N
 MTGcRRpxK3J+x3A3U/E85YxN4gwzkQa8iw21qs3yWQqelbgR5r6Q8robJGRihGWWGRknIgaSNZZ
 KAR6EqiBg+5Aj8SPAZLsljxtCjFoHJVsJz773mpy91S4mRpVAJgHqpBkwnEBwloSeuHbTTNa7y2
 CXbUvphgWTjfa7lfK6spbqlflB2FT5Ol5ZYsgs7PcROcctXorNOl3cTDY5nr5h4u0vzyCFprcrS
 cS8aKGqeZY3JOPVVKcA==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17c6a1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=-l9hIhfpwei2CP-IdrkA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX538aZV8p256L
 qTo/mJ2gTfqmw4l+6vs2NHRybH/P5vBatYr0vXaaoMqUPqXRH5F5hRvzM7PjpNrWW1RvJC+GVnq
 pO9q8sHiJ6RBtB2tAd2Sfh0nmFUE+aM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=subrahmanya.lingappa@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the RPMI Clock service group for RISC-V virt.

The service exposes a synthetic clock topology with fixed parent/rate
data and keeps per-clock state in the RPMI device. Set-state and
set-rate requests update that virtual state so firmware can discover and
exercise RPMI clock services without tying the model to host clock
hardware.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 hw/misc/meson.build            |   1 +
 hw/misc/riscv_rpmi.c           |   4 +
 hw/misc/riscv_rpmi_clock.c     | 372 +++++++++++++++++++++++++++++++++
 hw/misc/riscv_rpmi_internal.h  |   4 +
 hw/riscv/rpmi-fdt-stub.c       |   7 +
 hw/riscv/rpmi-fdt.c            |  18 +-
 hw/riscv/server_platform_ref.c |   8 +
 hw/riscv/virt.c                |  13 +-
 include/hw/misc/riscv_rpmi.h   |   9 +
 include/hw/riscv/rpmi-fdt.h    |   4 +
 10 files changed, 437 insertions(+), 3 deletions(-)
 create mode 100644 hw/misc/riscv_rpmi_clock.c

diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 351b011b51..4df10e1d39 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -189,6 +189,7 @@ system_ss.add(when: 'CONFIG_RISCV_RPMI', if_true: [files(
   'riscv_rpmi_hsm.c',
   'riscv_rpmi_cppc.c',
   'riscv_rpmi_sysmsi.c',
+  'riscv_rpmi_clock.c',
 ), librpmi], if_false: files('riscv_rpmi-stub.c'))
 specific_ss.add(when: 'CONFIG_RISCV_RPMI',
                 if_true: [files('riscv_rpmi_syssusp.c'), librpmi])
diff --git a/hw/misc/riscv_rpmi.c b/hw/misc/riscv_rpmi.c
index 3d11360ac8..fd44beaf25 100644
--- a/hw/misc/riscv_rpmi.c
+++ b/hw/misc/riscv_rpmi.c
@@ -237,6 +237,10 @@ static const RiscvRpmiServiceOps riscv_rpmi_service_ops[] = {
         .service_group = RPMI_SRVGRP_SYSTEM_MSI,
         .add = riscv_rpmi_sysmsi_add,
         .remove = riscv_rpmi_sysmsi_remove,
+    }, {
+        .service_group = RPMI_SRVGRP_CLOCK,
+        .add = riscv_rpmi_clock_add,
+        .remove = riscv_rpmi_clock_remove,
     },
 };
 
diff --git a/hw/misc/riscv_rpmi_clock.c b/hw/misc/riscv_rpmi_clock.c
new file mode 100644
index 0000000000..338373396f
--- /dev/null
+++ b/hw/misc/riscv_rpmi_clock.c
@@ -0,0 +1,372 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * RISC-V RPMI Clock service.
+ *
+ * Copyright (c) 2026 Qualcomm Technologies, Inc.
+ * Author:
+ *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
+ */
+
+#include "qemu/osdep.h"
+#include "riscv_rpmi_internal.h"
+
+static const uint64_t riscv_rpmi_clock_rate_linear[] = {
+    0x1111111122222222ULL, 0xbbbbbbbbccccccccULL, 0x2222222222222222ULL,
+};
+
+static const uint64_t riscv_rpmi_clock_rate_discrete[] = {
+    0x1111111122222222ULL, 0x2222222233333333ULL,
+    0x3333333344444444ULL, 0x4444444455555555ULL,
+    0x5555555566666666ULL, 0x6666666677777777ULL,
+};
+
+static const struct rpmi_clock_data riscv_rpmi_clock_data[] = {
+    {
+        .name = "clock0",
+        .parent_id = -1U,
+        .transition_latency_ms = 100,
+        .rate_count = ARRAY_SIZE(riscv_rpmi_clock_rate_linear),
+        .clock_type = RPMI_CLK_TYPE_LINEAR,
+        .clock_rate_array = riscv_rpmi_clock_rate_linear,
+    }, {
+        .name = "clock1",
+        .parent_id = 0,
+        .transition_latency_ms = 100,
+        .rate_count = ARRAY_SIZE(riscv_rpmi_clock_rate_linear),
+        .clock_type = RPMI_CLK_TYPE_LINEAR,
+        .clock_rate_array = riscv_rpmi_clock_rate_linear,
+    }, {
+        .name = "clock2",
+        .parent_id = 0,
+        .transition_latency_ms = 50,
+        .rate_count = ARRAY_SIZE(riscv_rpmi_clock_rate_discrete),
+        .clock_type = RPMI_CLK_TYPE_DISCRETE,
+        .clock_rate_array = riscv_rpmi_clock_rate_discrete,
+    }, {
+        .name = "clock3",
+        .parent_id = 1,
+        .transition_latency_ms = 50,
+        .rate_count = ARRAY_SIZE(riscv_rpmi_clock_rate_discrete),
+        .clock_type = RPMI_CLK_TYPE_DISCRETE,
+        .clock_rate_array = riscv_rpmi_clock_rate_discrete,
+    }, {
+        .name = "clock4",
+        .parent_id = 1,
+        .transition_latency_ms = 100,
+        .rate_count = ARRAY_SIZE(riscv_rpmi_clock_rate_linear),
+        .clock_type = RPMI_CLK_TYPE_LINEAR,
+        .clock_rate_array = riscv_rpmi_clock_rate_linear,
+    }, {
+        .name = "clock5",
+        .parent_id = 4,
+        .transition_latency_ms = 50,
+        .rate_count = ARRAY_SIZE(riscv_rpmi_clock_rate_discrete),
+        .clock_type = RPMI_CLK_TYPE_DISCRETE,
+        .clock_rate_array = riscv_rpmi_clock_rate_discrete,
+    },
+};
+
+static const RiscvRpmiClockState riscv_rpmi_clock_reset_state[] = {
+    [0] = { RPMI_CLK_STATE_ENABLED, 0x1111111122222222ULL },
+    [1] = { RPMI_CLK_STATE_ENABLED, 0xbbbbbbbbccccccccULL },
+    [2] = { RPMI_CLK_STATE_ENABLED, 0x2222222233333333ULL },
+    [3] = { RPMI_CLK_STATE_ENABLED, 0x3333333344444444ULL },
+    [4] = { RPMI_CLK_STATE_ENABLED, 0x1111111122222222ULL },
+    [5] = { RPMI_CLK_STATE_ENABLED, 0x5555555566666666ULL },
+};
+
+static enum rpmi_error riscv_rpmi_clock_pick_discrete_rate(
+    const struct rpmi_clock_data *data, enum rpmi_clock_rate_match match,
+    uint64_t rate, uint64_t *new_rate)
+{
+    const uint64_t *rates = data->clock_rate_array;
+    uint64_t candidate = 0;
+    bool found = false;
+
+    for (uint32_t i = 0; i < data->rate_count; i++) {
+        if (match == RPMI_CLK_RATE_MATCH_ROUND_DOWN && rates[i] <= rate) {
+            candidate = rates[i];
+            found = true;
+        } else if (match == RPMI_CLK_RATE_MATCH_ROUND_UP &&
+                   rates[i] >= rate) {
+            candidate = rates[i];
+            found = true;
+            break;
+        } else if (match == RPMI_CLK_RATE_MATCH_PLATFORM) {
+            if (!found ||
+                (rates[i] > rate ? rates[i] - rate : rate - rates[i]) <
+                (candidate > rate ? candidate - rate : rate - candidate)) {
+                candidate = rates[i];
+                found = true;
+            }
+        }
+    }
+
+    if (!found) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    *new_rate = candidate;
+    return RPMI_SUCCESS;
+}
+
+static enum rpmi_error riscv_rpmi_clock_pick_linear_rate(
+    const struct rpmi_clock_data *data, enum rpmi_clock_rate_match match,
+    uint64_t rate, uint64_t *new_rate)
+{
+    const uint64_t min = data->clock_rate_array[0];
+    const uint64_t max = data->clock_rate_array[1];
+    const uint64_t step = data->clock_rate_array[2];
+    uint64_t lower;
+    uint64_t upper;
+
+    if (!step || min > max || (max - min) % step) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    if (rate < min) {
+        if (match == RPMI_CLK_RATE_MATCH_ROUND_DOWN) {
+            return RPMI_ERR_INVALID_PARAM;
+        }
+        *new_rate = min;
+        return RPMI_SUCCESS;
+    }
+    if (rate > max) {
+        if (match == RPMI_CLK_RATE_MATCH_ROUND_UP) {
+            return RPMI_ERR_INVALID_PARAM;
+        }
+        *new_rate = max;
+        return RPMI_SUCCESS;
+    }
+
+    lower = min + ((rate - min) / step) * step;
+    if (lower == rate || match == RPMI_CLK_RATE_MATCH_ROUND_DOWN) {
+        *new_rate = lower;
+        return RPMI_SUCCESS;
+    }
+
+    upper = lower + step;
+    if (match == RPMI_CLK_RATE_MATCH_ROUND_UP) {
+        *new_rate = upper;
+    } else if (rate - lower <= upper - rate) {
+        *new_rate = lower;
+    } else {
+        *new_rate = upper;
+    }
+    return RPMI_SUCCESS;
+}
+
+static enum rpmi_error riscv_rpmi_clock_pick_rate(
+    uint32_t clock_id, enum rpmi_clock_rate_match match, uint64_t rate,
+    uint64_t *new_rate)
+{
+    const struct rpmi_clock_data *data = &riscv_rpmi_clock_data[clock_id];
+
+    if (match >= RPMI_CLK_RATE_MATCH_MAX) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    if (data->clock_type == RPMI_CLK_TYPE_DISCRETE) {
+        return riscv_rpmi_clock_pick_discrete_rate(data, match, rate,
+                                                   new_rate);
+    }
+    if (data->clock_type == RPMI_CLK_TYPE_LINEAR && data->rate_count == 3) {
+        return riscv_rpmi_clock_pick_linear_rate(data, match, rate,
+                                                 new_rate);
+    }
+
+    return RPMI_ERR_INVALID_PARAM;
+}
+
+static enum rpmi_error riscv_rpmi_clock_set_state(
+    void *priv, uint32_t clock_id, enum rpmi_clock_state state)
+{
+    RiscvRpmiState *s = priv;
+
+    if (clock_id >= RISCV_RPMI_CLOCK_COUNT || !s->clock_state ||
+        state >= RPMI_CLK_STATE_MAX) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    s->clock_state[clock_id].state = state;
+    return RPMI_SUCCESS;
+}
+
+static enum rpmi_error riscv_rpmi_clock_get_state_rate(
+    void *priv, uint32_t clock_id, enum rpmi_clock_state *state,
+    uint64_t *rate)
+{
+    RiscvRpmiState *s = priv;
+
+    if (clock_id >= RISCV_RPMI_CLOCK_COUNT || !s->clock_state ||
+        (!state && !rate)) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    if (state) {
+        *state = s->clock_state[clock_id].state;
+    }
+    if (rate) {
+        *rate = s->clock_state[clock_id].rate;
+    }
+
+    return RPMI_SUCCESS;
+}
+
+static rpmi_bool_t riscv_rpmi_clock_rate_change_match(void *priv,
+                                                      uint32_t clock_id,
+                                                      uint64_t rate)
+{
+    RiscvRpmiState *s = priv;
+    uint64_t current_rate;
+
+    if (clock_id >= RISCV_RPMI_CLOCK_COUNT || !s->clock_state) {
+        return false;
+    }
+
+    current_rate = s->clock_state[clock_id].rate;
+    if (rate > current_rate && rate - current_rate > 0x100) {
+        return true;
+    }
+    if (rate < current_rate && current_rate - rate > 0x100) {
+        return true;
+    }
+
+    return false;
+}
+
+static enum rpmi_error riscv_rpmi_clock_set_rate(
+    void *priv, uint32_t clock_id, enum rpmi_clock_rate_match match,
+    uint64_t rate, uint64_t *new_rate)
+{
+    RiscvRpmiState *s = priv;
+    enum rpmi_error ret;
+
+    if (clock_id >= RISCV_RPMI_CLOCK_COUNT || !s->clock_state ||
+        !new_rate) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    if (!riscv_rpmi_clock_rate_change_match(priv, clock_id, rate)) {
+        return RPMI_ERR_ALREADY;
+    }
+
+    ret = riscv_rpmi_clock_pick_rate(clock_id, match, rate, new_rate);
+    if (ret) {
+        return ret;
+    }
+
+    s->clock_state[clock_id].rate = *new_rate;
+    return RPMI_SUCCESS;
+}
+
+static enum rpmi_error riscv_rpmi_clock_set_rate_recalc(
+    void *priv, uint32_t clock_id, uint64_t parent_rate, uint64_t *new_rate)
+{
+    RiscvRpmiState *s = priv;
+    uint32_t parent_id;
+    uint64_t old_parent_rate;
+    uint64_t low;
+    uint64_t high;
+    uint64_t rate;
+    enum rpmi_error ret;
+
+    if (clock_id >= RISCV_RPMI_CLOCK_COUNT || !s->clock_state ||
+        !parent_rate || !new_rate) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    parent_id = riscv_rpmi_clock_data[clock_id].parent_id;
+    old_parent_rate = s->clock_state[clock_id].parent_rate;
+    if (parent_id >= RISCV_RPMI_CLOCK_COUNT || !old_parent_rate) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    mulu64(&low, &high, s->clock_state[clock_id].rate, parent_rate);
+    divu128(&low, &high, old_parent_rate);
+    rate = high ? (parent_rate > old_parent_rate ? UINT64_MAX : 0) : low;
+
+    ret = riscv_rpmi_clock_pick_rate(clock_id,
+                                     RPMI_CLK_RATE_MATCH_PLATFORM,
+                                     rate, new_rate);
+    if (ret) {
+        return ret;
+    }
+
+    s->clock_state[clock_id].rate = *new_rate;
+    s->clock_state[clock_id].parent_rate = parent_rate;
+    return RPMI_SUCCESS;
+}
+
+static const struct rpmi_clock_platform_ops riscv_rpmi_clock_ops = {
+    .set_state = riscv_rpmi_clock_set_state,
+    .get_state_and_rate = riscv_rpmi_clock_get_state_rate,
+    .rate_change_match = riscv_rpmi_clock_rate_change_match,
+    .set_rate = riscv_rpmi_clock_set_rate,
+    .set_rate_recalc = riscv_rpmi_clock_set_rate_recalc,
+};
+
+static bool riscv_rpmi_clock_create(RiscvRpmiState *s,
+                                    struct rpmi_service_group **group,
+                                    Error **errp)
+{
+    s->clock_state = g_memdup2(riscv_rpmi_clock_reset_state,
+                               sizeof(riscv_rpmi_clock_reset_state));
+    for (uint32_t i = 0; i < RISCV_RPMI_CLOCK_COUNT; i++) {
+        uint32_t parent_id = riscv_rpmi_clock_data[i].parent_id;
+
+        if (parent_id < RISCV_RPMI_CLOCK_COUNT) {
+            s->clock_state[i].parent_rate = s->clock_state[parent_id].rate;
+        }
+    }
+    *group = rpmi_service_group_clock_create(
+        ARRAY_SIZE(riscv_rpmi_clock_data), riscv_rpmi_clock_data,
+        &riscv_rpmi_clock_ops, s);
+    if (!*group) {
+        g_clear_pointer(&s->clock_state, g_free);
+        error_setg(errp, "failed to create RPMI clock service group");
+        return false;
+    }
+
+    return true;
+}
+
+static void riscv_rpmi_clock_destroy(RiscvRpmiState *s)
+{
+    if (s->clock_group) {
+        rpmi_service_group_clock_destroy(s->clock_group);
+        s->clock_group = NULL;
+    }
+
+    g_clear_pointer(&s->clock_state, g_free);
+}
+
+bool riscv_rpmi_clock_add(RiscvRpmiState *s, Error **errp)
+{
+    struct rpmi_service_group *group;
+
+    if (s->clock_group) {
+        error_setg(errp, "duplicate RPMI clock service descriptor");
+        return false;
+    }
+
+    if (!riscv_rpmi_clock_create(s, &group, errp)) {
+        return false;
+    }
+
+    if (!riscv_rpmi_context_add_group(s, group, "clock", errp)) {
+        s->clock_group = group;
+        riscv_rpmi_clock_destroy(s);
+        return false;
+    }
+
+    s->clock_group = group;
+    return true;
+}
+
+void riscv_rpmi_clock_remove(RiscvRpmiState *s)
+{
+    riscv_rpmi_context_remove_group(s, s->clock_group);
+    riscv_rpmi_clock_destroy(s);
+}
diff --git a/hw/misc/riscv_rpmi_internal.h b/hw/misc/riscv_rpmi_internal.h
index 4ead6f001c..0148900b39 100644
--- a/hw/misc/riscv_rpmi_internal.h
+++ b/hw/misc/riscv_rpmi_internal.h
@@ -17,6 +17,7 @@
 
 #define RPMI_PLAT_INFO "QEMU RISC-V RPMI"
 #define RPMI_CPPC_FREQ_MHZ_TO_HZ 1000000ULL
+#define RISCV_RPMI_CLOCK_COUNT 6
 
 extern const struct rpmi_shmem_platform_ops rpmi_shmem_qemu_ops;
 bool riscv_rpmi_service_enabled(RiscvRpmiState *s,
@@ -56,4 +57,7 @@ void riscv_rpmi_sysmsi_configure(RiscvRpmiState *s,
 bool riscv_rpmi_sysmsi_add(RiscvRpmiState *s, Error **errp);
 void riscv_rpmi_sysmsi_remove(RiscvRpmiState *s);
 
+bool riscv_rpmi_clock_add(RiscvRpmiState *s, Error **errp);
+void riscv_rpmi_clock_remove(RiscvRpmiState *s);
+
 #endif
diff --git a/hw/riscv/rpmi-fdt-stub.c b/hw/riscv/rpmi-fdt-stub.c
index 1a32011677..cc4c47fa64 100644
--- a/hw/riscv/rpmi-fdt-stub.c
+++ b/hw/riscv/rpmi-fdt-stub.c
@@ -41,3 +41,10 @@ void riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(void *fdt G_GNUC_UNUSED,
 {
     g_assert_not_reached();
 }
+
+void riscv_rpmi_fdt_add_sbi_mpxy_clock(void *fdt G_GNUC_UNUSED,
+                                       uint32_t mpxy_mbox_phandle
+                                       G_GNUC_UNUSED)
+{
+    g_assert_not_reached();
+}
diff --git a/hw/riscv/rpmi-fdt.c b/hw/riscv/rpmi-fdt.c
index 1ec2147929..9ec04238d0 100644
--- a/hw/riscv/rpmi-fdt.c
+++ b/hw/riscv/rpmi-fdt.c
@@ -42,8 +42,10 @@ void riscv_rpmi_fdt_add_mbox(void *fdt,
     qemu_fdt_add_subnode(fdt, name);
     qemu_fdt_setprop_string(fdt, name, "compatible", "riscv,rpmi-shmem-mbox");
     qemu_fdt_setprop_cell(fdt, name, "riscv,slot-size", RPMI_QUEUE_SLOT_SIZE);
-    qemu_fdt_setprop_cell(fdt, name, "riscv,p2a-doorbell-sysmsi-index",
-                          RPMI_SYS_MSI_P2A_DB_INDEX);
+    if (cfg->has_p2a_doorbell_sysmsi) {
+        qemu_fdt_setprop_cell(fdt, name, "riscv,p2a-doorbell-sysmsi-index",
+                              RPMI_SYS_MSI_P2A_DB_INDEX);
+    }
     qemu_fdt_setprop_cell(fdt, name, "#mbox-cells", 1);
 
     if (cfg->p2a_req_size) {
@@ -159,3 +161,15 @@ void riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(void *fdt, uint32_t *phandle,
                            sysmsi_phandle, RPMI_SYS_MSI_SUSPEND_INDEX);
     g_free(name);
 }
+
+void riscv_rpmi_fdt_add_sbi_mpxy_clock(void *fdt,
+                                       uint32_t mpxy_mbox_phandle)
+{
+    g_autofree char *name = g_strdup("/rpmi-clk");
+
+    qemu_fdt_add_subnode(fdt, name);
+    qemu_fdt_setprop_string(fdt, name, "compatible", "riscv,rpmi-clock");
+    qemu_fdt_setprop_cell(fdt, name, "#clock-cells", 1);
+    qemu_fdt_setprop_cells(fdt, name, "mboxes", mpxy_mbox_phandle,
+                           RISCV_RPMI_SBI_MPXY_CLOCK_CHANNEL, 0x0);
+}
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index 50c0e9ccec..88b1fbb390 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -331,6 +331,13 @@ static const RiscvRpmiServiceConfig rvserver_ref_rpmi_services[] = {
         .compatible = "riscv,rpmi-cppc",
         .service_group = RPMI_SRVGRP_CPPC,
     },
+    {
+        .node_name = "clock",
+        .compatible = "riscv,rpmi-mpxy-clock",
+        .service_group = RPMI_SRVGRP_CLOCK,
+        .has_mpxy_channel = true,
+        .mpxy_channel = RISCV_RPMI_SBI_MPXY_CLOCK_CHANNEL,
+    },
     {
         .node_name = "sysmsi",
         .compatible = "riscv,rpmi-mpxy-system-msi",
@@ -402,6 +409,7 @@ static void create_fdt_rpmi(RISCVServerRefMachineState *s, uint32_t *phandle,
                                      msi_phandle, &mpxy_mbox_handle);
     riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(MACHINE(s)->fdt, phandle,
                                        msi_phandle, mpxy_mbox_handle);
+    riscv_rpmi_fdt_add_sbi_mpxy_clock(MACHINE(s)->fdt, mpxy_mbox_handle);
 
     for (uint32_t i = 0; i < ARRAY_SIZE(rvserver_ref_rpmi_services); i++) {
         riscv_rpmi_fdt_add_service_node(MACHINE(s)->fdt,
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index 9762b70db7..be48092c51 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -514,6 +514,13 @@ static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
         .compatible = "riscv,rpmi-cppc",
         .service_group = RPMI_SRVGRP_CPPC,
     },
+    {
+        .node_name = "clock",
+        .compatible = "riscv,rpmi-mpxy-clock",
+        .service_group = RPMI_SRVGRP_CLOCK,
+        .has_mpxy_channel = true,
+        .mpxy_channel = RISCV_RPMI_SBI_MPXY_CLOCK_CHANNEL,
+    },
     {
         .node_name = "sysmsi",
         .compatible = "riscv,rpmi-mpxy-system-msi",
@@ -526,7 +533,7 @@ static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
 static uint32_t virt_rpmi_service_count(RISCVVirtState *s)
 {
     return s->aia_type == VIRT_AIA_TYPE_APLIC_IMSIC ?
-           ARRAY_SIZE(virt_rpmi_services) : ARRAY_SIZE(virt_rpmi_services) - 1;
+           ARRAY_SIZE(virt_rpmi_services) : ARRAY_SIZE(virt_rpmi_services) - 2;
 }
 
 static void virt_rpmi_system_reset(void)
@@ -583,6 +590,8 @@ static void create_fdt_rpmi(RISCVVirtState *s, uint32_t *phandle,
         .a2p_req_size = VIRT_RPMI_A2P_REQ_SIZE,
         .p2a_req_size = VIRT_RPMI_P2A_REQ_SIZE,
         .doorbell_size = s->memmap[VIRT_RPMI_DOORBELL].size,
+        .has_p2a_doorbell_sysmsi =
+            s->aia_type == VIRT_AIA_TYPE_APLIC_IMSIC,
     };
 
     riscv_rpmi_fdt_add_mbox(MACHINE(s)->fdt, &cfg, phandle,
@@ -593,6 +602,8 @@ static void create_fdt_rpmi(RISCVVirtState *s, uint32_t *phandle,
                                          msi_phandle, &mpxy_mbox_handle);
         riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(MACHINE(s)->fdt, phandle,
                                            msi_phandle, mpxy_mbox_handle);
+        riscv_rpmi_fdt_add_sbi_mpxy_clock(MACHINE(s)->fdt,
+                                          mpxy_mbox_handle);
     }
 
     for (i = 0; i < virt_rpmi_service_count(s); i++) {
diff --git a/include/hw/misc/riscv_rpmi.h b/include/hw/misc/riscv_rpmi.h
index cf81133f62..c45f5833e3 100644
--- a/include/hw/misc/riscv_rpmi.h
+++ b/include/hw/misc/riscv_rpmi.h
@@ -26,6 +26,7 @@ enum rpmi_servicegroup_id {
     RPMI_SRVGRP_SYSTEM_SUSPEND = 0x0004,
     RPMI_SRVGRP_HSM = 0x0005,
     RPMI_SRVGRP_CPPC = 0x0006,
+    RPMI_SRVGRP_CLOCK = 0x0008,
 };
 #endif
 
@@ -65,6 +66,12 @@ typedef struct RiscvRpmiCppcProfile {
     uint32_t nominal_freq;
     uint32_t transition_latency;
 } RiscvRpmiCppcProfile;
+
+typedef struct RiscvRpmiClockState {
+    uint32_t state;
+    uint64_t rate;
+    uint64_t parent_rate;
+} RiscvRpmiClockState;
 typedef struct RiscvRpmiMachineOps {
     void (*system_reset)(void);
     void (*system_shutdown)(void);
@@ -133,6 +140,8 @@ struct RiscvRpmiState {
     int64_t cppc_counter_base_ns;
     struct rpmi_service_group *cppc_group;
     struct rpmi_service_group *sysmsi_group;
+    RiscvRpmiClockState *clock_state;
+    struct rpmi_service_group *clock_group;
     Notifier powerdown_notifier;
     Notifier suspend_notifier;
     bool powerdown_notifier_registered;
diff --git a/include/hw/riscv/rpmi-fdt.h b/include/hw/riscv/rpmi-fdt.h
index ba07fb77be..20ab976e03 100644
--- a/include/hw/riscv/rpmi-fdt.h
+++ b/include/hw/riscv/rpmi-fdt.h
@@ -16,6 +16,7 @@
 typedef struct RiscvRpmiServiceConfig RiscvRpmiServiceConfig;
 
 #define RISCV_RPMI_SBI_MPXY_SYSMSI_CHANNEL 0x1000
+#define RISCV_RPMI_SBI_MPXY_CLOCK_CHANNEL  0x1001
 
 typedef struct RiscvRpmiFdtMboxConfig {
     hwaddr shmem_base;
@@ -23,6 +24,7 @@ typedef struct RiscvRpmiFdtMboxConfig {
     uint32_t a2p_req_size;
     uint32_t p2a_req_size;
     uint32_t doorbell_size;
+    bool has_p2a_doorbell_sysmsi;
 } RiscvRpmiFdtMboxConfig;
 
 void riscv_rpmi_fdt_add_mbox(void *fdt,
@@ -39,5 +41,7 @@ void riscv_rpmi_fdt_add_sbi_mpxy_mbox(void *fdt, uint32_t *phandle,
 void riscv_rpmi_fdt_add_sbi_mpxy_sysmsi(void *fdt, uint32_t *phandle,
                                         uint32_t msi_phandle,
                                         uint32_t mpxy_mbox_phandle);
+void riscv_rpmi_fdt_add_sbi_mpxy_clock(void *fdt,
+                                       uint32_t mpxy_mbox_phandle);
 
 #endif
-- 
2.43.0


