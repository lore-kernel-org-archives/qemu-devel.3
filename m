Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03533606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BhJkm4Ss;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e4qs2HG+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY2Z-0001z6-2H; Mon, 07 Dec 2026 07:42:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY22-0001jk-Lh
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:30 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY20-000701-9o
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:26 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7CdPrD3642118
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vm07UtxVsbIu3Pl0GcBP8QPkGAK3Avx8+oQU5oK9wPo=; b=BhJkm4Ss405dN1ml
 RKW6ueezqE+YB0wA57j717veqdQCwOr7+c7T01LGUd6SH8r84IkNYw2auzH/foCS
 hB6AGbfoF47dQmrUstzpe1iAXu61u04MriR8hPO+gnMgPp4I/wT3dfW0nEwZy7YW
 84lnNcF4d6AeagPJ678lLAS0y6HqXB4rr4rHs1wUrCuuYunrIXLYj0oDL1vaaC5O
 Gzr4uxlJtU5kM6NFToSJgRCqPUHXmfm3LPmNZmW3OY8C2AUBxPRyuKnXxGQP1tkV
 Hfe9qbHmAjKeEszNm+RwjliwWxVGShQDwhZDx/XPyOcsT+GvcnL0SooBswenYlfd
 8RVP2w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8065-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:41:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-949dc497896so340836385a.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647281; x=1797252081; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vm07UtxVsbIu3Pl0GcBP8QPkGAK3Avx8+oQU5oK9wPo=;
 b=e4qs2HG+qPKNL+fPxAJ5263fKe3qLLBDGEUcBPxUYPSBPc4vnp7lUmcq/T+RQQiNJJ
 sJabzLHiMiK+6sxRPJ1irtXoFIogDh55r4kH5q6Bm9ARedoIo6OC1aSMtmBesPIqJkvX
 Z7/OJkOWWU/6BhHhcBkwJiweI4B5StFaDUSZPdGLIzUa06gmLBsOK0tXXrfAJhucFRrB
 UJ6XC8oUWGxq8XRYfpjv70SUhLUax210G4CJGwcCEi9FphCl4vWasAVj/1Q39b7Lxbti
 KjgrgefcpUVd3GjXmEJOUJ/3CT9RVx6vagTfpz/IQJQO8215HKbrG27eJRj6VjMhGI9j
 eT4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647281; x=1797252081;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vm07UtxVsbIu3Pl0GcBP8QPkGAK3Avx8+oQU5oK9wPo=;
 b=pvAflTuSwYaRi4I9oMDr3qNdC0fYVz4mIlzF0bjjG2MTrpR3kY53G1fhexhH0PAg+y
 9CBs3EUa0IX1E1uWVuAiqvMeDVTRav8szrKi98ZvlOK02OgsvUiKTerHTUwy1BefVSUy
 eqEL6+P82/uKFjtc6EZlMaYfExzuEVmqZuLHrWSo6L4hbCB7f2tT8BzMN7pd3ksemMX/
 OZPKN+bwFu26ynN7RhPbpOS9cmf22yDSb9R9z/hRgBakUh97xvc6ZG7USwEs2eCP4rBr
 glQL1KMu44pKzfnr79U66y1NhAkHooFQ2BY1lGD0W0tchTBwIObD1UktDQ6W3XAm4fCy
 kOuw==
X-Gm-Message-State: APuU4Z+LuyzXdMps3vrcY9oqG6hLZkbouWihpUnj5zUOOhYaA8aoHQPa
 4nmXEzBNdwHMkb9SmOiF0bsR5Xk9boCd/udpgod5atDQFVfw3vW0aWdnkMl9Cm/YCW6DZsMTFk/
 5rpVQtiUH6p0d30uljewAWXipLEb5r8j560WItMqitmY5ClHwWPGtWpkfthksdzuGuA==
