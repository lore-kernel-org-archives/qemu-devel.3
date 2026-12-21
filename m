Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5AC606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qcEssGqx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfaAw-0003NQ-SR; Mon, 21 Dec 2026 04:59:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfaAu-0003Mg-JK
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:59:24 -0500
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xfaAs-0000ac-WA
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:59:24 -0500
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so4743949a12.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797847160; x=1798451960; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9yMHbiDh/7QKRUBGBWJt6BAWDZYO2cj/OPEXimQecdE=;
 b=qcEssGqxoJ0Cl879WQ0O6dnkjH6ghKfYjcez51ZbiZh/1aSIEh1gRbzOGqplmuYxI9
 RTfhp/YP7vSNijTyPS8rLJ7tKsTkza1tu2pl5rJD4ttBwvVn1v8j2l95l+hlp3BwURHw
 d2DtOgSTCmh7JTwwNIFkHxAFkW6e64SCo2gB6ZVahudoSbyszOhFy8cEs33YJx+IoMQa
 ylyQuafBwzl6LW1g1qYzJbmbt8Da0O2wC/rjqqeLuh+zEkuOP25uM5Q2MIawU8cEhltb
 bYLReAXTighhU1OTSS30AiE0cnC+unv6qjFTbDqnp1tR1sfktpbJ9fsegjaMSzxPKqwK
 mrjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797847160; x=1798451960;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9yMHbiDh/7QKRUBGBWJt6BAWDZYO2cj/OPEXimQecdE=;
 b=ATrZgqIc6x13UDaIAF39j5TRWCU8FWltQPlyfQshgJSviFMuftlXBfFHOtjd57iUq1
 KRHU0XDwCvWKsiFr5qIgX/NSaxvEzeBFeFw9JsBCy/cLMEpCJaW6U1iCt+Xpn86ByCG8
 dvQ4SGrIKVY63MSVzDwoIcPGIiYLNVSxAdSwYo4oTcRkDRD64JJMCusLDIBtND9zo9S+
 GFaPEysVzBC99Cs+AUSoi3JTQgOInxsck6Xdhll8tI6DdbG+lQ0/D2RF1t18ZW8lhoPX
 mXPUmDwmEAkRb2sTwfWzR9P+pKHPV0vGHQUS/jxLZpZZXu5QXtFciAXKk2gjvddsYtST
 Ff4w==
X-Gm-Message-State: AB4q+uEnR+O7NVKid3PfSr6FeeOWwZ0UxUkkQJA2dTcx4wEjv2G43cib
 odmKVIHsQYBPnv4B9YV/96IdZJjvKD3DPj0ER5k4ovdTtLL65dlKj/DwBJty1hcPITtFdUnwxVx
 siK6jDk0=
X-Gm-Gg: AZFdTZevkb6Wpuel4R+it3wr2cCB0PviNog1E1C6cl0oTt86nm+KyzRmyTSmgsgm+DB
 roU5BqNViZSs/L06ilJuu5RYDgxpKuD+BTkDcwu9EJG1TtlL1/GR5qdVpyfHZLjZvKnWAXZ6BeT
 hI2tu7XiZ72UkWJ0G+0eB8pIwi9W4Y7b00tLb0mbVhku3kI3tlAD/T6NWUid7RIkvoJG0z562Bo
 jfItVP6pnqUaMqu1SiFWB80NOmI3egwQ78842xHm0ec1wl7l/X9+gLRmWWBkkc+OuV7uyshO6u2
 uQre7Cg7LDR4gD1uCjq09Btbk9N46dAZaqyTMXsXc+6zdUP3rr7iZry2RnVLSoi6Ha5zsiuCXiJ
 JSYCXqii5ym4HrGRbQ7Nfru/1Yqh1+ONzRVr6EGwHjOczrdszrXvnENXGnL9Op+1peD3XX5Fpyp
 rEEjvh8IM3wzsVDvVVKc/3tl0v5a94no1YjBDjmce42DKQMKDaAdb5aWg89G5Ch9uJuAHu7RrgF
 2M4OWiy1SICrxyNba3c6WeHIB+q/fBeQIMZ21dT65DyOANPdMf0tdwXFOy6Wz29L8f6P6N1IRKg
 jO+xyeBYt/bJXkniy56TmqYIvcB+G2A7WC6IBGAmWIAo7mGEFAF7T7kvgcEh16G5SeSvplFbMK2
 B8RFAF7jlJGW9kQAEPsPolQ9zfRRUGJJDi/kpK8u/PZkNU3DzEWlSHxkM1P8V4i9QWRuux/PPFW
 O9orcbBFYInYliBj5xOp2uap/87k09xdNjZ3SpL/etzMY8PbNWtxU=
