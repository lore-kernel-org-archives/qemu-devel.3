Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE95606BF4E
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k9SmZawY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JxuWeo4N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd2Aa-0001sY-3a; Mon, 14 Dec 2026 04:16:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd2AJ-0001rl-Iu
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:16:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd2AH-00076G-Gf
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:16:15 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE8BiH01569322
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 09:16:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=dP+TosFIkqE6v2PnmKQmeZ
 17OgLnSZ+x/nDBV6NexdE=; b=k9SmZawY3jRZnhGqbofINrmfUAIL64GFSsL0A9
 P4nYIBCBbd4XYTu/8X0pHAXODiJFBMaZCw032ZxlfV1XB1+jpQ+M70/dXba6x1S9
 lSFiBHiKdiOK4jCgM7TowlYoGH7UJ2f+d1ziK9Mt/VOxEmm6KWKQxliOEe934lUN
 g6YBEmL9gsiFQ8HPiflODIJMHWL5AtICZn7X/+QFsRcXHUWQW3U8gQdXUk61dyRl
 9tjf6LPepzv0+MNzlqeLfHCRefx/R9yx4wn0mIKwcuIFoY8XcoLkNXQq6hEBhbRf
 K/wPInI60+dAjNo/sH+oX5sRXS9lZ2C3qWZKs1Ot5eMNmiTA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw089w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 09:16:09 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d2ec691518so2139455137.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 01:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797239769; x=1797844569; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dP+TosFIkqE6v2PnmKQmeZ17OgLnSZ+x/nDBV6NexdE=;
 b=JxuWeo4N7A1afi54cAykaleM7NvTQ757cJfVHacsh3F2pTQL4q79YTEwp/g2Rr+mFD
 +1hB0YMSIy4VfCSNYtt2O0sbyLRhR5iR4pN4d3OkTwQzc1HPXLI5QutS/Gs4qdPRG67D
 RW4vjFk/q+HxRjcgjqzCaRp0g+gNpSbwP7yu3uq1+7MTbJxDX49w8pyd6Yi9fWItcpwn
 QplHDFDgmjE8lWOPpasUwJmrhbzRGju33hUs//o/tt3pTuwQVgEB/JOu7/u+i7VK8/bS
 MCZnIpuWJH9QfCaXdc27i/yD75ABFWlSlcvB4yooz2YbVzEq87Va+Dzj989nRk10tL9Q
 B7+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797239769; x=1797844569;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dP+TosFIkqE6v2PnmKQmeZ17OgLnSZ+x/nDBV6NexdE=;
 b=qJWHHucau4iUATYQNw7pSaZI3ZbaxdlCvH9f8MUnGAqMiVWx1e92kRYQwFCZ2E6nc5
 96KFuF1RDy+KgZTIWhFhDA0g+bo+4weKEdnUqabPnrXhSKRTTvfOiE4CEJYlcrFIf4AK
 nKiie6iZdZnVGMEbPmufyH2uxDoqUZSmdGMawfJDVIBBHv10MtCTNw295FtxwSPKsXyW
 hkq81ZuoL02WL9Cydj2PWoYoKHi4B4rw5MO5NeDjdouorxEpK04E5MTR3okKQdW/9Yoi
 6n41ZKeMnGO1hfZGpDjEzGvc7qqPVBniMFcnJxE7DU6JFRH/fAG4o2PYG7ZVldpZQTNP
 7JVg==
X-Gm-Message-State: AB4q+uGfnpNHSIB/Iw8o0+9UB8FmesoCr8dXjGQv6Ijlg0zPHisOaLd/
 n/SRGyE2GXmEHKLgpsji/FRWm7AebgTIHmrJnbWYpQBdPc0WkkEJ5oNvUCD+jdSc5uNg79aHosU
 TOaxpd4BPnwVJ1Vh+qcUKGBF9FJ1Fqs0M2CqpH0fKyq0PpjCYugateWpWzapdxEE13Q==
