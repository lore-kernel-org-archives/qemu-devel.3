Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DA5606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cHzXfp7V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YhPbIRuM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr2t-00073F-Ft; Wed, 16 Dec 2026 10:36:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr1H-0005rm-N6
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:29 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr17-00080j-GF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:11 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBavEg102036
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TYlWgHUxc4lKCAkYMwzFG6e0Jumc2GAuSjBwdSaITog=; b=cHzXfp7VZ4qmu0IR
 Ftd9LfH8OEfWPFVA6ulG/BRDGyVTs8LMladm0EGKlVamSZKfOcbnI2Rv8vH1YAXA
 JuxMhYpvKr8IGPn6PfBRk/CiGnLMdqGltsKa2zyOlfNmtt/C5RRR+3KaXPjxgwJc
 dcUF4Seli6jgJUi3DgTXl34Ew14JPxIZspEyD/lZiIKQV2/oAZsdxI2yZCkSxE78
 kh8NJ5GhmQYspNfdy7m58ba6sgDruPXF+zn66DSB4kT6u1yHfbVsJ/IVVPInrbCy
 kbhTXdgLyS6DqRhtAYreJdw/RBLAxLRVnoDEXa5Zm9TO/aG4NEj9Ibe5aWpQBFLl
 LgYnJw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscss2et-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:34:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d2d5cc693fso291848137.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435247; x=1798040047; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TYlWgHUxc4lKCAkYMwzFG6e0Jumc2GAuSjBwdSaITog=;
 b=YhPbIRuM403yxVZFioTR5TgYKAvJgLIJga6NJyUBpf8ohH/13FSgdW4uhyN9lCy+AR
 5YXua4g4v9Jiyp+Arkoos8OfrL5U2TuXYM7QS6qvG+Dv6N9gEKbvK9ty/wwvZz/WJ7R6
 w/jsFQGIoJKrv5ydgfAiTetme7uV8RvRZD1JT+CNn4x7ODaUmZwJDMX04h+CMEiIVHYA
 Iv6ljRceFJyJV8xVqQR3cC01RSJBAWafDjh/g6Cb1pqTpVRh1nwKCV/SmdBLvEyJKBPA
 jR5bIlHmeEDqKa6Xd7kPh/F/LUJUY6p65xg36DuXKJM5CypZ96lxzrQKjf/DPn2UXQGX
 6PAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435247; x=1798040047;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TYlWgHUxc4lKCAkYMwzFG6e0Jumc2GAuSjBwdSaITog=;
 b=NY9FCij/HAeK/FyfiG7iGZxyEA652xP0EFlg5yntlricWx7rlOvZ85AQ1BS8/LSAuf
 FB4PS2CjM1xQdT1NP6ygnyrkWaKaMNYeqxMQeTvDnFczcPuLsWUAphFVyWErb7kE7BP6
 +TYlVeT1ay2G1yBhQabYM7c8B9o8t9GLlztFlry6RQIx49FUemCg4wKWZPxH3s9+xctm
 wbUVRONYjXFkfRChFQLQWUsQPwBFwwVq46X1BXwEEMW0h71EBXnSyqzRFEPLvkjBPOfG
 tLHGr4M3FvYBI1iWXz+Q+CxcI/PUjApikn6VFHmhMg4hP1ux/AJAUYf/J2MhhTDsY5Tx
 ZdUg==
X-Gm-Message-State: AB4q+uGCW9MMf3ErZOxC6V5Nl3ytHAMu2y9fGdLfwfywcLmuJ4e1shY6
 bxPbCKw5CRrkz+rw5AlkZ+bfH500lcBfk3OWcD93hp3ie5xGd+RbnknabAjxQvkuWwISljNDDTw
 D5mGEw5vBkGtrZ3IplEjKbF8xrMa1huVKFQu9r/gCwAh5oAbIkFelkcnvNJ0dNN76Gp0F
