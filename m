Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870D4606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BItt+TAX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CMXZmkOv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48m-0002hy-Oe; Tue, 08 Dec 2026 17:58:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48b-0002dv-MZ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48Z-0000qK-UW
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:21 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KjwIF3868116
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=dFj/PBC+kdm
 +n9ovDO6NnqneYc+vJUbQ4QeKk1naOMY=; b=BItt+TAXjMFy2bun9a2it0KXhMX
 FIJvCl1QIdrwJ8kioorl91VwRyKCAEJuNM+0OkqeSh808VAaLRuWixKB4jxt4i89
 Ct7Bu33ySfoknqWcgqiywM96Pumwji9z/s6i4c2LE6gWysDh5pSnzUwgGVfdjPd4
 dsNIuqCvHzB7snFClWNO6mh7tXNvdRgr50m9iMzgPEecEuyMW6f7ObkMpqUgeO+A
 ckTbzRHarTwZD2ZiVHuaRAsDbBSoEyAnhno4bvoCEN4FRGZa2CIBzlJFIVV/iJ7K
 BJL61X0AeExN1sHafKS5lbUoXO8gE+pgMDovWzesa85YVS+qbyzuKkSeAJw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh18tnt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:19 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-375bac6bd21so494983eec.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770698; x=1797375498; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dFj/PBC+kdm+n9ovDO6NnqneYc+vJUbQ4QeKk1naOMY=;
 b=CMXZmkOvbzhqXVXNpgcQi9WvlyzVYlK1LOyotsTN/9ObjFcrZ2mAdTp1z/hDKNX9/3
 3FZDhrJZVaAAg23dkpkxNpepJSsZe/bs7HM5VXjqydBCb2z72zpY4Leh6NFTh+TJJJww
 r2DrWHdBpaXyqRZKiI1rOH3j0SGPROi0F0m6CF2sig0kqwXWeOXaZyXMocQJpECOqjjp
 mY2pEeST3yBAUtNWWDslgCgh2ZtAG1ZqxCnO7lO/CtbZ2mLR76Tr6OJPmEjAyvXl3ajI
 TnYNL9PypzMRjYjraER95bF2uwSEpw8+fwbPCbY196lvDjE6TZoajmiTNYDd4HQpH/Zx
 CyOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770698; x=1797375498;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dFj/PBC+kdm+n9ovDO6NnqneYc+vJUbQ4QeKk1naOMY=;
 b=FvsjZxFYLqDIxK4tz12PbJaZ6Fjakl8SoSCClk4sKJq9qiPZO6wORtNWKlsyR+gMvm
 qQgtyR8epimivaMTVyImtHacWiCk7P7ReYMlh0RfQzAw6Rs7+z7sOwQhcrRbCn7iYCqp
 6PDPP7Jua7vxEz6FIA1WeCSbpIr1EZgLJsvBhny4zG7OZaPYYXMNKZo/hYx4njQVd6JW
 jQQqWdm9pqIKOSeBYS1SOFfMWr8pv1OMSDqCK1NIaO1kAt+kHJOnWP3Hy3XBN3mkV6uI
 +wuNmq/3jzbKAuEWrEwl/7tpOeznIRYXfk1BmrPwH90ifH0uTpgERlo9uZYLnatjUwTB
 5zQg==
X-Gm-Message-State: AB4q+uFdhSJhemMhIMkg5V5XnipAKFeD/sZT0J1WIOmaV+oqRbqj4Hij
 CZhRxH7R/6bQMqfXXSvf8ufPwjNsBM579i35oRqMAgZevpdmkqBB05Qj9c1ElSgywgnA604fn90
 qSaOCLg9WqW5RDo14/OziIugMuG0xuz5rQkaTcvufJ2P7lviqeGffzOIIJdqWuQcmlg==
X-Gm-Gg: AZFdTZdKnsTGFkCP1HhrKaL6pa+jpBkS5fe/6XKWaWXoxxXmDDefzhqwYR9PtOZqn/P
 kZiJCGaXrss8br7QkRrmzXHYjGqmUL5JzPEcVPU1iHKkcUqLFqPxWCROptDAf31UhH6+xiRKnHp
 4PwHxpiRnXvl+ZUDGu1gcPDOR4NnGpwbvV+LV4h0puJ4pv4FRqqzxlFSrF7z0byFfTIp3sXDe3i
 S7w3k+g21knx55SWnwuLYizouESv/RrQhi3sIqr9WSOZAn0syhwNGC0OmxUCAr/IPMTpVznbzEc
 WDaWVOEj8jmagYGt+xk5fZhH2P/Zg4heC335vb2ZquzeomETdp2Ov+tt0FqSllu8Gx62kUMLhK9
 Nyyjhrf0lDH2YvZrrOFFrewWFrOANavrLVKshKBNQhm0u1baiJb0QeyCTiraE17Vlw9B1Mx+b8e
 r1oxrBkMylwGpl0d5A9HH/WTkzykGIo8kLlA==
X-Received: by 2002:a05:7300:e9d5:10b0:386:d466:51f1 with SMTP id
 5a478bee46e88-389abec5a7fmr4093558eec.4.1796770698099; 
 Tue, 08 Dec 2026 14:58:18 -0800 (PST)
X-Received: by 2002:a05:7300:e9d5:10b0:386:d466:51f1 with SMTP id
 5a478bee46e88-389abec5a7fmr4093514eec.4.1796770697421; 
 Tue, 08 Dec 2026 14:58:17 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:17 -0800 (PST)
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
Subject: [PATCH 08/15] hw/dma/i8257: use own AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:57:54 -0700
Message-ID: <20261208225801.1458801-9-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: dZKX1xp1-TDbTiU1liqxESUXDsKR93eg
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b188b8b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=U9EZCt5aOdJUh5qsE6kA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXwi7PVFTlZt7H
 DFdh06U3qpA7BxgVo6BP3nRT9DQj7MX1LmIvxvV/bYf1c4QMN/BLc3KT4AKc8NKRAXKih3ZTVuH
 5kzzg5TPriaiBrkFF/KBMHcpO4yG7UMmWdxfblmua44RM5kEavwgiosHHh4sDFiM5kSQsL5SlaL
 vqOcdZKzkQCeZrQJuypzyOKznQ3oABVs4qXE5/OXB4eN/8i8WoubNfWYPpGEG2UqzQo26kYvNuO
 R8Ro1UcrM7nV5wNbiyNzT+oS/jBjULZeqs0DHf6Zg02fMiRcnTFREcsdMC0+CVSSLN0phfO1udc
 B0pBv2AQtNFy6A3P+297tkKGiMzsnfNeOyUoudS+w7uyRwUnKehY22X3PrRRdkV0D90lW0ack/W
 CFEJS37NfkAKNQXRWdRaVUVe2RUigeJT35xwAxcFYHuA+nNVdWvyNcjFyblC1iYb7LnSgig6a8i
 DZ83L5zXNwyvs8ZDbqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX9NRdZqMUNiEw
 hxDfRZr5myW3lJIm/VxBPs9VrOa3FO0Fwr9gCAPt88aHPjKyk3JKnUnPmIIbDyCooYHriJjKPAv
 AwsTAMcGq+lmF48UkQRt34VnV9DcZiQ=
X-Proofpoint-GUID: dZKX1xp1-TDbTiU1liqxESUXDsKR93eg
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


