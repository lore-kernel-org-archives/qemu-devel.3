Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D09606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aU9kFsy+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QChNIeCP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr2a-0006k2-Ns; Wed, 16 Dec 2026 10:35:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr1M-0005z1-K9
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr1H-0000ix-P6
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:23 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb4c01449724
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YtMnfveyvSXx01Poc9XqL/bL/EN09uu2sHKSk6po7xo=; b=aU9kFsy+ne8Lj9/b
 oYHgup6QrvOvFRZWJe3DgLcnXNIoVc49DlWAdqcW1NrNjUXe0xpkt9pz/9Lz43I4
 Z8nJnhcfxuG7UWQ5B5leNAZql0FupTCnnJ1GO4/p0csKEwPvPv61GZBFxIn9cFJ6
 L9zWgK10sg8drO7ZgnTjM46CMG5bKl8hbZ7Cyq9G3crJq+/lyAESEq536iP52N7L
 ys0axwg0iGmT4u+KBIYwOGsARHZAgSZcUyq9LFLUTc9tU9atSTTHzYpLfeDPB5D4
 6yMOqV20zlDpguYbjW/pMpW+c9Guf0W/bV0SKP/qgLDZz24oExeGjWdDP5bl9YNw
 fC5sgQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse712nc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:34:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9907de400a6so271430241.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435254; x=1798040054; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YtMnfveyvSXx01Poc9XqL/bL/EN09uu2sHKSk6po7xo=;
 b=QChNIeCPpo+6CFboVhuvRta//GMDJoddOWHSC1OTmC9UBUgDt68E5ObRHn/oZWaeYx
 sySLzTAbZPHkiIHTGNdmo5LShu5Kmv+9mA08f9qBUDusg74H2ldR/vr5zyCVTADIeuw3
 929Uf1L0j1cORmW3HI9SHbU8I37J6o2ZJNLHe38NtHYrVu+20Kg+2xMILwni7MfwKGD7
 KmY8PuKE12b1TU1fUSOYcy15XMuJfwToCfj6aHQ/QWcmk61PfXYqTx/Bz0vtSwiD17ov
 vT95zz8K14reAmzOZiux08UEtDs4XeOt+2TpwEKhp2fYLiWkxx7G9J2WwrjbLnWHm5GV
 BgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435254; x=1798040054;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YtMnfveyvSXx01Poc9XqL/bL/EN09uu2sHKSk6po7xo=;
 b=CHoHh6yb/1AEK0khxPJu0Ucl1I5HZeyNfkJi1YP+kJSEfYyZdvxVo1PY3v1DMNNSh5
 X89QL+Aaie/1dQ1TMNMcaH9tqP9wsm/FI3leQG70e+5scblZwEio1HVS4kLQGrumyD6l
 k0dkgDTi2/X0IYAvsEqlt8LwWv73dHclDCuYfbENwpCSaKVXEP2poi4Ps1+N4+MnKlZI
 sp7uLBeRYAYcdR85VSDpQkNqOYCZW0mbtztWVDCjKQrQFMSKDRxaN/N9ARjtR5k4jtzR
 Ldedmp4pLjNTHc229OTvyHGXTAh0n4TH6GFIdoATlQEgu+IO+zWWw/uNzqnuJh+riAZa
 XGzA==
X-Gm-Message-State: AB4q+uFJvNJVb+rCF0SdTxwAAvaBXneZYRbbkL9SogAzDNRur/9uEGTe
 CU1nJmGa07IPnc1RXbOPqqHOxOExT+ahefDEc65urDyN4oBVu0rQAQrfGrK8k8dn4Qb7hotV5Oy
 LeJjhhnRALXKQhrlhvo3IUmD+y4WZLB0N9xXYY4l8xpOxGpmVjT8Y2QTSO8JRE3h5srBr
