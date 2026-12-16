Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC2F606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QREIUXE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh0kvJgV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBg-0006h5-3O; Wed, 16 Dec 2026 18:13:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBe-0006eh-Ce
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:30 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBb-0003ni-DF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:30 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6fE0325212
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 DFM8vFgXXiLrA2KBf3Oq1/ToJbNii54Urw9NU5KWs8w=; b=QREIUXE30BxGiROP
 qOq96BgVquf8gR6Zd2kdkGpfeb2FOq3jE1bLyRb5YelbWLUaTJHPu+E3hO0KC6qQ
 KWJp5xeb+OHl5jWeaSpCCZelt8/p+7H6OQoKygEf0mmmycjPUKqFPEg/WwNdcp7U
 AlCagWJ0z8PPaLBEY8O23noZ2yzzb1GrxVqEB42LJoMvjj5cO+QTa7ZzVp126T39
 HcUwsnnspyB5zAjomTr/Tfxg+WBbMKoT/R/963t24d3VuS8OKKfk/tYqXLlzGs3L
 DjaYuwuhqga5fL2378lw7oewNDXrT1cT5XOSX/9SqkSXjNkfj4mFTfCJ8NbbF66m
 c/eCng==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abmnk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:15 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b77be1cc6dso121699c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462795; x=1798067595; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DFM8vFgXXiLrA2KBf3Oq1/ToJbNii54Urw9NU5KWs8w=;
 b=Mh0kvJgVbxepNaaUSDbIPUX2IhayHoI+ddRtQ9xvk+ZLTbMwGHcHqNXUgAoGoVGc95
 U4O3IjvyPZZ2BkJ77TNKeWzClAr8yY436eLb/Ff3b1dPmSkX+JcR5FUsJHU19giXAmTj
 nlkqBXlSG+/pqJRg9GtMIQQ69FjgmZlcFCl0LKNPeyQtOvvtNhVtOKXU1hC8ft/53mA9
 /w+REFqtH2qwJtapg5l5UyGT0ravMmaqIHGXhOjft7mCAzeCz0aXhfJXJFtG6lnRj9iE
 SUpevIA8B15HPtWJ4/zA5xDOGnbhV4xhgROMfAiR9qoyTmfNjlUmVQoc/JCVVbn9Pr1y
 g1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462795; x=1798067595;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DFM8vFgXXiLrA2KBf3Oq1/ToJbNii54Urw9NU5KWs8w=;
 b=sf8GGbM0TuTv/8IePhG+8vfvePLtFWw1AsmXCyj3CNL4UKPyiUyaPj6MEYtwyhqoFs
 EMTSDT7ZjSu12u1xQeTNckNJfjxgQkD8KMwPj0v07/H6xfsVsNjJUONdAmVSsYV4qaFi
 OKHoFDcF1k2lJgJ9sFoePR6o3QEctgmfFK7cDZewvsca8iQioOrpDpw+0CykNNlVdVrx
 Yil7U4WGA3IfBy3R8gAUb/pObDXn3OIuOxin0BFBESdVMF+IoOE7wMB8qy/3WkiwmiNx
 strMulToU/gnkyKsyTDSnOGTDqz2BfIC+CvO8+h4NjTeFs9z/wcRfjdCBNeOzFuo1/le
 zjRQ==
X-Gm-Message-State: AB4q+uEEQWsZz9yqXJVVBA3AHbqUQrjQLQtZOIyLJlcpjGrBEA9KEFOF
 L7aZuuYjSqVhfV+mjMwQzm/HHnxjUcRbCN4xhkJuTPUG7Ge8lNokHAJfI0Bvxgm9syK0EfkVyuY
 wmokUdTgS6xIZf6AC7/zDdcks0Wh5ckWuIZ0rj5HGWFT55LVZYMtByOHjzBT+BoXNCQ==
X-Gm-Gg: AZFdTZd/4wkOqKibd+IKnz2hdgbF1QpCK2/vuOcRAZMarNQBTdm7X+J69wx915opffI
 Wn/P+XIDEW1rplUlYJVAKpOaFOEsmmND0ckMycjYf7KEumzRxtr37FiaIIZVjTTD7sdlRAQs7yz
 wE1ScQdnVkbYLR6UNsFEmjXevnmsMWGusB5I3jhTHASeaqqGJnqiYGWgT/63axG6rKJqsN5q/qW
 Co+z3iswfjQgBYKbjW8Ofp3Nfqz8Asyw2ZXLBfjT8kOo5D0ql0GkXeqgstwRL4y+CN9Xg4ZrIvZ
 ff41hxE5FQnY/PS7tLhbm9DKWNxKQXS1eTVgXJJqO0+q7Y1xuy0wosRW61KJ8AYJ48c8rZU40+b
 hSsvXtGFm4r1TUH3Uo24acrFnV5unpX7g+IgwgKbhhFc+2sCThlYl6Z/+IXDOd9U/AD8UIwk7yI
 5s8FU2mlU+2EwHd9IbLyMaDWLn9KM9ryddetcADfSukQ20
