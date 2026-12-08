Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB243606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkqYisbn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qw77iPyP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48q-0002le-Hq; Tue, 08 Dec 2026 17:58:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48l-0002hW-Ew
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:31 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48i-0000s0-CS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:31 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkFx13466987
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=uoa+YLnoK/v
 pg2MDu6/DGv7k1IeXs2nnOXHCM5NX3QE=; b=fkqYisbncJn8uFGkk/ETGMOITBS
 gSO1AaFoFXBGC4n6M84wha12rgCKQHa3mJAw2APdNj4WNHR68bpbK3ihhqykZIaw
 OtyQ9b/1NBwhS/KwpbW+yAyywQVNHb8/13eE+fVTJLIcKKK6ujPLVXSVWXOo5XyX
 8XMIobiNvb1jmqfU1Pq2iPKv+qSNqhnuuD1cE9khknuAipWoqmcFRQfwVdp47Oiv
 tUsP3XSMjTu1F9jx0Gy52hSQeGzfdD6kWUpJD4ij9UJl6gBYdhgJaI4ledLnVRtk
 NI9rCUUmWbixz0NxrrMPgcsamJ9gifXzUrEHXCZDT1kPsgtt3mQX+r54JRA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh90jpr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:27 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3869865a304so552437eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770706; x=1797375506; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uoa+YLnoK/vpg2MDu6/DGv7k1IeXs2nnOXHCM5NX3QE=;
 b=Qw77iPyPPRPEWP2Mtnn+6tStqWg7MrNxwGqR1o/o8kSSw3ZnzFxe8Scm8tST+DUhGU
 Ksrvdw9n5O9Z4TSteQUBcXT8hISjEp4hZ0dfqtweOovcYYs/nJer3q6XpRGk1MmJDeYM
 ZbIfVH7oqtKe0dYes945kH5VicBafNNn3Vg2n/6w3R9CvpQy3Lxh45aaqdLdqKy01V8m
 2BNAog900ZLNS0L7e262tEOOtRViUzt62m9NEe3EXrmTWWsNDneFd652dFKcuL2gEFTN
 UZmAAHQf4QmDlUw5KNC80Uztnqwh6oQd0cPIoH3OuxroFeX51q1UsvQZJDVwf5Naz056
 PtdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770706; x=1797375506;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uoa+YLnoK/vpg2MDu6/DGv7k1IeXs2nnOXHCM5NX3QE=;
 b=euNhuqmB8jsalKTqZnnoWcu6hlmDk8+IvIiXWXbg/Xf5SMRhePcu2ACyjLVUaSDrDL
 nPBy1r4/0aKdkas1V7QzbEQjha5uBpg8CyCyQ3VYV5+zywbbz2daSQKhwYCY4PlVitt7
 ChvcnkvjXm0WqhSCLjiE24OmqF0855HsYmLfGX0SufSvqo8oolC+hxHxnP1FPd0IZSCl
 NMD/GEF53x2NqZ9EV9KyiWmpTxNrEeeFLk6PtciWEHLHheuW6hdKGOhfM5opl9WLjJvg
 N48Uew9b6ECbKkijhgqNW5IcSERFk6sVXtzVb4ow16BKDpYifGSpRQ3mdxgOz7AL642r
 aZSQ==
X-Gm-Message-State: AB4q+uEr99RPxgLLZv9RSCwYTWoEHmgDpVeudlpQYR00vwAqDIuV5yZS
 U+iuBcLvxXx/KfKxcg+JY5Vw/ZIe7InPUw7o7YoPSx257ahVZBPxML3zIXqP0Sg6CkBSilb4V+m
 vy03o4EStWyEkOCXtmNRLG6z41yJIvu5wfmpkuRzcuiuZ019n0jSKm6z/fLV44OQwxg==
X-Gm-Gg: AZFdTZe3PKrFewmyUnacdibarEb6QVCt9PA8AJmbfyCCO1TZmjChE/EJAjuFWa6StRt
 PC1OZ+wTo7+4hBy7+tmEvyyEnwl1Qp60S7NfCwK0UQ1hXmPQ2s4wQtS+R9nlQocy9G7ic95Dd3U
 QIZwKGHM/me8sTH7cT3aqlyNni+zaxU+sQEBmh1VsH+KcvJDVOv7GXCQAcy2qRnqqb54npLIv8Q
 DEideLpMM15QkdPuJraFqEwLU5yWf/62NlNee/ZUsnGGjUMDrYY7qfVyfKLPMAvvfSMBs1D1+Zd
 IG7Uu/6POOg+Yw5nUVfZOaEYs089pGJHCFlFVlEw/DSCV0F0AvndFrcELS9dsw5xTtLfiVRMNci
 ZEJiGvhDZL3WXhlX0znovRgannvE0zsVnZ3sgjDxigT9WkFuUuGLVOGkAGH0ASLTrczU85g85x/
 djMzd2xODv7Y9rkbzeexGQPKhm2YGnjGd52A==
