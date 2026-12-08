Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A80606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WTda40/Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T6dE9mBS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xar1e-0000as-25; Tue, 08 Dec 2026 03:58:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1T-0000Zx-NT
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:07 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <subrahmanya.lingappa@oss.qualcomm.com>)
 id 1xar1P-0006mr-Hh
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 03:58:07 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B886mP61745464
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 08:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=Wkm6OaDqFdx
 UeReBHv4rKFkmE9SbRAsYxo4stASqXEU=; b=WTda40/ZCfhrO0fjWGT07WGj1xA
 Q5KHvQhXM8Pu2BGUYJDoiTQmH/UDjYj5KVdPRb6lfWuijZmirdHIdQpRFLu4/q7X
 PhsIeaL1XHyNz4q3aipWvHZN62m1RSwpB5MZIaztNpD60kCLAdqAthsYk4SMiwwv
 op1qHqYo//4gG+dHF0/zJUeuvGi9m6Ph9aTTbBfFN5evV8ezmVX2cafILkrBqgup
 fNwS0boftnrOMktXvLJOWOU98VHgULr/WULZf4pPzpRtePzhb8N64Z8xR9pbIP4d
 N/Ho61KvRuIN5Sq6pwpv5RK0z2+q/1r72eHX5wKjwiRCbL0fme+m50GsaIw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er67p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 08:58:02 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386c4e8b81eso456911eec.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 00:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796720281; x=1797325081; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wkm6OaDqFdxUeReBHv4rKFkmE9SbRAsYxo4stASqXEU=;
 b=T6dE9mBSr4lNEYoK97dVrkHgZMxAG5Mv+y5W0+Jp9wWWi4OMgJlpNrrWKoYpwA8MO4
 lMJk8yd1Hi0XD6G72X93o8re0uLYUqdsdLa8RoJYGocTO5z6B285b9+uMt011Lz/tHaU
 IuRsGeqp9y/qMXOMQbzcKnan7tYjHO1Q46l7DiRTUbBMmTBYTzbziLIB5dbY+0PY+Rta
 ANif1BXhul7i8gKZRv2j2CHUSavoPjEwQl9o8VNlLbNySg4UcFmgT2UD6nq6FXCjM2WX
 s5W/DY/DpA0m3YRCktMAGg5rrt1/d3NIcJWGxPhoGVw+fk+YEWNeEoqk5gfWCdRz1cPd
 nYLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796720281; x=1797325081;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Wkm6OaDqFdxUeReBHv4rKFkmE9SbRAsYxo4stASqXEU=;
 b=m8GxLoiAd1J9dNy93dvXsuNxNpEmU9LN3aGfEoZkJcEUCPVkMwx7MCM6lF6AO+DUv1
 wEqU4XCStHscHYkBxG7XZRqvGxIkDFqeoZZc4JcgJK3oMYJOrzOjwyqbe5dYT4WHfv+I
 b5P+SY3nYsidtHO8PwXi0hf1cw/W9TpZgCzVT1sBmKTYFjYc8ZsyzTe+Y0gI9bWIM5KY
 rINVW1xF9GUARd7gWA6YyM2YYfQBOcClEyfQf9/hInAscA4h9BEkWa350Pgz9slgqVEx
 Y0bJlPSj7N1yRaXo9KNZeNlHMQZGzUnDRkcA6agqh+eI78yiCZP/KbeE3+/USNKH6Sd/
 1NaQ==
X-Gm-Message-State: AB4q+uF9eXXAvBWi16EyGHn2lyTenrwKw4I532VoBM9kiBaT9Y3cExKG
 e4j5KQ9OuExhPOSyrOPAhSM0g2VTGXXKViDkX3yx1wMQFRNh1AQ16K1SYvgAqEqbdg4kCSeoCaW
 uZ0R1bJhC2fBxxQ0afDQHttQKzCGT5xFyRDvo7eo6tukj2deoKX92O/iydfOThLCoxA==
X-Gm-Gg: AZFdTZfvHBN5ukSg3zdswrkNLKPlI2jTTILNA+8n/7w2ztR5nwiQdt5g5HVl1F2PYJb
 FnPBTl2assEgsQVRruii5uLTV0kf4Wbpl/S5B7dQqHC3kuxdOFKgGaDyev0Q4C+lOV27Vlrgul+
 6RhEUtiRMBgGX62cT5d5rhOQeLaOzuc7OPmcteiasNd6IHJD633dwmKyVeXOJRXg9fdstutdNk6
 UwIRjthKgptGSb2CjuBGmlBi2rlcTF1q3jsz2yxY8q3F2jDm0Vr3cF8OGWZdXDflYVRICfeqV80
 PkZjOw8NZNGjEmwIVLdrjjwEqh9bi9ZPKWyrRImaAfVGv49zR/HJL0BsvX8jT0uWgcL5Hj77Szi
 fqk3HFPXKeVraEQvZ7lEISlhNOLPAOHw0hLsEhSPkFqRYjbdx3jzMFRjvRUU8g6qyflcnj2OQmq
 FzlqdXgS9/QY8gnNhFZ07MlGC24YJelRO29np8leADy6UfIKq5PzOFvqgAjskBUPeyDC/W8d6mi
 GZHVrEW18AoscmCJ0WU5HQfEDk8TYMvq5eBrZlqADLB8W2nnGVpkIuXFVv8jIsqNA==
X-Received: by 2002:a05:7300:51c8:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-387606e1459mr17861660eec.1.1796720280866; 
 Tue, 08 Dec 2026 00:58:00 -0800 (PST)
X-Received: by 2002:a05:7300:51c8:b0:36d:cd5d:d809 with SMTP id
 5a478bee46e88-387606e1459mr17861624eec.1.1796720280183; 
 Tue, 08 Dec 2026 00:58:00 -0800 (PST)