X-Gm-Gg: AZFdTZcrTPixbNuy0LzcqJ94hNi6wB+brSXHodV0M8mtW7v/NNN0R+VS1+V0b5h/HZD
 HsGBx6rVrEoiTJWnDMmb3Hv2bLs36g/57cfvDeVY0+luBGJ/JfWwU3XaX5lSCbTTARwDQkjlSf1
 V7QIQy+uCFFGZD0Difjbu1Gk1H7xjRSAKVJqyHmjgT+d6510ViO68rC22kFsHtJt82m1vlmuOb+
 0z3YpCv0A1hgfyaSUer0IXEhiwh4JJsWKfZrQrDOopyGw2Dz1O9AjoUWf9E0OmNWQrwkU7jP4gm
 Wf0XMczDoTKnVyQI3HP8gARYP3HyTM/B2d0WWi3RBc7Nxz+8EiQ5gI7a06g3o/KuGCZy1D0UbUG
 Fk/yrLYnH8rRly+ucDPVkSkTCuK6SvIlQjRqANtDwha6sw30wMhuc+uy5Rsnf7EyARZEMDxdXta
 o0BOTpxsuPNDkO41HQUEb5sAKH
X-Received: by 2002:a05:6102:3c90:b0:7db:831e:8dc4 with SMTP id
 ada2fe7eead31-7dbcfeea73dmr1593338137.5.1797435254507; 
 Wed, 16 Dec 2026 07:34:14 -0800 (PST)
X-Received: by 2002:a05:6102:3c90:b0:7db:831e:8dc4 with SMTP id
 ada2fe7eead31-7dbcfeea73dmr1593326137.5.1797435254012; 
 Wed, 16 Dec 2026 07:34:14 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfd2898sm137206525e9.12.2026.12.16.07.34.12
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 07:34:13 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Herv=C3=A9=20Poussineau?= <hpoussin@reactos.org>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Aleksandar Rikalo <arikalo@gmail.com>
Subject: [PATCH v2 5/5] hw/dma/i8257: Add a mandatory 'dma' link property
Date: Wed, 16 Dec 2026 16:33:35 +0100
Message-ID: <20261216153336.84683-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153336.84683-1-philmd@oss.qualcomm.com>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXzTk05dhtf7Oa
 kBSuUZwi+svIzNnH9gcQQnCB5TtJA7qXHIDj3/eebe7VEgXCprSR3NuCxY4s42YRcij19N/K+ob
 3aIymzWPNMekZFTAgXEynJ90gb8VIlM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX/5AS6GqziPdb
 ZJ4aSrR6dMQJphtQNqKgnb3g7VU4mqwR+uALVyxEeUYS0/Z1ApplCRuU3sCzdadSoMfyLDIWaY2
 TzJ91lxb7D6FW4UWNFxbJVmKAMiCDFvC6Rl36VO9nB+MazaBuB3yxTOICgrzynagV9JPhPEalys
 lCpYRmL8xCCQCJ/Qsm9K5cBCME6LlZ+Dt91mUV3XGw8Uk3anVDwDrCLJmv2zw6pmsLGDtypaK/G
 rke+RQAP2/F9fnc8/lBz639OKyNmhFRcpcrlClAhGyF1hvI7PdmswuS6H1V9tSZu16pfq2pe6h1
 ANhd6Z/9niBftOt6bTdFHlTYrgp0A8LpKAvUy1GqTvRTDUPc1yjX/Dx6EfCe0/hlOywlc5Z/Yhk
 XZq+8PNYfQXkINWwrDFhtO5f3OKatzOvjk1xobWaA1U7iYwmOqtTpNNDUMa0o6hTtxf5qUlx7NV
 lLBagokyesohZf1n8nA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22af77 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=SgRYSTeYWKrf-uc8vY8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: FGxM8fw5iKBrxo1TDYvJvrXXdcE7B1ud
