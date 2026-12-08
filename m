Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF3B606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JMnU1kEg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iz5xJjah
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar20-0000kg-7P; Tue, 08 Dec 2026 03:58:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1x-0000hn-9Y
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1t-0008CS-4f
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:37 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8557bh1190097
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=q5dBrKffUwG
 E+zgUZLkzP8KoOvfJXjX8M+okD6ptD/4=; b=JMnU1kEg+bOFncxOkL06l8JGTSW
 XcXRQAcuoSsizLfu+7yDEJQ3xY/tRWrx0LowxggbUMXIxItl/P+hHXgnnebnd9JG
 YWN4OFaE3jiJpqy1ZeQYVSVymPgd0VqOUjFvJFvzYggWrzU9y0zSc1GSJ+s+6oSN
 qC7uFbe8+8uUllL1kITQxjzFwoqVsaa66aJkFlr5DoCdsKNt03/a5Lp/ZA5Pxgab
 48ps2UjDiImZmBMkd0sAaqFwj2ZfDiNms4qgetJnJ5YLo2cUAX7upJNhHuJ5pTPd
 JrFznFctduie0DBxAC2Y9sDhJ3GtfNr6sSEfIXv/pfrGd4ZXWShOWMDN0xw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea8umc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30c58d35c0aso588838eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720298; x=1797325098; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q5dBrKffUwGE+zgUZLkzP8KoOvfJXjX8M+okD6ptD/4=;
 b=iz5xJjah3XTM1cQeNRogDw468WXN+I/ZE35cp2uTjke8m4149IxRvMBPxOp4vonkZP
 g0jzjS6DCnSmF6B20wwKuhPn3wWochpYWUzAYPPyhpS7zWruhOvMvQLAY6HulwrqAKtt
 G4zdtMYJDwRAArAVk3MbBVsqMJvsNbrXYVT//lqV7yuDrwYYqOHFdxIaeeEqlbziVytZ
 NSFule4zap3ocVVyJOM3yrWkTjppPcSFlBGT1/RWhdJDARlXFNvRty9HoYwYazDyBBDZ
 q4ZC0BRhyh63RHm5fMmPMQtI5nMNdOCUjXF7WDTJRor0Q72A/3LxZ2Dqy0qNXOQq+P/j
 xLUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720298; x=1797325098;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=q5dBrKffUwGE+zgUZLkzP8KoOvfJXjX8M+okD6ptD/4=;
 b=jYDGzObxmD7v28Y8N0L0I/SFjgsuSFVDrr/0k33aEVDP8TBQdun7pdd5NUnedemOXs
 Qw88q+bom3+MHZKNIpSfS4F9uod9Ll22YiZTNOuAFV6p2mOe+9WrpRjL33/h0hT3anGP
 gbKOlsQutgKIDHrfcoL6T8GTlh3OcwNkhKXQtDZXm2TEkpwAtROjyEbtumRra5hKYXKF
 4yLfNeXK+xPPIfa1LPWAqK3IpQpVwSsj1qNIEfoSlR+jWcxhhB/ZTIb+Kk/eSyD6VnvK
 t1yZCmgr9olxOMGe148ZO9jFovrYXUieOxnfx6smWj5f3jU2h4M1hcf6lZBLhPcCksw0
 Sa0g==
X-Gm-Message-State: AB4q+uHw3cf6JkjLQDI7rlPYpja6FXQQcPkCLjgqDnjOgvV3+W7mppY5
 uCSVcQt9rVVZE4VjfvcY5llSKcma8Av+9iH6DSL0Henoors46D1XlDiUsbd4tffoTo2EHXkkTUT
 guWvNY50cCU6IRkK996cADa1Hed99FBiZMmoG74ryULqV38Xusg/zYr9mfSQlEwWjrQ==
X-Gm-Gg: AZFdTZdYwHD1znRgsKeOuLWjZ8Swrk/SR4zMQ8rt4xSDCiuKwweLfhOwafWl+VJQImG
 kAHi25PgxPfhyTVqMqRqz8LjLO59EdUyQEnFzw86cbjDJqSGY9bxp9wN5aJWC6XRg42PrWYEGzR
 MBpfT/0TPAY+TMrqMJasb5E9/sMO65qaVo9NYztgJCcmKmgu77JypQqfarrzVMwVfgRbI+I+izG
 uMxUg6CUkxa5Fo5QuXGOQC2oMkI7N9sCShJyT7ke685FWQJ2ifg39Lh3kpmC6I/wVNebSB9lOs7
 i3XBSYYSDOg609k0xAhoZMEkdh9LXRIpGyUsM2e0psmBSpR2wtI/5VshnkFJ55UDivNOo5VWKEn
 oVlC8R1fadLVOtDDu6swxC2Fs55ceh15rHfsB36McE6tnEIU9LhHVFp9BNgI5Ii9uhYyaTnCbWP
 HB9Y7Y/Be2A4iHgvWhHWnMOr1hligU9CRhGjWtuHlhUrNAF1dsjQCFqwGnb7qL6mx+Bd/SkNrT7
 XY2BceeldP/ERqg/mr1Oa6zY9OlYBf8Qw45qT9H2unOmrSTaY0+9n5vBboirKIMJw==
X-Received: by 2002:a05:7300:4f26:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-38760849819mr16746359eec.2.1796720297313; 
 Tue, 08 Dec 2026 00:58:17 -0800 (PST)
X-Received: by 2002:a05:7300:4f26:b0:381:6297:8f99 with SMTP id
 5a478bee46e88-38760849819mr16746320eec.2.1796720296422; 
 Tue, 08 Dec 2026 00:58:16 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.58.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:58:16 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH 6/7] tests/qtest: add RISC-V RPMI coverage
Date: Tue,  8 Dec 2026 14:27:43 +0530
Message-ID: <20261208085744.1072270-7-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX1DQm+wonjmFk
 8JwaxxhjsvF8AUGrf6b+nqQG2RSkCzwQaIk+QG+TMOucDmNI6PqPw+M0DiDL9rfpM1Wn4zcz0GS
 iAtvmPW2pLzY7cOzhiaCm7jrFzCSxttfMi4qW+bmz9+gZYWSgtEV3V/xQvw1DyEPMfY+wzsdCXC
 G3FmwyD8r+Ol0b0niooDUQDA3EqpZkxy0axj17F1pEGSd4uXHor5YD/HcmpuQCJjMhzbtL3ke8d
 NtNGPeYBJRCMs0k6UYyG5+uFQfZ1Y6zNd3YDe7jHfL/58O7eQlhTiUb5jBmShvwhmRECgttx4nQ
 fFgvqXiwcGklxlpAe0AJwbKhRzwQ5dmEeGGVA8kl6SoO4yCmYYQKJ7wNIEhXCQB0FQM09lLxj5J
 80cGG7EQT9JculqR2gq6auPjC4tza/IIHnTZCJW00Od2Hq1fm4wrc1Pxrv2E5C6t8sv0ed+EhNd
 2/veKJFv78rBCW4zXjw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17c6aa cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=PQEHiKki8tUchJPMBEIA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2K7386WfTe2f
 kR/yuj33BNJjXbP1w0kj9Bf2VDl8phKLrBJo6ftFV9l+U7bGNTWZOroft4s2XB2Bmb73U3vchvi
 t4OOUqEgDQdn52ApJa8+eugzvg4vsc8=