X-Gm-Gg: AZFdTZdHgOqKDpjsUtqIiWeNUVk4+FVMT+2aC2lJcjbX/tv79HdCgI3kIMNOCgC65I2
 XwkTaoCBB3VnHFQIeYDTJkfoZDQQqw+sxKfHtCtbbCzFc1VFJjgGMZgIF1zGgBzSZeOfo4wyghg
 dKXZRvy5WZrYMCe+qtbLAhvtzCNvi85Kz9oW/ryk2WhhjSOtbSX3nP2jXrNxs8DYs/hoqGINYlc
 gGk0zwlbrWpEy2sArXxmChldvqK6Cfdwq0roO45uBzmaz9sy49e6RZzqIxGZwLrVjd6hUQ2HMLn
 CdPUZllQ4zLlG65OKV3/LSdgKMV5A8tlrc3Cx1Bn0Em8BA3qEnU70bramRKWd3V5d/b0zSYxEzn
 wiBY6is3KKYoIYJbNiyXwNSMYjU9/yGKGiGQQwYFsEgubww/qwPsW0D0pc6OCZMvpvFYWric4YU
 6XjePVC2PjdKzWzg==
X-Received: by 2002:a05:620a:1b8d:b0:93e:48fc:aa88 with SMTP id
 af79cd13be357-94a827da882mr1497063385a.44.1796647280622; 
 Mon, 07 Dec 2026 04:41:20 -0800 (PST)
X-Received: by 2002:a05:620a:1b8d:b0:93e:48fc:aa88 with SMTP id
 af79cd13be357-94a827da882mr1497057585a.44.1796647279898; 
 Mon, 07 Dec 2026 04:41:19 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cdc0sm303189815e9.4.2026.12.07.04.41.18
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:41:19 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 5/7] tests/bench: Add tb-hash-bench
Date: Mon,  7 Dec 2026 13:40:39 +0100
Message-ID: <20261207124042.12364-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Aa9vlGtlxPvXs6TFVk4oK0sjyHo1ifLq
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16a971 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=hXZgYZo4AAAA:8 a=z5iavo4mUK1Ay3zrn9IA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=37BJPeUnzxYkbV1yBC-1:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX/tmZzVvV+lz6
 L26mamd/feKcG+D9H7RXv1qhmP4oTliA68LzevlRipbMXVz0BzWAhcBZNQoDm5DOZ/fMiFcyiTC
 OMEPne+c4ei+p3FpA0EQdZCkNstDytdjNzesKQsccnl+7IxzFlwM16ZQ63swTSqQ68EnGp/A/GI
 XQ5gUCgWWphUjNaJMk+DQYcbOjm2vhryx2vVcVJcdeTmPzYddqoIAm0Drvy32WQASSCE50l30NZ
 PEte9EiHvN3ad55eWcBaXOaBX7u7Nbs81BmVVguVqzXLgrIDONS/lPv4xSidvm6AzbZ8jzBIRPP
 djB1uNimTMilnDnUvQAPfNKVJj4ePhCr0igp9+07qPZ/MMe6PHvAtwk0QpwpvnpfYCBAharhvlf
 EbMpO7bFLqgjT0uDXCkUnLvDYJNrSrHQNu7Lq/2gwEDFD2vf48SiIDUehjWaegJazawtDtFohiM
 YevlwdlkrC0XLdyUW2w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+okz0sRGq1PF
 MYr6tN28EvVbmjKEjxEI//tV+RHqW0q6UM5nFiP2KChQrT8mA4eTvuELoklplDmRkgX3rBtOoQg
 hdvHUL5+Z/UA8S4u+OQFm2HRhlnEknA=
X-Proofpoint-GUID: Aa9vlGtlxPvXs6TFVk4oK0sjyHo1ifLq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Measure latency, throughput, bucket distribution and avalanche
effect of the tb_hash_func() variants.

Baseline on an Apple M1 Pro (median):

  latency 12.3 ns,
  throughput 2.9 ns,
  worst input bit flips 15.94 of 32 output bits.

AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 MAINTAINERS                 |   1 +
 tests/bench/tb-hash-bench.c | 180 ++++++++++++++++++++++++++++++++++++
 tests/bench/meson.build     |   5 +
 3 files changed, 186 insertions(+)
 create mode 100644 tests/bench/tb-hash-bench.c

