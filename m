Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4E5606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utexas.edu header.i=@utexas.edu header.a=rsa-sha256 header.s=google header.b=bTlLtobz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVYC-0001Ql-8T; Tue, 01 Dec 2026 16:38:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <billma@utexas.edu>) id 1xYUQA-0001ta-KZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:25:55 -0500
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <billma@utexas.edu>) id 1xYUQ6-0004RZ-Fa
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 15:25:49 -0500
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-71ae5389c00so7756492eaf.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 12:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=utexas.edu; s=google; t=1796156742; x=1796761542; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uMb3oOLdf51iINzPVaWZer0YT1gmrmSUQ5AdEGVE5Ys=;
 b=bTlLtobzQWJ/rNcD3l7IZGDAU9GWOAU2FCfjbCErET8ZGW5q1RbmESgIDFTW4NuSFJ
 OK5V95I3B6kf9h2bQfhUhVDdWJSPF0Y5pf4dfvqN81NJWaN/f2sOcBWlExvasSS82U9T
 YHMupbTl579i76pS9/mtKuCrsMb69AxGN86QX18AO+Jqmmg/JrB8o0EU+mt8WN89ZnZq
 symCOelUeGql8V7DocFGjBRPZdNXOE0Da+mH/VC7xDlJ0EB9rOXMK4I6X6vFsdghexxh
 w9XWhsXtBjp3hrQDFXqlGd+S6sgFMife+tTXJGkMxbTZ46N1g2cv0sqsZK2badhRmxYP
 gnGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156742; x=1796761542;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uMb3oOLdf51iINzPVaWZer0YT1gmrmSUQ5AdEGVE5Ys=;
 b=FbjLf9B6T7ETbLdd8fH1KmAft0V8yjFsbCK0oBCxYTJCEbvViTGM7ts5YpI1Q8N9/h
 KsrWjyV5pWMIhXFhRQcJsSb8L0YURtYroEfIapnJ+lEcqggw+vxfnYkOlCTY7hw6ENjw
 g8Tr+hMZiXnevJU3VRsKRYl/SqDQIoooQlZy4EQxd+jteJLAdlrX+eiX5w3wR7Pxuu3r
 jtlD65tJhwKkqHwZvJWyhsnRHpLHXib29+4VdUUVNWUMtQ3mL2NTHjLVQih/ZADOmmhh
 9D5rK8q1udYOx6mScq4quczx/NkkPxAOglmAFKlsXZeHTsT3Mw6SZOjUM8JkV7pxMMSu
 Mkaw==
X-Gm-Message-State: APuU4Z/0JxV2SD3fy2WiNXsIYKoFyekRblPTnokmbo3EfkeUNEQb9R4g
 Bi6XsAa/Dh26CtQ5CQKS9vzKB1iOBAQgIZwybUTSmOi7JBMXy2u1vdVxF0xMi5cpUrXcFBDUV7G
 rBV+MuV2/9SxPNPYA+vopFnc7MHjDhqPSP3VUvsKCDFOImxW/+54kyUJrnWX0gda/igCfMQy5rz
 9sobTT8S9lv8b3EB3lkTTSZSeqd8wMgqgOYybx9A==
X-Gm-Gg: AZFdTZcHNfEzlYn0c0hw/gH00/QRfn51xgqtuVM5X5FfMTNdzEkgqeOGEsl6cpL61r2
 y0usm5Tgd4DNMB5A27D3RRKVObFQnbwT0TlcXPkDJuoAODiGLMzZCbk7L+kNjcGOO/VZDhfIA66
 Pg5VYBdN/eGQhWYQCAl1nvrUth5hd/SDBxkBal/G4fRBpme4wleS1j1eOCI2WqjjWXvMXOQpF+M
 lgc9sWcxFPyfcgzRqnmIjhLUTGVkdj32SJoc17Q6afug1kbHkXhlt34IBLU08E7VFRn5q/j4q6V
 /cAgLO9TAWNXktRIWwUAU3TZfb8D9HTYz+NmtGSnbs7EIIKjBrHFWFqrMJ4XPhZRITA3wquq2ho
 LOhzXwXOl5xv7OSUH+K6I5jtnOngNEf0gs6h12uGAcSOOzS5yYZ8syg1DACzfs1twW2YWaISjZj
 J1Sye1OLxS2+P/qXM7p5nsebB5qYvkiQgAiEzLL3klH7xw8kG7kjpj9cP7fmJbiOUgfWw2njFw/
 ML4OYuegL6HcsGkpMi7PYVb7c3SHDgvLVPogNl4pu7JA6LYEPNaCGB5pz1z0JHHZCz/zlwSNgFH
 QWzxggaivtv/dtm1YuB0Jt+7g5HYhM4jPsTEfRA3yX54+TCNYdk+5JPmoNXVMRh/YVwz8B1rFd/
 cAZ8=
X-Received: by 2002:a05:6820:2509:b0:71a:fb0f:810c with SMTP id
 006d021491bc7-71b3953ecb1mr25735658eaf.63.1796156742404; 
 Tue, 01 Dec 2026 12:25:42 -0800 (PST)
