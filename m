Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F23B3606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZk13Ymv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CfPlbQGt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48o-0002jk-Ru; Tue, 08 Dec 2026 17:58:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48h-0002ei-72
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:27 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48f-0000rU-NG
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:26 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KjwIH3868116
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=K3xdvxCG8VY
 mY7v4aS/a7RVbTuRWdoSFvWLLJKAzLGk=; b=LZk13Ymv6f6CPidSRxDMTUpzpmE
 TFAZNu7s7hm4DmLy52dKLwe9JMYmTwsqpr2Phw0MY+TtjC59iXQYA00OUrZZrxRF
 Noc0hwswPvkAtNQhPGmcXLw6OtAdM9MFFWVJY0Es86gSPalLxKail0jHinmF9ePF
 cGzKFKddCLTgxTHWuAqqvFogpV/+xEr3E7cEfEm1yXgzpxW4IjUQje374laBj1PO
 MKgjqdTqQW0vUy0C+miUrnHOE9GHivYLWaHO+mFtSpbgssRdS03HPAkDY8BXq3it
 3w1e2BXrvQno0L8nL6xBQlaHMJ8lhIuC/5VEPpjg4dWYIbB6Xzg91xVtvYQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh18tp4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3875029077eso1078226eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770704; x=1797375504; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K3xdvxCG8VYmY7v4aS/a7RVbTuRWdoSFvWLLJKAzLGk=;
 b=CfPlbQGtkNZy0KZA+MsCFGzd/+H0LA2I/BfyNP3lGMXEkr9jPW3wu8kG8NloyDt5dd
 PJFa5otQjKDIDJgjEhWWivEX4BkIWc97a7j+Rf4CeN0UXS1bUHnFtAC4XThbn6n1tsBk
 uyaLuME6Ks8YvYN0B/2Cj1CudvXyo2uWYtZAgdeP4wlpBPfBtdhbCCxqrTzZXH4D6qs5
 etUAOCP1eA1BOHt5BB6ZZ7bZ7AG0DU9aLapiWzl6/TZH94Kofoub75Wdmo5s+lfI+kcr
 EyRqKVY9B0ah8SrtHl9HlPCZcvPCWK46gHKoigV0ifl1vy9dS0CiElHXX6/TfrtNasQB
 fsaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770704; x=1797375504;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K3xdvxCG8VYmY7v4aS/a7RVbTuRWdoSFvWLLJKAzLGk=;
 b=tMWoObAKRX4HlvxOvgr+cRlJfNSjS6MYkj5Ryky6fsxYXhr8nChy4+9NhQLAeWsCDs
 x6tQCC2TiajB+C0Yt3UjcccvjZTtB+4+9BLyvnsMcHjpnlOBJJL9iAufgkvdjat/ImEf
 0XhMJJALyF1mt/qoXfJOmFIZf8Xy0QNjMXkR89ZNQutayfrhN9ptKg0THdjeRWTEm7Rg
 4/DtSap3Ai+CZ3YxquCQ9J8AhyWMX4/Lq5CJP57gLPofMmKaTXONptbOcU3exv0fJlLj
 zyyQkKTipWv1rgfZBg/bh9GnBGxyPu56Zr0jmPASj63HFdySU6etiVDUR5/ARkYmfle8
 v3/g==
X-Gm-Message-State: AB4q+uFHuEAgGMqoFQ7qMfFRPG6+D4tCNcUzyqtcYQnoj8f8vweRxICk
 9eHmM1sKH/6LSuuf2J3dnXUUUjUpitbqiwmsjTE4O2JkZfHQCU5A0Krd8RgEsprCXf/izsfNkcr
 fLUwS2WeJgIQzd6EFJ5+oC+8zN3UEK5TyGbDloPdljGuurWt1YVLrL65wCfmDi7LHsQ==
X-Gm-Gg: AZFdTZd/EDh8bFhFLPucOfE+sMK/15DFYsfHealaQ77fxNwEkRUXQUNozvM2+iWvix+
 egcDD+6Ujg/XdwR1bvBGAq2Y/Di+PJXS6B4zpgEyIaW22jxqWLRawsT+8IT8yCx27d23B5MF0v2
 /K+ebBoOuy+K5Y0XXR1Qg02SHmpsoW2OJTh7MvBPtQZva04X5y10/bxNmf19+PKINis6xZc1fMb
 TNF9+r1f8H+DLuq+C5YB+S06GWgE69EpzULYwyMXUHl7T8CTM8GjFMj5YFm6Qv8ucyW36upCEky
 NfxWnut4uua8i2PlVqwqE7p7NrmHnr02t79SCi/goJgLNDYNt1aJWWxMWS6bOM8wRjYpRV6cPqA
 gtTUPh85N1apQFJ9cwAOI5o65kvG7ZcDcGqN680S+gqFfKfXbBml4kitL0KFIdQRqXV+nFETghy
 tCP8k0trk+9yFTv7Pb+CuCjBBEvLViN+ADhQ==
X-Received: by 2002:a05:693c:41c8:20b0:386:a5d0:15d9 with SMTP id
 5a478bee46e88-389bc3b83f6mr770340eec.37.1796770703819; 
 Tue, 08 Dec 2026 14:58:23 -0800 (PST)
