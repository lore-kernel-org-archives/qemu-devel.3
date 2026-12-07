Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C774F606A32F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:42:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nOSTjlWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj6Tl2uT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY2s-0002JR-54; Mon, 07 Dec 2026 07:42:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY2E-0001uL-JC
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY2C-000716-Tq
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:38 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ2ci2876379
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 WgDZD18131+MyeV6zRETOg5Vv3Rk5my8MN8nqW+AnPE=; b=nOSTjlWZp4bG81qF
 kqYUxhcQRRXNNPcxeTsSDB7meDcW9GX7UVm/Ttu0v701JoxxiT1dP/uPIhpdwEt4
 HtMW9arrRolaHwjdppYLMTbQOUpt3gqkmmWno6UbwbwTFcxC0YTbIJ4iXNOGROph
 5DYOmVEgIxgcmo4Y5WOcTqBvE10Z1IZY4ROiYBkjUQDdaQIyU/NUlov1DjavnpOg
 +eXa1NWlLbs4GObfOtfGLr9wXP6Tj0VMuZVgIAkgur9OcSG28o0XUTZAaGMaxynB
 dRW4/QW6YVfaRdMtgBodRQsW15P+J0iIwtryaj16U5BW6xmNEghIi+zoBAAfEFTf
 /P75gg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8qkw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:41:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f20addba1so504087085a.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647295; x=1797252095; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WgDZD18131+MyeV6zRETOg5Vv3Rk5my8MN8nqW+AnPE=;
 b=Hj6Tl2uTSzA3WMoYXvVPA5olC34gpeBXSRDdp/ZmJ6GGSLsb+ebUDxQLsWqSdaH53V
 X5UfiCnINWL0m5J3HjdQB1qomnyV264YP9fH+vqX2QCFDkwXpuYvatmdfSEwV5qMU2IC
 nX26EB7uojeLDFyYQTO8NC6GGL7YUjb5s00UezRR2S6URuxDqA45Zh8gbFw16EA+4ywO
 uZhBhk8uOq1fe+NW+utSXbmVfJXm61eCaypTMQRSUk4f4MYLqp5zHzoPNIjt3wk9Y+3e
 Hm5I6EkCGKQdXf1pKfN0VmJiRJDh+B4l/wWTqUiscMa6JKURmmBXUagZ9+hWXl5BMj0L
 ZuAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647295; x=1797252095;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WgDZD18131+MyeV6zRETOg5Vv3Rk5my8MN8nqW+AnPE=;
 b=135UTC2eD43iAfGTpnmkyq5nRe2+XWvGGzyVZc+NMnWuptjQRN3wd7lm9WoPDtNSiK
 va0XshcywHKMmPLjPOJuoDRhwSp4qWm9xjBYlK4NgHqUpywd4rGM0G+8jCjrqdsiy58j
 u2M4eZswDTZD9BFpWAy+pEiKQ48u2vMOjIQl82HLIn/9ZVPnmsNWFimhSbn9VxwbHvlx
 0ka1xTyOBwVZMwQnoXhG+t+qdo/b37spB1oQAXWzSPm0mzymhO3o5jTmaMMpXg8AHh/8
 XSCorN+7knLsJX6UchQCEeQc+oUgL6QCrd3Nhox7hPcEMamNNf/lOttlgdpV/SYaqOFB
 wa1g==
X-Gm-Message-State: APuU4Z9X5uwyWMtDiENJVKDkwabZRzV9YuiZuf40mWX2xnbgA/fiAdhp
 gcNtjU9IVgLKqkH4az9DHyppiaDs9CPPE9a6M+smpHw3OiXhtl8x8PDqD5Iz5FyC9bKM/DQM692
 sMjin+AY0wT+Y8nAsjPmZspQNYdIQHbBkkj2Q/NfwJEPNxY3/qxCxiRJ0f0yRT7gQBg==