X-Proofpoint-ORIG-GUID: 6JcrmJs1fgwhJe77cT390cdY7-cm7q6-
X-Proofpoint-GUID: 6JcrmJs1fgwhJe77cT390cdY7-cm7q6-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add qtest coverage for the RISC-V virt RPMI transport and supported
service groups. The tests exercise the shared-memory A2P request path,
doorbell delivery and P2A acknowledgement path for base discovery,
system reset, HSM, system suspend, SysMSI, CPPC, clock, optional
logging, negative paths and migration policy.

The test logs packet diagnostics for request/ack metadata and CPPC
fast-channel updates so qtest output can be used as command-level
validation evidence.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 tests/qtest/riscv-rpmi-test.c | 949 +++++++++++++++++++++++++++++++++-
 1 file changed, 931 insertions(+), 18 deletions(-)

diff --git a/tests/qtest/riscv-rpmi-test.c b/tests/qtest/riscv-rpmi-test.c
index d8c59078bf..91af609b5a 100644
--- a/tests/qtest/riscv-rpmi-test.c
+++ b/tests/qtest/riscv-rpmi-test.c
@@ -18,9 +18,14 @@
 #define RPMI_DOORBELL_BASE 0x10230000ULL
 #define RVSERVER_RPMI_SHMEM_BASE 0x110000ULL
 #define RVSERVER_RPMI_DOORBELL_BASE 0x140000ULL
+#define RVSERVER_RPMI_CPPC_FASTCHAN_BASE 0x130000ULL
+#define RPMI_IMSIC_S_BASE 0x28000000ULL
+#define RPMI_CPPC_FASTCHAN_BASE 0x10240000ULL
+#define RPMI_CPPC_FASTCHAN_SIZE 0x4000
+#define RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET 0x2000
 #define RPMI_SLOT_SIZE 64
 #define RPMI_VIRT_QUEUE_SIZE 0x7800
-#define RPMI_RVSERVER_QUEUE_SIZE 0x400
+#define RPMI_RVSERVER_QUEUE_SIZE 0x7800
 #define RPMI_QUEUE_DATA_SLOTS (rpmi_queue_size / RPMI_SLOT_SIZE - 2)
 
 #define RPMI_A2P_HEAD rpmi_shmem_base
@@ -28,11 +33,21 @@
 #define RPMI_A2P_SLOT0 (rpmi_shmem_base + 2 * RPMI_SLOT_SIZE)
 
 #define RPMI_SRVGRP_BASE 0x0001
+#define RPMI_SRVGRP_SYSTEM_MSI 0x0002
 #define RPMI_SRVGRP_SYSTEM_RESET 0x0003
 #define RPMI_SRVGRP_SYSTEM_SUSPEND 0x0004
 #define RPMI_SRVGRP_HSM 0x0005
+#define RPMI_SRVGRP_CPPC 0x0006
+#define RPMI_SRVGRP_CLOCK 0x0008
+#define RPMI_SRVGRP_LOGGING 0x000e
 #define RPMI_BASE_SRV_GET_PLATFORM_INFO 0x05
 #define RPMI_BASE_SRV_PROBE_SERVICE_GROUP 0x06
+#define RPMI_SYSMSI_SRV_GET_ATTRIBUTES 0x02
+#define RPMI_SYSMSI_SRV_GET_MSI_ATTRIBUTES 0x03
+#define RPMI_SYSMSI_SRV_SET_MSI_STATE 0x04
+#define RPMI_SYSMSI_SRV_GET_MSI_STATE 0x05
+#define RPMI_SYSMSI_SRV_SET_MSI_TARGET 0x06
+#define RPMI_SYSMSI_SRV_GET_MSI_TARGET 0x07
 #define RPMI_SYSRST_SRV_GET_ATTRIBUTES 0x02
 #define RPMI_SYSRST_SRV_SYSTEM_RESET 0x03
 #define RPMI_HSM_SRV_GET_HART_STATUS 0x02
@@ -44,6 +59,29 @@
 #define RPMI_HSM_SRV_HART_SUSPEND 0x08
 #define RPMI_SYSSUSP_SRV_GET_ATTRIBUTES 0x02
 #define RPMI_SYSSUSP_SRV_SYSTEM_SUSPEND 0x03
+#define RPMI_CPPC_SRV_PROBE_REG 0x02
+#define RPMI_CPPC_SRV_READ_REG 0x03
+#define RPMI_CPPC_SRV_WRITE_REG 0x04
+#define RPMI_CPPC_SRV_GET_FAST_CHANNEL_REGION 0x05
+#define RPMI_CPPC_SRV_GET_FAST_CHANNEL_OFFSET 0x06
+#define RPMI_CPPC_SRV_GET_HART_LIST 0x07
+#define RPMI_CPPC_NOMINAL_PERF 0x01
+#define RPMI_CPPC_DESIRED_PERF 0x05
+#define RPMI_CPPC_COUNTER_WRAPAROUND_TIME 0x0a
+#define RPMI_CPPC_REFERENCE_PERF_COUNTER 0x0b
+#define RPMI_CPPC_DELIVERED_PERF_COUNTER 0x0c
+#define RPMI_CPPC_REG_LEN_64 64
+#define RPMI_CLK_SRV_GET_NUM_CLOCKS 0x02
+#define RPMI_CLK_SRV_GET_ATTRIBUTES 0x03
+#define RPMI_CLK_SRV_GET_SUPPORTED_RATES 0x04
+#define RPMI_CLK_SRV_SET_CONFIG 0x05
+#define RPMI_CLK_SRV_GET_CONFIG 0x06
+#define RPMI_CLK_SRV_SET_RATE 0x07
+#define RPMI_CLK_SRV_GET_RATE 0x08
+#define RPMI_CLK_RATE_MATCH_PLATFORM 0
+#define RPMI_CLK_RATE_MATCH_ROUND_DOWN 1
+#define RPMI_CLK_RATE_MATCH_ROUND_UP 2
+#define RPMI_LOGGING_SRV_LOG_DATA 0x02
 #define RPMI_MSG_NORMAL_REQUEST 0x00
 #define RPMI_MSG_POSTED_REQUEST 0x01
 #define RPMI_MSG_ACKNOWLEDGEMENT 0x02