X-Received: by 2002:a05:693c:41c8:20b0:386:a5d0:15d9 with SMTP id
 5a478bee46e88-389bc3b83f6mr770314eec.37.1796770703212; 
 Tue, 08 Dec 2026 14:58:23 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:22 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 13/15] hw/dma/rc4030: rename the rc4030_dma typedef to
 Rc4030DMA
Date: Tue,  8 Dec 2026 15:57:59 -0700
Message-ID: <20261208225801.1458801-14-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 2dOHUyi2Qgu6jp1446a3Gu1Uq22t4yAo
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b188b90 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ZxTWBmD77mmWH-Vv8NkA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX7luyN7hpYpiO
 Kma+68bp6JMOwLKWDL6dQ1s8nwgNBl16p0E7wpJTyPtVRF39sUdvq0y7cIVrOLqBbWf+kVeYuxZ
 caFWkdRtKPlhcjZDqkUGcGfWhSebTZa9uDPTBwZNrsYaebRyrdgDg/9XU6Jg8rpOEHayGU7g9cc
 Vfn2ClPp752/A+rngmuJLpdvGao1FTpeAVf7lg0mG8+dQvVm8hySeNra59rtN8+C7VT9sEVoVJU
 aHAPmHnvXHY5Qtu29KG/6RE5GqHsqVoNCzXltAbnoxzhUC5b6cq9yPBg/HGZ+Lma2aBtp0ZERJQ
 LiW2gL8dOPUI1Xt2KeITK6+IwTGLbF/gDGzM9JpWDLlrghCybF/1Xy2/wQ4NREv2/TRsRVwUjts
 ywVmHK446qBsko4RgROJ8ik310mGL101btKFiAPSUd9G+foLqfMciZ1bX8vzR13n9yMG+DEnutV
 xcHWEjmccqj9+jyXxeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX/CnDXfS+kRNe
 u3euTCTZNBafIStOEnsWT/NAnslyxxl0182CKmHy1W3W2QDC1fVDxsXKca4E2koNi/BpxPJheOY
 aMTwADPljgKg4XoulgyiNhxHj06p6kM=
X-Proofpoint-GUID: 2dOHUyi2Qgu6jp1446a3Gu1Uq22t4yAo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

Mostly a patch to satisfy checkpatch which is not happy to see
rc4030_dma ** in next commit. Rename this typedef using the existing
CamelCase convention.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/rc4030.c        | 12 ++++++------
 hw/mips/jazz.c         |  2 +-
 include/hw/mips/mips.h |  4 ++--
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index f535bb6c2c8..c951b569ea7 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -633,23 +633,23 @@ struct rc4030DMAState {
 
 void rc4030_dma_read(void *dma, uint8_t *buf, int len)
 {
-    rc4030_dma s = dma;
+    Rc4030DMA s = dma;
     rc4030_do_dma(s->opaque, s->n, buf, len, false);
 }
 
 void rc4030_dma_write(void *dma, uint8_t *buf, int len)
 {
-    rc4030_dma s = dma;
+    Rc4030DMA s = dma;
     rc4030_do_dma(s->opaque, s->n, buf, len, true);
 }
 
-static rc4030_dma *rc4030_allocate_dmas(void *opaque, int n)
+static Rc4030DMA *rc4030_allocate_dmas(void *opaque, int n)
 {
-    rc4030_dma *s;
+    Rc4030DMA *s;
     struct rc4030DMAState *p;
     int i;
 
-    s = g_new0(rc4030_dma, n);
+    s = g_new0(Rc4030DMA, n);
     p = g_new0(struct rc4030DMAState, n);
     for (i = 0; i < n; i++) {
         p->opaque = opaque;
@@ -746,7 +746,7 @@ static void rc4030_register_types(void)
 
 type_init(rc4030_register_types)
 
-DeviceState *rc4030_init(rc4030_dma **dmas, IOMMUMemoryRegion **dma_mr)
+DeviceState *rc4030_init(Rc4030DMA **dmas, IOMMUMemoryRegion **dma_mr)
 {
     DeviceState *dev;
 
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index ea9fa4567f6..5993bec4fcf 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -172,7 +172,7 @@ static void mips_jazz_init(MachineState *machine,
     MIPSCPUClass *mcc;
     CPUMIPSState *env;
     qemu_irq *i8259;
-    rc4030_dma *dmas;
+    Rc4030DMA *dmas;
     IOMMUMemoryRegion *rc4030_dma_mr;
     MemoryRegion *isa_mem = g_new(MemoryRegion, 1);
     MemoryRegion *isa_io = g_new(MemoryRegion, 1);
diff --git a/include/hw/mips/mips.h b/include/hw/mips/mips.h
index 1f3672ba5f5..64bf7c3d172 100644
--- a/include/hw/mips/mips.h
+++ b/include/hw/mips/mips.h
@@ -13,10 +13,10 @@
 PCIBus *bonito_init(qemu_irq *pic);
 
 /* rc4030.c */
-typedef struct rc4030DMAState *rc4030_dma;
+typedef struct rc4030DMAState *Rc4030DMA;
 void rc4030_dma_read(void *dma, uint8_t *buf, int len);
 void rc4030_dma_write(void *dma, uint8_t *buf, int len);
 
-DeviceState *rc4030_init(rc4030_dma **dmas, IOMMUMemoryRegion **dma_mr);
+DeviceState *rc4030_init(Rc4030DMA **dmas, IOMMUMemoryRegion **dma_mr);
 
 #endif
-- 
2.47.3