X-Received: by 2002:a17:907:6c17:b0:c55:5775:2705 with SMTP id
 a640c23a62f3a-c599c76d3c8mr364442666b.49.1797847160295; 
 Mon, 21 Dec 2026 01:59:20 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6374basm160436366b.63.2026.12.21.01.59.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 21 Dec 2026 01:59:19 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] target/arm: cpu: purge HCR_EL2.MIOCNCE from QEMU
Date: Mon, 21 Dec 2026 10:59:15 +0100
Message-ID: <20261221095915.92719-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x536.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HCR_EL2.MIOCNCE is a broken feature described as:

Mismatched Inner/Outer Cacheable Non-Coherency Enable,
for the Non-secure EL1 and EL0 translation regime.

It's known for data corruption potential and has been
retrospectively removed from the Arm architecture.
The field has been re-defined as RES0.

As such, remove it from QEMU.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h    | 2 +-
 target/arm/helper.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..a06e782abd 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1774,7 +1774,7 @@ static inline void xpsr_write(CPUARMState *env, uint32_t val, uint32_t mask)
 #define HCR_TLOR      (1ULL << 35)
 #define HCR_TERR      (1ULL << 36)
 #define HCR_TEA       (1ULL << 37)
-#define HCR_MIOCNCE   (1ULL << 38)
+/* bit 38: formerly HCR_MIOCNCE - removed from the ISA */
 #define HCR_TME       (1ULL << 39)
 #define HCR_APK       (1ULL << 40)
 #define HCR_API       (1ULL << 41)
diff --git a/target/arm/helper.c b/target/arm/helper.c
index f413b15eb7..d66632f03c 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -4068,7 +4068,7 @@ uint64_t arm_hcr_el2_eff_secstate(CPUARMState *env, ARMSecuritySpace space)
          * For HCR2, list those that are valid.
          */
         aa32_valid = MAKE_64BIT_MASK(0, 32) & ~(HCR_RW | HCR_TDZ);
-        aa32_valid |= (HCR_CD | HCR_ID | HCR_TERR | HCR_TEA | HCR_MIOCNCE |
+        aa32_valid |= (HCR_CD | HCR_ID | HCR_TERR | HCR_TEA |
                        HCR_TID4 | HCR_TICAB | HCR_TOCU | HCR_TTLBIS);
         ret &= aa32_valid;
     }
@@ -4079,7 +4079,7 @@ uint64_t arm_hcr_el2_eff_secstate(CPUARMState *env, ARMSecuritySpace space)
             ret &= ~(HCR_VM | HCR_FMO | HCR_IMO | HCR_AMO |
                      HCR_BSU_MASK | HCR_DC | HCR_TWI | HCR_TWE |
                      HCR_TID0 | HCR_TID2 | HCR_TPCP | HCR_TPU |
-                     HCR_TDZ | HCR_CD | HCR_ID | HCR_MIOCNCE |
+                     HCR_TDZ | HCR_CD | HCR_ID |
                      HCR_TID4 | HCR_TICAB | HCR_TOCU | HCR_ENSCXT |
                      HCR_TTLBIS | HCR_TTLBOS | HCR_TID5);
         } else {
-- 
2.54.0 (Apple Git-157)


