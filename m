Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FAB606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FxapocYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iH+v/v2d
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY1x-0001YV-Hi; Mon, 07 Dec 2026 07:41:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1g-0001WX-EL
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:04 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1d-0006z5-Ub
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:41:03 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ0m8070670
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 umwDVnNVN3K5/szLlFaUQIeQeEOZNq1Bi0nbvP4HWgU=; b=FxapocYKyVwl+qQL
 W8tte1UJueSv1jL6VGpvQH+YhEv0UbkrhdIbfyHSANui3zhytXqduk7wfWDab+1a
 XdHHEnQvh79Kpb2TIRCKJWUezqJDQzAH72fKOn/ZmaUvApQrdRlII/eWZue5x16y
 IhzV34LYwi/QA8tidLyHITMTovb5MjIHLYvQMB6iG19NGWBM/syrznMlpZS8o1R/
 mOt0UW+Sz9Nbp3DI/v63KBrfbcKLkqG0O2Rd1eS71Nvqh7DdhXeoq3ukrRD8SlZT
 duWKaoi1koojxQBr6UGrXz2rj0fGB7Nc5IX1ALaGMxiPTu6PhfcW+n8rd4MPqGuB
 Hmv0QA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gu5v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:41:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94a7d3639e1so532419485a.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647259; x=1797252059; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=umwDVnNVN3K5/szLlFaUQIeQeEOZNq1Bi0nbvP4HWgU=;
 b=iH+v/v2dSKYCixUfG2i8aDaRGoPCyo3RPgYpAF4GwU3gbvDXbiGu7Txu7p+77h7Kiy
 vx10Cy17M86eASxiPaETETPBqhNS9hRVoUuQsbe006dq5oX5UEFVj6eyFTv6xlAkv6Bg
 IBxLsKnpjCluUMnDMyZXN6Q3ycPrM6ozYDFUPzYud7fPGVVJ1vkxEBTRkgnyrcGHS0dp
 1q/JJ0ZvxZQ6OX4QE58uOVkxLpioJyRKdzSe8YOQ5Q0dhLE+ANrE/VQMZCQ8DePQ0SV2
 hBztCqCgUp7V1RFpPpN9XsKEnP/VAbUmZgF8Cql26/Y3Rq84lccdQL7cOvpWXP6vEJvf
 viBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647259; x=1797252059;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=umwDVnNVN3K5/szLlFaUQIeQeEOZNq1Bi0nbvP4HWgU=;
 b=V/XvXeGBOum7z83iM3oSM/wS7T08KqRWnuuJFR2r8No34gVHLnVdaidNG4hrbMDpXp
 gXuFq+t0OlOSGyEWBDWm30q3XRnVujpFlRv8yHAnWfUhqhcaTGpZy3MbQoI2GA/3lm/C
 e1La/jxzxUDMBpjG28v/nCje9l7Q8Q69Mv7c9gPt4aDQLJ3EBkfrszkbs7ulFPNzt8vj
 I2IRyyEyS1jZPljGcDgyk64lhw2T5IEZmgCSGvYkUHe+6zWHoR8M6RLEJeLKE4Cmxr45
 EVsm4ISC+DV+FhWAoxuYIeOq+YWzUAgX0/YxExE+pRGU6jRJeGwEjCy8teCaycOXNzXQ
 Dt0g==
X-Gm-Message-State: APuU4Z9DOjUz6jrdY8KWX0tFCP6GGemOrSN87X1pfUYHSXSfQOCODdbM
 y+Ee6QDsg49/WTMHChrW5Q03Ny36g2OWIaoa/HdKjBt87MfYhGw0bfe72Z5ClbNHuKISmDDYaSM
 jU2lIDWPBToi20KeY/UE0z+8qv2OffEB1D5svqrOGvmqKAheOIjqrD7mMnfmqkLrKLQ==
X-Gm-Gg: AZFdTZdh+tz8VOCd3gD0tZgxdqiEufKpxQj+xZDc7p7X8KW4f/1YiQ5e5V8uNf6iSeW
 2KfEWDg2W+U2wgqlQNuXaV1DJeTwmkrPrNsoRubpWRQyH1GIix3n3soOyDKMXL5+6SnaicYePwS
 UA7zgQJBkwtDl/FEgAdm9HPxKnHfCAUGPq0udkYUCzhFBORDw4JPMoWcd/R98Ga/zt3FIiHAakA
 GIPC+ra/og4ipMMJvznVM4FLacpgxXdOl9si7Vz3mg2Zh/gDdSw7JF/PbjOr7Cjkngvuw9k5Iqh
 9OXN//MESgf8mL3KhP2eJM/1pdB4BdD6bzg1E844WnvxVDVAsXC3wKlA3sNRl0jSu99GIUq4XGN
 /luBY7TW353NC1/wGn2sZPK0OgETQ/n0qQUJ4TMC9kwFdP1PF6G9GSt68qwe0sYGbRNTHKlNVGs
 P6guJRyF9dBK+oEQ==
X-Received: by 2002:a05:620a:1707:b0:947:b201:faba with SMTP id
 af79cd13be357-94a82e1b9c7mr1436250785a.66.1796647259178; 
 Mon, 07 Dec 2026 04:40:59 -0800 (PST)