X-Gm-Gg: AZFdTZeuHTu9hCmuP8ak5ntSEqEV+rb5Z1vRg/UL/t6qabJ2M3BjUGHbLaBY9+nvVe2
 Gpp82ce6ZO+GtG8SkjEfeqzq37tcPlTsymS2t0AUIfA9ldvYKSqkHAKrhtk+kmAeYzJ0DvgP4xZ
 +M0JCWCZ+HgX5Avikejkdj2hB0GWzL/NE56VlOpZusyLGx2yIt/GngLPO5+oeoOfPtpCby3h08k
 TjAQqZ5ESfO1QYAvROB1K60GAu02lsLaBhFVOYNCr6qFBvQ/mwcdfS0c9lGQlQRIGmlBGByDLJZ
 7F55zYl2wm/cU3HpX8GtHpykJ/eJRpD940o0jJIEzQnbI2NQXWZua6Gaw+VlpKm+YsNN8JiybdK
 tqVDbndcQgVu3uCn9OqeJAJVAWwFcHOOn7QkND3D182e8anyxroDQlLT2cR1NFzwBTugIEhQoWh
 kPuBUjoQ66FGRMpi/AOIKgMNTI
X-Received: by 2002:a05:6102:424d:b0:7d2:cc91:1aaf with SMTP id
 ada2fe7eead31-7db8751e5f5mr2482325137.43.1797239768804; 
 Mon, 14 Dec 2026 01:16:08 -0800 (PST)
X-Received: by 2002:a05:6102:424d:b0:7d2:cc91:1aaf with SMTP id
 ada2fe7eead31-7db8751e5f5mr2482314137.43.1797239768381; 
 Mon, 14 Dec 2026 01:16:08 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2091c4sm9476026f8f.11.2026.12.14.01.16.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 14 Dec 2026 01:16:07 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
Date: Mon, 14 Dec 2026 10:16:06 +0100
Message-ID: <20261214091606.48941-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: xgex8qxQ9Vo3KYSTWNQKaw2Ooui1rObK
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fb3d9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=6U7cPpI1ylicU2P2YIMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: xgex8qxQ9Vo3KYSTWNQKaw2Ooui1rObK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX1bkFQMDM9/LH
 NTXZahqVhHenB27L1V9KSH5o0jd/ezS+O3f9KKVStbWWU49aAweeqTDFdClbMWwN2DY0l8P9lGs
 f28U8tMmWz8BgWRF6xwmxs27wg3SRaFvqj/rnCAGDPn4RFhGdeEqddcP2KRezHpQUcPJaTbmetf
 ALkR7/NKgmPH5SidEZMLDNYS0N3x3+FKLPxfs8ljUw35EWMkM60/RuQCadFxeD87YsEG2J7FcVq
 5AoV3258Ke+xDZAUDxwU1Fv+2RB8ee1CAFCs7GqP7nN8DzYOFCt6IjEgUPExJ9LFe8qwLqPEc5H
 oCN7v9QyTS+qbynZgsHomicdmbYGTioU+7ElKOG05KE0FmXft9cP8SwX+77h2WuGB6R1ZnDm8Q5
 wAuQHH3rZd9prN7S1ec6F7lF29gNwQsH9dNi22Q2+zcPQW7ssk8QIZHN15M5r0BIcZO6cL+uEAV
 KXIsdIh1SRLCOCgDpdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX+lF8RBZ22wXn
 2M7j0QI9k0cJ1hbLyx9JIX9jylJzvr/JH9nR6bGpOYeaBo/8KyL0WeZ1RWc8WJI89rluPoSTxp0
 QmjX9a2K5V+w6Pxtg6aIpw7R3wsfFb0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036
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

qdev_get_fw_dev_path() formats into a char[128] and sums snprintf()
return values. Once truncated, the sum exceeds the buffer size, the
remaining size wraps and the next snprintf() writes past the end.
Use a GString instead. Paths which fit are unchanged.