X-Gm-Gg: AZFdTZfEDleg4vsCQbeZdy5+QxRXOffE8mGBPNPlYc0Ckslo5rYL+Gsv1t+dJXG87nz
 HPHOzYPBWO/ryP8ezGitytpxJW+CUaRUhcfwvNtNx8i96lDtKWFXh35ibpYGaj60BgkQsZ76AaH
 +lv5UlJc7jEGIOocF5x+OiYKNd49tjPmBm9Fl8K6M8atA6yQJgjtMdRG8mSHCOck49aBrNpGqN8
 RDbUtAcgQY3EDWrPoF4GsHPM69DqLGyR3Qa1L9IEI6154+IurZ6R74tu++3BRJNEaaWpkCgLrrE
 VNY1ZiqIdVOON2DEeihrBZv1/Wg8XWAZDY9KQGdKbp9gGbvVtei9HplRbBB2btdcfimp8eGkXMV
 EX0ijLnAmN/0gb/dx9Y3/haWg6+GqN3UAimskX0fyYiDQzWgjwXX31o3o1xOne6aL+COwsG1XRV
 Zpc873GlXu9Ojpglk7viYPwHgk
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id
 ada2fe7eead31-7dbd0359316mr1368064137.14.1797435246785; 
 Wed, 16 Dec 2026 07:34:06 -0800 (PST)
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id
 ada2fe7eead31-7dbd0359316mr1368055137.14.1797435246279; 
 Wed, 16 Dec 2026 07:34:06 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm128883785e9.3.2026.12.16.07.34.05
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 07:34:05 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH v2 4/5] hw/dma/i8257: Use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:33:34 +0100
Message-ID: <20261216153336.84683-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153336.84683-1-philmd@oss.qualcomm.com>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22af6f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=qivw0X9OF7UvbfueVHIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: pgtyL3GrOaOUxYmelCpnzrS2ItcRnELO
X-Proofpoint-ORIG-GUID: pgtyL3GrOaOUxYmelCpnzrS2ItcRnELO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX+OciZDhvOTjg
 pdvI9twzZXy6LECh5Ckw8KlT67cp1T8/TstSGx4DKdDECzBgCaQRbMTWIh1o1ns6MNbPLCgqvtn
 +4CXRcM5LMdAgTvOYzKslRIHAExRYNAQDnvoOnDuwO5hDX8MgSmNzqYFxEVtuHnViL5rhrLsyGN
 lNZNdNi96wN7Lj5lxPPiCWB0JRcG8zbu1HSDaWI+zDuYY5OrnIsRcfjVNvhTMch5rkL6+nejkvM
 cXdMZ+azfJlhg06ShyGZlVOXglPILR6JsglVo6aqeUgvnxFhHiRgYNcXlh5xCPA9r8Wkhd140PW
 IBuKwG58MWo8EUzw24vGKVcf211RLd2lXRbhODAPyUzLbkiTtGGPwLqQ1lxcb1i4a5x4q/7Agje
 Ktb9UdGbmS/8u7LfRJBaqwJRt+cJrwKRDoXB9PwmCZPqqURyoqHUyNq8wmXeG71/ma731CAY+iP
 U+9aX++NkefB9N2rh4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX1eGJXHRZ3KQy
 UEGPzsSdHNVTeIWCy/g2unVrUTHUiao8ho0pdMpac/ZMNhj6IlTI7lTKxwOlgSKsF5B9PCL3vHw
 kswsk7vwc6Ru10ibDbdXOCRi18Q5mwI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

physical_memory_read() and physical_memory_write() access the
global address_space_memory. Use a private address space rooted
at system memory instead, to later make that root configurable.
No functional change.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
[PMD: Rebased, reworded, use address_space_rw() in i8257_dma_rw()]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/i8257.h |  1 +
 hw/dma/i8257.c         | 18 ++++++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
index 33b6286d5a4d..325aea3d0d90 100644
--- a/include/hw/dma/i8257.h
+++ b/include/hw/dma/i8257.h
@@ -36,6 +36,7 @@ struct I8257State {
     uint8_t flip_flop;
     I8257Regs regs[4];
     MemoryRegion channel_io;
+    AddressSpace dma_as;
     MemoryRegion cont_io;
 
     QEMUBH *dma_bh;
diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 29e7e93c4e77..43a11fdd4f22 100644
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
@@ -425,6 +425,7 @@ static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
 static void i8257_dma_rw(I8257State *d, I8257Regs *r,
                          uint8_t *buf, int pos, int len, bool is_write)
 {
+    const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
     int unit = 1 << d->dshift;
 
     while (len > 0) {
@@ -435,11 +436,7 @@ static void i8257_dma_rw(I8257State *d, I8257Regs *r,
             n = MIN(n, unit - (pos & (unit - 1)));
         }
 
-        if (is_write) {
-            physical_memory_write(addr, buf, n);
-        } else {
-            physical_memory_read(addr, buf, n);
-        }
+        address_space_rw(&d->dma_as, addr, &attrs, buf, n, is_write);
 
         buf += n;
         pos += n;
@@ -619,6 +616,14 @@ static void i8257_realize(DeviceState *dev, Error **errp)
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
@@ -634,6 +639,7 @@ static void i8257_class_init(ObjectClass *klass, const void *data)
     IsaDmaClass *idc = ISADMA_CLASS(klass);
 
     dc->realize = i8257_realize;
+    dc->unrealize = i8257_unrealize;
     device_class_set_legacy_reset(dc, i8257_reset);
     dc->vmsd = &vmstate_i8257;
     device_class_set_props(dc, i8257_properties);
-- 
2.55.0


