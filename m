Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA439606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RdhPR8O5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFUNYbhv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBO-0006Wh-My; Wed, 16 Dec 2026 18:13:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBM-0006VE-Oi
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBK-0003Ga-Sj
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:12 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6jSk3166637
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iCMNzS5EFZNHH39Ze+Q5cfd2h+WoA0ozimCDe0SfnWQ=; b=RdhPR8O59q5Qi/UB
 Sjhj2gM5/sKsFl0f+EOYNTE9o17dOPUVzz+91JNOpSUMA2GnOm6k87dMub8ojD6j
 bwtBy3l48KQSXqBNtucdc34r5rVkA8eBZOKbpw/YiF6xEqVJfJijfVz7m+cw2/wD
 PcXb9ROyUy/Ga8V3JbdWNM6vJ50fA8ZH1WZbnTGfQ+HbOjtSHpjVF6biUrYA/y9X
 jvCZ72Kj4mmQmzuCkKzZb5ufY/QC+BSol9qzt7YOgUr6FsZeBE4eAS5dEVg9+r/o
 /HLaiwKSWymRE7YtXLJWbAkP4i4gNhSuRa1RAYSjXmOB+IfoegDGUcGB3rBZo5nB
 CbRl7A==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0sr4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:09 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5d5f0e191so88173c88.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462789; x=1798067589; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iCMNzS5EFZNHH39Ze+Q5cfd2h+WoA0ozimCDe0SfnWQ=;
 b=JFUNYbhvUpUlrPn4Od566LiwNOJTTRW0g+pNCPC+9iR5Ovd5P6yOQxeGmZb69vyXdU
 H6ienmtI5uGvXN0P4Q4FPKn8iROhINTdyAw2lfv11aWYVY4MvmiPJ2lnSBxKt9xqrWPo
 ljKq+38PgBG+gZ76cvcElK1QtOzGBclKhkY7IatDxrTrcWvWbJXEoSqI/UkyEbNvYPZh
 n3CAbX/mTNGLJQKm7VtcsSSm+l6w9EG37TgXlY8E6xIBZHgAQLP2izvSuab/DofNpxDb
 jxkNNw7nyVMPkh8WAo7gKeXH8mlfK+jqU4boTld6KNjTIAGfmJKCBKh76r8Orugi4CKS
 VjRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462789; x=1798067589;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iCMNzS5EFZNHH39Ze+Q5cfd2h+WoA0ozimCDe0SfnWQ=;
 b=gke5MkKsCCwu1opIIMc+XbTarADLEDsOYGHCHPBeMIgbgVQMnuPOGLfM4P8w5sHkCV
 fCxhq5I4L5dftpP0ToX7Gon8diLeJSaxBONAyh51rtfGc1ergEqu2hBTY24GLTLlA+u6
 GF8VL5P0cfMNEn0rNkGFR+0tCPRXJXwKOJlj3Og9wg3lNS14g2NanK6kz+OKA7Rz7MdH
 W81IcJCdIrSgQpKVhKbn7k/GOYAFmHZZ78KUVtmN2HncPMRIHD4iJLVps0zJK9Iv4KG9
 O0c0ukEQrsrC3t8H0/C+saiiMJXtL4qE9H0qubndgX76Pn8SEXP6bHw+95XPP/S7eAO0
 8MKg==
X-Gm-Message-State: AB4q+uFQCpnnPh/Z+BV2Q/XtuAFIZnWDCwZn8lL8lise9uZx8q7j8NSk
 ryu829v7DgBvyEa7V71fzwSC1lb74NSCbl1gBIl22uRDNK7xC43xeNe7fPV4CAWglcMWly7vYdU
 F7ffVGNBar3LNLXgoRB1/VtqPkhacWiTUS6MvIkAFdYf7VVvHjQO7IdjlUg6DoNCMpw==
X-Gm-Gg: AZFdTZdboOmwrjJB9CLitRifMHZquV67qGCAHTyeJaAOXDQW+8Be6cuQQFHXgz1n/v6
 RyaeVOynxa4FtxHiJdkxaQPHKNmtzoTmHUebZ0pgNnkgc0ie7mJ08XZhWtsn4ZC4qm5yPUqR42P
 zqwJ7kEdK0/gU7ig4jhhFKZAxDCBSMQ6LIvpYpzxNn8h32zazKiQch/IvToQaKZbr2+0Gvy6EJw
 CjJRhommrwOZxog8nMPdDM04Tg+SFlOSVXXPlHS1WerCnXu/k4tdDP3C1WxEh1iiKNydkSuWiBl
 4yUHvmVeP7ie3qrI0Hhtxye9XzaVmRl68ZEC+nvPvJvjULyBChh/lt+JWlhXdAL5ioaD+y9dISE
 6st/ykbrYbZrlbak1qBH2aJRA7OdUhFMnDC3DJ8IZzTQ4Gm+3o07qHlXo2CAKR9sk5wdEcNHNNz
 PDeYh6/wcSYXrnYT9BYC4QlVzepw9+4Rn7VyykA+WKTLtB
X-Received: by 2002:a05:701b:240e:b0:1b7:7637:2543 with SMTP id
 a92af1059eb24-1b85291c56fmr3895009c88.4.1797462788603; 
 Wed, 16 Dec 2026 15:13:08 -0800 (PST)
