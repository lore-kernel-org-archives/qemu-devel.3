Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512D8606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LeLaMSqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrLtsbD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBS-0006YZ-GI; Wed, 16 Dec 2026 18:13:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBP-0006XO-Hn
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBN-0003UH-J8
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:15 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6VD43467099
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 julXi8OkZftdoinUUtOryF6r/cMmz9v64Q/ucNoNReY=; b=LeLaMSqEAm15GH5x
 cVX7ISZ2rVCF4Dv3JKlwSiriCbKEshHXZKDoKX7Tp173TA56ufxh8TWREk4MJfgC
 F/DkR6JsQmM92SUHC3oSIV8R7fikoC1EUWD/k3pYHggWvCuPC6nKPEFhXrTa/8zt
 OeNTr5deErfj4xCfIwRrOxzIH+y9+FGHnURDHSKwly3zOtadCL46VOGcMkcWz2pD
 5NtVsv5D0VwcrPJnICOiNOl16yv1lSWIqYKnMx4q4NYy8SGjpLzr1M1xhNqu7dgT
 AsiHmjY13S5f9dS6e4JfUh1ns74LZhZDa1NnNXDIQmjsv5SLrRItX9TWSR/2n1xL
 UBcSYA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct5t6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3425098ae4bso518726eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462791; x=1798067591; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=julXi8OkZftdoinUUtOryF6r/cMmz9v64Q/ucNoNReY=;
 b=HvrLtsbDrhXUi2OrkZppgMsrJgqn9fDwIbP/1zAS507cHFciDCFuNP4UA3KZywuTNt
 wCkZ1XO2kUITqAMwq7bLte7gnTsWiFrD934GPiGqBRbgkeiN6+eM9zT6k8lTVd9/IkZq
 wLb9c9FtBQG2xLMI4ux9Ipov1w8oeOVJkHr9Tymf2CYusrKqAtJOD9e1k5nTkblmk92N
 4C+j7CAN7FoWZYQLy/AMX2dfKe4anC8Zc9zFQu92P8PttysTCoojOjkdxtOyKKWhNpqN
 iMzy3bwuHxWE9E0J4VyHiFtFHl1EPlRJW0ldPwkA/Kv0o+IRMwRt0nUweMYkgx4jtyio
 d/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462791; x=1798067591;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=julXi8OkZftdoinUUtOryF6r/cMmz9v64Q/ucNoNReY=;
 b=PJDh6yNuMhlt0p/BpE+mh8/sslYsEJU7tfCqzle2sq6CPNiGaUtR2Cf7kFVFj1y9J3
 mEvT1KUf73MQUSANNQyUPR828GaRJ7JZgm3Ojp3XjLVbdtGHdVb+bkyo6CVZ7CaxqyHK
 UDFTXJ/9iSCicK/bktEfFKIMsG/DP7Jh6ut7aLsaDPJB3Y6aBGIg+jzDKGFjjmW9ixES
 XJwG64IlGsyMkWK+wQkZf7+7rX+U/NH5iM7eooxj0ah4tmWdg+Uy86YYoDvNujosXuhH
 jgvzPDYN6wOjzCYRKv2Sa2i+BsjlOCeMl6DIL9hGs1a1rLV31T1T/oUTppKVgSx7xoyX
 GtFQ==
X-Gm-Message-State: AB4q+uHyi1NY5hxW/S9c/mfBOlV4r+4KZRJgqLHGTtTnzMhAbzUU8D3K
 8m7QQHNTroBC+p7NHaOv8H6yoebSkwVryS4GdBjG2uEnN0yafSKmuhKFgnYy7xYwzF4lp7osh8N
 RGafEBLH3+fAp1y/boJLNYEM0oe7gmsjvCl2EnbR1UNWxFvCoW14R/h79T173UTBcug==
X-Gm-Gg: AZFdTZeACFRDdIbZTFLrLaTtYX3+rq3c/qSoH5wgxWIgD+vdxxDfUoSFp7v+GYqBCBo
 b4RGodfzlhp/k/lS4NhcODJl5OtRSSqI7jYY3Yo60oWHIcbmqOP3jSJj4TjfJCUKBSBHXEM95rK
 irvVijtvA/nkot6hX/Scic//e+wbClmn77d2m7AIGrd47KWqtDLV/RAE2vyOdU5eVInzgntUjUy
 msbRcQBEXDfLWIp4u71NHb0/UXFmnpd0y1MbiftpGYhaUmUxPDSFnSDIIpZhsyZSjfp5M0sQLRm
 xkN4XSQbw7huOVs3cHDijxuilaqDgj3kp6BMGXACFWIf2tEgIqIOKg3lLcMEY4QYhRxQZPwzt5w
 5Q4Y9+5ea+XGvy3IY8+FlvgWgU9JbQEOqTdi+YAj0Lw6AxZacPPE8UTWGx+ECwDrqEpQWZu89Dk
 qly+Grj1/csGwJaEZgnjqbb5fgxzFFvFlLGpgraT0KhZZh