X-Received: by 2002:a05:620a:1707:b0:947:b201:faba with SMTP id
 af79cd13be357-94a82e1b9c7mr1436246185a.66.1796647258553; 
 Mon, 07 Dec 2026 04:40:58 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm409424165e9.5.2026.12.07.04.40.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:40:57 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/7] accel/tcg: Widen TranslationBlock::flags to 64 bits
Date: Mon,  7 Dec 2026 13:40:36 +0100
Message-ID: <20261207124042.12364-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207124042.12364-1-philmd@oss.qualcomm.com>
References: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX5531AumAlVE6
 RVgZbwe63SYeE0nYCqvYGwuNBZPHgxoDujEObXNBHenA18P4oIvnVRipk1L/abzzqiEvdnbKQ1h
 HKIKGnloUIu6BTWLcaqjlZNdzJkMHYY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX4xS5Nohyo7Uh
 DLefd8WRFop1ImaellohTYoFKLZqYVhhUl7XKsU5vIlue5VmGzRXa0mnaKIRO1g5jV7suWDb1tE
 JeHp3cusGKFUpbyw8w0StL3Psb74wiktkiJoQ6ZB799/i1cGIsyK0eyU5VNE7RIv+CYa+KSFovC
 oI+VqzBGRkZ5s38syd/0kUpmlm+w4VKMzLfCZeYsi7sqPsA1Yz0bjQaXofgHQfmQKgfUnev08yV
 DdHNsbd1VXDl3H+aGiy9L2f6STdnydaF8Eqo90Kp8OSQsy27/WfpdfLVT+WGhmI/nmTLl8uo0eo
 ZWHSUXA1z7J/qX9a2m96c6DIfYjQrii/8T7DaugEJ8tlLnSZlZbgDmGGaSEVaB4Zat5G7RmzRLz
 jFjCSLrAPMhdJqAgu1gMol5KNL06XQQsSXup4M9W6msbKfcrx02EjlFinXsXMKxxzaHm7VGPLsM
 Iy6jt1murvZP/9wKz8w==
X-Proofpoint-GUID: M1eROsFB8uMRyFdUtGP8XhW6B66illgG
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16a95c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YGiGA39mg4sSHCuJhl4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=O8hF6Hzn-FEA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: M1eROsFB8uMRyFdUtGP8XhW6B66illgG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040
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

32-bit host support was removed in v11.0.0 (with commit 372ec46b9f
"meson: Reject 32-bit hosts"), so there is no reason to keep the TB
flags 32-bit. The wider field fills the 4-byte hole between icount
and tc, leaving sizeof(TranslationBlock) unchanged. Widen
TCGTBCPUState::flags too.

Feed the upper 32 bits into the TB hash, and adapt format string.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Anton Johansson <anjo@rev.ng>
---
 accel/tcg/tb-hash.h              | 5 +++--
 include/accel/tcg/tb-cpu-state.h | 2 +-
 include/exec/translation-block.h | 2 +-
 accel/tcg/cpu-exec.c             | 2 +-
 4 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
index f7b159f04cb6..819b594618aa 100644
--- a/accel/tcg/tb-hash.h
+++ b/accel/tcg/tb-hash.h
@@ -63,9 +63,10 @@ static inline unsigned int tb_jmp_cache_hash_func(vaddr pc)
 
 static inline
 uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
-                      uint32_t flags, uint64_t flags2, uint32_t cf_mask)
+                      uint64_t flags, uint64_t flags2, uint32_t cf_mask)
 {
-    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask);
+    /* Fold the upper flag bits into the cf_mask slot. */
+    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask ^ (flags >> 32));
 }
 
 #endif
diff --git a/include/accel/tcg/tb-cpu-state.h b/include/accel/tcg/tb-cpu-state.h
index 1903af4c2a29..07195df020a4 100644
--- a/include/accel/tcg/tb-cpu-state.h
+++ b/include/accel/tcg/tb-cpu-state.h
@@ -14,7 +14,7 @@
 
 typedef struct TCGTBCPUState {
     vaddr pc;
-    uint32_t flags;
+    uint64_t flags;
     uint32_t cflags;
     uint64_t cs_base;
 } TCGTBCPUState;
diff --git a/include/exec/translation-block.h b/include/exec/translation-block.h
index f61e8e4ec0b9..f9f4876e6dd3 100644
--- a/include/exec/translation-block.h
+++ b/include/exec/translation-block.h
@@ -69,7 +69,7 @@ struct TranslationBlock {
      */
     uint64_t cs_base;
 
-    uint32_t flags; /* flags defining in which context the code was generated */
+    uint64_t flags; /* flags defining in which context the code was generated */
     uint32_t cflags;    /* compile flags */
 
 /* Note that TCG_MAX_INSNS is 512; we validate this match elsewhere. */
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 449770148663..cba4e634f616 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -271,7 +271,7 @@ static void log_cpu_exec(vaddr pc, CPUState *cpu,
     if (qemu_log_in_addr_range(pc)) {
         qemu_log_mask(CPU_LOG_EXEC,
                       "Trace %d: %p [%08" PRIx64
-                      "/%016" VADDR_PRIx "/%08x/%08x] %s\n",
+                      "/%016" VADDR_PRIx "/%08" PRIx64 "/%08x] %s\n",
                       cpu->cpu_index, tb->tc.ptr, tb->cs_base, pc,
                       tb->flags, tb->cflags, lookup_symbol(pc));
 
-- 
2.55.0


