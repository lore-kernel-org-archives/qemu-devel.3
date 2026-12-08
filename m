Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3C9606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QXOGgGHe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VyNZZfWx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48t-0002o4-UA; Tue, 08 Dec 2026 17:58:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48f-0002ed-IH
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48d-0000qs-LK
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:25 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkCEh3770066
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=fECiVAmXWZd
 H9eLw1FeB9k7hLwnraJYLcD57pcTX3F4=; b=QXOGgGHeBibBU94PQiUtjQtqzwX
 TP7yu/obEQObDBh1DgEzFNkALyaiEt7FWTyZrdz2IXAFVE6zC1tA4OUjg3SQvQkV
 u/vrE9N77Vls28SFB6B0AtuiGu6T8P4rJBU1LUEEokXfCUhAqX14Mn/GGoqQsh+s
 5wExLSmXk/TGS9SFQI4nGgYEmjwymP4QusK6nqNQ+NHIuKYqSc3YiOrdg/PJMN0S
 ISY4ei0ZUGkCfkA+Uacgaks+4ajWMise24Ur4fWNEaIEAdGRDNK/TthU3c47MpBs
 XxO9Vlj/qqL07xASyeB0zemau8VO57h4rb3jZmzEkkIsrCvYDvU4W2Nh7kg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres8kg4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:21 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so444817eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770700; x=1797375500; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fECiVAmXWZdH9eLw1FeB9k7hLwnraJYLcD57pcTX3F4=;
 b=VyNZZfWxUa01WdpC1t8RvQ657kUOhBCgdcV305ashPI4biqSnDWV/V6EOjc/iTJ9jZ
 MB5GHxY3Slko5/LYL3SYlFYQL+awJQoqzz05NSNbb73qBmWjkNsq7s4s3gPHxKZM8zd6
 F0sPTKmdnrrNCliTlOA/1d6HGCDOt+HMONManixdL2jBr4EPwe1dYgOHDqzF3foGnFR7
 /bXsCtFgWl5v+3aKq+1cBFidygLArg1WwlAYG/Iuj8KYR5y0NKzHjytQtqmFMB/WT5zG
 aYx+9KPgecd0mBifpb9TYi40UrskaBit7yOnmA63YkxR0ikjc4huTt0/fLO2snPqLeIY
 GSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770700; x=1797375500;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fECiVAmXWZdH9eLw1FeB9k7hLwnraJYLcD57pcTX3F4=;
 b=HdzTYou1E7bF/F1V0WAfPuGeDX7kE6RLWLPSxS2YMmAEOIEOAKSb7NU+CzxguhYvD1
 LwzaeKj01ZG1SM9OxFzZ6xKCV9DzVT4pI9uTgl30YdjxQAbAIabeodu4Zx08NqdLGBgg
 QlbZ6LmqOcrFpv+R2fvjwpVuFQuZYhlv2x5hDAB/JrU0BBqcJb0R7Gb/RNRCNqVh9q/M
 RO+jLrVN8k2j0VRZM6jC6yXqG/f22YImEAaSzKiVH0CGhTKpJc2LldeHlcRcyBxevKKM
 BDq2EQnqGvybuaTLWu6Ow3wtPGOlP7aILzi3M0YP4KhvusDUTceTaAFxqshw/nU49c/7
 wmjw==
X-Gm-Message-State: AB4q+uE/yxQYb9Q2qVR3IsDuTgb+76lPpPt3baxlHYtQ3L73foNN6/xj
 RN7NlnPH5Xw2CPWMg17NWmYA/MIzlYqyzVGhsJOtoKcuqRkOk8V9TZQsFICHm6vg5Wo3map4aGM
 +tE/6Uv6Vd6qn25fz/j219IOXWlsrxNydFGZT4lmtC5F7Lv6vkUZ6V5g0nGNyCLUUxA==
X-Gm-Gg: AZFdTZcjMSC5Wz90SQbYssl9ySIXGndyUTk4DssK3h7/HVTlSzl8aH0JEcQwLqlL6Dq
 8+UWL+ZQGqVXDCSmxwXEOCrzSxUoGIxnN1xKENSmE4XuiZ9FRWCLUV6Qd68GuL5QW18VR2kj2/f
 fKa1Qtv/QYTj/9BP94T9lqlZfgT1oIs+Qv9t0fjkI4H+v/sMqLZJTeJ7FZHp/kiQBMbj1zlWQO2
 Qa1yKHwX74bn4jbTmEn/exJ2bO1ZTQDt1YKqfYBAcjo+P2wHMOdPJxSGiE+2piVFBDEnDyJj3pn
 kfAco/rWELClcrHJt6RkA/IqEfXdL75t2LPm+zxLLJQRY4Djfz7FiDLJCkR2mA1dwxhZLJL43LQ
 FRTTUEOhzdqf71ux/iPaAfpyewR5VQLlDmiRmVdJ+Ac8SnkOGZdRi2Li03ujgs1QQX/FpbfLhi6
 26G/DR/YfRfNOmMcvD8tqYaQEiwD++luMCNA==