Received: from hu-slingapp-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c602sm77716390eec.7.2026.12.08.00.57.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 00:57:59 -0800 (PST)
From: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org,
 Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <dbarboza@ventanamicro.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH 1/7] riscv: add RPMI CPPC service
Date: Tue,  8 Dec 2026 14:27:38 +0530
Message-ID: <20261208085744.1072270-2-subrahmanya.lingappa@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
References: <20261208085744.1072270-1-subrahmanya.lingappa@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4RZbcnBlCls_x2As6OM4ShdvmMIW1vYP
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c69a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-GgjxiU7X-4-EKc2UhkA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX/YRlMQMORYMI
 vCS3UjTgZPyRGA6B8aauIQo/Fvq9TNqal3kobV57NKNwCyHJ6WW+gH1ZwKzjPfEnI0trdMhwNCi
 KuIUDpSqGGE7T0OP/M/ulBcttAo6Zc8=
X-Proofpoint-ORIG-GUID: 4RZbcnBlCls_x2As6OM4ShdvmMIW1vYP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5e5vbV3+qzT6
 pcIWhs7mW0eoTQ56+3wwFuxGb+BXV9edhSf5mpJ8ldzWsoS+6y0xg9ifunUoRQqCkqgfbgbWZIs
 9Fk+7rbR8tVyzPR7TX+ZWsQtG3PkPHUbz4Xk2+qBu3Vvq9nPIqClKqJvgJqeNuvt954uAiC9mQl
 YQ8upnXoSM0wstFDolmIB2R+yOaoqkQdkn+m2piJ+4ud9WnUcWmAE6y1IU2KKYc786+OP8vxDz/
 +u1T1llWY4OvePOeQcuDG2u2/U0nvsfvF8iKX7kRH0UpLs/vqRPFJpIvfudLpCFS5ys9sahD5z5
 SUmrRhCLMNau9Xi+T4vYsosk7/iwGOr945B4PBVKNtAWPfT/+upTVcjesHRpMmQfy+ID0IESLpZ
 Otc5BI+z4bOlF1PQlSqCr7yazKYM/gLC9nOhTsbrfVOwqHhMLa/2MQTV9/QgoVJJyfhU+riaMKD
 h0ijpvqnmBjIyf0YoBA==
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
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the RPMI Collaborative Processor Performance Control service group
for RISC-V virt.

The service exposes a fixed virtual CPPC capability table, tracks
desired performance per hart, and backs the CPPC fast-channel region
with QEMU RAM. The delivered/reference performance counters are derived
from virtual time and the requested virtual performance level, so the
model is deterministic and does not represent host CPU frequency scaling.

Signed-off-by: Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
---
 hw/misc/meson.build            |   1 +
 hw/misc/riscv_rpmi.c           |  60 ++++-
 hw/misc/riscv_rpmi_cppc.c      | 410 +++++++++++++++++++++++++++++++++
 hw/misc/riscv_rpmi_internal.h  |  11 +
 hw/riscv/server_platform_ref.c |  29 ++-
 hw/riscv/virt.c                |  25 ++
 include/hw/misc/riscv_rpmi.h   |  32 +++
 include/hw/riscv/virt.h        |   1 +
 8 files changed, 558 insertions(+), 11 deletions(-)
 create mode 100644 hw/misc/riscv_rpmi_cppc.c

diff --git a/hw/misc/meson.build b/hw/misc/meson.build
index 1dc7aa7c67..8cc692b7c6 100644
--- a/hw/misc/meson.build
+++ b/hw/misc/meson.build
@@ -187,6 +187,7 @@ system_ss.add(when: 'CONFIG_RISCV_RPMI', if_true: [files(
   'riscv_rpmi.c',
   'riscv_rpmi_sysreset.c',
   'riscv_rpmi_hsm.c',
+  'riscv_rpmi_cppc.c',
 ), librpmi], if_false: files('riscv_rpmi-stub.c'))
 specific_ss.add(when: 'CONFIG_RISCV_RPMI',
                 if_true: [files('riscv_rpmi_syssusp.c'), librpmi])
diff --git a/hw/misc/riscv_rpmi.c b/hw/misc/riscv_rpmi.c
index ac0a0bc122..b151b6d2ce 100644
--- a/hw/misc/riscv_rpmi.c
+++ b/hw/misc/riscv_rpmi.c
@@ -67,11 +67,13 @@ static bool riscv_rpmi_addr_in_range(uint64_t addr, uint32_t len,
 static enum rpmi_error shmem_qemu_read(void *priv, rpmi_uint64_t addr,
                                        void *buf, rpmi_uint32_t len)
 {
-    RiscvRpmiState *s = RISCV_RPMI(priv);
+    RiscvRpmiState *s = priv;
 
     if (!s || !buf ||
-        !riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
-                                  s->shmem_size)) {
+        (!riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
+                                   s->shmem_size) &&
+         !riscv_rpmi_addr_in_range(addr, len, s->cppc_fastchan_base,
+                                   s->cppc_fastchan_size))) {
         return RPMI_ERR_BAD_RANGE;
     }
 
@@ -81,13 +83,15 @@ static enum rpmi_error shmem_qemu_read(void *priv, rpmi_uint64_t addr,
 }
 
 static enum rpmi_error shmem_qemu_write(void *priv, rpmi_uint64_t addr,
-                                       const void *buf, rpmi_uint32_t len)
+                                        const void *buf, rpmi_uint32_t len)
 {
-    RiscvRpmiState *s = RISCV_RPMI(priv);
+    RiscvRpmiState *s = priv;
 
     if (!s || !buf ||
-        !riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
-                                  s->shmem_size)) {
+        (!riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
+                                   s->shmem_size) &&
+         !riscv_rpmi_addr_in_range(addr, len, s->cppc_fastchan_base,
+                                   s->cppc_fastchan_size))) {
         return RPMI_ERR_BAD_RANGE;
     }
 
