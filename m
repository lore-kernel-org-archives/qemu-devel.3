Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C57606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6e0MVGa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CcUr9K5M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAiP-0008Hm-Gs; Thu, 03 Dec 2026 12:35:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhJ-0007xC-P3
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhH-0005Mo-Ov
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:21 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3Fmdwh3830639
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=N40UF6r8WKq
 VcAJc1yQiSK6Sq4OBnOLu1s0Aa00Ubnc=; b=I6e0MVGa/Na67VpoP7S5JQRQIrK
 OHAjHrtnN92Vh8KUxDAAvz+LTG//SZeT689ccuUqn2C89SOLzIZGboKVg1tCE4ML
 r7X94eqaWQnvHgGcsJEiO7HcsYcpadtgbdkv+li91Aq+zDxDRt9tmbrnC4C488qN
 BH9JIzxQ8/6WQ4adQH9/TLZjRf0BpG+hsp6NOYzU54hdXaqdOzBXnTF8ZV0tHSjV
 4AP2B7rkDgnmJQHY61Woh376CUB3lZ3FTMCsl9FsZKkNZdCoeDVugc8kHQ5Vgcze
 6YqZodt3zxPgl7Ae8cnreJuB45e975IqiMJNagtmDC7ehTCAtf3gFffnrdg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42snh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:15 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-383ec96a7deso17576558eec.1
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319255; x=1796924055; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N40UF6r8WKqVcAJc1yQiSK6Sq4OBnOLu1s0Aa00Ubnc=;
 b=CcUr9K5MvdF9DxmU+S9Y08Q9ijZGH1LEf0UEXCkapW/X7eGTfbDFoEb3tKC2YhHhs/
 JcIkdlo0iC5o5DngQ06lymp4KGz5P5uxKeAkJRM2nm+LbCFLVHJ+wdCorNV6o8am9osN
 /8AiULoHC9tU76IYtLFmB0lUSeEidpCU4W0LSKn01cyQzZUwsa1eMihTJ/9ifcY1gWTY
 psBcl94Jpqc+5N85GsNj2UKL5OKdzAiPtoeXra414OW5vbnWTjPJM3xMn4GjynBnp421
 RNCDA9pzPscQ1ndFUippsGvI/WkBbR5aaCImp8KjGR119dokiKW/mJd2y5NiIKzjcbAk
 8EIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319255; x=1796924055;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N40UF6r8WKqVcAJc1yQiSK6Sq4OBnOLu1s0Aa00Ubnc=;
 b=HuZeAVoXknPUc9hiNk+I1mg8W+f/1ioMTjdILChOxF00PFT6xiL4V6lUol1Kkds0dT
 gzaPhC8ozpD2kyY56uKlVnSB2QwnMXdXxxwW624j7BQjdlqnCZzOCoR1dBiJHAsshqsC
 Y5Gzb8gJZa5CYN8QlCTRLUGA6a6N1oJ2l9SI66JICSS8jyu9Z+HkEeb3Smuzp7hP1oeh
 5587ckMBZeYpB1J2lDWVl5BFN1EEmV4Rfs4O699dHVylFJ5UaR7wOUyKCt1jzRLNDKsU
 fcFCaHlz5TVNQ5nDwzUWg8uLpW3p6Cq1+LApKYWNmqBvBVYtqTvXiFvbDgzsX0eKDOFU
 ef9w==
X-Gm-Message-State: APuU4Z+uA4G053mPE4C/x11jxpsNMgcX39y2ZSSVXrx/qLZjTzKprbqk
 n5NXELZ2tYzcHk0zc2ACmObDxb8OrBL0c17aEmsJkTmFCUCubXjT3PxVHtNauF9UuaRVirEQizd
 MCWlyttvRHadNnsvImFK0QmlctY8CnDtNDwOBn2y3HYwHEI0Mc8RE/Az70qYlD7+riw==
