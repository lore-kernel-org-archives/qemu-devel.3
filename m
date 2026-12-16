Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3F0606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o8wA+E4e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqy8cJYW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBM-0006VC-PO; Wed, 16 Dec 2026 18:13:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBK-0006Ty-Du
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBI-00035X-Fd
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:10 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6X9C3467129
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dFj/PBC+kdm
 +n9ovDO6NnqneYc+vJUbQ4QeKk1naOMY=; b=o8wA+E4eY9uDQMF417OkNLeNc/s
 SjOZ3gwArnh7Mh4IfwFgvWS6V8yZ48SuX4SOuKFcyjhTzDuLegfaldrSJ0gaCu+k
 U2XSoliP9hzQOgvVWnDmjePdoSJAsvbQsKxgfFo4k1rh4HfqPKdXh97fiBPO3iyA
 hRoBpCoBg1dw2jrwQrMFdscgI2qhnObC30qG8q8zOa6QrcdvAv21G9orJjI1fL8h
 VukCce0uOFQ/yfVQN0XRJDDFQDezTmALkn/Txsocou5z5Lb+mCWlZWKtVintjK40
 FNg5BgRvsd/wrk72zp2KUvFkW8XwBWWsB8OG4zSbqcksRCRhs2zsztdf2xg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9ct5sr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso97001eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462786; x=1798067586; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dFj/PBC+kdm+n9ovDO6NnqneYc+vJUbQ4QeKk1naOMY=;
 b=Vqy8cJYWQUiRFdww0NluHgoDEX9cQiBC1OED7mKFrf3Ze5dj9GAxM2Uu/Hdwff+tKs
 eGxA9DqyMQPAWxuNuqUZ5wBkXfpueG0seXGZQl0S/zQrnH3s+ZHufQcfBYk2nG3FBj2J
 sj/46/SuVtE27KqgWVt7WiFM0RisNKFARcNEHXNQOLRShFG+crPHEa/2lbOPQNWNkuu4
 KOZEC0ac+wN0hAbIsgN4YkFJpU1QjxZqFND7Izw+JoUije9RwItSAiqHdRFyoqGplMU3
 BkPg2G+adVoZXdH+OX2Ti4FslWBaJur/8pULsROyXL2zFjvTDl33Eptm89aY/SCmq+fZ
 zc3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462786; x=1798067586;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dFj/PBC+kdm+n9ovDO6NnqneYc+vJUbQ4QeKk1naOMY=;
 b=1GPZFC+QqX1CA1zZzOUntinRpJmqqTp/yG5b3ZlSpwZcevbQ52WdleJ740/r1ayphp
 6kYraNjBCoZGHe9nuFbNJFHSJrP8ndBSER0cechw0iB3BYYPY+crJZTMOo+6MIM+8tbW
 fOlZs94gB02rkSoBPp8YvqiauVEy/URkm+T4Mauh4nkNl+sVAvLJdIO8DevG+teFY9o6
 mR1cwaQqVGhteIRGNQBpKBO4UGfQtbCcqFDBrah9W8wl8igEVj4R9/biGYdc7vgK5JWr
 +/b0GshExEeshBbDoGqMWeGkCHXmlabl/SUlNSXW3+lPX0guz2ba58MqcLLa0b7iR5iR
 otZA==
X-Gm-Message-State: AB4q+uFEXmQq4dHgTwcaxj4TNG17cXY5Fd1Tq6Dpp6M9FEW6EKj7DlKq
 B0xEkjLlshTq1IN+ZUtcFq3Mu+wkKic52M8uSG1+yYoNqp5bv5m+tECx2m/TY4DthCgVpknUgEB
 yFJ21Id8PkGHP54FY4yCjfnKOrnNaFM31QGnO+L9JSVj1RGw6CLN8eEMyvF5+WKedYw==
X-Gm-Gg: AZFdTZeH2qjwLfvMNSv0dhEbn09f0ESMC9mWHpLUJrd4HLxzfujUE/xgHwmsY0g/nXk
 b7JTY2ihApYRhA28+jr/CecCywa4aosvZyWBoTjr5gdm97fmgWJpY+reznH3OvL9Dxu+F761qU8
 orAn7PTslmxtHJ4pDhCkJqKGlXFheZ9GvuR8zxiIukF2FqlDA8QS0FWIMJ4hrHefdsx0G5SEuFO
 yN+iUPISSDmTnk8S9FbYdpvwsbcp463OheHI7YRLf9xJseIxCaja1hBgHqy6Y5VWz5geGC8Oifo
 VXWOT7iLmL7vQ/0zXFBm1BrUk00Z9+78a5SiLo2LZxLgZDxohxuPEnHR8IlyYrAqORjOmm+CVCj
 a2bUR/MdiLWqsEDgrQC83zwY1MqS2A2e7F81OqBrA563tlyIuv7nHSD90vukjCxCAkK4R1pnw6e
 yTiugHl7B6zfujHsqP0A6h8OjVxgs+JZPETKBPJTXP/omQ
X-Received: by 2002:a05:7022:28b:10b0:1b0:430d:d81c with SMTP id
 a92af1059eb24-1b859516223mr3949392c88.25.1797462786093; 
 Wed, 16 Dec 2026 15:13:06 -0800 (PST)