@@ -102,8 +106,10 @@ static enum rpmi_error shmem_qemu_fill(void *priv, rpmi_uint64_t addr,
     RiscvRpmiState *s = RISCV_RPMI(priv);
 
     if (!s ||
-        !riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
-                                  s->shmem_size)) {
+        (!riscv_rpmi_addr_in_range(addr, len, s->shmem_base,
+                                   s->shmem_size) &&
+         !riscv_rpmi_addr_in_range(addr, len, s->cppc_fastchan_base,
+                                   s->cppc_fastchan_size))) {
         return RPMI_ERR_BAD_RANGE;
     }
 
@@ -152,6 +158,9 @@ static void riscv_rpmi_write(void *opaque, hwaddr offset, uint64_t value,
         if (s->context && riscv_rpmi_transport_indices_valid(s)) {
             riscv_rpmi_context_process_a2p_request(s);
         }
+        if (s->cppc_group) {
+            rpmi_context_process_group_events(s->context, RPMI_SRVGRP_CPPC);
+        }
     }
     s->doorbell = 0;
 }
@@ -220,6 +229,10 @@ static const RiscvRpmiServiceOps riscv_rpmi_service_ops[] = {
         .service_group = RPMI_SRVGRP_SYSTEM_SUSPEND,
         .add = riscv_rpmi_syssusp_add,
         .remove = riscv_rpmi_syssusp_remove,
+    }, {
+        .service_group = RPMI_SRVGRP_CPPC,
+        .add = riscv_rpmi_cppc_add,
+        .remove = riscv_rpmi_cppc_remove,
     },
 };
 
@@ -248,6 +261,10 @@ static void riscv_rpmi_configure_base(RiscvRpmiState *s,
         s->hart_ids = g_memdup2(cfg->hart_ids,
                                 cfg->hart_count * sizeof(*cfg->hart_ids));
     }
+
+    if (riscv_rpmi_service_enabled(s, RPMI_SRVGRP_CPPC)) {
+        riscv_rpmi_cppc_configure(s, cfg);
+    }
 }
 
 static void riscv_rpmi_init(Object *obj)
@@ -263,6 +280,7 @@ static void riscv_rpmi_reset_hold(Object *obj, ResetType type)
 {
     RiscvRpmiState *s = RISCV_RPMI(obj);
     bool reset_syssusp = s->syssusp_group != NULL;
+    bool reset_cppc = s->cppc_group != NULL;
 
     s->doorbell = 0;
 
@@ -270,6 +288,9 @@ static void riscv_rpmi_reset_hold(Object *obj, ResetType type)
         memset(memory_region_get_ram_ptr(&s->shmem), 0, s->shmem_size);
         memory_region_set_dirty(&s->shmem, 0, s->shmem_size);
     }
+    if (reset_cppc) {
+        riscv_rpmi_cppc_remove(s);
+    }
     if (reset_syssusp) {
         riscv_rpmi_syssusp_remove(s);
     }
@@ -277,6 +298,10 @@ static void riscv_rpmi_reset_hold(Object *obj, ResetType type)
     if (reset_syssusp) {
         riscv_rpmi_syssusp_add(s, &error_abort);
     }
+    if (reset_cppc && !riscv_rpmi_cppc_add(s, &error_abort)) {
+        return;
+    }
+    riscv_rpmi_cppc_reset_fastchan(s);
 }
 
 static void riscv_rpmi_cleanup(RiscvRpmiState *s)
@@ -300,6 +325,8 @@ static void riscv_rpmi_cleanup(RiscvRpmiState *s)
         s->rpmi_shmem = NULL;
     }
 
+    riscv_rpmi_cppc_unrealize_fastchan(s);
+
     if (s->has_shmem) {
         memory_region_del_subregion(get_system_memory(), &s->shmem);
         s->has_shmem = false;
@@ -434,7 +461,15 @@ static bool riscv_rpmi_validate_config(RiscvRpmiState *s, Error **errp)
         return false;
     }
 
