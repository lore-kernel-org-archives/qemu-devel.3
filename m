Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19E81606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c9xlsS/o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOp0r28r
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBT-0006Yw-AJ; Wed, 16 Dec 2026 18:13:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBP-0006XX-Uv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBO-0003XS-85
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:15 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6ZoE854763
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 uLfHqbxzUkALM5B9oHg7UEUs4g06iMDc6iTr0GH/XVo=; b=c9xlsS/oTG5FOb8z
 m9hSllyuUk6MrzWid2ZmoHKrI/krKuTW7FXfs8G/Ax1xr2gX7IPiHaR4Xy81Txwj
 mMG1I0phrKvbFGhZW+flI4n0wUKBoIfH19VIN6D/1fSSf30ggsYVU8p34yq9KoFc
 uKE68JAlJYxWJt+Ki8DVeFYgZNpk0AVg4Yzd3uPFzTA2nfw0haoEk2Xiytn/2ilM
 AjjHcl/BEaCkN5YCqGx+QfFDR8P3vFsB5855f3p7L1fUnVampcKNuEcjt8Tp/JMw
 gfq7M5bgPbExQGTNSQHk5Lv6yJhT/QQ8zlMYLbzH7UJixWzsIVlRO3JVh3JtBOgL
 2TbVhQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhdsq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:12 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-139b62317d0so289584c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462792; x=1798067592; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uLfHqbxzUkALM5B9oHg7UEUs4g06iMDc6iTr0GH/XVo=;
 b=QOp0r28rzHe1LgeiNeFHwq3BZjW+tTLClE7jyFjoqWEIjbBkGCdetPSUcMTs+fBgMG
 HNtrbauzB5EWsjIadNps8rnFWKdZehOFj4Fo73+uLyzwFzh1biIF4EaSRLMfvSTINmTm
 UP0rmjOuKdbO0qNzm6KXjomOXCuASkq2uMPo06KTchNIH4pFL1+FoagkCJ06NztR6GPB
 29o9zJ06gf4VUINPwZk4lFwWl+TCgZPzOhk1W4IboZLXThO6qcw7VSouytfWvM4tDmHu
 mFqfAdXFUuT2pOc8z+M1LX9kxJ8uH5550tKscLqi/+bqTaG/28qARgL0EID0SUSA03Ei
 fFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462792; x=1798067592;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uLfHqbxzUkALM5B9oHg7UEUs4g06iMDc6iTr0GH/XVo=;
 b=ecwmLBmwDOFzH48wdYaHDEJdl4yDm9H123Ho7Ft4oohtX58X+cfJfm8X3E6GwccwI3
 eWjbKwiuzFT0E662VInfHF0+Zw1TP6CkepdHwgOsa0Ixaw9+Mrp851nBsQPH0c0iZjnC
 4VKkmbnboiBrgGCLH5QMNAiQPAb5pnQJHGFSZmq6oxY+NR/3OWVQkI0R81ELcb9dZllp
 siPzne+LsxSCosfq1qgun7mt7OoSr9VJoDHIhafqcMVZCMjUdwlaJ+oRpvJLGaatzQgm
 yuSWYR5n869k4e8eOk0+qZWXem/H2pgydF7AQf54OfMzlPICnusmfBSgsdS/aOmZYarU
 ejaA==
X-Gm-Message-State: AB4q+uFHFHi2XWU+qFWur35dDMRtBbjK2T7p2bweOPzpiAFqj0SwzFGb
 dF4SQ1xzLJwC9UdtOAn+osxOcBNQW+na7hSMIc0dpc1xZmxtf+cxJE4HGiw5N0hmxd2Dr+cO3if
 6e18osal/4uNi25j9WRojbU5puKpna8+jxtuyMFiQIlsVN+WEO9NW8QUITia3tnYzbA==
X-Gm-Gg: AZFdTZeXPaiq3EoydBT5Y9LU3bcPRlFuhXx3R9lMWhLJBm7Cueshtl1GXfS3dyvLyP+
 8bF4FG4WgqIAL2Jp6MjQ465u/+48w1sWtw8cq82X7wAzxzXyujcwSYb8u22irL2lK63Uf7hnG6T
 TAw5jIs8X1i044Ct0zcV5vQlWOg5tqM6xyQWWy/HeANepUpmn8sP2/58LUIg78Gm1cyvy/MPZCq
 aQnR20egHRkrzly3c64eNHgHgXyGMsL8HKIS8Lp5jSrglKqPxOPHSbqIEM3f8d0iWZepM3rnj2a
 DWHr5kk6tYyLpAJ9ViByIGMlgEzIm6w61IfglRSHWcOruiubC2mEFZopKNIJCMpUFQVJekavjiT
 2qT/krWlYqx0qzxXPfvwp3OMNbALh/k0svFyCJ2gR7RNKbdzyMBD4n6rbiWbbKfQusoZyPl5dpB
 jSC/fHRC7OEcmACgZ7YAxYb6f6PgAhz/DbC0bAcHwNOb5S
X-Received: by 2002:a05:701a:695f:20b0:1b5:8a69:cc65 with SMTP id
 a92af1059eb24-1b8e7ed9206mr3887788c88.4.1797462792103; 
 Wed, 16 Dec 2026 15:13:12 -0800 (PST)