@@ -51,6 +89,14 @@
 #define RPMI_SYSRST_TYPE_COLD_REBOOT 0x01
 #define RPMI_SYSRST_TYPE_INVALID 0x03
 #define RPMI_SYSRST_ATTRS_FLAGS_RESETTYPE 1
+#define RPMI_SYS_MSI_SHUTDOWN_INDEX 0
+#define RPMI_SYS_MSI_REBOOT_INDEX 1
+#define RPMI_SYS_MSI_SUSPEND_INDEX 2
+#define RPMI_SYS_MSI_P2A_DB_INDEX 3
+#define RPMI_SYS_NUM_MSI 4
+#define RPMI_FULL_SERVICE_COUNT 7
+#define RPMI_SYSMSI_MSI_STATE_ENABLE 1
+#define RPMI_SYSMSI_MSI_STATE_PENDING 2
 #define RPMI_TOKEN 0x55aa
 #define RPMI_ERR_NOTSUPP 0xfffffffeU
 #define RPMI_ERR_INVALID_PARAM 0xfffffffdU
@@ -63,6 +109,9 @@
 #define RPMI_HSM_HART_STATE_SUSPEND_PENDING 0x05
 #define RPMI_HSM_TEST_START_ADDR 0x80000000ULL
 #define RPMI_HSM_TEST_RESUME_ADDR 0x80001000ULL
+#define VIRT_RPMI_CPPC_NOMINAL_PERF 30
+#define VIRT_RPMI_CLOCK_COUNT 6
+#define VIRT_RPMI_SHMEM_SIZE 0x20000
 
 #define RPMI_P2A_ACK_BASE (rpmi_shmem_base + rpmi_queue_size)
 #define RPMI_P2A_ACK_HEAD RPMI_P2A_ACK_BASE