X-Gm-Gg: AZFdTZe4sW58+MUOIcdE1DGECG3kXiZ1wKOebDbC1vkuI2IN4SN5p3m6PD7mCvZWRlp
 H2tadRkv9DZ29Blxh/CPRBHzhLhkv15L6ogfti90hyltWC6SIh/MbHowXSzQadNbNvJfYzZ+4wo
 Ta47gzaiJWLNzZmH20LKHjaouWrZidsckwnSqHNYndLdgTYj61xuyLsyedoLjyWsfo1UXJ0TNoq
 BFg8Js+AizAJWyN/+tguKliCVilcaOEvs1ZW3rvyKGWx1DvANlSzNqSvv8QtgiXc04KTX4gPAJK
 hqt9NLqXPWpcjMo5d8RZPaqbsP6McAzhSV3dkGn90maF+zo4cYzf3MukXOVFA2/SZLphp5ag3hb
 yXtBLwVKoMiAbotGsTeHFFvp/iDQ8S5rnjLHJ7viUzEAB3K8jH95qLm4Gee8XklQkiaGbrHTf35
 ollYiJCvl4Wjcywd9plpiTuF9LaFUS28MA4XByYHOdkedEtUqW1vmFC/0zMDZ5
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id
 5a478bee46e88-38744090d28mr2868603eec.35.1796319255069; 
 Thu, 03 Dec 2026 09:34:15 -0800 (PST)
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id
 5a478bee46e88-38744090d28mr2868578eec.35.1796319254566; 
 Thu, 03 Dec 2026 09:34:14 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:14 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [PATCH] target/riscv/cpu: Add default cache for generic cpu
Date: Thu,  3 Dec 2026 23:03:52 +0530
Message-ID: <20261203173358.992632-2-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11a817 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Qa2xugQeYRvmgjwBDBoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX/OwWUPf628sV
 ugLxRiMghQTxypXdjah5vHL23mmxczoOzuIgPPcocR/xy9U13SzMUWfNQl/8ZHR3Aie8mpib5LS
 v3REfhRU7PlSr7ps0//MQgJC1GCQ9qVhb36XoOTobrrz95XtjdmjzVlJlM2xaMrHThB52Ys/6pG
 R4tMdhMg/h+2mUgIbtGshgCSagn/oFlq4wZV1fMygzVNHiBvNsXATeytz/gnihC9NMfyaiYYFhZ
 p1Qy9WU2NWm7Tq0ho+OJ9GjQm68Z0NcSs0MeqF1SoMD8z3UKFpqQxUFEJ9hr6lKMBPvZR0ifZKY
 3a0ndOocY3v4btbG9ukQExbBZ7D1744m3T+/bJttWf+vl/pfzYEOQJkjdVUjEtxmfK1yEADy6Q/
 aVTQzmkw5NyO9az6fM1mQi31aJglZRp7f06rJyg/2NEwA+LpZO8OCGHrmdoWhrJXHFNMgJd2Muw
 nbxUHOfCo/4PT60zJDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX7u8v3Bfk4L/U
 vsyf6xtl3jUTIiJnWpxpiyuvQHSs3JkyNPb7tXD7iw6Dqz9NjQB9UhmGDJFmHX/g5lU0SfRhFQa
 0rx0TGgIa/bcS6Df/7O6FgTZKm0EOy8=
X-Proofpoint-GUID: TeOCjMCYcIWm3etnA_JTeTVODxJRFa1T
X-Proofpoint-ORIG-GUID: TeOCjMCYcIWm3etnA_JTeTVODxJRFa1T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
---
 target/riscv/cpu.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 176eeba67206..b60344606abf 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -18,6 +18,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/units.h"
 #include "qemu/cutils.h"
 #include "qemu/qemu-print.h"
 #include "qemu/ctype.h"
@@ -3451,6 +3452,45 @@ static void riscv_cpu_instance_finalize(Object *obj)
     g_clear_pointer(&cpu->multi_ext_user_opts, g_hash_table_destroy);
 }
 
+static const CPUCoreCaches riscv_generic_caches[] = {
+    {
+        .type = DATA_CACHE,
+        .sets = 256,
+        .size = 64 * KiB,
+        .level = 1,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 4,
+    },
+    {
+        .type = INSTRUCTION_CACHE,
+        .sets = 256,
+        .size = 64 * KiB,
+        .level = 1,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 4,
+    },
+    {
+        .type = UNIFIED_CACHE,
+        .sets = 4096,
+        .size = 2048 * KiB,
+        .level = 2,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 8,
+    },
+    {
+        .type = UNIFIED_CACHE,
+        .sets = 8192,
+        .size = 4096 * KiB,
+        .level = 3,
+        .linesize = 64,
+        .attributes = 0x0,
+        .associativity = 8,
+    },
+};
+
 static const TypeInfo riscv_cpu_type_infos[] = {
     {
         .name = TYPE_RISCV_CPU,
@@ -3466,6 +3506,8 @@ static const TypeInfo riscv_cpu_type_infos[] = {
     },
 
     DEFINE_ABSTRACT_RISCV_CPU(TYPE_RISCV_DYNAMIC_CPU, TYPE_RISCV_CPU,
+        .cache_desc = riscv_generic_caches,
+        .num_cache_desc = ARRAY_SIZE(riscv_generic_caches),
         .cfg.mmu = true,
         .cfg.pmp = true,
         .priv_spec = PRIV_VERSION_LATEST,
-- 
2.43.0


