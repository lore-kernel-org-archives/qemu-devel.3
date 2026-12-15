Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCE5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5k5Aflz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QqkIcK0c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdb8O-0007Ua-Vp; Tue, 15 Dec 2026 17:36:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdb8J-0007U6-C6
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:36:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdb8H-00031U-7n
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:36:31 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH6SK1462508
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:36:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=huWJn2hOEgAZuAfa8Uu2fl
 xXE1jBOzCVO769DBKRrFw=; b=L5k5AflziUALadNbyYG4TGTDhGACLwSxanD4tK
 BeBkOhybz5NFG+BZD5JOL42Ri1siCmnWp5CwZFs6pFt0UOpJXi+T/sTjLFA6ZDnQ
 MGg6MB6ngIrk2Mb/jkxKiz+/1sVON1VBL4C90MLUMIBQprT9+1aQazSN1QQpEERZ
 xVEFyvuFGsZhZ/ezmL/R6jralT5f18rIpujb+3MQXZcIsqpD5Ff0l3b64KhCk7L+
 RpwVRs1/oUFx1fLnxLw+tYratDbC7TDS+9NOjr38C6qQbvTsmGgYfegI8jl7wJhv
 c2L1f2HuFYVwpLyAk9diiPJvbPLwdSS++ZjZaJf0dWyWTuPQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49e0x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:36:26 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55fc89a25dcso31044031cf.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374186; x=1797978986; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=huWJn2hOEgAZuAfa8Uu2flxXE1jBOzCVO769DBKRrFw=;
 b=QqkIcK0cI6Cunnqih13/nle4rahqGaPx651X7k/ufmyV9wKP1qNS1UuxJ0D+mcsfMF
 41HI+f5YvFMjdsjzjQpdTE2GcZE5JsUklLChOCGjTfJ9Vcics6Z8m6a+NV/TswopkVjv
 4wrLeiNLUYAKCFdFdWLRxFdAAxxplg2BKNytdgQEUa5dD5oikgVQrU8Nz1wsWlkLsMdz
 WUGEeLu8LV9GTA5Pu1xVBOpAiY2B8xWZV0/XnKpKz4apgZrsacKjT+IXiaiJPBH+9SEK
 XUs1qPLSs40ypPtxXZnpEJIJnKeic686MYye25f1UpNAsJkmRNhPOq//+M5Uueyhd07A
 Hnzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374186; x=1797978986;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=huWJn2hOEgAZuAfa8Uu2flxXE1jBOzCVO769DBKRrFw=;
 b=eRxI0B0emUaGTLr0JWp97gbbPEMVV+1rgWZWVwZ8rB9qWpWDF7zs0zin6bezDOS0H7
 ARdYYcbQ06gjqj0E0gDhoFGyWHj3FWO0fyuRwwUjEg1tpJ4FCO6LXMQVTGo7lNXputVS
 f4S5vwr3CYSpMHDJ07gvJHSGp6gKcUmXBs9roNvFc66B7Knc2VnviyhRzF+xRIysQsNv
 qdxJvOOxdfb/gjO1YHFD11G3QOlbcMasZtTTntMw6AVO4eMP0HBIA0lDrkqQJ6qfBIu4
 CH/Bduy+VLf8kO2ShVzAjEtrB3evVMSrao1Kn3KT1kgjMLT2GW7KUAb0EGAP5+ZmOfDL
 7nzA==
X-Gm-Message-State: AB4q+uG8tNH4n6xhLe9Y2dMtyxxTzBS9f6yVHGVwYA0Sfbaci5Z5gZvN
 VmPGCOrDO+fVp9kCPlt6VsaKZ6PaSLWecP1bcCJkTWKMs5Xe89tFvgPx7tc6m4JQqS90tnsuOCw
 FpBZ7raNf99dJTcMF5qBN7XuNkGk4Bogs25sHEupLQ5piT11YUjPzPYcUv9S4RSiNkzr7
X-Gm-Gg: AZFdTZdQy4t9fmm5Ws6A6OSIh/cMw5/4y8ZDEgfY8qZeR/JeWj5e5WCY983AOmJKtFH
 mtp4nktAcWrhmk8/0R91LI+RU4FdD8Yxjxou/0ssgjy4NSAilgpPseqQeRGlE1llybQGcijprAK
 3S71ExKKgPUfshuTZDrNnL/bd5QFDIxTjxk33K5eVgPEQXJrcacTVo3nIwNb/OyCY6fuHkFNR35
 8NpOLd2O95b1BfBh+frNycg/aa26m3kRqZVJMpIgG7acu389Ds1TQXboYnaxCnBLtPPFAMSVBZ3
 hGgvJuBBLfWkV5IlbsfedwW5QoeJvfmuxFyOgxnOXTizgvX+irbsXuOJUrIQEgCump1qWr6lW0b
 aLMBT+xsgMU23IZDGJ5YOCyzDl35WMtVRkzpy8F0A8+1PsHlBEpShYlSWdQQXh32n9sEDlzwM56
 EC6bZl6UBezjZGLGW2g8Uqak3G