X-Proofpoint-GUID: FGxM8fw5iKBrxo1TDYvJvrXXdcE7B1ud
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Let the board or chipset choose the memory region the controller
does DMA into, instead of hardcoding system memory. The device
is not user-creatable, so make the link mandatory. All callers
pass system memory: no functional change.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
[PMD: Rebased]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/i8257.h |  4 +++-
 hw/dma/i82374.c        |  3 ++-
 hw/dma/i8257.c         | 15 ++++++++++++---
 hw/i386/isapc.c        |  2 +-
 hw/isa/lpc_ich9.c      |  2 +-
 hw/isa/piix.c          |  3 ++-
 hw/isa/vt82c686.c      |  3 ++-
 hw/mips/jazz.c         |  2 +-
 8 files changed, 24 insertions(+), 10 deletions(-)

diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
index 325aea3d0d90..12c47994ebda 100644
--- a/include/hw/dma/i8257.h
+++ b/include/hw/dma/i8257.h
@@ -37,6 +37,7 @@ struct I8257State {
     I8257Regs regs[4];
     MemoryRegion channel_io;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     MemoryRegion cont_io;
 
     QEMUBH *dma_bh;
@@ -46,6 +47,7 @@ struct I8257State {
     PortioList portio_pageh;
 };
 
-void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable);
+void i8257_dma_init(Object *parent, ISABus *bus, MemoryRegion *dma_mr,
+                    bool high_page_enable);
 
 #endif
diff --git a/hw/dma/i82374.c b/hw/dma/i82374.c
index c909cf46401e..b6e8fd7fcd87 100644
--- a/hw/dma/i82374.c
+++ b/hw/dma/i82374.c
@@ -23,6 +23,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/module.h"
 #include "hw/isa/isa.h"
@@ -129,7 +130,7 @@ static void i82374_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "DMA already initialized on ISA bus");
         return;
     }
-    i8257_dma_init(OBJECT(dev), isa_bus, true);
+    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), true);
 
     portio_list_init(&s->port_list, OBJECT(s), i82374_portio_list, s,
                      "i82374");
diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 43a11fdd4f22..4cadf7abe443 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -28,7 +28,6 @@
 #include "migration/vmstate.h"
 #include "hw/dma/i8257.h"
 #include "exec/cpu-common.h"
-#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/main-loop.h"
 #include "qemu/module.h"
@@ -592,6 +591,11 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     I8257State *d = I8257(dev);
     int i;
 
+    if (!d->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&d->channel_io, OBJECT(dev), &channel_io_ops, d,
                           "dma-chan", 8 << d->dshift);
     memory_region_add_subregion(isa_address_space_io(isa),
@@ -616,7 +620,7 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     }
 
     d->dma_bh = qemu_bh_new(i8257_dma_run, d);
-    address_space_init(&d->dma_as, get_system_memory(), "i8257");
+    address_space_init(&d->dma_as, d->dma_mr, "i8257");
 }
 
 static void i8257_unrealize(DeviceState *dev)