diff --git a/MAINTAINERS b/MAINTAINERS
index ad9dfc438988..007e9f39c092 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -190,6 +190,7 @@ F: host/include/*/host/cpuinfo.h
 F: util/cpuinfo-*.c
 F: include/tcg/
 F: tests/decode/
+F: tests/bench/tb-hash-bench.c
 
 FPU emulation
 M: Aurelien Jarno <aurelien@aurel32.net>
diff --git a/tests/bench/tb-hash-bench.c b/tests/bench/tb-hash-bench.c
new file mode 100644
index 000000000000..5084604baa13
--- /dev/null
+++ b/tests/bench/tb-hash-bench.c
@@ -0,0 +1,180 @@
+/*
+ * Compare the variants of tb_hash_func().
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+#include "qemu/osdep.h"
+#include "qemu/atomic.h"
+#include "qemu/host-utils.h"
+#include "qemu/timer.h"
+#include "../../accel/tcg/tb-hash-func.h"
+
+#define N      30000000ull
+#define ROUNDS 9
+#define SAMPLES 20000
+#define BITS   15
+#define MASK   ((1u << BITS) - 1)
+
+typedef uint32_t (*hash_fn)(uint64_t, uint64_t, uint64_t, uint64_t, uint32_t);
+
+static uint32_t sink;
+
+/*
+ * Not static, and read atomically, so that the compiler cannot compute
+ * parts of the hash outside the loops.
+ */
+uint64_t bench_flags = 0x12345678abcdull;
+uint64_t bench_flags2 = 7;
+
+static QEMU_ALWAYS_INLINE void measure(hash_fn fn, double *lat, double *thr)
+{
+    uint32_t h = 0, x = 0;
+    int64_t t = get_clock();
+
+    /* each result feeds the next input: latency bound */
+    for (uint64_t i = 0; i < N; i++) {
+        h = fn(i << 12, 0x80000000 + h, qatomic_read(&bench_flags),
+               qatomic_read(&bench_flags2), i & 3);
+    }
+    *lat = (get_clock() - t) / (double)N;
+
+    /* independent inputs: throughput bound */
+    t = get_clock();
+    for (uint64_t i = 0; i < N; i++) {
+        x ^= fn(i << 12, 0x80000000 + i * 4, qatomic_read(&bench_flags),
+               qatomic_read(&bench_flags2), i & 3);
+    }
+    *thr = (get_clock() - t) / (double)N;
+    sink += h + x;
+}
+
+/*
+ * Each variant gets its own wrapper, so that measure() is inlined with
+ * a constant hash function, like the real callers of tb_hash_func().
+ */
+#define VARIANT(n, f) \
+    static void measure_##n(double *lat, double *thr) \
+    { \
+        measure(f, lat, thr); \
+    }
+VARIANT(xxhash, tb_hash_func_xxhash)
+
+static const struct {
+    const char *name;
+    hash_fn fn;
+    void (*measure)(double *lat, double *thr);
+} variants[] = {
+    { "xxhash", tb_hash_func_xxhash, measure_xxhash },
+};
+
+static int cmp_double(const void *a, const void *b)
+{
+    double x = *(const double *)a, y = *(const double *)b;
+
+    return (x > y) - (x < y);
+}
+
+/*
+ * Run the variants interleaved, so that clock drift hits all of them
+ * alike, and report the min and median of each.
+ */
+static void bench_all(void)
+{
+    double lat[ARRAY_SIZE(variants)][ROUNDS];
+    double thr[ARRAY_SIZE(variants)][ROUNDS];
+
+    for (int r = -1; r < ROUNDS; r++) { /* round -1 is a warm-up */
+        for (int v = 0; v < ARRAY_SIZE(variants); v++) {
+            double l, t;
+
+            variants[v].measure(&l, &t);
+            if (r >= 0) {
+                lat[v][r] = l;
+                thr[v][r] = t;
+            }
+        }
+    }
+    for (int v = 0; v < ARRAY_SIZE(variants); v++) {
+        qsort(lat[v], ROUNDS, sizeof(double), cmp_double);
+        qsort(thr[v], ROUNDS, sizeof(double), cmp_double);
+        printf("%-8s latency min %.2f med %.2f ns, "
+               "throughput min %.2f med %.2f ns\n", variants[v].name,
+               lat[v][0], lat[v][ROUNDS / 2], thr[v][0], thr[v][ROUNDS / 2]);
+    }
+}
+
+static void distribution(const char *name, hash_fn fn)
+{
+    uint32_t *cnt = g_new0(uint32_t, MASK + 1);
+    unsigned n = 0, max = 0;
+    double chi = 0, e;
+
+    for (uint64_t pg = 0; pg < 2048; pg++) {
+        for (uint64_t o = 0; o < 4096; o += 64) {
+            for (int cf = 0; cf < 2; cf++) {
+                uint64_t fl = (pg & 1) ? 0x8000000000000000ull : 0x1234;
+
+                cnt[fn(0x40000000 + pg * 4096 + o,
+                       0xffffffff80000000ull + pg * 4096 + o,
+                       fl, pg & 3, cf) & MASK]++;
+                n++;
+            }
+        }
+    }
+    e = (double)n / (MASK + 1);
+    for (unsigned i = 0; i <= MASK; i++) {
+        chi += (cnt[i] - e) * (cnt[i] - e) / e;
+        max = MAX(max, cnt[i]);
+    }
+    printf("%-8s %u inputs, %u buckets: chi2/dof %.3f, max chain %u\n",
+           name, n, MASK + 1, chi / MASK, max);
+    g_free(cnt);
+}
+
+/*
+ * Flip each of the 288 input bits and count the output bits that change,
+ * 16 being ideal.  A worst case near 0 means an input bit is ignored.
+ */
+static void avalanche(const char *name, hash_fn fn)
+{
+    GRand *rand = g_rand_new_with_seed(1);
+    double sum = 0, worst = 32;
+    int worst_bit = 0;
+
+    for (int bit = 0; bit < 288; bit++) {
+        uint64_t flips = 0;
+        double mean;
+
+        for (int i = 0; i < SAMPLES; i++) {
+            uint64_t in[5];
+            uint32_t h;
+
+            for (int j = 0; j < ARRAY_SIZE(in); j++) {
+                in[j] = (uint64_t)g_rand_int(rand) << 32 | g_rand_int(rand);
+            }
+            h = fn(in[0], in[1], in[2], in[3], in[4]);
+            in[bit / 64] ^= 1ull << (bit % 64);
+            h ^= fn(in[0], in[1], in[2], in[3], in[4]);
+            flips += ctpop32(h);
+        }
+        mean = (double)flips / SAMPLES;
+        sum += mean;
+        if (mean < worst) {
+            worst = mean;
+            worst_bit = bit;
+        }
+    }
+    printf("%-8s avalanche mean %.2f, worst %.2f (input bit %d)\n",
+           name, sum / 288, worst, worst_bit);
+    g_rand_free(rand);
+}
+
+int main(void)
+{
+    bench_all();
+    for (int i = 0; i < ARRAY_SIZE(variants); i++) {
+        distribution(variants[i].name, variants[i].fn);
+        avalanche(variants[i].name, variants[i].fn);
+    }
+    return sink == 1;
+}
diff --git a/tests/bench/meson.build b/tests/bench/meson.build
index 4cd7a2f6b526..10810d46e46a 100644
--- a/tests/bench/meson.build
+++ b/tests/bench/meson.build
@@ -17,6 +17,11 @@ executable('atomic64-bench',
            dependencies: [qemuutil],
            build_by_default: false)
 
+executable('tb-hash-bench',
+           sources: files('tb-hash-bench.c'),
+           dependencies: [qemuutil],
+           build_by_default: false)
+
 benchs = {}
 
 if have_block
-- 
2.55.0