X-Received: by 2002:a05:693c:23ca:b0:385:5b47:8aad with SMTP id
 5a478bee46e88-389bc5d3195mr742952eec.19.1796770700521; 
 Tue, 08 Dec 2026 14:58:20 -0800 (PST)
X-Received: by 2002:a05:693c:23ca:b0:385:5b47:8aad with SMTP id
 5a478bee46e88-389bc5d3195mr742932eec.19.1796770699835; 
 Tue, 08 Dec 2026 14:58:19 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:19 -0800 (PST)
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
Subject: [PATCH 10/15] hw/dma/sifive_pdma: use own AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:57:56 -0700
Message-ID: <20261208225801.1458801-11-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXyU4XeJ+iiSs2
 OSmdIgthBL+gE4azJvTQHd2ud3E/UaMUixq9B41WZsgNdBDz3S0/gaUqlpyjuHRX3JWOd3oDYDI
 0Yjcbl9Ty3i7lwV9FBHf9eeVxhfe6ag=
X-Proofpoint-ORIG-GUID: GkF6MUfue6Q73oxfFbXdsoSZZDQMlaJl
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b188b8d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=42LYHhnv774eiK6v0egA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXwpF6tSwedGc+
 ZqrQhL6IJvMtNDP26g5kxqFQkM5Z4uBch3IjN5I6PtNDaBOvqZAlGGYSyOG9JAP7phG5Lb9R/Ep
 vGNl0BxGYnU6QI5v36MngbCE3VVFKZjrLxw5wvJQvbdiSzZN4dvb+i3hoQTTPp2pxkoUDG2/BMI
 sd2zIXZ8WawdAznxozVfK5kGzqpvkfipK2GDiXZBQ3vQM003ywZgVv+Y7hlcFm1FeQzPRssndD/
 TDBZsiaxNbatNgRCvYmESNq/i2FXXG73zc/Z1DeBhb4TxH+7gd8TpReq+s11sj8UJnVQGP5vG7w
 eFkw2F+xMuQ3yLD+vSsVeQqveDi6H75s06XndTZbdGqH0cTmFhwULKDlY0phSMgY5A9HYcrQtK3
 CCiQ1qmRx5X9eM8V7uKYrpUGlS0c85i/yx0/gl9C135yfkwlhSbyXVXVuYA8mJ1AWDT1WitqLFd
 rO5JlhGgQuEfYWxBUzg==
X-Proofpoint-GUID: GkF6MUfue6Q73oxfFbXdsoSZZDQMlaJl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080084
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

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/sifive_pdma.c         | 24 +++++++++++++++++++-----
 include/hw/dma/sifive_pdma.h |  1 +
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/hw/dma/sifive_pdma.c b/hw/dma/sifive_pdma.c
index c4d2c77beac..7c98af45956 100644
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
@@ -122,16 +122,20 @@ static void sifive_pdma_run(SiFivePDMAState *s, int ch)
     s->chan[ch].exec_src = src;
 
     for (n = 0; n < bytes / size; n++) {
-        physical_memory_read(s->chan[ch].exec_src, buf, size);
-        physical_memory_write(s->chan[ch].exec_dst, buf, size);
+        address_space_read(&s->dma_as, s->chan[ch].exec_src,
+                           MEMTXATTRS_UNSPECIFIED, buf, size);
+        address_space_write(&s->dma_as, s->chan[ch].exec_dst,
+                            MEMTXATTRS_UNSPECIFIED, buf, size);
         s->chan[ch].exec_src += size;
         s->chan[ch].exec_dst += size;
         s->chan[ch].exec_bytes -= size;
     }
 
     if (remainder) {
-        physical_memory_read(s->chan[ch].exec_src, buf, remainder);
-        physical_memory_write(s->chan[ch].exec_dst, buf, remainder);
+        address_space_read(&s->dma_as, s->chan[ch].exec_src,
+                           MEMTXATTRS_UNSPECIFIED, buf, remainder);
+        address_space_write(&s->dma_as, s->chan[ch].exec_dst,
+                            MEMTXATTRS_UNSPECIFIED, buf, remainder);
         s->chan[ch].exec_src += remainder;
         s->chan[ch].exec_dst += remainder;
         s->chan[ch].exec_bytes -= remainder;
@@ -465,6 +469,15 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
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
@@ -473,6 +486,7 @@ static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
 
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