@@ -127,7 +176,8 @@ static QTestState *rpmi_qtest_init(const RiscvRpmiQTestMachine *machine,
                                    const char *extra_args);
 
 static void rpmi_test_fdt_service_nodes(
-    const RiscvRpmiQTestMachine *machine)
+    const RiscvRpmiQTestMachine *machine, bool has_sysmsi,
+    size_t service_count, const char *extra_args)
 {
     static const struct {
         const char *name;
@@ -136,6 +186,10 @@ static void rpmi_test_fdt_service_nodes(
         { "sysreset", RPMI_SRVGRP_SYSTEM_RESET },
         { "hsm", RPMI_SRVGRP_HSM },
         { "suspend", RPMI_SRVGRP_SYSTEM_SUSPEND },
+        { "cppc", RPMI_SRVGRP_CPPC },
+        { "clock", RPMI_SRVGRP_CLOCK },
+        { "logging", RPMI_SRVGRP_LOGGING },
+        { "sysmsi", RPMI_SRVGRP_SYSTEM_MSI },
     };
     g_autofree char *dtb_path = NULL;
     g_autofree char *mailbox_path = NULL;
@@ -152,7 +206,7 @@ static void rpmi_test_fdt_service_nodes(
 
     dtb_path = g_strdup_printf("%s/riscv-rpmi-fdt-%u.dtb",
                                g_get_tmp_dir(), (unsigned)getpid());
-    qts = rpmi_qtest_init(machine, " -display none -S");
+    qts = rpmi_qtest_init(machine, extra_args);
     response = qtest_qmp(qts, "{ 'execute': 'dumpdtb', 'arguments': "
                               "{ 'filename': %s } }", dtb_path);
 
@@ -182,8 +236,21 @@ static void rpmi_test_fdt_service_nodes(
     g_assert_nonnull(prop);
     g_assert_cmpint(phandle_len, ==, sizeof(*prop));
     mailbox_phandle = fdt32_to_cpu(*prop);
+    prop = fdt_getprop(dtb, mailbox_offset,
+                       "riscv,p2a-doorbell-sysmsi-index", &phandle_len);
+    if (has_sysmsi) {
+        g_assert_nonnull(prop);
+        g_assert_cmpint(phandle_len, ==, sizeof(*prop));
+        g_assert_cmpuint(fdt32_to_cpu(*prop), ==, RPMI_SYS_MSI_P2A_DB_INDEX);
+        g_assert_cmpint(fdt_path_offset(dtb, "/rpmi-clk"), >=, 0);
+        g_assert_cmpint(fdt_path_offset(dtb, "/rpmi-system-msi"), >=, 0);
+    } else {
+        g_assert_null(prop);
+        g_assert_cmpint(phandle_len, ==, -FDT_ERR_NOTFOUND);
+    }
 
-    for (size_t i = 0; i < ARRAY_SIZE(services); i++) {
+    g_assert_cmpuint(service_count, <=, ARRAY_SIZE(services));
+    for (size_t i = 0; i < service_count; i++) {
         g_autofree char *service_path =
             g_strdup_printf("/soc/%s", services[i].name);
         int service_offset = fdt_path_offset(dtb, service_path);
@@ -207,6 +274,47 @@ static void rpmi_test_fdt_service_nodes(
                     -FDT_ERR_NOTFOUND);
 }
 
+static void test_rpmi_virt_fdt_without_imsic(void)
+{
+    g_autofree char *dtb_path = NULL;
+    g_autofree char *dtb = NULL;
+    gsize dtb_size;
+    const fdt32_t *prop;
+    int mailbox_offset;
+    int prop_len;
+    QDict *response;
+    bool read_ok;
+    int remove_result;
+    QTestState *qts;
+
+    dtb_path = g_strdup_printf("%s/riscv-rpmi-fdt-no-imsic-%u.dtb",
+                               g_get_tmp_dir(), (unsigned)getpid());
+    qts = rpmi_qtest_init(&virt_rpmi_machine,
+                          ",aia=none -display none -S");
+    response = qtest_qmp(qts, "{ 'execute': 'dumpdtb', 'arguments': "
+                              "{ 'filename': %s } }", dtb_path);
+
+    read_ok = g_file_get_contents(dtb_path, &dtb, &dtb_size, NULL);
+    remove_result = g_remove(dtb_path);
+    qtest_quit(qts);
+    g_assert_true(qdict_haskey(response, "return"));
+    qobject_unref(response);
+    g_assert_true(read_ok);
+    g_assert_cmpint(remove_result, ==, 0);
+    g_assert_cmpint(fdt_check_header(dtb), ==, 0);
+
+    mailbox_offset = fdt_path_offset(dtb, "/soc/mailbox@10200000");
+    g_assert_cmpint(mailbox_offset, >=, 0);
+    prop = fdt_getprop(dtb, mailbox_offset,
+                       "riscv,p2a-doorbell-sysmsi-index", &prop_len);
+    g_assert_null(prop);
+    g_assert_cmpint(prop_len, ==, -FDT_ERR_NOTFOUND);
+    g_assert_cmpint(fdt_path_offset(dtb, "/rpmi-clk"), ==,
+                    -FDT_ERR_NOTFOUND);
+    g_assert_cmpint(fdt_path_offset(dtb, "/rpmi-system-msi"), ==,
+                    -FDT_ERR_NOTFOUND);
+}
+
 static void test_rpmi_doorbell_unsupported_values(void)
 {
     const uint32_t values[] = { 0, 2, UINT32_MAX };
@@ -232,12 +340,16 @@ static void test_rpmi_doorbell_unsupported_values(void)
 
 static void test_rpmi_virt_fdt_service_nodes(void)
 {
-    rpmi_test_fdt_service_nodes(&virt_rpmi_machine);
+    rpmi_test_fdt_service_nodes(&virt_rpmi_machine, true,
+                                RPMI_FULL_SERVICE_COUNT,
+                                ",aia=aplic-imsic -display none -S");
 }
 
 static void test_rpmi_rvserver_ref_fdt_service_nodes(void)
 {
-    rpmi_test_fdt_service_nodes(&rvserver_ref_rpmi_machine);
+    rpmi_test_fdt_service_nodes(&rvserver_ref_rpmi_machine, true,
+                                RPMI_FULL_SERVICE_COUNT,
+                                " -display none -S");
 }
 
 static void rpmi_test_fdt_legacy_nodes(
@@ -322,6 +434,12 @@ static uint32_t rpmi_response_word(QTestState *qts, unsigned int word)
     return qtest_readl(qts, rpmi_response_base + 8 + word * sizeof(uint32_t));
 }
 
+static uint64_t rpmi_response_u64(QTestState *qts, unsigned int word)
+{
+    return rpmi_response_word(qts, word) |
+           ((uint64_t)rpmi_response_word(qts, word + 1) << 32);
+}
+
 static void rpmi_expect_ack(QTestState *qts, uint16_t service_group,
                             uint8_t service_id, uint16_t data_len)
 {
@@ -468,20 +586,47 @@ static void rpmi_check_service_groups(QTestState *qts)
     rpmi_probe_group(qts, RPMI_SRVGRP_SYSTEM_SUSPEND, true);
 }
 
-static void rpmi_test_service_groups(const RiscvRpmiQTestMachine *machine,
-                                     const char *extra_args)
+static void rpmi_check_all_service_groups(QTestState *qts)
+{
+    rpmi_check_service_groups(qts);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_CPPC, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_SYSTEM_MSI, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_CLOCK, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_LOGGING, true);
+}
+
+static void test_rpmi_base_probe_service_groups(void)
 {
     QTestState *qts;
 
-    qts = rpmi_qtest_init(machine, extra_args);
-    rpmi_check_service_groups(qts);
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_check_all_service_groups(qts);
 
     qtest_quit(qts);
 }
 
-static void test_rpmi_base_probe_service_groups(void)
+static void test_rpmi_base_probe_sysmsi_without_imsic(void)
 {
-    rpmi_test_service_groups(&virt_rpmi_machine, ",aia=aplic-imsic");
+    QTestState *qts;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=none");
+    rpmi_probe_group(qts, RPMI_SRVGRP_SYSTEM_RESET, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_HSM, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_SYSTEM_SUSPEND, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_CPPC, true);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_CLOCK, false);
+    qtest_system_reset(qts);
+    rpmi_probe_group(qts, RPMI_SRVGRP_SYSTEM_MSI, false);
+
+    qtest_quit(qts);
 }
 
 static void test_rpmi_rvserver_ref_machine_realize_off(void)
@@ -512,7 +657,65 @@ static void test_rpmi_rvserver_ref_platform_info(void)
 
 static void test_rpmi_rvserver_ref_probe_service_groups(void)
 {
-    rpmi_test_service_groups(&rvserver_ref_rpmi_machine, "");
+    QTestState *qts = rpmi_qtest_init(&rvserver_ref_rpmi_machine, "");
+
+    rpmi_check_all_service_groups(qts);
+    qtest_quit(qts);
+}
+
+static void test_rpmi_rvserver_ref_extended_service_ops(void)
+{
+    QTestState *qts;
+    uint32_t cppc_region[] = { 0 };
+    uint32_t logging_data[] = { 1, 1, 0x11223344 };
+
+    qts = rpmi_qtest_init(&rvserver_ref_rpmi_machine, "");
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC,
+                      RPMI_CPPC_SRV_GET_FAST_CHANNEL_REGION,
+                      RPMI_MSG_NORMAL_REQUEST, cppc_region,
+                      ARRAY_SIZE(cppc_region));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC,
+                    RPMI_CPPC_SRV_GET_FAST_CHANNEL_REGION,
+                    9 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==,
+                    RVSERVER_RPMI_CPPC_FASTCHAN_BASE);
+    g_assert_cmphex(rpmi_response_word(qts, 4), ==,
+                    RPMI_CPPC_FASTCHAN_SIZE);
+    qtest_writel(qts, RVSERVER_RPMI_CPPC_FASTCHAN_BASE, 33);
+    qtest_writel(qts, rpmi_doorbell_base, 1);
+    g_assert_cmphex(qtest_readq(qts, RVSERVER_RPMI_CPPC_FASTCHAN_BASE +
+                                RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET), ==,
+                    3000000000ULL);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_NUM_CLOCKS,
+                      RPMI_MSG_NORMAL_REQUEST, NULL, 0);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_NUM_CLOCKS,
+                    2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, VIRT_RPMI_CLOCK_COUNT);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_GET_ATTRIBUTES,
+                      RPMI_MSG_NORMAL_REQUEST, NULL, 0);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_GET_ATTRIBUTES, 4 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, RPMI_SYS_NUM_MSI);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_LOGGING,
+                      RPMI_LOGGING_SRV_LOG_DATA,
+                      RPMI_MSG_NORMAL_REQUEST, logging_data,
+                      ARRAY_SIZE(logging_data));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_LOGGING,
+                    RPMI_LOGGING_SRV_LOG_DATA, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    qtest_quit(qts);
 }
 
 static void rpmi_check_hsm_hart_list(QTestState *qts, uint32_t hart_count)