Reproducer, with 9 nested PCI bridges:

  $ qemu-system-x86_64 -M pc \
    -nodefaults -display none -S -monitor none \
    -device pci-bridge,id=br1,chassis_nr=1,addr=3 \
    -device pci-bridge,id=br2,chassis_nr=2,bus=br1,addr=3 \
    -device pci-bridge,id=br3,chassis_nr=3,bus=br2,addr=3 \
    -device pci-bridge,id=br4,chassis_nr=4,bus=br3,addr=3 \
    -device pci-bridge,id=br5,chassis_nr=5,bus=br4,addr=3 \
    -device pci-bridge,id=br6,chassis_nr=6,bus=br5,addr=3 \
    -device pci-bridge,id=br7,chassis_nr=7,bus=br6,addr=3 \
    -device pci-bridge,id=br8,chassis_nr=8,bus=br7,addr=3 \
    -device pci-bridge,id=br9,chassis_nr=9,bus=br8,addr=3 \
    -device e1000,bus=br9,addr=3,bootindex=1

  ==36994==ERROR: AddressSanitizer: stack-buffer-overflow on address 0x16fdfc2aa
  WRITE of size 1 at 0x16fdfc2aa thread T0
      #0 0x108fa9c9c in memcpy+0x29c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x85c9c)
      #1 0x198cd0ac8 in __sfvwrite+0x14c (libsystem_c.dylib:arm64e+0x4ac8)
      #2 0x198cd06ec in __vfprintf+0x2c84 (libsystem_c.dylib:arm64e+0x46ec)
      #3 0x198cf8c1c in _vsnprintf+0xd0 (libsystem_c.dylib:arm64e+0x2cc1c)
      #4 0x108f3fc00 in vsnprintf+0x7c (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1bc00)
      #5 0x108f40768 in snprintf+0x44 (libclang_rt.asan_osx_dynamic.dylib:arm64e+0x1c768)
      #6 0x100936630 in qdev_get_fw_dev_path_helper qdev-fw.c:81
      #7 0x100935fb4 in qdev_get_fw_dev_path qdev-fw.c:91
      #8 0x101674738 in get_boot_device_path bootdevice.c:215
      #9 0x101673f8c in get_boot_devices_list bootdevice.c:261
      #10 0x101045ac0 in fw_cfg_machine_reset fw_cfg.c:975

Cc: qemu-stable@nongnu.org
Fixes: 1ca4d09ae0bc ("Add bootindex parameter to net/block/fd device")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/core/qdev-fw.c | 44 ++++++++++++++++++++------------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
index f1489c02dfc8..e6189b1802c0 100644
--- a/hw/core/qdev-fw.c
+++ b/hw/core/qdev-fw.c
@@ -60,37 +60,33 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState *dev)
     return fw_path_provider_try_get_dev_path(obj, bus, dev);
 }
 
-static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int size)
+static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
 {
-    int l = 0;
+    char *d;
 
-    if (dev && dev->parent_bus) {
-        char *d;
-        l = qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p, size);
-        d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
-        if (!d) {
-            d = bus_get_fw_dev_path(dev->parent_bus, dev);
-        }
-        if (d) {
-            l += snprintf(p + l, size - l, "%s", d);
-            g_free(d);
-        } else {
-            return l;
-        }
+    if (!dev || !dev->parent_bus) {
+        g_string_append_c(p, '/');
+        return;
     }
-    l += snprintf(p + l , size - l, "/");
-
-    return l;
+    qdev_get_fw_dev_path_helper(dev->parent_bus->parent, p);
+    d = qdev_get_fw_dev_path_from_handler(dev->parent_bus, dev);
+    if (!d) {
+        d = bus_get_fw_dev_path(dev->parent_bus, dev);
+    }
+    if (!d) {
+        return;
+    }
+    g_string_append(p, d);
+    g_free(d);
+    g_string_append_c(p, '/');
 }
 
 char *qdev_get_fw_dev_path(DeviceState *dev)
 {
-    char path[128];
-    int l;
+    GString *p = g_string_new(NULL);
 
-    l = qdev_get_fw_dev_path_helper(dev, path, 128);
+    qdev_get_fw_dev_path_helper(dev, p);
+    g_string_truncate(p, p->len - 1);
 
-    path[l - 1] = '\0';
-
-    return g_strdup(path);
+    return g_string_free(p, FALSE);
 }
-- 
2.55.0