X-Received: by 2002:a05:701a:cbc6:10b0:14a:a6dc:9cbf with SMTP id
 a92af1059eb24-1bacb270b27mr1489156c88.4.1797462791312; 
 Wed, 16 Dec 2026 15:13:11 -0800 (PST)
X-Received: by 2002:a05:701a:cbc6:10b0:14a:a6dc:9cbf with SMTP id
 a92af1059eb24-1bacb270b27mr1489112c88.4.1797462790429; 
 Wed, 16 Dec 2026 15:13:10 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:09 -0800 (PST)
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
Subject: [PATCH v2 12/15] hw/dma/rc4030: use own AddressSpace as DMA
 translation target
Date: Wed, 16 Dec 2026 16:12:29 -0700
Message-ID: <20261216231232.85017-13-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231b08 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=5DMF9D8strQ8DeCtIJEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+5LWRX1Tfr7w
 0mfDJZGZ+f/ON7nT36eiY3cmPm6i0xG4i6yfXjBw+GRnmQa048zVXqsrHkTa9QC0EhfLasyNhBI
 v0ISbz5bv+a0jlIu7dun8o45B0OMJfU=
X-Proofpoint-ORIG-GUID: lMa5k5rvDuDVjRJ5OmHsZ3jsg_L0K7Qp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX54d/3IXf548h
 LHUUf0gXSoNwVzk4DXUaz2j4B1MhEK4x5X0M5xmnrf5xWyitkeNApa5oaZRzRbtpkbOvNnCsS58
 uxEPKXkRDwYjpG0x/j/5pmYSZS8Bw+zDF/aA1wtAhnLVyft4rIbnv1PGI/827XQp1EGGVDSHhV2
 VghXnzYi08GDo3kToDoiYmhhdR+qIu1PUlfvp3L0ebmwTTfOqPe+kO6YQaK0XRR1xDkTkQC6BwG
 GBrW8vkYHH1y7UGo8odNgE684xdDUWlScJoF7zzw6in3G2z3HPnx1HeA4aoyziGLSYPB+947CvD
 EBz7Z4Ek1MUsuog17Bb476KjYkZMBT9Dn4RnFXJ6DKzNi1qvYov38Vw2MVhifw/kgcWpbIrC20t
 d7zw7It+aTfOMziTXxGukeP1+01DlGZIs5+kzoN9w461OmWlmc/yIDjqM/te7rIcNIWypa6IOKh
 hCEVhXvava1oddSlTwA==
X-Proofpoint-GUID: lMa5k5rvDuDVjRJ5OmHsZ3jsg_L0K7Qp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092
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

rc4030 translates DMA into the global address_space_memory, and writes to
memory through physical_memory_write. Create a private AddressSpace for
that, from system memory.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/rc4030.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index 546ff67908a..3808b7e005c 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -34,7 +34,6 @@
 #include "qemu/log.h"
 #include "qemu/module.h"
 #include "system/address-spaces.h"
-#include "system/physmem.h"
 #include "trace.h"
 #include "qom/object.h"
 
@@ -100,6 +99,7 @@ struct rc4030State {
     /* whole DMA memory region, root of DMA address space */
     IOMMUMemoryRegion dma_mr;
     AddressSpace dma_as;
+    AddressSpace physmem_as;
 
     MemoryRegion iomem_chipset;
     MemoryRegion iomem_jazzio;
@@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr addr, uint64_t data,
         if (s->cache_ltag == 0x80000001 && s->cache_bmask == 0xf0f0f0f) {
             hwaddr dest = s->cache_ptag & ~0x1;
             dest += (s->cache_maint & 0x3) << 3;
-            physical_memory_write(dest, &val, 4);
+            address_space_write(&s->physmem_as, dest, MEMTXATTRS_UNSPECIFIED,
+                                &val, 4);
         }
         break;
     /* Remote Speed Registers */
@@ -503,7 +504,7 @@ static IOMMUTLBEntry rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
 {
     rc4030State *s = container_of(iommu, rc4030State, dma_mr);
     IOMMUTLBEntry ret = {
-        .target_as = &address_space_memory,
+        .target_as = &s->physmem_as,
         .iova = addr & ~(DMA_PAGESIZE - 1),
         .translated_addr = 0,
         .addr_mask = DMA_PAGESIZE - 1,
@@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
                              TYPE_RC4030_IOMMU_MEMORY_REGION,
                              o, "rc4030.dma", 4 * GiB);
     address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr), "rc4030-dma");
+    address_space_init(&s->physmem_as, get_system_memory(), "rc4030-sysmem");
 }
 
 static void rc4030_unrealize(DeviceState *dev)
@@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
     timer_free(s->periodic_timer);
 
     address_space_destroy(&s->dma_as);
+    address_space_destroy(&s->physmem_as);
     object_unparent(OBJECT(&s->dma_mr));
 }
 
-- 
2.47.3