X-Received: by 2002:a05:7023:e42:10b0:1b7:7b9a:d6a1 with SMTP id
 a92af1059eb24-1b8597faa7amr4135322c88.26.1797462794937; 
 Wed, 16 Dec 2026 15:13:14 -0800 (PST)
X-Received: by 2002:a05:7023:e42:10b0:1b7:7b9a:d6a1 with SMTP id
 a92af1059eb24-1b8597faa7amr4135287c88.26.1797462794226; 
 Wed, 16 Dec 2026 15:13:14 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:13 -0800 (PST)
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
Subject: [PATCH v2 15/15] hw/dma/soc_dma: use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:32 -0700
Message-ID: <20261216231232.85017-16-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231b0b cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=-7D1qkI2c0Qbv4L2K1gA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: bJGNKIV_X2Ow6xClZONc29cDLwqtomVC
X-Proofpoint-GUID: bJGNKIV_X2Ow6xClZONc29cDLwqtomVC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX8zxTGnyVULqF
 IVIgveRha/N5u9Mhve5grxkOTvnl4nPbAXrXwvJ8+lsi+OOhgFxwjyHvAQNSotfYujQcCqr/sKu
 8t3JtvskmYZLEAZJM4sPTWsb2VbiKVc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4Biso4oAO3x/
 atVz8CykSzpPvKs5/WZimaadHaDdY629Xw0F8971nJcLsRg/cDnllYVWY9cO2Bb5bEpp8GccJq/
 7gs/s5oUjSwuQnhYiL+CTzcT9wTL7RZOU2l5ojFw7yw6isOw3Z7iUUku7jBkw/c0/vF4aNW/ySj
 dYEu3Q4PibrTYeSOntpbEQQYg4JSRwZvZHys24M4ZsVl40C1QuiDPjPKwoSsTx6dHmEKMVT3hNJ
 0W85iEk1Sa1U6syIQAVfQdo3qlJUGwqrudMdjoACGlv6wotaBRjUn9oonzPT5EbUEmYUhrKNNtA
 ezHhNV6YODvIU/EGBfRBunu3rQ/sq/+BBPgdOLW+26eHFv0QhIL9r1L5Bqf5nsUbS0MjB9xK0Up
 V/Gymo5H88dvpUqsG8LAPaqaeO+qhfSEPACD9Z6YQcK3r8rBP8tkWsMecaojMQsT2V3MLI/dCqU
 ImvdyF1J8VxrMZKwauA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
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

Replace global address_space_memory with a private address space,
created from memory region passed in parameter, from omap_dma, which
originally comes from hw/arm/omap1.c.

Since none of the devices involved are qdev (no realize/unrealize step),
we never free this address space since there is no deinit step
implemented.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/omap_dma.c        | 17 ++++++++++-------
 hw/dma/soc_dma.c         | 14 ++++++++------
 include/hw/dma/soc_dma.h |  4 +++-
 3 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/hw/dma/omap_dma.c b/hw/dma/omap_dma.c
index 16575e73b78..e157772fe87 100644
--- a/hw/dma/omap_dma.c
+++ b/hw/dma/omap_dma.c
@@ -23,7 +23,6 @@
 #include "hw/arm/omap.h"
 #include "hw/core/irq.h"
 #include "hw/dma/soc_dma.h"