-    return true;
+    if (riscv_rpmi_service_enabled(s, RPMI_SRVGRP_CPPC) &&
+        ranges_overlap(s->shmem_base, s->shmem_size,
+                       s->cppc_fastchan_base, s->cppc_fastchan_size)) {
+        error_setg(errp,
+                   "RPMI shared memory overlaps CPPC fast-channel memory");
+        return false;
+    }
+
+    return riscv_rpmi_validate_cppc_config(s, errp);
 }
 
 static bool riscv_rpmi_add_service_group(RiscvRpmiState *s,
@@ -519,6 +554,11 @@ static void riscv_rpmi_realize(DeviceState *dev, Error **errp)
     memory_region_add_subregion(get_system_memory(), s->shmem_base, &s->shmem);
     s->has_shmem = true;
 
+    if (!riscv_rpmi_cppc_realize_fastchan(s, dev, errp)) {
+        riscv_rpmi_cleanup(s);
+        return;
+    }
+
     if (!riscv_rpmi_init_context(s, errp)) {
         riscv_rpmi_cleanup(s);
     }
diff --git a/hw/misc/riscv_rpmi_cppc.c b/hw/misc/riscv_rpmi_cppc.c
new file mode 100644
index 0000000000..97f47a3102
--- /dev/null
+++ b/hw/misc/riscv_rpmi_cppc.c
@@ -0,0 +1,410 @@
+/*
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ *
+ * RISC-V RPMI CPPC service.
+ *
+ * Copyright (c) 2026 Qualcomm Technologies, Inc.
+ * Author:
+ *  Subrahmanya Lingappa <subrahmanya.lingappa@oss.qualcomm.com>
+ */
+
+#include "qemu/osdep.h"
+#include "riscv_rpmi_internal.h"
+#include "qemu/timer.h"
+#include "system/address-spaces.h"
+
+void riscv_rpmi_cppc_configure(RiscvRpmiState *s,
+                                const RiscvRpmiConfig *cfg)
+{
+    s->cppc_fastchan_base = cfg->cppc_fastchan_base;
+    s->cppc_fastchan_size = cfg->cppc_fastchan_size;
+    s->cppc_perf_request_offset = cfg->cppc_perf_request_offset;
+    s->cppc_perf_feedback_offset = cfg->cppc_perf_feedback_offset;
+    if (cfg->cppc_profile) {
+        s->cppc_profile = *cfg->cppc_profile;
+        s->has_cppc_profile = true;
+    }
+}
+
+static uint64_t riscv_rpmi_cppc_elapsed_ns(int64_t base_ns)
+{
+    int64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+
+    if (now <= base_ns) {
+        return 0;
+    }
+
+    return now - base_ns;
+}
+
+static void riscv_rpmi_cppc_update_delivered_perf(RiscvRpmiState *s,
+                                                   uint32_t hart_index)
+{
+    int64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+    uint64_t elapsed_ns;
+
+    elapsed_ns = riscv_rpmi_cppc_elapsed_ns(
+        s->cppc_delivered_perf_base_ns[hart_index]);
+    s->cppc_delivered_perf[hart_index] +=
+        muldiv64(elapsed_ns, s->cppc_desired_perf[hart_index],
+                 NANOSECONDS_PER_SECOND);
+    s->cppc_delivered_perf_base_ns[hart_index] = now;
+}
+
+static enum rpmi_error riscv_rpmi_cppc_get_reg(
+    void *priv, rpmi_uint32_t reg_id, rpmi_uint32_t hart_index,
+    rpmi_uint64_t *val)
+{
+    RiscvRpmiState *s = priv;
+    uint64_t elapsed_ns;
+    uint64_t desired_perf;
+
+    if (!val || hart_index >= s->hart_count) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    elapsed_ns = riscv_rpmi_cppc_elapsed_ns(s->cppc_counter_base_ns);
+    desired_perf = s->cppc_desired_perf[hart_index];
+
+    switch (reg_id) {
+    case RPMI_CPPC_REFERENCE_PERF_COUNTER:
+        *val = muldiv64(elapsed_ns, s->cppc_profile.reference_perf,
+                        NANOSECONDS_PER_SECOND);
+        return RPMI_SUCCESS;
+    case RPMI_CPPC_DELIVERED_PERF_COUNTER:
+        *val = s->cppc_delivered_perf[hart_index] +
+               muldiv64(riscv_rpmi_cppc_elapsed_ns(
+                            s->cppc_delivered_perf_base_ns[hart_index]),
+                        desired_perf, NANOSECONDS_PER_SECOND);
+        return RPMI_SUCCESS;
+    case RPMI_CPPC_PERF_LIMITED:
+        *val = 0;
+        return RPMI_SUCCESS;
+    default:
+        return RPMI_ERR_NOTSUPP;
+    }
+}
+
+static enum rpmi_error riscv_rpmi_cppc_set_reg(
+    void *priv, rpmi_uint32_t reg_id, rpmi_uint32_t hart_index,
+    rpmi_uint64_t val)
+{
+    RiscvRpmiState *s = priv;
+
+    if (hart_index >= s->hart_count) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    switch (reg_id) {
+    case RPMI_CPPC_DESIRED_PERF:
+        if (val < s->cppc_profile.lowest_perf ||
+            val > s->cppc_profile.highest_perf) {
+            return RPMI_ERR_INVALID_PARAM;
+        }
+        riscv_rpmi_cppc_update_delivered_perf(s, hart_index);
+        s->cppc_desired_perf[hart_index] = val;
+        return RPMI_SUCCESS;
+    default:
+        return RPMI_ERR_DENIED;
+    }
+}
+
+static enum rpmi_error riscv_rpmi_cppc_update_perf(
+    void *priv, rpmi_uint32_t hart_index, rpmi_uint32_t desired_perf)
+{
+    RiscvRpmiState *s = priv;
+
+    if (hart_index >= s->hart_count) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    if (desired_perf < s->cppc_profile.lowest_perf ||
+        desired_perf > s->cppc_profile.highest_perf) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    riscv_rpmi_cppc_update_delivered_perf(s, hart_index);
+    s->cppc_desired_perf[hart_index] = desired_perf;
+    return RPMI_SUCCESS;
+}
+
+static enum rpmi_error riscv_rpmi_cppc_get_current_freq(
+    void *priv, rpmi_uint32_t hart_index, rpmi_uint64_t *current_freq_hz)
+{
+    RiscvRpmiState *s = priv;
+    uint64_t desired_perf;
+    uint64_t nominal_perf;
+    uint64_t nominal_freq_hz;
+
+    if (!current_freq_hz || hart_index >= s->hart_count) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    nominal_perf = s->cppc_profile.nominal_perf;
+    if (!nominal_perf) {
+        return RPMI_ERR_INVALID_PARAM;
+    }
+
+    desired_perf = s->cppc_desired_perf[hart_index];
+    nominal_freq_hz = (uint64_t)s->cppc_profile.nominal_freq *
+                      RPMI_CPPC_FREQ_MHZ_TO_HZ;
+    *current_freq_hz = muldiv64(nominal_freq_hz, desired_perf, nominal_perf);
+    return RPMI_SUCCESS;
+}
+
+static const struct rpmi_cppc_platform_ops riscv_rpmi_cppc_ops = {
+    .cppc_get_reg = riscv_rpmi_cppc_get_reg,
+    .cppc_set_reg = riscv_rpmi_cppc_set_reg,
+    .cppc_update_perf = riscv_rpmi_cppc_update_perf,
+    .cppc_get_current_freq = riscv_rpmi_cppc_get_current_freq,
+};
+static void riscv_rpmi_cppc_reset_state(RiscvRpmiState *s)
+{
+    uint32_t i;
+    int64_t now;
+
+    if (!s->cppc_desired_perf) {
+        return;
+    }
+
+    now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
+    for (i = 0; i < s->hart_count; i++) {
+        uint32_t desired_perf = s->cppc_profile.nominal_perf;
+
+        s->cppc_desired_perf[i] = desired_perf;
+        s->cppc_delivered_perf[i] = 0;
+        s->cppc_delivered_perf_base_ns[i] = now;
+        if (s->cppc_fastchan_shmem) {
+            rpmi_shmem_write(s->cppc_fastchan_shmem,
+                             s->cppc_perf_request_offset +
+                             i * sizeof(union rpmi_cppc_perf_request_fastchan),
+                             &desired_perf, sizeof(desired_perf));
+        }
+    }
+
+    s->cppc_counter_base_ns = now;
+}
+
+static bool riscv_rpmi_cppc_create(RiscvRpmiState *s,
+                                   struct rpmi_service_group **group,
+                                   Error **errp)
+{
+
+    if (!s->hsm) {
+        error_setg(errp, "RPMI CPPC service requires HSM service");
+        return false;
+    }
+
+    if (!s->has_cppc_profile) {
+        error_setg(errp, "RPMI CPPC service requires a CPPC profile");
+        return false;
+    }
+
+    s->cppc_regs = g_new0(struct rpmi_cppc_regs, 1);
+    s->cppc_regs->highest_perf = s->cppc_profile.highest_perf;
+    s->cppc_regs->nominal_perf = s->cppc_profile.nominal_perf;
+    s->cppc_regs->lowest_nonlinear_perf =
+        s->cppc_profile.lowest_nonlinear_perf;
+    s->cppc_regs->lowest_perf = s->cppc_profile.lowest_perf;
+    s->cppc_regs->reference_perf = s->cppc_profile.reference_perf;
+    s->cppc_regs->lowest_freq = s->cppc_profile.lowest_freq;
+    s->cppc_regs->nominal_freq = s->cppc_profile.nominal_freq;
+    s->cppc_regs->transition_latency = s->cppc_profile.transition_latency;
+
+    s->cppc_desired_perf = g_new0(uint32_t, s->hart_count);
+    s->cppc_delivered_perf = g_new0(uint64_t, s->hart_count);
+    s->cppc_delivered_perf_base_ns = g_new0(int64_t, s->hart_count);
+
+    s->cppc_fastchan_shmem =
+        rpmi_shmem_create("rpmi-cppc-fastchan", s->cppc_fastchan_base,
+                          s->cppc_fastchan_size, &rpmi_shmem_qemu_ops, s);
+    if (!s->cppc_fastchan_shmem) {
+        error_setg(errp, "failed to create RPMI CPPC fast channel shmem");
+        g_clear_pointer(&s->cppc_desired_perf, g_free);
+        g_clear_pointer(&s->cppc_delivered_perf, g_free);
+        g_clear_pointer(&s->cppc_delivered_perf_base_ns, g_free);
+        g_clear_pointer(&s->cppc_regs, g_free);
+        return false;
+    }
+
+    *group = rpmi_service_group_cppc_create(s->hsm, s->cppc_regs,
+                                            RPMI_CPPC_PASSIVE_MODE,
+                                            s->cppc_fastchan_shmem,
+                                            s->cppc_perf_request_offset,
+                                            s->cppc_perf_feedback_offset,
+#if defined(RPMI_CPPC_FASTCHAN_DB_REG_WIDTH_08_BITS)
+                                            NULL,
+#endif
+                                            &riscv_rpmi_cppc_ops, s);
+    if (!*group) {
+        rpmi_shmem_destroy(s->cppc_fastchan_shmem);
+        s->cppc_fastchan_shmem = NULL;
+        g_clear_pointer(&s->cppc_desired_perf, g_free);
+        g_clear_pointer(&s->cppc_delivered_perf, g_free);
+        g_clear_pointer(&s->cppc_delivered_perf_base_ns, g_free);
+        g_clear_pointer(&s->cppc_regs, g_free);
+        error_setg(errp, "failed to create RPMI CPPC service group");
+        return false;
+    }
+
+    riscv_rpmi_cppc_reset_state(s);
+    return true;
+}
+
+static void riscv_rpmi_cppc_destroy(RiscvRpmiState *s)
+{
+    if (s->cppc_group) {
+        rpmi_service_group_cppc_destroy(s->cppc_group);
+        s->cppc_group = NULL;
+    }
+
+    if (s->cppc_fastchan_shmem) {
+        rpmi_shmem_destroy(s->cppc_fastchan_shmem);
+        s->cppc_fastchan_shmem = NULL;
+    }
+
+    g_clear_pointer(&s->cppc_desired_perf, g_free);
+    g_clear_pointer(&s->cppc_delivered_perf, g_free);
+    g_clear_pointer(&s->cppc_delivered_perf_base_ns, g_free);
+    g_clear_pointer(&s->cppc_regs, g_free);
+}
+
+bool riscv_rpmi_cppc_add(RiscvRpmiState *s, Error **errp)
+{
+    struct rpmi_service_group *group;
+
+    if (s->cppc_group) {
+        error_setg(errp, "duplicate RPMI CPPC service descriptor");
+        return false;
+    }
+
+    if (!riscv_rpmi_cppc_create(s, &group, errp)) {
+        return false;
+    }
+
+    s->cppc_group = group;
+    if (!riscv_rpmi_context_add_group(s, group, "CPPC", errp)) {
+        riscv_rpmi_cppc_destroy(s);
+        return false;
+    }
+
+    return true;
+}
+
+void riscv_rpmi_cppc_remove(RiscvRpmiState *s)
+{
+    riscv_rpmi_context_remove_group(s, s->cppc_group);
+    riscv_rpmi_cppc_destroy(s);
+}
+
+bool riscv_rpmi_cppc_realize_fastchan(RiscvRpmiState *s, DeviceState *dev,
+                                      Error **errp)
+{
+    g_autofree char *fastchan_name = NULL;
+
+    if (!riscv_rpmi_service_enabled(s, RPMI_SRVGRP_CPPC)) {
+        return true;
+    }
+
+    fastchan_name = g_strdup_printf("rpmi-cppc-fastchan@%" PRIx64,
+                                    s->cppc_fastchan_base);
+    if (!memory_region_init_ram(&s->cppc_fastchan, OBJECT(dev),
+                                fastchan_name, s->cppc_fastchan_size,
+                                errp)) {
+        return false;
+    }
+
+    memory_region_add_subregion(get_system_memory(), s->cppc_fastchan_base,
+                                &s->cppc_fastchan);
+    s->has_cppc_fastchan = true;
+    return true;
+}
+
+void riscv_rpmi_cppc_unrealize_fastchan(RiscvRpmiState *s)
+{
+    if (s->has_cppc_fastchan) {
+        memory_region_del_subregion(get_system_memory(), &s->cppc_fastchan);
+        object_unparent(OBJECT(&s->cppc_fastchan));
+        s->has_cppc_fastchan = false;
+    }
+}
+
+void riscv_rpmi_cppc_reset_fastchan(RiscvRpmiState *s)
+{
+    if (!s->has_cppc_fastchan) {
+        return;
+    }
+
+    memset(memory_region_get_ram_ptr(&s->cppc_fastchan), 0,
+           s->cppc_fastchan_size);
+    memory_region_set_dirty(&s->cppc_fastchan, 0, s->cppc_fastchan_size);
+    riscv_rpmi_cppc_reset_state(s);
+}
+
+bool riscv_rpmi_validate_cppc_config(RiscvRpmiState *s, Error **errp)
+{
+    uint64_t request_end;
+    uint64_t feedback_end;
+    uint64_t request_size = (uint64_t)s->hart_count *
+                            sizeof(union rpmi_cppc_perf_request_fastchan);
+    uint64_t feedback_size = (uint64_t)s->hart_count *
+                             sizeof(struct rpmi_cppc_perf_feedback_fastchan);
+
+    if (!riscv_rpmi_service_enabled(s, RPMI_SRVGRP_CPPC)) {
+        return true;
+    }
+
+    if (!s->hart_count || !s->hart_ids) {
+        error_setg(errp, "RPMI CPPC service requires hart IDs");
+        return false;
+    }
+
+    if (!s->has_cppc_profile) {
+        error_setg(errp, "RPMI CPPC service requires a CPPC profile");
+        return false;
+    }
+
+    if (!s->cppc_profile.highest_perf || !s->cppc_profile.nominal_perf ||
+        !s->cppc_profile.reference_perf) {
+        error_setg(errp,
+                   "RPMI CPPC profile performance values must be non-zero");
+        return false;
+    }
+
+    if (s->cppc_profile.lowest_perf > s->cppc_profile.lowest_nonlinear_perf ||
+        s->cppc_profile.lowest_nonlinear_perf > s->cppc_profile.nominal_perf ||
+        s->cppc_profile.nominal_perf > s->cppc_profile.highest_perf) {
+        error_setg(errp,
+                   "RPMI CPPC profile performance values are inconsistent");
+        return false;
+    }
+
+    if (!s->cppc_fastchan_size ||
+        (s->cppc_fastchan_size & (s->cppc_fastchan_size - 1))) {
+        error_setg(errp, "RPMI CPPC fast channel size must be a power of two");
+        return false;
+    }
+
+    if ((s->cppc_fastchan_base & (RPMI_CPPC_FASTCHAN_SIZE - 1)) ||
+        (s->cppc_perf_request_offset & (RPMI_CPPC_FASTCHAN_SIZE - 1)) ||
+        (s->cppc_perf_feedback_offset & (RPMI_CPPC_FASTCHAN_SIZE - 1))) {
+        error_setg(errp, "RPMI CPPC fast channel addresses must be aligned");
+        return false;
+    }
+
+    request_end = s->cppc_perf_request_offset + request_size;
+    feedback_end = s->cppc_perf_feedback_offset + feedback_size;
+    if (request_end > s->cppc_fastchan_size ||
+        feedback_end > s->cppc_fastchan_size) {
+        error_setg(errp, "RPMI CPPC fast channel regions exceed memory size");
+        return false;
+    }
+
+    if (s->cppc_perf_request_offset < feedback_end &&
+        s->cppc_perf_feedback_offset < request_end) {
+        error_setg(errp, "RPMI CPPC fast channel regions overlap");
+        return false;
+    }
+
+    return true;
+}
diff --git a/hw/misc/riscv_rpmi_internal.h b/hw/misc/riscv_rpmi_internal.h
index 8739c3f041..bab44f88ff 100644
--- a/hw/misc/riscv_rpmi_internal.h
+++ b/hw/misc/riscv_rpmi_internal.h
@@ -16,6 +16,7 @@
 #include "librpmi.h"
 
 #define RPMI_PLAT_INFO "QEMU RISC-V RPMI"
+#define RPMI_CPPC_FREQ_MHZ_TO_HZ 1000000ULL
 
 extern const struct rpmi_shmem_platform_ops rpmi_shmem_qemu_ops;
 bool riscv_rpmi_service_enabled(RiscvRpmiState *s,
@@ -40,4 +41,14 @@ void riscv_rpmi_hsm_resume(RiscvRpmiState *s, uint32_t hart_index,
 bool riscv_rpmi_syssusp_add(RiscvRpmiState *s, Error **errp);
 void riscv_rpmi_syssusp_remove(RiscvRpmiState *s);
 
+void riscv_rpmi_cppc_configure(RiscvRpmiState *s,
+                                const RiscvRpmiConfig *cfg);
+bool riscv_rpmi_cppc_add(RiscvRpmiState *s, Error **errp);
+void riscv_rpmi_cppc_remove(RiscvRpmiState *s);
+bool riscv_rpmi_cppc_realize_fastchan(RiscvRpmiState *s, DeviceState *dev,
+                                      Error **errp);
+void riscv_rpmi_cppc_unrealize_fastchan(RiscvRpmiState *s);
+void riscv_rpmi_cppc_reset_fastchan(RiscvRpmiState *s);
+bool riscv_rpmi_validate_cppc_config(RiscvRpmiState *s, Error **errp);
+
 #endif
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index ea580e475f..d49c88f6eb 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -70,7 +70,8 @@
 
 #define RVSERVER_PLATFORM_BUS_NUM_IRQS         8
 
-#define RVSERVER_RPMI_A2P_REQ_SIZE (16 * RPMI_QUEUE_SLOT_SIZE)
+#define RVSERVER_RPMI_A2P_REQ_SIZE \
+    ((rvserver_ref_memmap[RVSERVER_RPMI_SHMEM].size - 0x2000) / 4)
 #define RVSERVER_RPMI_P2A_REQ_SIZE 0
 
 #define TYPE_RISCV_SERVER_REF_MACHINE MACHINE_TYPE_NAME("riscv-server-ref")
@@ -100,6 +101,7 @@ enum {
     RVSERVER_RTC,
     RVSERVER_IOMMU_SYS,
     RVSERVER_RPMI_SHMEM,
+    RVSERVER_RPMI_CPPC_FASTCHAN,
     RVSERVER_RPMI_DOORBELL,
     RVSERVER_ACLINT,
     RVSERVER_APLIC_M,
@@ -152,6 +154,7 @@ static const MemMapEntry rvserver_ref_memmap[] = {
     [RVSERVER_RTC] =            {   0x101000,        0x1000 },
     [RVSERVER_IOMMU_SYS] =      {   0x102000,        0x1000 },
     [RVSERVER_RPMI_SHMEM] =     {   0x110000,       0x20000 },
+    [RVSERVER_RPMI_CPPC_FASTCHAN] = { 0x130000,      0x4000 },
     [RVSERVER_RPMI_DOORBELL] =  {   0x140000,        0x1000 },
     [RVSERVER_ACLINT] =         {  0x2000000,       0x10000 },
     [RVSERVER_PCIE_PIO] =       {  0x3000000,       0x10000 },
@@ -294,6 +297,19 @@ static void create_fdt_sockets(RISCVServerRefMachineState *s,
 }
 
 #ifdef CONFIG_LIBRPMI
+#define RVSERVER_RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET 0x2000
+
+static const RiscvRpmiCppcProfile rvserver_ref_rpmi_cppc_profile = {
+    .highest_perf = 32,
+    .nominal_perf = 30,
+    .lowest_nonlinear_perf = 8,
+    .lowest_perf = 8,
+    .reference_perf = 1,
+    .lowest_freq = 800,
+    .nominal_freq = 3000,
+    .transition_latency = 0,
+};
+
 static const RiscvRpmiServiceConfig rvserver_ref_rpmi_services[] = {
     {
         .node_name = "sysreset",
@@ -310,6 +326,11 @@ static const RiscvRpmiServiceConfig rvserver_ref_rpmi_services[] = {
         .compatible = "riscv,rpmi-system-suspend",
         .service_group = RPMI_SRVGRP_SYSTEM_SUSPEND,
     },
+    {
+        .node_name = "cppc",
+        .compatible = "riscv,rpmi-cppc",
+        .service_group = RPMI_SRVGRP_CPPC,
+    },
 };
 
 static void rvserver_ref_rpmi_system_reset(void)
@@ -341,6 +362,12 @@ static RiscvRpmiConfig rvserver_ref_rpmi_config(
         .machine_ops = &rvserver_ref_rpmi_machine_ops,
         .hart_ids = hart_ids,
         .hart_count = hart_count,
+        .cppc_fastchan_base = s->memmap[RVSERVER_RPMI_CPPC_FASTCHAN].base,
+        .cppc_fastchan_size = s->memmap[RVSERVER_RPMI_CPPC_FASTCHAN].size,
+        .cppc_perf_request_offset = 0,
+        .cppc_perf_feedback_offset =
+            RVSERVER_RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET,
+        .cppc_profile = &rvserver_ref_rpmi_cppc_profile,
         .services = rvserver_ref_rpmi_services,
         .service_count = ARRAY_SIZE(rvserver_ref_rpmi_services),
     };
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index 53a31d1abd..ba34739d7f 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -112,6 +112,7 @@ static const MemMapEntry virt_memmap[] = {
     [VIRT_FW_CFG] =       { 0x10100000,          0x18 },
     [VIRT_RPMI_SHMEM] =   { 0x10200000,       0x20000 },
     [VIRT_RPMI_DOORBELL] = { 0x10230000,        0x1000 },
+    [VIRT_RPMI_CPPC_FASTCHAN] = { 0x10240000,   0x4000 },
     [VIRT_FLASH] =        { 0x20000000,     0x4000000 },
     [VIRT_IMSIC_M] =      { 0x24000000, VIRT_IMSIC_MAX_SIZE },
     [VIRT_IMSIC_S] =      { 0x28000000, VIRT_IMSIC_MAX_SIZE },
@@ -479,6 +480,19 @@ static void create_fdt_iommu(RISCVVirtState *s, uint16_t bdf)
     s->pci_iommu_bdf = bdf;
 }
 
+#define VIRT_RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET 0x2000
+
+static const RiscvRpmiCppcProfile virt_rpmi_cppc_profile = {
+    .highest_perf = 32,
+    .nominal_perf = 30,
+    .lowest_nonlinear_perf = 8,
+    .lowest_perf = 8,
+    .reference_perf = 1,
+    .lowest_freq = 800,
+    .nominal_freq = 3000,
+    .transition_latency = 0,
+};
+
 static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
     {
         .node_name = "sysreset",
@@ -495,6 +509,11 @@ static const RiscvRpmiServiceConfig virt_rpmi_services[] = {
         .compatible = "riscv,rpmi-system-suspend",
         .service_group = RPMI_SRVGRP_SYSTEM_SUSPEND,
     },
+    {
+        .node_name = "cppc",
+        .compatible = "riscv,rpmi-cppc",
+        .service_group = RPMI_SRVGRP_CPPC,
+    },
 };
 
 static uint32_t virt_rpmi_service_count(void)
@@ -531,6 +550,12 @@ static RiscvRpmiConfig virt_rpmi_config(RISCVVirtState *s,
         .machine_ops = &virt_rpmi_machine_ops,
         .hart_ids = hart_ids,
         .hart_count = hart_count,
+        .cppc_fastchan_base = s->memmap[VIRT_RPMI_CPPC_FASTCHAN].base,
+        .cppc_fastchan_size = s->memmap[VIRT_RPMI_CPPC_FASTCHAN].size,
+        .cppc_perf_request_offset = 0,
+        .cppc_perf_feedback_offset =
+            VIRT_RPMI_CPPC_FASTCHAN_FEEDBACK_OFFSET,
+        .cppc_profile = &virt_rpmi_cppc_profile,
         .services = virt_rpmi_services,
         .service_count = virt_rpmi_service_count(),
     };
diff --git a/include/hw/misc/riscv_rpmi.h b/include/hw/misc/riscv_rpmi.h
index 3aaaaf68ae..5bd6992e9c 100644
--- a/include/hw/misc/riscv_rpmi.h
+++ b/include/hw/misc/riscv_rpmi.h
@@ -24,6 +24,7 @@ enum rpmi_servicegroup_id {
     RPMI_SRVGRP_SYSTEM_RESET = 0x0003,
     RPMI_SRVGRP_SYSTEM_SUSPEND = 0x0004,
     RPMI_SRVGRP_HSM = 0x0005,
+    RPMI_SRVGRP_CPPC = 0x0006,
 };
 #endif
 
@@ -44,9 +45,20 @@ struct rpmi_context;
 struct rpmi_service_group;
 struct rpmi_shmem;
 struct rpmi_transport;
+struct rpmi_cppc_regs;
 struct rpmi_hsm;
 typedef struct RiscvRpmiHsmHart RiscvRpmiHsmHart;
 
+typedef struct RiscvRpmiCppcProfile {
+    uint32_t highest_perf;
+    uint32_t nominal_perf;
+    uint32_t lowest_nonlinear_perf;
+    uint32_t lowest_perf;
+    uint32_t reference_perf;
+    uint32_t lowest_freq;
+    uint32_t nominal_freq;
+    uint32_t transition_latency;
+} RiscvRpmiCppcProfile;
 typedef struct RiscvRpmiMachineOps {
     void (*system_reset)(void);
     void (*system_shutdown)(void);
@@ -68,6 +80,11 @@ typedef struct RiscvRpmiConfig {
     uint32_t p2a_req_size;
     const char *platform_info;
     const RiscvRpmiMachineOps *machine_ops;
+    hwaddr cppc_fastchan_base;
+    hwaddr cppc_fastchan_size;
+    uint64_t cppc_perf_request_offset;
+    uint64_t cppc_perf_feedback_offset;
+    const RiscvRpmiCppcProfile *cppc_profile;
     const uint32_t *hart_ids;
     uint32_t hart_count;
     const RiscvRpmiServiceConfig *services;
@@ -85,17 +102,32 @@ struct RiscvRpmiState {
     uint32_t p2a_req_size;
     char *platform_info;
     const RiscvRpmiMachineOps *machine_ops;
+    hwaddr cppc_fastchan_base;
+    hwaddr cppc_fastchan_size;
+    uint64_t cppc_perf_request_offset;
+    uint64_t cppc_perf_feedback_offset;
+    RiscvRpmiCppcProfile cppc_profile;
+    bool has_cppc_profile;
+    MemoryRegion cppc_fastchan;
+    struct rpmi_shmem *cppc_fastchan_shmem;
     struct rpmi_service_group *sysreset_group;
     struct rpmi_service_group *syssusp_group;
     struct rpmi_hsm *hsm;
     struct rpmi_service_group *hsm_group;
     RiscvRpmiHsmHart *hsm_harts;
     bool syssusp_event_pending;
+    struct rpmi_cppc_regs *cppc_regs;
+    uint32_t *cppc_desired_perf;
+    uint64_t *cppc_delivered_perf;
+    int64_t *cppc_delivered_perf_base_ns;
+    int64_t cppc_counter_base_ns;
+    struct rpmi_service_group *cppc_group;
     Notifier wakeup_notifier;
     QEMUTimer *wakeup_timer;
     bool syssusp_resume_pending;
     uint32_t syssusp_resume_hart_index;
     uint64_t syssusp_resume_addr;
+    bool has_cppc_fastchan;
     uint32_t *hart_ids;
     uint32_t hart_count;
     const RiscvRpmiServiceConfig *services;
diff --git a/include/hw/riscv/virt.h b/include/hw/riscv/virt.h
index c9fb118fc8..6d78be4c68 100644
--- a/include/hw/riscv/virt.h
+++ b/include/hw/riscv/virt.h
@@ -85,6 +85,7 @@ enum {
     VIRT_FW_CFG,
     VIRT_RPMI_SHMEM,
     VIRT_RPMI_DOORBELL,
+    VIRT_RPMI_CPPC_FASTCHAN,
     VIRT_IMSIC_M,
     VIRT_IMSIC_S,
     VIRT_FLASH,
-- 
2.43.0