X-Received: by 2002:a05:701a:695f:20b0:1b5:8a69:cc65 with SMTP id
 a92af1059eb24-1b8e7ed9206mr3887754c88.4.1797462791521; 
 Wed, 16 Dec 2026 15:13:11 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:11 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 13/15] hw/dma/rc4030: rename the rc4030_dma typedef to
 Rc4030Dma
Date: Wed, 16 Dec 2026 16:12:30 -0700
Message-ID: <20261216231232.85017-14-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: -qB5r03L9nBEfmj9mbR3lgZQ0NmuUDEd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2eYlhlfkJ2/T
 PqwB6QWUaHZIQM1iA2P4O5TaOQtZ6Ei2qTxhvU51kDGHquz3HCcLHj4zAm9zSFHJsy7ZMiidkE1
 8DTIpTcWmsN110QcX8OvXLk9I+dPYS0=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231b08 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ZxTWBmD77mmWH-Vv8NkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5oNCduA3RVjA
 zfxeZJJE095bP3nQJGucLYxieurWGKnDdK7yXiAsA2lFRg70juwfnBxP3XL+dfYwUgVCxtUOE1Q
 k/XhVAruQU1hjZOfOHNhHnNZlFNSQfXbYIpVAhur8XjqtxXIC/euQfRRYX9sAhgzF69mNQRwz/K
 vOrN9SOiV3WrUXAMpvlBc2EZmMMmxV++H93eSn3e16NZyH4iCWDqyPk7j3kdaX1zJqbit4sAkA0
 /xjCIeLOqK7eL/bkhai+93Os6Rtc3TmINRhdWY0Pf5z1LjhNZR9uRwEIvTvOL1/rZRt/vv2gYhh
 7xyydfyAztE5pxSwUbCfv8eogcQorqi6d1VTInDTr2+JyXoBl8hIExKgJ3A63D2U7bc7kWkUsy6
 qFMtK9vS0+PKkjNa2UD/zPed9IX5raNhKDXwx5K0HXwfbdHdrf3hHs4KQlMShOEt63aH7VdcYgU
 r5Qr21oIYRzCS4zi56g==
X-Proofpoint-ORIG-GUID: -qB5r03L9nBEfmj9mbR3lgZQ0NmuUDEd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/rc4030.c        | 12 ++++++------
 hw/mips/jazz.c         |  2 +-
 include/hw/mips/mips.h |  4 ++--
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index 3808b7e005c..a82a269e33b 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -633,23 +633,23 @@ struct rc4030DMAState {
 
 void rc4030_dma_read(void *dma, uint8_t *buf, int len)
 {
-    rc4030_dma s = dma;
+    Rc4030Dma s = dma;
     rc4030_do_dma(s->opaque, s->n, buf, len, false);
 }
 
 void rc4030_dma_write(void *dma, uint8_t *buf, int len)
 {
-    rc4030_dma s = dma;
+    Rc4030Dma s = dma;
     rc4030_do_dma(s->opaque, s->n, buf, len, true);
 }
 
-static rc4030_dma *rc4030_allocate_dmas(void *opaque, int n)
+static Rc4030Dma *rc4030_allocate_dmas(void *opaque, int n)
 {
-    rc4030_dma *s;
+    Rc4030Dma *s;
     struct rc4030DMAState *p;
     int i;
 
-    s = g_new0(rc4030_dma, n);
+    s = g_new0(Rc4030Dma, n);
     p = g_new0(struct rc4030DMAState, n);
     for (i = 0; i < n; i++) {
         p->opaque = opaque;
@@ -746,7 +746,7 @@ static void rc4030_register_types(void)
 
 type_init(rc4030_register_types)
 
-DeviceState *rc4030_init(rc4030_dma **dmas, IOMMUMemoryRegion **dma_mr)
+DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr)
 {
     DeviceState *dev;
 
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index ea9fa4567f6..bde5865875c 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -172,7 +172,7 @@ static void mips_jazz_init(MachineState *machine,
     MIPSCPUClass *mcc;
     CPUMIPSState *env;
     qemu_irq *i8259;
-    rc4030_dma *dmas;
+    Rc4030Dma *dmas;
     IOMMUMemoryRegion *rc4030_dma_mr;
     MemoryRegion *isa_mem = g_new(MemoryRegion, 1);
     MemoryRegion *isa_io = g_new(MemoryRegion, 1);
diff --git a/include/hw/mips/mips.h b/include/hw/mips/mips.h
index 1f3672ba5f5..6b6ad8fb9b0 100644
--- a/include/hw/mips/mips.h
+++ b/include/hw/mips/mips.h
@@ -13,10 +13,10 @@
 PCIBus *bonito_init(qemu_irq *pic);
 
 /* rc4030.c */
-typedef struct rc4030DMAState *rc4030_dma;
+typedef struct rc4030DMAState *Rc4030Dma;
 void rc4030_dma_read(void *dma, uint8_t *buf, int len);
 void rc4030_dma_write(void *dma, uint8_t *buf, int len);
 
-DeviceState *rc4030_init(rc4030_dma **dmas, IOMMUMemoryRegion **dma_mr);
+DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr);
 
 #endif
-- 
2.47.3


