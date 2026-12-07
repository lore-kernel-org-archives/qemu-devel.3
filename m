Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5F2606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lmhc/vBl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQp2kFXw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY2Z-0001zC-TG; Mon, 07 Dec 2026 07:42:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1u-0001g5-3P
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1r-0006zm-7q
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:16 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ4Ss2876567
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:41:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 E5EqOtAr3tryFdnOIHx9Li9NH6jQT89Sb1f0GQL7k50=; b=Lmhc/vBlh89YBen5
 1CYy9HoSJwnxLAkXv4CM8nw1SpaHNREPWrRkQWLcsJbBzA4WyewRQF4SyQP6tON+
 npwpWYNjay8VfXHXwn/JScvKd3gq/pegfalIQk3Tp5fd8AsyicTqrTvZYsFNienH
 LNWXEwtllImS0B/4afCe+IL0XmtZUNDvPRejfrN8EZ31va/aWnpO/Qq6MCQkurE5
 z5cuekKGL4lWVnc32hpoEurWrWaNd3IMAnqooLQY9hLyzv5KutqdJ1dm9kMWCpWh
 QSELzTPjs/oAEA6xU3YzBrSPFqZUTJxstw4rYbTicFs6yo8IYY6RCwFf/wujBPQb
 tN1CAA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8pp1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:41:14 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99076c676cbso640791241.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647274; x=1797252074; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E5EqOtAr3tryFdnOIHx9Li9NH6jQT89Sb1f0GQL7k50=;
 b=QQp2kFXwr7X0yeOnGmk8b5uGA46F6WYJhLQCWgOQFaCO/8cnS/BpPg9Vwc4nhxkCpP
 nZTTAeEfSg3ISNnYuCYzr9x+l3Ai8q2/0lvzjg215ftnltACwq3OUaAULB8qLV1FC3LY
 ZMKwF6DOEGnuIbKADWHSNNi0DJm9cbLp9DZh2BYMJUWRn83arhHi+J1j5N07mPHrPt+l
 o9ZoabqWB9Rr9f3piIUoXm+NGc1GYkerTs5U/lapeEzxhI0gfiQO7cHEe6cLCAFLRtbI
 w7/B5dm9gh28FyYlNhXMyHFo6a3gC57FXwkyytRjH2OTCJrglA48Lk5dFD4501HaZwvQ
 4cNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647274; x=1797252074;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E5EqOtAr3tryFdnOIHx9Li9NH6jQT89Sb1f0GQL7k50=;
 b=quoMR3LyJWIzMpJd/xfPCJ+LIMsmv+N124uv6ihyJTAuXzxUYW51Mu+j0zOwZv8+sU
 tPbhkRRTWTTqqU+I7vu2duqGoB7+UN0ghFVyRm5qmHTmNywYyQR+pGk8KhOsfAUPBrLz
 dU+6kDjO+IUsQjTiBeWs9TUN1gsHvAQBWVnF/mjKsdjU2zmdmhKEaHbdy/4yZ5hDqof7
 O3bvjDF50P6Sxiwr4rrfZHA3HbksyY8++ajUgsv2JyGm634VJkR86Jd0Rk8J2W8opTyn
 qQPgnapmFgkDEngdNAuam2kYsiYq2D32L44QE4o2/ju/EjMuxtlau0ztAldbDpDZzqTI
 tVmA==
X-Gm-Message-State: AB4q+uF3TT3gYKn5IKcBNfquPf2NUBkT5YxfrNjOwMEPigUV7iJiecF7
 7fffZz3Sqa16rLLGeeXU8D4btnmrXs61Gb2tVnLu2G69EVjnZx0wjZc/3/nMez3vFi6q6gG/538
 lL59nOyB96P1QsTmxP/hBfoYWpV+VB22tpNO+iZvSSLIQCDrZmkYZaRYWlNqnTZrpSQ==
X-Gm-Gg: AZFdTZfDXvF8S9EE1r56r5XhXyRJEQwaJbkAouTc8XLo/j7XawDEqS8PmsBSpom2vlp
 vUnzft6WwCAv2pOZ2uxvzqst0L8YzdJ7Z4S6h+L2oqTHU6ZOa2VQD+RbLTTbYQAlgyPhc3X6vHA
 LUu5SImU91mQkEx9/vXyFID3KaJEnxbsESNBEfNtDFNohbRgNX9F3ikLls+9hxtosVnTolPWEJi
 cJlYZGnKuvjFrdjKBR/2Vl8iWRexmZQj5lQUvIartzs1bYE9y1COajqS19TQTIu2H1I8M+6R3jY
 lliLBZSopSOlM1BQ4IVV2PttEauPd+FhfDz0yjBafh0adB0u5OYgDgJ8dTgT8TyQjoVBe+YPWGA
 9nhIYQgh9OVciVL7Z5QU8xM/+NivoPUyPo5kNXq1opzXui01TJd7a8kxb7M5if31fndSXKZw7+L
 1zrX6VmDMCyZlwmw==