X-Received: by 2002:a05:622a:30c:b0:560:1fe9:3fc5 with SMTP id
 d75a77b69052e-5603fdc6105mr2638021cf.11.1797374185729; 
 Tue, 15 Dec 2026 14:36:25 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:560:1fe9:3fc5 with SMTP id
 d75a77b69052e-5603fdc6105mr2637661cf.11.1797374185162; 
 Tue, 15 Dec 2026 14:36:25 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfc2144sm72883775e9.8.2026.12.15.14.36.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 14:36:24 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, qemu-riscv@nongnu.org,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Chao Liu <chao.liu@processmission.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] target/riscv: Use host carry-less multiply for Zvbc helpers
Date: Tue, 15 Dec 2026 23:36:22 +0100
Message-ID: <20261215223623.296-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyzKvHLlnsaR2
 0BEeBvC+VtZV6FRu5X0sW4X46VNDu3EvzPjyzkZ5yYECd73MLFtNnQ+YQ4fO9ePUbrcEXAvnCmE
 tvSMD5tUzdKyXJGi6yOsqt4OdE3VFq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyXveltEcbQxO
 Ud/YTyNbCx4R7v3B924MYnmIRjAuvF8eqFnGElu2uVDSwrczXbsvnKE214ng8BjkmX4BJq9AWgn
 PiZ9vG6wYBRihOGiblMZlLIUSGl9qoXI3E1HuMbl7KNd8zn6Vv1O3B+HDZTAJzYK4Sdqv7/QBdp
 iCkVOdY6w8m9FKzeD2DreP8Bu/JB0lauyvQGThDrBXLVpZ+XM8vhltqtvJVqm3ac9NFJwaUOU0e
 VFn5Q5gF65zhuZjB3QRL0PBROv9Hgonf37+/86TIrwBowURK9+G4NisITiqSJRXHLlljKCjmoGW
 /Pj8OS1SSLw7V6jaUd1HQLTWg6gbthHW8peEEFmaXQGk+R3XbNnBKWwLS/LhSlOlqrdmuv5Rs2V
 yIyI9MwSuG1DTyWDckWiTqgzOSMizJjhS8RfVnlVHaPTzX4Ajr214hufCEKC6D+bHuVIv9ht2kw
 RPAmcgvuEcWrkU142JQ==
X-Proofpoint-ORIG-GUID: 9CucJobIFso2fxi7gKZJwnhn5O69Sx-k
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21c0ea cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=3G_zmSyvHGMI6PF1Z7cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 9CucJobIFso2fxi7gKZJwnhn5O69Sx-k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Use clmul_64() for vclmul[h].{vv,vx} when the host has carry-less
multiply instructions. Otherwise keep the single-half loops:
clmul_64_gen() computes both halves and is slower.

Note: HAVE_CLMUL_ACCEL is evaluated twice, but the compiler merges
the two; the outer one only selects the cheaper single-half software
fallback.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 target/riscv/tcg/vcrypto_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/riscv/tcg/vcrypto_helper.c b/target/riscv/tcg/vcrypto_helper.c
index 9a0d9b4f536b..5136ed022251 100644
--- a/target/riscv/tcg/vcrypto_helper.c
+++ b/target/riscv/tcg/vcrypto_helper.c
@@ -24,6 +24,7 @@
 #include "cpu.h"
 #include "crypto/aes.h"
 #include "crypto/aes-round.h"
+#include "crypto/clmul.h"
 #include "crypto/sm4.h"
 #include "exec/memop.h"
 #include "exec/helper-proto.h"
@@ -33,6 +34,10 @@
 static uint64_t clmul64(uint64_t y, uint64_t x)
 {
     uint64_t result = 0;
+
+    if (HAVE_CLMUL_ACCEL) {
+        return int128_getlo(clmul_64(y, x));
+    }
     for (int j = 63; j >= 0; j--) {
         if ((y >> j) & 1) {
             result ^= (x << j);
@@ -44,6 +49,10 @@ static uint64_t clmul64(uint64_t y, uint64_t x)
 static uint64_t clmulh64(uint64_t y, uint64_t x)
 {
     uint64_t result = 0;
+
+    if (HAVE_CLMUL_ACCEL) {
+        return int128_gethi(clmul_64(y, x));
+    }
     for (int j = 63; j >= 1; j--) {
         if ((y >> j) & 1) {
             result ^= (x >> (64 - j));
-- 
2.55.0