@@ -631,6 +635,8 @@ static const Property i8257_properties[] = {
     DEFINE_PROP_INT32("page-base", I8257State, page_base, 0x80),
     DEFINE_PROP_INT32("pageh-base", I8257State, pageh_base, 0x480),
     DEFINE_PROP_INT32("dshift", I8257State, dshift, 0),
+    DEFINE_PROP_LINK("dma", I8257State, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
 };
 
 static void i8257_class_init(ObjectClass *klass, const void *data)
@@ -673,7 +679,8 @@ static void i8257_register_types(void)
 
 type_init(i8257_register_types)
 
-void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
+void i8257_dma_init(Object *parent, ISABus *bus, MemoryRegion *dma_mr,
+                    bool high_page_enable)
 {
     ISADevice *isa1, *isa2;
     DeviceState *d;
@@ -685,6 +692,7 @@ void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
     qdev_prop_set_int32(d, "page-base", 0x80);
     qdev_prop_set_int32(d, "pageh-base", high_page_enable ? 0x480 : -1);
     qdev_prop_set_int32(d, "dshift", 0);
+    object_property_set_link(OBJECT(d), "dma", OBJECT(dma_mr), &error_abort);
     isa_realize_and_unref(isa1, bus, &error_fatal);
 
     isa2 = isa_new(TYPE_I8257);
@@ -694,6 +702,7 @@ void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
     qdev_prop_set_int32(d, "page-base", 0x88);
     qdev_prop_set_int32(d, "pageh-base", high_page_enable ? 0x488 : -1);
     qdev_prop_set_int32(d, "dshift", 1);
+    object_property_set_link(OBJECT(d), "dma", OBJECT(dma_mr), &error_abort);
     isa_realize_and_unref(isa2, bus, &error_fatal);
 
     isa_bus_dma(bus, ISADMA(isa1), ISADMA(isa2));
diff --git a/hw/i386/isapc.c b/hw/i386/isapc.c
index 44f4a4467243..a0e3c9ab91f8 100644
--- a/hw/i386/isapc.c
+++ b/hw/i386/isapc.c
@@ -117,7 +117,7 @@ static void pc_init_isa(MachineState *machine)
                                    &error_fatal);
     isa_connect_gpio_out(ISA_DEVICE(x86ms->rtc), 0, irq);
 
-    i8257_dma_init(OBJECT(machine), isa_bus, 0);
+    i8257_dma_init(OBJECT(machine), isa_bus, system_memory, 0);
     pcms->hpet_enabled = false;
 
     if (x86ms->pic == ON_OFF_AUTO_ON || x86ms->pic == ON_OFF_AUTO_AUTO) {
diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b5136a385..e2550334e020 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -739,7 +739,7 @@ static void ich9_lpc_realize(PCIDevice *d, Error **errp)
 
     isa_bus_register_input_irqs(isa_bus, lpc->gsi);
 
-    i8257_dma_init(OBJECT(d), isa_bus, 0);
+    i8257_dma_init(OBJECT(d), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&lpc->rtc), "base_year", 2000);
diff --git a/hw/isa/piix.c b/hw/isa/piix.c
index 31fa53e6a40f..488ad760fbf6 100644
--- a/hw/isa/piix.c
+++ b/hw/isa/piix.c
@@ -24,6 +24,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "qemu/range.h"
 #include "qapi/error.h"
 #include "hw/dma/i8257.h"
@@ -337,7 +338,7 @@ static void pci_piix_realize(PCIDevice *dev, const char *uhci_type,
         i8254_pit_init(isa_bus, 0x40, 0, NULL);
     }
 
-    i8257_dma_init(OBJECT(dev), isa_bus, 0);
+    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&d->rtc), "base_year", 2000);
diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
index 99be41d0adfb..61a40b3c605d 100644
--- a/hw/isa/vt82c686.c
+++ b/hw/isa/vt82c686.c
@@ -14,6 +14,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "hw/isa/vt82c686.h"
 #include "hw/block/fdc.h"
 #include "hw/char/parallel-isa.h"
@@ -733,7 +734,7 @@ static void via_isa_realize(PCIDevice *d, Error **errp)
     s->isa_irqs_in = i8259_init(isa_bus, &s->i8259_irq);
     isa_bus_register_input_irqs(isa_bus, s->isa_irqs_in);
     i8254_pit_init(isa_bus, 0x40, 0, NULL);
-    i8257_dma_init(OBJECT(d), isa_bus, 0);
+    i8257_dma_init(OBJECT(d), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&s->rtc), "base_year", 2000);
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index bec534d38b0a..ea9fa4567f6f 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -287,7 +287,7 @@ static void mips_jazz_init(MachineState *machine,
     /* ISA devices */
     i8259 = i8259_init(isa_bus, env->irq[4]);
     isa_bus_register_input_irqs(isa_bus, i8259);
-    i8257_dma_init(OBJECT(rc4030), isa_bus, 0);
+    i8257_dma_init(OBJECT(rc4030), isa_bus, address_space, 0);
     pit = i8254_pit_init(isa_bus, 0x40, 0, NULL);
     pcspk = isa_new(TYPE_PC_SPEAKER);
     object_property_set_link(OBJECT(pcspk), "pit", OBJECT(pit), &error_fatal);
-- 
2.55.0


