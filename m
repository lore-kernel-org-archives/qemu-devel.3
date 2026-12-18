Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC75606A695
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISF6VF5R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZdf-0003EW-PZ; Fri, 18 Dec 2026 10:12:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xeZdd-0003DS-7x
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:12:53 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xeZdY-0006Qb-U5
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:12:50 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c567956a12fso371016666b.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 07:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797606767; x=1798211567; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ytN6wkjmv8zUqvfuoX1A64MuN8vECTbzG5sipR1yLgc=;
 b=ISF6VF5RgzgXgmRf+1IHq0s/6aSzEJEyM1Zc4gVbpj/ydltSvzVbb+snx/cawEcDGU
 mONZwapAXC6obfHgVa+nHecYRvgx9Au0I/QHl4Tjf8CmDO3d8VLkbP/vBwJetXq/SjEc
 HXsyBW+aUre3Nj5vdWt2eH1dN2CGSGDXfNaOWOlupLTuJLff/mRsZpuQ2Zwd8XgL172W
 E1Ns1/kmwU4qj3Et1BXML5bJgCRGL8U6hTmFPfWvAl49pbTjZRHN3grSY85APGEuouCJ
 pjcKq6b2XXIBlnqOagZp/MaKNBP2YATlqTjyWlD1ARZXh1iwe37nGxycuwDSi/LuXibX
 6zLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606767; x=1798211567;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ytN6wkjmv8zUqvfuoX1A64MuN8vECTbzG5sipR1yLgc=;
 b=j2YOEQiXBYLUgAUC/sjS3XEsddo6a/qd3YqrVQr+GP5/8BQjHizPTnbRIgBico8xYv
 T2jRZVgGA7aAYrfOfyoEoDJs+qEGroKQTNnSUxuGpa0bxGlfsDSnYSg0uHRMe5X4Gkjc
 AMSOG8PJheRlruWyIUTzNbuuLg1HMhV7QC4fcnJoze79dMKDfxuEkqxg9grTFeECDEwc
 uZZbHslj+FMdzESegRiLvewO3nFeHtdXVLx5Sr88aObG0/YZ1VTkCFjJ5MBKNA4r1byX
 LjtzdF+xbbzw87nBT/qi0dSVeRl2IM5LFPJp5v8pkYyygexp1KqRieJZmMWeSDTaFOTG
 aewQ==
X-Gm-Message-State: AB4q+uFoQe6AxMI1UxfhXLbzB80ceGdU+FPb5KbCWk5/9qeuzKrWAFvV
 5o79d/WR5PHrsSMR3R3M1IuCUYVlHqAHJ6E5z1RnoZNvUoZLKuhqocv7JwkMHg==
X-Gm-Gg: AZFdTZdTuIvr+0fxn7nXtHN1oJ395paXuHJyA8Okvdd3fVLtEYCpMsYSsPYFgLWEikG
 zlwY+x2qWZLMGpV1rZpiZdwgqm/IwdxIIYp9gA6i2+6LDfwYqYKhO85SO5yUBdQA6FnHR6BjHkA
 PyhPkRiLBm3RxgXvM3woSjlWG76vvwloA9aNaUimjzThVcV827dU+9VS+m6ZDHrre7XBRlS2S/U
 FuUGW4hi2UvWQhVBJBH0t8L4P8suQcDEuJU2lmnljGFKDW4APr0uSqUWmDEuMrBPB5RoK0N3IM7
 29MGbvnsbF9nB2sryawctMzIQBqnu8xa46h5aN7XdfbiBZisLQkgzm8tLxU/5VnvCVdbcWJ+xCy
 0zq+if6UBgGG9/AIs65h9gRWu0Huog8JxBHbcVxHJEQc62t0LT8J5h8plOlcV/xD1t3z27Ink18
 Fr36iQn9pNRh3N4+txBTzFp2osx3KXQclYqj+d2En9WYZBGRVLMSTm+F+EbixCCakFOPhpThPKS
 d+8kqttK5jegw8CAPm+3PQhi1KH8g6TDLKZ+YNXxYFIPQ4HwWWGkb3UMr5YSY419WGoIFI3oR45
 J2DvpUsDXf4MPovuClAgc/jOV6/lBP5VjLPlT4zkAQeV6KAQyQ/Xf/Hhp15cAPMFRvlaz578CTk
 OTMvcJe5NOsja1dEObY5OD72DWFHWVj+oR0z7cA==
X-Received: by 2002:a17:907:d28:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c56a3767caamr406147766b.39.1797606766444; 
 Fri, 18 Dec 2026 07:12:46 -0800 (PST)
Received: from vmbox.lan (088156177242.warszawa.vectranet.pl. [88.156.177.242])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670cada42sm271882866b.10.2026.12.18.07.12.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:12:46 -0800 (PST)
From: Dmitry Pimenov <sun4qemu@gmail.com>
To: qemu-devel@nongnu.org
Cc: mark.cave-ayland@ilande.co.uk, atar4qemu@gmail.com,
 Dmitry Pimenov <sun4qemu@gmail.com>
Subject: [PATCH v3] target/sparc: implement TTE page-size for 32M/256M pages
Date: Fri, 18 Dec 2026 16:12:34 +0100
Message-ID: <20261218151234.515633-1-sun4qemu@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=sun4qemu@gmail.com; helo=mail-ej1-x62f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USIV+ and T1 CPUs add 3-bit page size field, Size<2> (bit 48), in addition
to Size<1:0> (bits 62:61) in the TTE per USIV+ and UltraSPARC T1 supplement
manuals. This enables 32MB and 256MB page sizes on sun4v/Niagara QEMU
guests.

