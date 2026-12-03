Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17993606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOpo0uDO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cf6Vxjk+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAid-0008Ux-01; Thu, 03 Dec 2026 12:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhT-0007xc-GL
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:32 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAhR-0006NH-Js
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:34:31 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmNd01101121
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=LOyJC6a1Ht0
 j0y3at5ldGsllOlWHNgwjLeMrSdXtt+A=; b=LOpo0uDO1RnQZKqKZVKNuZ5eo9U
 dTWnddlOcALPGMAzQIwOKCg9TDVnAygDUOp2Pd/0reNDDgLgSAQOWmCHVphu5+pc
 auD9JBbprhnfLMSR7LK2Q1omAIfJU68EvdDEc+ZePczqyR2HFzNAivsfrRIfCADc
 +zg08CZlrzBGIoOCArVrLxMQcWYsnK+5aFEEJ6+hha2m8gd8LVrygWTUJsoXX4tc
 oG5H2idzg/J1zBhS3C6Qj6+GlXk3KwGziFUJv6TyaTtVLrCCTAgogC2mK9IDkNfy
 6P6kH3gA1n/qs885GWnrwb4YpeII5HIFafYfYl2ubTuoy6kJJrWVerFfKqw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqk09h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so13801843eec.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319267; x=1796924067; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LOyJC6a1Ht0j0y3at5ldGsllOlWHNgwjLeMrSdXtt+A=;
 b=cf6Vxjk+eLOzNyZM3Y148r8c+eJsgC0MSH2GSUpw7/v9W2XDH6d2irZdcLd9XyEWl0
 rdXD6E77dTgCqZ45PavwEmahQwjtCUorFUxhWUqYD+/6Ry49iM/vBiTWkhTczcx28wP2
 tU8NwdfwLhCUSfTHPc8WdzjqP0XBiyvXj520QtKMYqAwTl0ybs+bAmlFJeN8008mqtZm
 83hTPTkvjsvNJ4c1NxkE9iXe62/5MLkxgVyETcQlkAtqzmmr43b+3UB2bw8pbfF+RNrr
 Ag9oUyBl4cWyUAYZbQBbuSwWo1Sp4DD9ibjQ/PR9owJD/UZh4cLd2MGXWl0JRe9bMS/p
 c4gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319267; x=1796924067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LOyJC6a1Ht0j0y3at5ldGsllOlWHNgwjLeMrSdXtt+A=;
 b=mqylfIJND6A4XvmdN93E3GxVeAw+jHNNAjkQhJcd+tQdjURj3D1whBYrFtoht9djoP
 BPPFPho2T8cld3FxupbeCfm4LuqqwFoopkT540k6CH1TXcrv9k9E93ht/6WIecz+o41M
 gA2oTsjya4Q/kTE4keY96KTe3jQ6/eyTmV8Zx70PNatTKsX/4dAn5fqLCCGMjOka26fR
 ZLerqk7hiDbXl49ViLGAXoX8jw5Qj0gPU7mkFD8dtweMdF47Ejsbbf4QTZ9Dxy4FZygD
 fuCfuTj25eIXoWwDG0OwWFGeWVTyyooaitV7paOdzAPU+O3wb7nKqe/qLdrcdeXLul/8
 L3jg==
X-Gm-Message-State: APuU4Z+3l5RL3SVSmhS9EpdgXQ1f0LcwgFRPtvZNvD8HsDyY4u3p0bJU
 PXRQcJA/dTvQreyLpfq/ayf/SQPGyYBSlkOiNT9LSFGGh96X0l6nBmPq6evFsTS9uVb+kRq+fJi
 fC14o+k88dt6odc2lxOAyhdfdqzMmmf/aVVNXqvv1jfQFgRUiGJ+yqR8wgX3ZCUeuvQ==
X-Gm-Gg: AZFdTZepvaXpFx8uzPs6MldvomhJVwAIIeVsHG+AugdV4K+y8adzLX2h78zi9+q7AbL
 BAAdXGkA3RlQ2qV90eiZcAEnAmz+dsPzblxrczCiiMVXNKsmZ9ffXgJm+ux6xIvWdK9x0wtlNex
 FJz/8o/W7Fwc46OZCJ5lCdEMDxRP+x5QjnCf4pOKcx9pC1zCWTwgwnGYIfUztIDWZxCJASPadgK
 WJYlWKlSvdH0wvXE5dM5prFBLbwMA441EJodaBnK9/pNv8Ma7XeCGFICLkjFlmF8Di3oO0qPEip
 uPddCYiSVr9sG+hCp3zTD2PY8df6NMYNV61F9nYUcu7iWD4tL0PVwTjEl6XDbVIkDMP3XkAGR8F
 3wSolfvN+X0CyAZze4ZUem6OcGl/Z3hXwutaIXSeLyrFMv94LVQOyseKBqlHBptD/0hxNVMUOSX
 tDdB+yZmP5mQWX7tfg7SPRiuLoJOknLL74CmqQr5Dm0aqUHOuNC6qD5NVtvbDB