@@ -933,8 +1136,8 @@ static void rpmi_expect_syssusp_request(QTestState *qts, uint32_t hart_id,
 static void test_rpmi_syssusp_resume_address(void)
 {
     const uint64_t high_ram_addr = 0x100000000ULL;
-    QTestState *qts = qtest_init("-machine virt,rpmi=on -smp 1 -m 128M "
-                                 "-cpu sifive-u54");
+    QTestState *qts = rpmi_qtest_init(&virt_rpmi_machine,
+                                      " -smp 1 -m 128M -cpu sifive-u54");
 
     rpmi_expect_syssusp_request(qts, 1, 0x80000000, RPMI_ERR_INVALID_PARAM);
     rpmi_expect_syssusp_request(qts, 0, 0x80000001, RPMI_ERR_INVALID_ADDR);
@@ -945,7 +1148,7 @@ static void test_rpmi_syssusp_resume_address(void)
     rpmi_expect_syssusp_request(qts, 0, 0x80000000, 0);
     qtest_quit(qts);
 
-    qts = qtest_init("-machine virt,rpmi=on -smp 1 -m 3G -cpu rv32i");
+    qts = rpmi_qtest_init(&virt_rpmi_machine, " -smp 1 -m 3G -cpu rv32i");
     qtest_writeb(qts, high_ram_addr, 0x5a);
     g_assert_cmphex(qtest_readb(qts, high_ram_addr), ==, 0x5a);
     rpmi_expect_syssusp_request(qts, 0, 0x80000002, RPMI_ERR_INVALID_ADDR);
@@ -960,8 +1163,9 @@ static void test_rpmi_syssusp_active_isa_alignment(void)
     const int csr_misa = 0x301;
     const uint64_t misa_c = 1U << 2;
     uint64_t misa = 0;
-    QTestState *qts = qtest_init("-machine virt,rpmi=on -smp 1 -m 128M "
-                                 "-cpu sifive-u54,x-misa-w=on");
+    QTestState *qts = rpmi_qtest_init(&virt_rpmi_machine,
+                                      " -smp 1 -m 128M "
+                                      "-cpu sifive-u54,x-misa-w=on");
 
     qtest_csr_call(qts, "get_csr", 0, csr_misa, &misa);
     g_assert_cmphex(misa & misa_c, ==, misa_c);
@@ -974,6 +1178,673 @@ static void test_rpmi_syssusp_active_isa_alignment(void)
     qtest_quit(qts);
 }
 
+static void test_rpmi_cppc_hart_list(void)
+{
+    QTestState *qts;
+    uint32_t start_index = 0;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, " -smp 4");
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_GET_HART_LIST,
+                      RPMI_MSG_NORMAL_REQUEST, &start_index, 1);
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_GET_HART_LIST,
+                    7 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 4);
+    g_assert_cmphex(rpmi_response_word(qts, 3), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 4), ==, 1);
+    g_assert_cmphex(rpmi_response_word(qts, 5), ==, 2);
+    g_assert_cmphex(rpmi_response_word(qts, 6), ==, 3);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_read_nominal_perf(void)
+{
+    QTestState *qts;
+    uint32_t request[] = { RPMI_CPPC_NOMINAL_PERF, 0 };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    g_assert_cmphex(qtest_readl(qts, RPMI_CPPC_FASTCHAN_BASE), ==,
+                    VIRT_RPMI_CPPC_NOMINAL_PERF);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, request, ARRAY_SIZE(request));
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==,
+                    VIRT_RPMI_CPPC_NOMINAL_PERF);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_invalid_hart(void)
+{
+    QTestState *qts;
+    uint32_t request[] = { RPMI_CPPC_NOMINAL_PERF, 0xff };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, request, ARRAY_SIZE(request));
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==,
+                    RPMI_ERR_INVALID_PARAM);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_fast_channel_region(void)
+{
+    QTestState *qts;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC,
+                      RPMI_CPPC_SRV_GET_FAST_CHANNEL_REGION,
+                      RPMI_MSG_NORMAL_REQUEST, NULL, 0);
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC,
+                    RPMI_CPPC_SRV_GET_FAST_CHANNEL_REGION,
+                    9 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==,
+                    RPMI_CPPC_FASTCHAN_BASE);
+    g_assert_cmphex(rpmi_response_word(qts, 3), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 4), ==,
+                    RPMI_CPPC_FASTCHAN_SIZE);
+    g_assert_cmphex(rpmi_response_word(qts, 5), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_fast_channel_offset(void)
+{
+    QTestState *qts;
+    uint32_t hart_id = 1;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, " -smp 2");
+    g_assert_cmphex(qtest_readl(qts, RPMI_CPPC_FASTCHAN_BASE + 8), ==,
+                    VIRT_RPMI_CPPC_NOMINAL_PERF);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC,
+                      RPMI_CPPC_SRV_GET_FAST_CHANNEL_OFFSET,
+                      RPMI_MSG_NORMAL_REQUEST, &hart_id, 1);
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC,
+                    RPMI_CPPC_SRV_GET_FAST_CHANNEL_OFFSET,
+                    5 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 8);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 3), ==,
+                    RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET + 8);
+    g_assert_cmphex(rpmi_response_word(qts, 4), ==, 0);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_counters_and_depth(void)
+{
+    QTestState *qts;
+    uint32_t probe_reference[] = { RPMI_CPPC_REFERENCE_PERF_COUNTER, 0 };
+    uint32_t probe_delivered[] = { RPMI_CPPC_DELIVERED_PERF_COUNTER, 0 };
+    uint32_t probe_wrap[] = { RPMI_CPPC_COUNTER_WRAPAROUND_TIME, 0 };
+    uint32_t read_reference[] = { RPMI_CPPC_REFERENCE_PERF_COUNTER, 0 };
+    uint32_t read_delivered[] = { RPMI_CPPC_DELIVERED_PERF_COUNTER, 0 };
+    uint32_t read_wrap[] = { RPMI_CPPC_COUNTER_WRAPAROUND_TIME, 0 };
+    uint64_t reference_before;
+    uint64_t reference_after;
+    uint64_t delivered_before;
+    uint64_t delivered_after;
+    uint64_t delivered_after_lower;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_PROBE_REG,
+                      RPMI_MSG_NORMAL_REQUEST, probe_reference,
+                      ARRAY_SIZE(probe_reference));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_PROBE_REG,
+                    2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, RPMI_CPPC_REG_LEN_64);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_PROBE_REG,
+                      RPMI_MSG_NORMAL_REQUEST, probe_delivered,
+                      ARRAY_SIZE(probe_delivered));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_PROBE_REG,
+                    2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, RPMI_CPPC_REG_LEN_64);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_PROBE_REG,
+                      RPMI_MSG_NORMAL_REQUEST, probe_wrap,
+                      ARRAY_SIZE(probe_wrap));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_PROBE_REG,
+                    2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, RPMI_CPPC_REG_LEN_64);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, read_wrap,
+                      ARRAY_SIZE(read_wrap));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, read_reference,
+                      ARRAY_SIZE(read_reference));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    reference_before = rpmi_response_word(qts, 1) |
+                       ((uint64_t)rpmi_response_word(qts, 2) << 32);
+
+    qtest_clock_step(qts, 1000000000LL);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, read_reference,
+                      ARRAY_SIZE(read_reference));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    reference_after = rpmi_response_word(qts, 1) |
+                      ((uint64_t)rpmi_response_word(qts, 2) << 32);
+    g_assert_cmpuint(reference_after, >, reference_before);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, read_delivered,
+                      ARRAY_SIZE(read_delivered));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    delivered_before = rpmi_response_word(qts, 1) |
+                       ((uint64_t)rpmi_response_word(qts, 2) << 32);
+
+    qtest_clock_step(qts, 1000000000LL);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, read_delivered,
+                      ARRAY_SIZE(read_delivered));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    delivered_after = rpmi_response_word(qts, 1) |
+                      ((uint64_t)rpmi_response_word(qts, 2) << 32);
+    g_assert_cmpuint(delivered_after, >, delivered_before);
+
+    qtest_writel(qts, RPMI_CPPC_FASTCHAN_BASE, 8);
+    qtest_writel(qts, RPMI_DOORBELL_BASE, 1);
+    qtest_clock_step(qts, 1000000000LL);
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                      RPMI_MSG_NORMAL_REQUEST, read_delivered,
+                      ARRAY_SIZE(read_delivered));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_READ_REG,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    delivered_after_lower = rpmi_response_u64(qts, 1);
+    g_assert_cmpuint(delivered_after_lower, >, delivered_after);
+    g_assert_cmpuint(delivered_after_lower - delivered_after, ==, 8);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_fast_channel_perf_update(void)
+{
+    QTestState *qts;
+    uint64_t nominal_freq = 3000000000ULL;
+    uint64_t highest_freq = 3200000000ULL;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    qtest_writel(qts, RPMI_CPPC_FASTCHAN_BASE, 33);
+    qtest_writel(qts, RPMI_DOORBELL_BASE, 1);
+    g_assert_cmphex(qtest_readq(qts, RPMI_CPPC_FASTCHAN_BASE +
+                                RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET), ==,
+                    nominal_freq);
+    g_test_message(
+        "RPMI_CPPC_FASTCHAN base=0x%016" PRIx64
+        " request_offset=0x0 value=%u feedback_offset=0x%x feedback=%" PRIu64,
+        (uint64_t)RPMI_CPPC_FASTCHAN_BASE, 33,
+        RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET, nominal_freq);
+
+    qtest_writel(qts, RPMI_CPPC_FASTCHAN_BASE, 32);
+    qtest_writel(qts, RPMI_DOORBELL_BASE, 1);
+    g_assert_cmphex(qtest_readq(qts, RPMI_CPPC_FASTCHAN_BASE +
+                                RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET), ==,
+                    highest_freq);
+    g_test_message(
+        "RPMI_CPPC_FASTCHAN base=0x%016" PRIx64
+        " request_offset=0x0 value=%u feedback_offset=0x%x feedback=%" PRIu64,
+        (uint64_t)RPMI_CPPC_FASTCHAN_BASE, 32,
+        RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET, highest_freq);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_cppc_write_reg_denied(void)
+{
+    QTestState *qts;
+    uint32_t write_desired_perf[] = { RPMI_CPPC_DESIRED_PERF, 0, 31, 0 };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    rpmi_send_request(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_WRITE_REG,
+                      RPMI_MSG_NORMAL_REQUEST, write_desired_perf,
+                      ARRAY_SIZE(write_desired_perf));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CPPC, RPMI_CPPC_SRV_WRITE_REG,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, RPMI_ERR_DENIED);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_sysmsi_attrs(void)
+{
+    QTestState *qts;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_GET_ATTRIBUTES,
+                      RPMI_MSG_NORMAL_REQUEST, NULL, 0);
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_GET_ATTRIBUTES, 4 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==,
+                    RPMI_SYS_NUM_MSI);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_sysmsi_rejects_bad_addr(void)
+{
+    QTestState *qts;
+    uint32_t request[] = { RPMI_SYS_MSI_SHUTDOWN_INDEX, 0, 0, 0x1234 };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_SET_MSI_TARGET,
+                      RPMI_MSG_NORMAL_REQUEST, request, ARRAY_SIZE(request));
+
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_SET_MSI_TARGET, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==,
+                    RPMI_ERR_INVALID_ADDR);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_sysmsi_msi_attrs_and_state(void)
+{
+    QTestState *qts;
+    uint32_t msi_index = RPMI_SYS_MSI_SHUTDOWN_INDEX;
+    uint32_t set_state[] = {
+        RPMI_SYS_MSI_SHUTDOWN_INDEX, RPMI_SYSMSI_MSI_STATE_ENABLE
+    };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_GET_MSI_ATTRIBUTES,
+                      RPMI_MSG_NORMAL_REQUEST, &msi_index, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_GET_MSI_ATTRIBUTES,
+                    7 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0);
+    char name[9];
+    for (size_t i = 0; i < sizeof(name) - 1; i++) {
+        name[i] = qtest_readb(qts, rpmi_response_base + 20 + i);
+    }
+    name[sizeof(name) - 1] = '\0';
+    g_assert_cmpstr(name, ==, "shutdown");
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_SET_MSI_STATE,
+                      RPMI_MSG_NORMAL_REQUEST, set_state,
+                      ARRAY_SIZE(set_state));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_SET_MSI_STATE, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_GET_MSI_STATE,
+                      RPMI_MSG_NORMAL_REQUEST, &msi_index, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_GET_MSI_STATE, 2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==,
+                    RPMI_SYSMSI_MSI_STATE_ENABLE);
+
+    qtest_quit(qts);
+}
+
+static void rpmi_sysmsi_set_state(QTestState *qts, uint32_t msi_index,
+                                  uint32_t state)
+{
+    uint32_t set_state[] = { msi_index, state };
+
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_SET_MSI_STATE,
+                      RPMI_MSG_NORMAL_REQUEST, set_state,
+                      ARRAY_SIZE(set_state));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_SET_MSI_STATE, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+}
+
+static void rpmi_sysmsi_expect_state(QTestState *qts, uint32_t msi_index,
+                                     uint32_t state)
+{
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_GET_MSI_STATE,
+                      RPMI_MSG_NORMAL_REQUEST, &msi_index, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_GET_MSI_STATE, 2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, state);
+}
+
+static void test_rpmi_sysmsi_powerdown_injects_pending(void)
+{
+    QTestState *qts;
+    uint32_t msi_index = RPMI_SYS_MSI_SHUTDOWN_INDEX;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_sysmsi_set_state(qts, msi_index, RPMI_SYSMSI_MSI_STATE_ENABLE);
+
+    qtest_qmp_assert_success(qts, "{ 'execute': 'system_powerdown' }");
+    qtest_qmp_eventwait(qts, "POWERDOWN");
+
+    rpmi_sysmsi_expect_state(qts, msi_index,
+                             RPMI_SYSMSI_MSI_STATE_ENABLE |
+                             RPMI_SYSMSI_MSI_STATE_PENDING);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_sysmsi_suspend_injects_pending(void)
+{
+    QTestState *qts;
+    uint32_t msi_index = RPMI_SYS_MSI_SUSPEND_INDEX;
+    uint32_t suspend_request[] = { 0, 0, 0x80000000, 0 };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic -smp 1");
+    rpmi_sysmsi_set_state(qts, msi_index, RPMI_SYSMSI_MSI_STATE_ENABLE);
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_SUSPEND,
+                      RPMI_SYSSUSP_SRV_SYSTEM_SUSPEND,
+                      RPMI_MSG_NORMAL_REQUEST, suspend_request,
+                      ARRAY_SIZE(suspend_request));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_SUSPEND,
+                    RPMI_SYSSUSP_SRV_SYSTEM_SUSPEND, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    qtest_qmp_eventwait(qts, "SUSPEND");
+    qtest_qmp_assert_success(qts, "{ 'execute': 'system_wakeup' }");
+    qtest_qmp_eventwait(qts, "WAKEUP");
+    rpmi_sysmsi_expect_state(qts, msi_index,
+                             RPMI_SYSMSI_MSI_STATE_ENABLE |
+                             RPMI_SYSMSI_MSI_STATE_PENDING);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_sysmsi_target_roundtrip(void)
+{
+    QTestState *qts;
+    uint32_t set_target[] = {
+        RPMI_SYS_MSI_SHUTDOWN_INDEX, RPMI_IMSIC_S_BASE, 0, 0x1234
+    };
+    uint32_t get_target[] = { RPMI_SYS_MSI_SHUTDOWN_INDEX };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_SET_MSI_TARGET,
+                      RPMI_MSG_NORMAL_REQUEST, set_target,
+                      ARRAY_SIZE(set_target));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_SET_MSI_TARGET, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                      RPMI_SYSMSI_SRV_GET_MSI_TARGET,
+                      RPMI_MSG_NORMAL_REQUEST, get_target,
+                      ARRAY_SIZE(get_target));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_SYSTEM_MSI,
+                    RPMI_SYSMSI_SRV_GET_MSI_TARGET, 4 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==,
+                    RPMI_IMSIC_S_BASE);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 3), ==, 0x1234);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_clock_rates(void)
+{
+    QTestState *qts;
+    uint32_t rate_query[] = { 0, 0 };
+    uint32_t clock_id = 0;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK,
+                      RPMI_CLK_SRV_GET_SUPPORTED_RATES,
+                      RPMI_MSG_NORMAL_REQUEST, rate_query,
+                      ARRAY_SIZE(rate_query));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK,
+                    RPMI_CLK_SRV_GET_SUPPORTED_RATES,
+                    10 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 3), ==, 3);
+    g_assert_cmphex(rpmi_response_word(qts, 4), ==, 0x22222222);
+    g_assert_cmphex(rpmi_response_word(qts, 5), ==, 0x11111111);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, &clock_id, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0x22222222);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0x11111111);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_clock_commands(void)
+{
+    QTestState *qts;
+    uint32_t clock_id = 0;
+    uint32_t clock_config[] = { 2, 0 };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_NUM_CLOCKS,
+                      RPMI_MSG_NORMAL_REQUEST, NULL, 0);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_NUM_CLOCKS,
+                    2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, VIRT_RPMI_CLOCK_COUNT);
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_ATTRIBUTES,
+                      RPMI_MSG_NORMAL_REQUEST, &clock_id, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_ATTRIBUTES,
+                    8 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 1);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 3);
+    g_assert_cmphex(rpmi_response_word(qts, 3), ==, 100);
+    char name[7];
+    for (size_t i = 0; i < sizeof(name) - 1; i++) {
+        name[i] = qtest_readb(qts, rpmi_response_base + 24 + i);
+    }
+    name[sizeof(name) - 1] = '\0';
+    g_assert_cmpstr(name, ==, "clock0");
+
+    qtest_system_reset(qts);
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_CONFIG,
+                      RPMI_MSG_NORMAL_REQUEST, clock_config,
+                      ARRAY_SIZE(clock_config));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_CONFIG,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_CONFIG,
+                      RPMI_MSG_NORMAL_REQUEST, clock_config, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_CONFIG,
+                    2 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0);
+
+    uint32_t bad_rate[] = { 0, 0, 0, 0 };
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, bad_rate,
+                      ARRAY_SIZE(bad_rate));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==,
+                    RPMI_ERR_INVALID_PARAM);
+
+    uint32_t invalid_clock_config[] = { VIRT_RPMI_CLOCK_COUNT, 1 };
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_CONFIG,
+                      RPMI_MSG_NORMAL_REQUEST, invalid_clock_config,
+                      ARRAY_SIZE(invalid_clock_config));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_CONFIG,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==,
+                    RPMI_ERR_INVALID_PARAM);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_clock_down_rate_margin(void)
+{
+    QTestState *qts;
+    uint32_t clock_id = 0;
+    uint32_t within_margin[] = {
+        clock_id, RPMI_CLK_RATE_MATCH_ROUND_DOWN, 0x22222122, 0x11111111
+    };
+    uint32_t outside_margin[] = {
+        clock_id, RPMI_CLK_RATE_MATCH_ROUND_DOWN, 0x22222121, 0x11111111
+    };
+    uint32_t round_up[] = {
+        clock_id, RPMI_CLK_RATE_MATCH_ROUND_UP, 0x33333333, 0x22222222
+    };
+    uint32_t above_max[] = {
+        clock_id, RPMI_CLK_RATE_MATCH_ROUND_UP, 0xcccccccd, 0xbbbbbbbb
+    };
+    uint32_t parent_rate[] = {
+        1, RPMI_CLK_RATE_MATCH_ROUND_DOWN, 0xaaaaaaaa, 0x99999999
+    };
+    uint32_t child_clock_id = 3;
+    uint64_t child_rate;
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, ",aia=aplic-imsic");
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, within_margin,
+                      ARRAY_SIZE(within_margin));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, &clock_id, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0x22222222);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0x11111111);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, outside_margin,
+                      ARRAY_SIZE(outside_margin));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, RPMI_ERR_INVALID_PARAM);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, &clock_id, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0x22222222);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0x11111111);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, round_up,
+                      ARRAY_SIZE(round_up));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, &clock_id, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    g_assert_cmphex(rpmi_response_word(qts, 1), ==, 0x44444444);
+    g_assert_cmphex(rpmi_response_word(qts, 2), ==, 0x33333333);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, above_max,
+                      ARRAY_SIZE(above_max));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, RPMI_ERR_INVALID_PARAM);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, parent_rate,
+                      ARRAY_SIZE(parent_rate));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_SET_RATE,
+                    sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    rpmi_send_request(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                      RPMI_MSG_NORMAL_REQUEST, &child_clock_id, 1);
+    rpmi_expect_ack(qts, RPMI_SRVGRP_CLOCK, RPMI_CLK_SRV_GET_RATE,
+                    3 * sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+    child_rate = rpmi_response_u64(qts, 1);
+    g_assert_cmpuint(child_rate, !=, 0);
+    g_assert_true(child_rate == 0x1111111122222222ULL ||
+                  child_rate == 0x2222222233333333ULL ||
+                  child_rate == 0x3333333344444444ULL ||
+                  child_rate == 0x4444444455555555ULL ||
+                  child_rate == 0x5555555566666666ULL ||
+                  child_rate == 0x6666666677777777ULL);
+
+    qtest_quit(qts);
+}
+
+static void test_rpmi_logging_log_data(void)
+{
+    QTestState *qts;
+    uint32_t log_data[] = { 1, 3, 0x11223344, 0x55667788, 0x99aabbcc };
+
+    qts = rpmi_qtest_init(&virt_rpmi_machine, "");
+    rpmi_send_request(qts, RPMI_SRVGRP_LOGGING,
+                      RPMI_LOGGING_SRV_LOG_DATA,
+                      RPMI_MSG_NORMAL_REQUEST, log_data,
+                      ARRAY_SIZE(log_data));
+    rpmi_expect_ack(qts, RPMI_SRVGRP_LOGGING,
+                    RPMI_LOGGING_SRV_LOG_DATA, sizeof(uint32_t));
+    g_assert_cmphex(rpmi_response_word(qts, 0), ==, 0);
+
+    qtest_quit(qts);
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
@@ -987,6 +1858,8 @@ int main(int argc, char **argv)
                        test_rpmi_syssusp_resume_address);
         qtest_add_func("/riscv/rpmi/fdt/service-nodes",
                        test_rpmi_virt_fdt_service_nodes);