-#include "system/physmem.h"
 
 struct omap_dma_channel_s {
     /* transfer data */
@@ -347,13 +346,17 @@ static void omap_dma_transfer_generic(struct soc_dma_ch_s *dma)
     do {
         /* Transfer a single element */
         /* FIXME: check the endianness */
-        if (!ch->constant_fill)
-            physical_memory_read(a->src, value, ch->data_type);
-        else
+        if (!ch->constant_fill) {
+            address_space_read(&dma->dma->as, a->src, MEMTXATTRS_UNSPECIFIED,
+                               value, ch->data_type);
+        } else {
             *(uint32_t *) value = ch->color;
+        }
 
-        if (!ch->transparent_copy || *(uint32_t *) value != ch->color)
-            physical_memory_write(a->dest, value, ch->data_type);
+        if (!ch->transparent_copy || *(uint32_t *) value != ch->color) {
+            address_space_write(&dma->dma->as, a->dest, MEMTXATTRS_UNSPECIFIED,
+                                value, ch->data_type);
+        }
 
         a->src += a->elem_delta[0];
         a->dest += a->elem_delta[1];
@@ -1110,7 +1113,7 @@ struct soc_dma_s *omap_dma_init(hwaddr base, qemu_irq *irqs,
     s->lcd_ch.mpu = mpu;
     s->chans = 9;
 
-    s->dma = soc_dma_init(9);
+    s->dma = soc_dma_init(9, sysmem);
     s->dma->freq = omap_clk_getrate(clk);
     s->dma->transfer_fn = omap_dma_transfer_generic;
     s->dma->setup_fn = omap_dma_transfer_setup;
diff --git a/hw/dma/soc_dma.c b/hw/dma/soc_dma.c
index 4feb22e6ea3..54aaba30b90 100644
--- a/hw/dma/soc_dma.c
+++ b/hw/dma/soc_dma.c
@@ -21,7 +21,6 @@
 #include "qemu/error-report.h"
 #include "qemu/timer.h"
 #include "qemu/log.h"
-#include "system/physmem.h"
 #include "hw/dma/soc_dma.h"
 
 static void transfer_mem2mem(struct soc_dma_ch_s *ch)
@@ -43,7 +42,8 @@ static void transfer_mem2mem(struct soc_dma_ch_s *ch)
     void *srcmem, *dstmem;
     hwaddr xferlen = 0;
 
-    srcmem = physical_memory_map(srcaddr, &srclen, false);
+    srcmem = address_space_map(&ch->dma->as, srcaddr, &srclen, false,
+                               MEMTXATTRS_UNSPECIFIED);
     if (!srcmem) {
         qemu_log_mask(LOG_GUEST_ERROR,
                       "soc_dma mem2mem transfer: could not map source; "
@@ -51,7 +51,8 @@ static void transfer_mem2mem(struct soc_dma_ch_s *ch)
         return;
     }
 
-    dstmem = physical_memory_map(dstaddr, &dstlen, true);
+    dstmem = address_space_map(&ch->dma->as, dstaddr, &dstlen, true,
+                               MEMTXATTRS_UNSPECIFIED);
     if (!dstmem) {
         qemu_log_mask(LOG_GUEST_ERROR,
                       "soc_dma mem2mem transfer: could not map destination; "
@@ -69,9 +70,9 @@ static void transfer_mem2mem(struct soc_dma_ch_s *ch)
 
     memmove(dstmem, srcmem, xferlen);
 
-    physical_memory_unmap(dstmem, dstlen, true, xferlen);
+    address_space_unmap(&ch->dma->as, dstmem, dstlen, true, xferlen);
 unmap_src:
-    physical_memory_unmap(srcmem, srclen, false, xferlen);
+    address_space_unmap(&ch->dma->as, srcmem, srclen, false, xferlen);
 }
 
 struct dma_s {
@@ -222,13 +223,14 @@ void soc_dma_reset(struct soc_dma_s *soc)
 }
 
 /* TODO: take a functional-clock argument */
-struct soc_dma_s *soc_dma_init(int n)
+struct soc_dma_s *soc_dma_init(int n, MemoryRegion *memory)
 {
     int i;
     struct dma_s *s = g_malloc0(sizeof(*s) + n * sizeof(*s->ch));
 
     s->chnum = n;
     s->soc.ch = s->ch;
+    address_space_init(&s->soc.as, memory, "soc-dma");
     for (i = 0; i < n; i ++) {
         s->ch[i].dma = &s->soc;
         s->ch[i].num = i;
diff --git a/include/hw/dma/soc_dma.h b/include/hw/dma/soc_dma.h
index fdae7a29c2e..dcb9b5c23af 100644
--- a/include/hw/dma/soc_dma.h
+++ b/include/hw/dma/soc_dma.h
@@ -22,6 +22,7 @@
 #define HW_SOC_DMA_H
 
 #include "exec/hwaddr.h"
+#include "system/memory.h"
 
 struct soc_dma_s;
 struct soc_dma_ch_s;
@@ -72,6 +73,7 @@ struct soc_dma_s {
     soc_dma_transfer_t setup_fn;
     /* Set by soc_dma_init() for use by the DMA module.  */
     struct soc_dma_ch_s *ch;
+    AddressSpace as;
 };
 
 /* Call to activate or stop a DMA channel.  */
@@ -87,7 +89,7 @@ void soc_dma_ch_update(struct soc_dma_ch_s *ch);
 
 /* The SoC should call this when the DMA module is being reset.  */
 void soc_dma_reset(struct soc_dma_s *s);
-struct soc_dma_s *soc_dma_init(int n);
+struct soc_dma_s *soc_dma_init(int n, MemoryRegion *memory);
 
 void soc_dma_port_add_mem(struct soc_dma_s *dma,
                           hwaddr virt_base, size_t size);
-- 
2.47.3