X-Gm-Gg: AZFdTZforr+rSe535ZylNDltxhh1SGeyRk4AsQjbC3u2eIRaAFmqF6ho7KQAFIcPXmf
 CA/i0pZTflqf8Kr+8LBmtYNmeDeDiwazRddCF6qDAo2/qKxhEfAOMUoMQvBKC/XWtvyYrxvkPP9
 cHWTGW2HHU586saGC1XDvC5dMjBnBHU+Sn39sUrZ/Z0H2AV7BrCjvEHWUEaY68WtLCXwsquSg3u
 nvtGF6z/yjS09FjEAVYz38ymS4pwI6CmZaIN9eJRAgkNxkQ1IkcXNkWDQuv61IGNv7ni9VsQbzm
 6NuwvWPdAXRvCBilIHlOAkmnd95OaCAzFg3ykMj1vBE7+/wPgOdl2k6W5pERt4svkiLYByXzn74
 Nkp1T8+8EaVgFQxGJ5Q46HQR8ml57cL21OMJKJ0RuUicq+hsjHfGR7brXLH/cDI6nItNyQCc7HX
 yaK28/Wvy+4n0YDQ==
X-Received: by 2002:a05:620a:130b:b0:94a:7665:6ea1 with SMTP id
 af79cd13be357-94a82790e71mr1535066985a.25.1796647295197; 
 Mon, 07 Dec 2026 04:41:35 -0800 (PST)
X-Received: by 2002:a05:620a:130b:b0:94a:7665:6ea1 with SMTP id
 af79cd13be357-94a82790e71mr1535065085a.25.1796647294757; 
 Mon, 07 Dec 2026 04:41:34 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf1679cc8sm153611525e9.0.2026.12.07.04.41.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:41:34 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 7/7] accel/tcg: Use AES rounds in tb_hash_func() when the host
 has them
Date: Mon,  7 Dec 2026 13:40:41 +0100
Message-ID: <20261207124042.12364-8-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX3bIwQwZslAaQ
 RJD756st6/jIfVLE9y9ZXUml0MMjL8O4fGCfVmdpwrz5iGjoxRbQ7+LUKwBERRpis0TBhwRDG8j
 CyPUlt9Ca4gTIuNyJdfZGMVxELwVHc0=
X-Proofpoint-ORIG-GUID: _BwpDjii05YWp6ky9FUEdOvReVJjLcKD
X-Proofpoint-GUID: _BwpDjii05YWp6ky9FUEdOvReVJjLcKD
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a97f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=kFdOcD035PdmJkNol3MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxShzW7WnJlFI
 cbPgLKu4VV2HAPFk9zISlTvxqKQVW4RLJIZwuTkQGMJyh2xs+xT28sSR1Nin/2oHabmVWTuEUEj
 iwWilOXtLQfXyr+cAr+ZiVgwaM3OixNWUCvVN7lDmRhn0bru1vWo4Dap8aRqlegWM7TL+kVaKxv
 Gy23OOtuwm3OKWDGX+9KYPRoH9o1U8SJ4rzhqx/3Z7Vsxb7MINKvMec+rOriquwb58T0Q0aOm14
 l3BWHPWggeuM2HjwhtOfwR6x3aq32nMueDZTKTD9rK9MjQVjVsOjkKJUyI+FDzodsAB90NYBP15
 WVUOOPw3cIsZzfV8IS3Y8D/JUT7F5NscMVjFbBdzFu5lOhhVEk1cssiCSfRNHRAJj+5cCuBYOXa
 jBFv1YGxo79o9U3hiB3CmxfAmofuviPq9Q1AfB+Jqwo15ZroTJ7Cx6jMWN303qsIxCDdgzqjI4d
 strkqcq1uIYjywp4zhw==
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

Add tb_hash_func_aes(), mixing the 288 input bits with four AES
rounds: phys_pc and pc are the initial state; flags and flags2,
then cflags, then a constant (fractional bits of π) and zero are
the round keys.

tb_hash_func() uses it when HAVE_AES_ACCEL, else the xxhash variant.

Three rounds are insufficient: cflags bit 8 then never affects the
result. With four, the worst input bit flips 15.94 of 32 output bits.

tb-hash-bench on an Apple M1 Pro (median, ns per hash):

                 xxhash     aes
    latency        13.8     8.7
    throughput      4.4     1.05