Received: from Bill.public.utexas.edu (nat-128-62-98-178.public.utexas.edu.
 [128.62.98.178]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc55895b9csm30625067fac.0.2026.12.01.12.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:25:42 -0800 (PST)
From: Bill Ma <billma@utexas.edu>
To: qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, Chinmay Rath <rathc@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Bill Ma <billma@utexas.edu>
Subject: [PATCH] util/host-utils: use unsigned shift in divu256
Date: Tue,  1 Dec 2026 14:25:14 -0600
Message-ID: <20261201202514.145065-1-billma@utexas.edu>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2f;
 envelope-from=billma@utexas.edu; helo=mail-oo1-xc2f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 16:37:50 -0500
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In divu256(), dhighest holds the top sh bits of the dividend's
high half, which are shifted out when the divisor is normalized.
It is computed with int128_rshift() which is an arithmetic shift,
so the most significant bit in the dividend's high half is
copied into the vacated bits.

Use int128_urshift() instead so that dhighest is zero-extended.

The bug is hit when the divisor's most significant bit is clear
and the dividend's high half has its most significant bit set.
A test case is added to check this. Dividing
0x80000000000000000000000000000001_00000000000000000000000000000003
by 2 should give a quotient whose high 64 bits are
0x4000000000000000, but without this fix they come out as
0xc000000000000000.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4782
Signed-off-by: Bill Ma <billma@utexas.edu>
---
 tests/unit/test-div128.c | 56 ++++++++++++++++++++++++++++++++++++++++
 util/host-utils.c        |  2 +-
 2 files changed, 57 insertions(+), 1 deletion(-)

diff --git a/tests/unit/test-div128.c b/tests/unit/test-div128.c
index 0bc25fe4a8..c685ba60a6 100644
--- a/tests/unit/test-div128.c
+++ b/tests/unit/test-div128.c
@@ -29,6 +29,19 @@ typedef struct {
     uint64_t remainder;
 } test_data_unsigned;
 
+/*
+ * Each Int128 is stored as {upper 64 bits, lower 64 bits}.
+ * The 256-bit dividend is (high,low) and the 256-bit quotient is (rhigh,rlow).
+ */
+typedef struct {
+    uint64_t high[2];
+    uint64_t low[2];
+    uint64_t rhigh[2];
+    uint64_t rlow[2];
+    uint64_t divisor[2];
+    uint64_t remainder[2];
+} test_data_unsigned_256;
+
 typedef struct {
     int64_t high;
     uint64_t low;
@@ -156,6 +169,16 @@ static const test_data_signed test_table_signed[] = {
       0xfffffffffffffdc9LL, 0xfffffffffffffe7dLL},
 };
 
+static const test_data_unsigned_256 test_table_unsigned_256[] = {
+    /* Divide an integer with most significant bit set by 2 */
+    { { 0x8000000000000000ULL, 0x0000000000000001ULL },     /* high */
+      { 0x0000000000000000ULL, 0x0000000000000003ULL },     /* low */
+      { 0x4000000000000000ULL, 0x0000000000000000ULL },     /* rhigh */
+      { 0x8000000000000000ULL, 0x0000000000000001ULL },     /* rlow */
+      { 0x0000000000000000ULL, 0x0000000000000002ULL },     /* divisor */
+      { 0x0000000000000000ULL, 0x0000000000000001ULL } },   /* remainder */
+};
+
 static void test_divu128(void)
 {
     int i;
@@ -188,10 +211,43 @@ static void test_divs128(void)
     }
 }
 
+static Int128 make_int128(const uint64_t v[2])
+{
+    return int128_make128(v[1], v[0]);
+}
+
+static void assert_int128_eq(Int128 actual, const uint64_t expected[2])
+{
+    g_assert_cmphex((uint64_t)int128_gethi(actual), ==, expected[0]);
+    g_assert_cmphex(int128_getlo(actual), ==, expected[1]);
+}
+
+static void test_divu256(void)
+{
+    int i;
+    Int128 low, high, divisor, rem;
+    test_data_unsigned_256 tmp;
+
+    for (i = 0; i < ARRAY_SIZE(test_table_unsigned_256); ++i) {
+        tmp = test_table_unsigned_256[i];
+
+        low = make_int128(tmp.low);
+        high = make_int128(tmp.high);
+        divisor = make_int128(tmp.divisor);
+
+        rem = divu256(&low, &high, divisor);
+
+        assert_int128_eq(low, tmp.rlow);
+        assert_int128_eq(high, tmp.rhigh);
+        assert_int128_eq(rem, tmp.remainder);
+    }
+}
+
 int main(int argc, char **argv)
 {
     g_test_init(&argc, &argv, NULL);
     g_test_add_func("/host-utils/test_divu128", test_divu128);
     g_test_add_func("/host-utils/test_divs128", test_divs128);
+    g_test_add_func("/host-utils/test_divu256", test_divu256);
     return g_test_run();
 }
diff --git a/util/host-utils.c b/util/host-utils.c
index fb91bcba82..7082a79a14 100644
--- a/util/host-utils.c
+++ b/util/host-utils.c
@@ -364,7 +364,7 @@ Int128 divu256(Int128 *plow, Int128 *phigh, Int128 divisor)
             if (sh != 0) {
                 /* normalize the divisor, shifting the dividend accordingly */
                 divisor = int128_lshift(divisor, sh);
-                dhighest = int128_rshift(dhi, (128 - sh));
+                dhighest = int128_urshift(dhi, (128 - sh));
                 dhi = int128_or(int128_lshift(dhi, sh),
                                 int128_urshift(dlo, (128 - sh)));
                 dlo = int128_lshift(dlo, sh);
-- 
2.43.0