X-Received: by 2002:a05:6102:6449:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7db2399c351mr1310689137.10.1796647273406; 
 Mon, 07 Dec 2026 04:41:13 -0800 (PST)
X-Received: by 2002:a05:6102:6449:b0:7db:2399:bf17 with SMTP id
 ada2fe7eead31-7db2399c351mr1310666137.10.1796647272745; 
 Mon, 07 Dec 2026 04:41:12 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm25044796f8f.53.2026.12.07.04.41.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:41:12 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 4/7] accel/tcg: Move the xxhash TB hash to tb-hash-func.h
Date: Mon,  7 Dec 2026 13:40:38 +0100
Message-ID: <20261207124042.12364-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX61Q1MzmQQbmB
 pli2VWtSUcyVUgE/e0+sNtgI927WVQtY+qm0Kk3nUwHe6LP2sl+3LTxP6S+1+iog2NR922wTyOF
 CoeJetTPhk3nN6mbitGKdYYikf0BY2I=
X-Proofpoint-ORIG-GUID: BivLqUq54K0liuNJheWhi5b7q8mcjR0a
X-Proofpoint-GUID: BivLqUq54K0liuNJheWhi5b7q8mcjR0a
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a96a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=W17OisgLOsCAAuqHouAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX2yR7MMoTB8Ha
 7zJMDSiTPRNHzHivFcPdfXXnSyqigV3IVpv8FMq2Zsi2rZ376SH26cy+OZXIjZGBLLzq6g+r9bL
 Q95/SheYQdmW00qvCVQ9QEbUDa/XBr+lk45LSGpeOyo4IVf2+R6G0EaRQyS0E9R5mHeV1t15Re6
 6wRxBIh9Q5V8oJjXSdf1qVwOorfqVTqlnt+baFsY5Ba1OwW+Vo/BOlK/RX7lz7Vi91+l4Zolm7r
 lGPYN/KhY+fCAGzuS7JpoJbFd/L2xSRP3UBO1rTmYu01Tr1/TGSYOa2qzctIiEP1wjuPeqi+neT
 VZ1ZAsrRgPCdPMrd5Rcsy3/l4V6sROIM+8SUZ22UhPyNtcxJqMJ0o5qIlQGIn+ZmTPRoj7HNW6A
 aVFHvEicuTF8CQOIu5h4+rSn9eWUj634ZmdAR/JWM7bklBS8FEPoEctqqcxStQbFH/BtE+xhQ87
 bC7JuZKe2MkclJ/qPhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tb-hash.h is target specific. Move the hash computation to a new
target-independent header, so it can be used by a benchmark.

No functional change.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash-func.h | 20 ++++++++++++++++++++
 accel/tcg/tb-hash.h      |  5 ++---
 2 files changed, 22 insertions(+), 3 deletions(-)
 create mode 100644 accel/tcg/tb-hash-func.h

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
new file mode 100644
index 000000000000..5461b9c1f4f6
--- /dev/null
+++ b/accel/tcg/tb-hash-func.h
@@ -0,0 +1,20 @@
+/*
+ * TranslationBlock hash functions, target independent.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef ACCEL_TCG_TB_HASH_FUNC_H
+#define ACCEL_TCG_TB_HASH_FUNC_H
+
+#include "qemu/xxhash.h"
+
+static inline
+uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
+                             uint64_t flags, uint64_t flags2, uint32_t cflags)
+{
+    /* Fold the upper flag bits into the cflags slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+}
+
+#endif
diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 61bd5ef90bfe..686a21977860 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -23,7 +23,7 @@
 #include "exec/vaddr.h"
 #include "exec/target_page.h"
 #include "exec/translation-block.h"
-#include "qemu/xxhash.h"
+#include "tb-hash-func.h"
 #include "tb-jmp-cache.h"
 
 #ifdef CONFIG_SOFTMMU
@@ -65,8 +65,7 @@ static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
                       uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
-    /* Fold the upper flag bits into the cflags slot. */
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags ^ (flags >> 32));
+    return tb_hash_func_xxhash(phys_pc, pc, flags, flags2, cflags);
 }
 
 #endif
-- 
2.55.0