Average TB hash chain length after booting a guest:

             xxhash / aes
  aarch64     1.049 / 1.030 (TB counts differ between runs)
  mips64el    1.033 / 1.031
  x86_64      1.083 / 1.083

Boot time speedup was not measured.

AI-used-for: code, tests
Suggested-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 accel/tcg/tb-hash-func.h    | 32 ++++++++++++++++++++++++++++++++
 accel/tcg/tb-hash.h         |  3 +++
 tests/bench/tb-hash-bench.c |  2 ++
 3 files changed, 37 insertions(+)

diff --git a/accel/tcg/tb-hash-func.h b/accel/tcg/tb-hash-func.h
index 69d0b2d2158c..95a1d4085d40 100644
--- a/accel/tcg/tb-hash-func.h
+++ b/accel/tcg/tb-hash-func.h
@@ -8,6 +8,7 @@
 #define ACCEL_TCG_TB_HASH_FUNC_H
 
 #include "qemu/xxhash.h"
+#include "crypto/aes-round.h"
 
 static inline
 uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
@@ -18,4 +19,35 @@ uint32_t tb_hash_func_xxhash(uint64_t phys_pc, uint64_t pc,
            ^ qemu_xxhash2(flags >> 32);
 }
 
+/*
+ * Fractional bits of pi (the Blowfish P-array),
+ * used as round key by tb_hash_func_aes().
+ */
+#define TB_HASH_AES_K2_LO   0x243f6a8885a308d3ull
+#define TB_HASH_AES_K2_HI   0x13198a2e03707344ull
+
+/*
+ * Mix the 288 bits of input with four AES rounds. The inputs are
+ * injected as round keys (XORed between rounds); the last two rounds
+ * diffuse the late inputs over the whole state, the constant only
+ * breaks the symmetry between rounds. Not cryptographic.
+ */
+static inline
+uint32_t tb_hash_func_aes(uint64_t phys_pc, uint64_t pc,
+                          uint64_t flags, uint64_t flags2, uint32_t cflags)
+{
+    AESState s = { .d = { phys_pc, pc } };
+    const AESState k0 = { .d = { flags, flags2 } };
+    const AESState k1 = { .d = { cflags, 0 } };
+    const AESState k2 = { .d = { TB_HASH_AES_K2_LO, TB_HASH_AES_K2_HI } };
+    const AESState k3 = { };
+
+    aesenc_SB_SR_MC_AK(&s, &s, &k0, false);
+    aesenc_SB_SR_MC_AK(&s, &s, &k1, false);
+    aesenc_SB_SR_MC_AK(&s, &s, &k2, false);
+    aesenc_SB_SR_MC_AK(&s, &s, &k3, false);
+
+    return s.w[0];
+}
+
 #endif
diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index 686a21977860..3b77a66f2e13 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -65,6 +65,9 @@ static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
                       uint64_t flags, uint64_t flags2, uint32_t cflags)
 {
+    if (HAVE_AES_ACCEL) {
+        return tb_hash_func_aes(phys_pc, pc, flags, flags2, cflags);
+    }
     return tb_hash_func_xxhash(phys_pc, pc, flags, flags2, cflags);
 }
 
diff --git a/tests/bench/tb-hash-bench.c b/tests/bench/tb-hash-bench.c
index 5084604baa13..4ed0fdff4616 100644
--- a/tests/bench/tb-hash-bench.c
+++ b/tests/bench/tb-hash-bench.c
@@ -58,6 +58,7 @@ static QEMU_ALWAYS_INLINE void measure(hash_fn fn, double *lat, double *thr)
         measure(f, lat, thr); \
     }
 VARIANT(xxhash, tb_hash_func_xxhash)
+VARIANT(aes, tb_hash_func_aes)
 
 static const struct {
     const char *name;
@@ -65,6 +66,7 @@ static const struct {
     void (*measure)(double *lat, double *thr);
 } variants[] = {
     { "xxhash", tb_hash_func_xxhash, measure_xxhash },
+    { "aes", tb_hash_func_aes, measure_aes },
 };
 
 static int cmp_double(const void *a, const void *b)
-- 
2.55.0