X-Received: by 2002:a05:693c:80db:b0:387:474a:c46c with SMTP id
 5a478bee46e88-387474affe9mr1627621eec.12.1796319267347; 
 Thu, 03 Dec 2026 09:34:27 -0800 (PST)
X-Received: by 2002:a05:693c:80db:b0:387:474a:c46c with SMTP id
 5a478bee46e88-387474affe9mr1627587eec.12.1796319266734; 
 Thu, 03 Dec 2026 09:34:26 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:26 -0800 (PST)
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
Subject: [PATCH v3 2/6] target/riscv/cpu: Add cache descriptors to CPU
 definitions
Date: Thu,  3 Dec 2026 23:03:54 +0530
Message-ID: <20261203173358.992632-4-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX+4M98v3awTVo
 i16GMfyh/CL+T7PWYlvFvmIlmk3BizcKJ/uVMr2LOdFRp3AlLvpqXr3hf+gA4BHEJwQRtSeUUEl
 OVi274yZUy+ttC8h50jOJ6jBSEM/eSlBYBIUQCl6afvTSjAqSCGToRnhXAon0QihFo5Vvw0oc1/
 8TJ3+jDe/3klzGoigzohHBn9xxJzZPk0RwGRgmk9k8+m/MuS/5q5xy7PL6KwP2YSV3MgC8qHOqk
 KJZ3Swjrdj7PsGb/XoGzoysjRx9WSIlko0zZjUvCGJWPGQH7PUzSvYjKGQnIvM1cYxANnkGxq5V
 VnDDfsXKwNDeugrX2boMbOdtXSWUV84ScHnkC6P01UdwAyJBrK0nodIxY6rZR1TAkZyacNSmn1s
 8E9sihwKCcCtWcEDbHGC4FaYHjA3Zwvi6UJcoOsew6yHhmI0LLfpLCEj1W6ZjyjnGZraORlWiFl
 X/mVEQlbuCatySS0o7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX92RFaT1h07AT
 DTK/V7u44yIZvHFOSVVpTGKjXXBZl8Xo/LH3L2t1DjpN4lve3F37c3BmsGVMXsVkCqDG9uqouTs
 WjZwaaW446Otu/cE1r6+5ZN81Aa+KMQ=
X-Proofpoint-GUID: 8CZ5_wsVmiE37Byin87mEr0ytq2ZXWgc
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a824 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=LoRjYpO7tswkl5FzSYQA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 8CZ5_wsVmiE37Byin87mEr0ytq2ZXWgc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow each RISC-V CPU type to describe its cache hierarchy and
geometry.

The virt machine or any other machine types can this information when
building the ACPI PPTT.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
---
 target/riscv/cpu.c | 5 +++++
 target/riscv/cpu.h | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/target/riscv/cpu.c b/target/riscv/cpu.c
index 3b64fab0d760..176eeba67206 100644
--- a/target/riscv/cpu.c
+++ b/target/riscv/cpu.c
@@ -3291,6 +3291,11 @@ static void riscv_cpu_class_base_init(ObjectClass *c, const void *data)
         }
         mcc->def->misa_ext |= def->misa_ext;
 
+        if (def->cache_desc) {
+            mcc->def->cache_desc = def->cache_desc;
+            mcc->def->num_cache_desc = def->num_cache_desc;
+        }
+
         riscv_cpu_cfg_merge(&mcc->def->cfg, &def->cfg);
 
 #if defined(CONFIG_TCG) && !defined(CONFIG_USER_ONLY)
diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index d0e2a6584d90..7a9e738ccfa2 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -616,6 +616,8 @@ typedef struct RISCVCPUDef {
 #endif
     /* This is just a setter for env->num_triggers.  */
     uint32_t num_triggers;
+    const CPUCoreCaches *cache_desc;
+    unsigned int num_cache_desc;
 } RISCVCPUDef;
 
 /**
-- 
2.43.0