X-Received: by 2002:a05:7301:fc8b:b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-389bc57fbc4mr856590eec.20.1796770706199; 
 Tue, 08 Dec 2026 14:58:26 -0800 (PST)
X-Received: by 2002:a05:7301:fc8b:b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-389bc57fbc4mr856559eec.20.1796770705571; 
 Tue, 08 Dec 2026 14:58:25 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:25 -0800 (PST)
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
Subject: [PATCH 15/15] hw/dma/soc_dma: use own AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:58:01 -0700
Message-ID: <20261208225801.1458801-16-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b188b93 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=-7D1qkI2c0Qbv4L2K1gA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX8+7rUnu2D6H4
 DrGNkNPmt+A9E73eM1LbOyqW46hFtjDotrI9dFl7swG6iHl1LLCzfyE0byz+pbtbPkbR/UTWgiK
 0IvwNKEuoOQ4t0EPH4bwHQ72WQncxCxoUZiZIoj4FW5Gvx7JbyzBRzGB4qg7LtJm3qpC6KnqSwI
 mWe4z+q7HSgTcQcRpSg8OCTAwje4Yb/Qp1f1A58tEhHb2Ghe3M+vx4Vm05jssLsr9BjlKK/wVF1
 5h43MrTR1QucB+kUSjI+yuwi3AHg7uYLXe6+VpZiSfLdL1QMqz0uGugtQ/9AH3MU0mLMLgx7tNm
 VM57xFuMPwFM9blZOXOfRDu+66WL25wBA1Z3RBqCT8KpxbXLsBK5+0iwu26Cokln0mJ1QPOooE3
 qwM0nNS+5cK/HhToJwyX5b84cnvmi19Pa+RVjQwJfR0aAbRuxKCpmNE1v3FGiVNpK/B00AuNznE
 ID26PqtbZMiZ6o7qowg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX8rfN5jN90cII
 yayKu64RZ+N8+EauQEn6hBaVGYfofO2QqZRCIdDdKZ37SbtqMhl6VHDdQXVH6Qjyq98whTL9SfD
 NMQHEVWNlbJ/RWI/X1dxSs8Wx5fOt6A=
X-Proofpoint-ORIG-GUID: UbmPePo_IZX6LhBPJJjNgsxsGfxFA_TG
X-Proofpoint-GUID: UbmPePo_IZX6LhBPJJjNgsxsGfxFA_TG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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

Replace global address_space_memory with a private address space,
created from memory region passed in parameter, from omap_dma, which
originally comes from hw/arm/omap1.c.

Since none of the devices involved are qdev (no realize/unrealize step),
we never free this address space since there is no deinit step
implemented.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/omap_dma.c        |  9 +++++----
 hw/dma/soc_dma.c         | 14 ++++++++------
 include/hw/dma/soc_dma.h |  4 +++-
 3 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/hw/dma/omap_dma.c b/hw/dma/omap_dma.c
index 16575e73b78..8d82b3085c5 100644
--- a/hw/dma/omap_dma.c
+++ b/hw/dma/omap_dma.c
@@ -23,7 +23,6 @@
 #include "hw/arm/omap.h"
 #include "hw/core/irq.h"
 #include "hw/dma/soc_dma.h"
-#include "system/physmem.h"
 
 struct omap_dma_channel_s {
     /* transfer data */
@@ -348,12 +347,14 @@ static void omap_dma_transfer_generic(struct soc_dma_ch_s *dma)
         /* Transfer a single element */
         /* FIXME: check the endianness */
         if (!ch->constant_fill)
-            physical_memory_read(a->src, value, ch->data_type);
+            address_space_read(&dma->dma->as, a->src, MEMTXATTRS_UNSPECIFIED,
+                               value, ch->data_type);
         else
             *(uint32_t *) value = ch->color;
 
         if (!ch->transparent_copy || *(uint32_t *) value != ch->color)
-            physical_memory_write(a->dest, value, ch->data_type);
+            address_space_write(&dma->dma->as, a->dest, MEMTXATTRS_UNSPECIFIED,
+                                value, ch->data_type);
 
         a->src += a->elem_delta[0];
         a->dest += a->elem_delta[1];
@@ -1110,7 +1111,7 @@ struct soc_dma_s *omap_dma_init(hwaddr base, qemu_irq *irqs,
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