X-Received: by 2002:a05:7022:28b:10b0:1b0:430d:d81c with SMTP id
 a92af1059eb24-1b859516223mr3949365c88.25.1797462785469; 
 Wed, 16 Dec 2026 15:13:05 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:04 -0800 (PST)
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
Subject: [PATCH v2 08/15] hw/dma/i8257: use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:25 -0700
Message-ID: <20261216231232.85017-9-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b231b02 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=U9EZCt5aOdJUh5qsE6kA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4VC4CNYEn1Ca
 P+SE5m0pJOHUAb5Ebd4F78hGvBqDN8uR8+dWeeraHKt27lqSoGI6PipGKB2HcXkIBmRL1SiQrrJ
 g1j2o7G3TA6b70+fbCDhDIWspe62b7I=
X-Proofpoint-ORIG-GUID: wRORahgwPtQ2aaE8prM_K9DucfzyGWJb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1V7q+wePled3
 pfW72I4xO993xUKNqhJVG07FjfZPLEzpaJdRwJofiimhMgzO8//zqfugqIy4+S4EcVLlrjHMlYp
 u5epYMIy2gEEa/JfciRU5c7Z0TLWOImDsaDOjNUNdyzDDqiWMj0UcPPB2gzlR+DOFfOPCPbAoHG
 I0nh9RK7d547Hvl2WXd5Ngk7xmuQknVcBqqGcpjW8czKKgOC4EKdu+X1NOkl8nHo/isPPgL4clS
 7jcHnqZZNZSeSVx6zZTVckpYeoathmrrogCQ0lh2PpJ7whw8Dh2yc3l5BGOmtmMfNoqulmVhhAI
 ggd1klwiPEqXITUmepuMfBL9uxZy2LsuGWK9hDRc/4PbEwUPPiF4Lw4ywTXTb02N25cDv1N48co
 QjmNDRbhVzDOCOiZsQY2z+KaQUs1Sc9JxaYySl5RPvlaMdCivB2SzcPvBrPGKO2wJCgigeYwqzW
 JwZ9ruSSEUfOYww+k1A==
X-Proofpoint-GUID: wRORahgwPtQ2aaE8prM_K9DucfzyGWJb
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

Replace global address_space_memory with a private address space,
created from system memory.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/i8257.c         | 23 ++++++++++++++++++-----
 include/hw/dma/i8257.h |  1 +
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 8ff4cbf4972..762fe2632d6 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -28,7 +28,7 @@
 #include "migration/vmstate.h"
 #include "hw/dma/i8257.h"
 #include "exec/cpu-common.h"
-#include "system/physmem.h"
+#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/main-loop.h"
 #include "qemu/module.h"
@@ -435,7 +435,8 @@ static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
         int i;
         uint8_t *p = buf;
 
-        physical_memory_read(addr - pos - len, buf, len);
+        address_space_read(&d->dma_as, addr - pos - len, MEMTXATTRS_UNSPECIFIED,
+                           buf, len);
         /* What about 16bit transfers? */
         for (i = 0; i < len >> 1; i++) {
             uint8_t b = p[len - i - 1];
@@ -443,7 +444,8 @@ static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
         }
     }
     else
-        physical_memory_read(addr + pos, buf, len);
+        address_space_read(&d->dma_as, addr + pos, MEMTXATTRS_UNSPECIFIED, buf,
+                           len);
 
     return len;
 }
@@ -463,7 +465,8 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
         int i;
         uint8_t *p = buf;
 
-        physical_memory_write(addr - pos - len, buf, len);
+        address_space_write(&s->dma_as, addr - pos - len,
+                            MEMTXATTRS_UNSPECIFIED, buf, len);
         /* What about 16bit transfers? */
         for (i = 0; i < len; i++) {
             uint8_t b = p[len - i - 1];
@@ -471,7 +474,8 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
         }
     }
     else
-        physical_memory_write(addr + pos, buf, len);
+        address_space_write(&s->dma_as, addr + pos, MEMTXATTRS_UNSPECIFIED, buf,
+                            len);
 
     return len;
 }
@@ -605,6 +609,14 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     }
 
     d->dma_bh = qemu_bh_new(i8257_dma_run, d);
+    address_space_init(&d->dma_as, get_system_memory(), "i8257");
+}
+
+static void i8257_unrealize(DeviceState *dev)
+{
+    I8257State *d = I8257(dev);
+
+    address_space_destroy(&d->dma_as);
 }
 
 static const Property i8257_properties[] = {
@@ -620,6 +632,7 @@ static void i8257_class_init(ObjectClass *klass, const void *data)
     IsaDmaClass *idc = ISADMA_CLASS(klass);
 
     dc->realize = i8257_realize;
+    dc->unrealize = i8257_unrealize;
     device_class_set_legacy_reset(dc, i8257_reset);
     dc->vmsd = &vmstate_i8257;
     device_class_set_props(dc, i8257_properties);
diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
index 33b6286d5a4..325aea3d0d9 100644
--- a/include/hw/dma/i8257.h
+++ b/include/hw/dma/i8257.h
@@ -36,6 +36,7 @@ struct I8257State {
     uint8_t flip_flop;
     I8257Regs regs[4];
     MemoryRegion channel_io;
+    AddressSpace dma_as;
     MemoryRegion cont_io;
 
     QEMUBH *dma_bh;
-- 
2.47.3