X-Received: by 2002:a05:701b:240e:b0:1b7:7637:2543 with SMTP id
 a92af1059eb24-1b85291c56fmr3894990c88.4.1797462787957; 
 Wed, 16 Dec 2026 15:13:07 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:07 -0800 (PST)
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
Subject: [PATCH v2 10/15] hw/dma/sifive_pdma: use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:27 -0700
Message-ID: <20261216231232.85017-11-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ohH24mJBsDbn6r1G-hDuBB6AYxBHOAUx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9wRfbkphB/bu
 k2P1ypmMM/opMXilUPOfVhAY81v8KaAkeLqsijto8vOZJhnhtvY6W2SxjuzCrF8uk90GCPbTOCK
 O/LjSI9+fEs0NN6yD74VtyfkD9VTzhd8JN0pX26eylu2SNJWOoUjckcIK0XkrrT5DXEj9hzhNj+
 oAsS6ZPHUaCimTxlhEht+3LtTX2PPrqnB9PooWVFmI+8oJ2HUQPV0JCGcMrmiwRSXLmkpNEQGuz
 5gg+oZGgt3xGN89vHzG7d+sZnXLGBEaDGSoDjGFvjByW0o9bYtYLYhlkGj02YWeFhIrIbGxbqSE
 gDEba9aL9y8K0fokhYUC4NtENASw/q1zqkaKl/Jt9VwQaMAbBBoXF49K/UIKTj7MSs7qWF2WBO+
 IfSRIV1qlDM8VbvEV73dhQ/9YhdQqm1cksKb2lbcMczIL0xBg+A8ss7xt4bompMiuqmgz8gSZ7h
 /NaMVCmJbS8SjFki66Q==
X-Proofpoint-GUID: ohH24mJBsDbn6r1G-hDuBB6AYxBHOAUx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXw1GK2LuSvESB
 rGKAuOkRgX5j1HYZtM7+F+txd3Cs5Ey07eatySzkccd+xYeX4RysuRbFAj7tQzjZsHi276ZqWbC
 uOrvx2M0AQTpz9y/pOv9N2jAjs9mqlY=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b231b05 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=NShdYOOYBb8K-lXTjMAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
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
created from system memory.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/sifive_pdma.c         | 25 ++++++++++++++++++++-----
 include/hw/dma/sifive_pdma.h |  1 +
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/hw/dma/sifive_pdma.c b/hw/dma/sifive_pdma.c
index c4d2c77beac..41476e44d24 100644
--- a/hw/dma/sifive_pdma.c
+++ b/hw/dma/sifive_pdma.c
@@ -30,7 +30,7 @@
 #include "exec/cpu-common.h"
 #include "migration/vmstate.h"
 #include "system/dma.h"
-#include "system/physmem.h"
+#include "system/address-spaces.h"
 #include "hw/dma/sifive_pdma.h"
 
 #define DMA_CONTROL         0x000
@@ -76,6 +76,7 @@ static void sifive_pdma_run(SiFivePDMAState *s, int ch)
     uint64_t dst = s->chan[ch].next_dst;
     uint64_t src = s->chan[ch].next_src;
     uint32_t config = s->chan[ch].next_config;
+    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
     int wsize, rsize, size, remainder;
     uint8_t buf[64];
     int n;
@@ -122,16 +123,20 @@ static void sifive_pdma_run(SiFivePDMAState *s, int ch)
     s->chan[ch].exec_src = src;
 
     for (n = 0; n < bytes / size; n++) {
-        physical_memory_read(s->chan[ch].exec_src, buf, size);
-        physical_memory_write(s->chan[ch].exec_dst, buf, size);
+        address_space_read(&s->dma_as, s->chan[ch].exec_src, attrs,
+                           buf, size);
+        address_space_write(&s->dma_as, s->chan[ch].exec_dst, attrs,
+                            buf, size);
         s->chan[ch].exec_src += size;
         s->chan[ch].exec_dst += size;
         s->chan[ch].exec_bytes -= size;
     }
 
     if (remainder) {
-        physical_memory_read(s->chan[ch].exec_src, buf, remainder);
-        physical_memory_write(s->chan[ch].exec_dst, buf, remainder);
+        address_space_read(&s->dma_as, s->chan[ch].exec_src, attrs,
+                           buf, remainder);
+        address_space_write(&s->dma_as, s->chan[ch].exec_dst, attrs,
+                            buf, remainder);
         s->chan[ch].exec_src += remainder;
         s->chan[ch].exec_dst += remainder;
         s->chan[ch].exec_bytes -= remainder;
@@ -465,6 +470,15 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
     for (i = 0; i < SIFIVE_PDMA_IRQS; i++) {
         sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq[i]);
     }
+
+    address_space_init(&s->dma_as, get_system_memory(), "sifive-pdma");
+}
+
+static void sifive_pdma_unrealize(DeviceState *dev)
+{
+    SiFivePDMAState *s = SIFIVE_PDMA(dev);
+
+    address_space_destroy(&s->dma_as);
 }
 
 static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
@@ -473,6 +487,7 @@ static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
 
     dc->desc = "SiFive Platform DMA controller";
     dc->realize = sifive_pdma_realize;
+    dc->unrealize = sifive_pdma_unrealize;
 }
 
 static const TypeInfo sifive_pdma_info = {
diff --git a/include/hw/dma/sifive_pdma.h b/include/hw/dma/sifive_pdma.h
index 34494ec6014..763f6bfcbcc 100644
--- a/include/hw/dma/sifive_pdma.h
+++ b/include/hw/dma/sifive_pdma.h
@@ -46,6 +46,7 @@ struct sifive_pdma_chan {
 typedef struct SiFivePDMAState {
     SysBusDevice parent;
     MemoryRegion iomem;
+    AddressSpace dma_as;
     qemu_irq irq[SIFIVE_PDMA_IRQS];
 
     struct sifive_pdma_chan chan[SIFIVE_PDMA_CHANS];
-- 
2.47.3