On USIII and earlier UltraSPARC CPUs, bit 48 in the TTE is reserved per
supplement and user manuals, so they are not affected.

This patch adds Size<2> support. It helps Solaris 10 and Illumos/OpenSolaris
derivatives reach 256M TTE_PGSIZE on sun4v/Niagara with more than 1024M of
RAM. Linux uses 256M TTE_PGSIZE on any guest with >=256M RAM.

AI-used-for: code
Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com>
Reviewed-by: Artyom Tarasenko <atar4qemu@gmail.com>
---
Retested on fed0d8d56.
This is the v3 version of the patch, code was reviewed by Artyom and remains
unchanged from v2 per Mark's request:
https://lore.kernel.org/qemu-devel/e4ffe1fa-a3f2-4182-af22-15f4421f48da@ilande.co.uk/
"AI-used-for" trailer updated and synced to the current policies.

 target/sparc/cpu.h         |  4 +++-
 target/sparc/ldst_helper.c |  9 +++++++--
 target/sparc/mmu_helper.c  | 12 ++++++++++++
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
index 3c1ba223eb..25381f0829 100644
--- a/target/sparc/cpu.h
+++ b/target/sparc/cpu.h
@@ -307,7 +307,9 @@ enum {
 #define TTE_SET_USED(tte)   ((tte) |= TTE_USED_BIT)
 #define TTE_SET_UNUSED(tte) ((tte) &= ~TTE_USED_BIT)
 
-#define TTE_PGSIZE(tte)     (((tte) >> 61) & 3ULL)
+#define TTE_PGSIZE_HI_BIT   (1ULL << 48)
+#define TTE_PGSIZE(tte)     ((((tte) >> 61) & 3ULL) | \
+                             (((tte) & TTE_PGSIZE_HI_BIT) >> 46))
 #define TTE_PGSIZE_UA2005(tte)     ((tte) & 7ULL)
 #define TTE_PA(tte)         ((tte) & 0x1ffffffe000ULL)
 
diff --git a/target/sparc/ldst_helper.c b/target/sparc/ldst_helper.c
index 74d9cc1c96..7af11b2ae4 100644
--- a/target/sparc/ldst_helper.c
+++ b/target/sparc/ldst_helper.c
@@ -186,7 +186,7 @@ static void demap_tlb(SparcTLBEntry *tlb, target_ulong demap_addr,
                 /* demap page
                    will remove any entry matching VA */
                 mask = 0xffffffffffffe000ULL;
-                mask <<= 3 * ((tlb[i].tte >> 61) & 3);
+                mask <<= 3 * TTE_PGSIZE(tlb[i].tte);
 
                 if (!compare_masked(demap_addr, tlb[i].tag, mask)) {
                     continue;
@@ -217,7 +217,12 @@ static uint64_t sun4v_tte_to_sun4u(CPUSPARCState *env, uint64_t tag,
         return sun4v_tte;
     }
     sun4u_tte = TTE_PA(sun4v_tte) | (sun4v_tte & TTE_VALID_BIT);
-    sun4u_tte |= (sun4v_tte & 3ULL) << 61; /* TTE_PGSIZE */
+    {
+        uint64_t pgsz = TTE_PGSIZE_UA2005(sun4v_tte);
+        sun4u_tte |= (pgsz & 3ULL) << 61; /* TTE_PGSIZE bits 61-62 */
+        sun4u_tte |= (pgsz & 4ULL) ?
+            TTE_PGSIZE_HI_BIT : 0; /* TTE_PGSIZE bit 48 */
+    }
     sun4u_tte |= CONVERT_BIT(sun4v_tte, TTE_NFO_BIT_UA2005, TTE_NFO_BIT);
     sun4u_tte |= CONVERT_BIT(sun4v_tte, TTE_USED_BIT_UA2005, TTE_USED_BIT);
     sun4u_tte |= CONVERT_BIT(sun4v_tte, TTE_W_OK_BIT_UA2005, TTE_W_OK_BIT);
diff --git a/target/sparc/mmu_helper.c b/target/sparc/mmu_helper.c
index 07ba25dfce..8544de097d 100644
--- a/target/sparc/mmu_helper.c
+++ b/target/sparc/mmu_helper.c
@@ -830,6 +830,12 @@ void dump_mmu(CPUSPARCState *env)
             case 0x3:
                 mask = "  4M";
                 break;
+            case 0x4:
+                mask = " 32M";
+                break;
+            case 0x5:
+                mask = "256M";
+                break;
             }
             if (TTE_IS_VALID(env->dtlb[i].tte)) {
                 qemu_printf("[%02u] VA: %" PRIx64 ", PA: %llx"
@@ -869,6 +875,12 @@ void dump_mmu(CPUSPARCState *env)
             case 0x3:
                 mask = "  4M";
                 break;
+            case 0x4:
+                mask = " 32M";
+                break;
+            case 0x5:
+                mask = "256M";
+                break;
             }
             if (TTE_IS_VALID(env->itlb[i].tte)) {
                 qemu_printf("[%02u] VA: %" PRIx64 ", PA: %llx"
-- 
2.43.0