+        qtest_add_func("/riscv/rpmi/fdt/without-imsic",
+                       test_rpmi_virt_fdt_without_imsic);
         qtest_add_func("/riscv/rpmi/machine/realize-off",
                        test_rpmi_machine_realize_off);
         qtest_add_func("/riscv/rpmi/machine/rejects-too-many-harts",
@@ -995,6 +1868,8 @@ int main(int argc, char **argv)
                        test_rpmi_base_platform_info);
         qtest_add_func("/riscv/rpmi/base/probe-service-groups",
                        test_rpmi_base_probe_service_groups);
+        qtest_add_func("/riscv/rpmi/base/probe-sysmsi-without-imsic",
+                       test_rpmi_base_probe_sysmsi_without_imsic);
         qtest_add_func("/riscv/rpmi/sysreset/attrs",
                        test_rpmi_sysreset_attrs);
         qtest_add_func("/riscv/rpmi/sysreset/shutdown",
@@ -1025,6 +1900,42 @@ int main(int argc, char **argv)
                        test_rpmi_hsm_hart_control);
         qtest_add_func("/riscv/rpmi/syssusp/attrs-and-suspend",
                        test_rpmi_syssusp_attrs_and_suspend);
+        qtest_add_func("/riscv/rpmi/cppc/hart-list",
+                       test_rpmi_cppc_hart_list);
+        qtest_add_func("/riscv/rpmi/cppc/read-nominal-perf",
+                       test_rpmi_cppc_read_nominal_perf);
+        qtest_add_func("/riscv/rpmi/cppc/invalid-hart",
+                       test_rpmi_cppc_invalid_hart);
+        qtest_add_func("/riscv/rpmi/cppc/fast-channel-region",
+                       test_rpmi_cppc_fast_channel_region);
+        qtest_add_func("/riscv/rpmi/cppc/fast-channel-offset",
+                       test_rpmi_cppc_fast_channel_offset);
+        qtest_add_func("/riscv/rpmi/cppc/counters-and-depth",
+                       test_rpmi_cppc_counters_and_depth);
+        qtest_add_func("/riscv/rpmi/cppc/fast-channel-perf-update",
+                       test_rpmi_cppc_fast_channel_perf_update);
+        qtest_add_func("/riscv/rpmi/cppc/write-reg-denied",
+                       test_rpmi_cppc_write_reg_denied);
+        qtest_add_func("/riscv/rpmi/sysmsi/attrs",
+                       test_rpmi_sysmsi_attrs);
+        qtest_add_func("/riscv/rpmi/sysmsi/rejects-bad-addr",
+                       test_rpmi_sysmsi_rejects_bad_addr);
+        qtest_add_func("/riscv/rpmi/sysmsi/msi-attrs-and-state",
+                       test_rpmi_sysmsi_msi_attrs_and_state);
+        qtest_add_func("/riscv/rpmi/sysmsi/powerdown-injects-pending",
+                       test_rpmi_sysmsi_powerdown_injects_pending);
+        qtest_add_func("/riscv/rpmi/sysmsi/suspend-injects-pending",
+                       test_rpmi_sysmsi_suspend_injects_pending);
+        qtest_add_func("/riscv/rpmi/sysmsi/target-roundtrip",
+                       test_rpmi_sysmsi_target_roundtrip);
+        qtest_add_func("/riscv/rpmi/clock/commands",
+                       test_rpmi_clock_commands);
+        qtest_add_func("/riscv/rpmi/clock/down-rate-margin",
+                       test_rpmi_clock_down_rate_margin);
+        qtest_add_func("/riscv/rpmi/clock/rates",
+                       test_rpmi_clock_rates);
+        qtest_add_func("/riscv/rpmi/logging/log-data",
+                       test_rpmi_logging_log_data);
     }
 
     if (qtest_has_machine("riscv-server-ref")) {
@@ -1042,6 +1953,8 @@ int main(int argc, char **argv)
                        test_rpmi_rvserver_ref_platform_info);
         qtest_add_func("/riscv/rpmi/rvserver-ref/base/probe-service-groups",
                        test_rpmi_rvserver_ref_probe_service_groups);
+        qtest_add_func("/riscv/rpmi/rvserver-ref/services/extended-ops",
+                       test_rpmi_rvserver_ref_extended_service_ops);
         qtest_add_func("/riscv/rpmi/rvserver-ref/hsm/hart-list",
                        test_rpmi_rvserver_ref_hsm_hart_list);
         qtest_add_func("/riscv/rpmi/rvserver-ref/migration/blocked",
-- 
2.43.0


