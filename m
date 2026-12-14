Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8535C606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/ymREPE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rfge2ZaD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4Na-0006Gr-Dz; Mon, 14 Dec 2026 06:38:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4NX-0006Bg-MG
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:38:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd4NV-0004ZW-PZ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:38:03 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEBHIDD3345137
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:38:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=Jkx5ueq3NX9lS3ek8tZwkM
 VYIrHfyKSUPpxppOg8tho=; b=V/ymREPEFnqqC5+f/Nk4me7lZxjsWc1IN+Ai9n
 Ki1qQa4xWCAepCgSt/WZoMv4IUvN9VW0ynNNv94hi/+TKBktHOoVK/Rh0AIs0F3O
 hExOZeb5f9zpdFfPxY7ANmqawOxHI/7SQsTu2hEfF6d6ANZj74wQ3w5Pg5rn/76g
 MVFetxGrL25u3qVRYbQPW+wC4C37T2NPSI40NJdTAhba4ZEHr+bBUC8i8xP9iuN+
 1x4AtmT+RJWIR0I7GfrblGZ6e0qVw78g8HeC+Nl9wsT5Yafnkxa59gwDEDPKOjHh
 wfKlAGNju6DmdJqEr2kE4a59jWaEn1Uxph2hFUvKccsjGT5A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr5ag-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 11:38:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d7544d113so68741021cf.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 03:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797248280; x=1797853080; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Jkx5ueq3NX9lS3ek8tZwkMVYIrHfyKSUPpxppOg8tho=;
 b=Rfge2ZaDLpWqSgQ5hSBs0SILRAbxFAMx2zmwMLroka+A18Px5iiBFa9XGD/rV1VC6f
 ro/Z/btZ8n3khtbh0yR00dErEN5nDk8mNdIlQqX24o7Cbu///+QYunBKoavngN4iQetA
 S2SNt+IcKhRxAhJU0mlOol7tEeD4uyvkhcR/ETgjR8YRjo8HsNiR/2+QvKzSUYkYk2ut
 pzASLDfiHqnL/r5+QbCKhMytBl/UX7uajwE6me4dn77O0hKS1FcN3RrDCeo60Ur9f6k5
 bozevQZGqtQ8T4BuLvC4QR5eVdJ+88xm7VSe75Q/GAK+l1agAxuJOMv+05AFn06G5TL2
 3fgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797248280; x=1797853080;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jkx5ueq3NX9lS3ek8tZwkMVYIrHfyKSUPpxppOg8tho=;
 b=cZ+N7eF+3b9M2ga78777fPOB0XUTdv/AfD6CZNtBcM/+nmecW0LKAVOK7gkcbTBOn5
 KBPW90GWgHMexD7hUKl6uD750TUBgwm/LsMmqPzVmnim+J+ANlNjHw/RCG2cGa8iDXlI
 xrxydJf3pLfOZSLdolymJzahZXfYDWYidBfe209A+GLcd5/Auh84gTyXoZ2p8jCbMbjl
 Sp7T6oLh5tuGWsTYfIwA7LeEYWpDBbYQc+sznDM1B82XsiHN0ci37VKSTivyY018EgNT
 EPC09cjXffTlvzQGr3PRbnsqjnl1lepqenYNnLJ5UraRaS7G1sL3NTSpfsMuaZLoSzt+
 aYgg==
X-Gm-Message-State: APuU4Z8K3EOlnUXuE6z4ZanVTnjWnwAA/l/My4pSLuU+NKA5A/0ErXBn
 6bYwOicVmrS8hRDJR/H0xEgHShXyHy3bSRaT/f6jhLdsg4xTOwCYceOUnVhZXL5sDC4Rf/gCRxF
 w9TiHqdxZV73UuoctMQaPTzqPVAHp4rtEK3cCXW8xHmfMu8EuCSzUrGyG/pSZTr5sEg==
X-Gm-Gg: AZFdTZcuYztTmnk2u8eSnZ15+XuOJkICPsF3u8W3GqNpTZWTUUuM0jm6edqL/VtRVWZ
 3LJI/Y0EmLeqRtBvGR40P6wgXma0u9dIUgeKAgt+8oRtPAub/MwSaopVOGxPZhd5HnTasIrr/pM
 RSfSOYTg5abeIQKGcWJ2b2JD0UkR25mKMxjoRLT8zN3DCvhviLlqAUOlZLI+jFOGWBb84/y5Olj
 QhosvYiYqh4pwdSUBXxEromGCbVRL84Mpht94OK+4nkNNRcrqCarMl2KLS2LuOhISgYpsjQUzZg
 OmeVZp9KPTaE1IPO/FGyE+sUYYuiXKIpVqi9qU4ub+YBcno4q1lK3AIQIr3XYuGsKii31CEfjBW
 njrQQvFMOR22Nrqjmtw0WcocNn/jtJshWFFRgiFACklvtusok4rz3p0lYG3UB2hOuD2BpBIJ+Pi
 CeDEqQVZwGwjx7d1MvuEh0QaiA
X-Received: by 2002:ac8:6549:0:b0:55d:bba2:5117 with SMTP id
 d75a77b69052e-55eab5ab254mr120771171cf.57.1797248279692; 
 Mon, 14 Dec 2026 03:37:59 -0800 (PST)
X-Received: by 2002:ac8:6549:0:b0:55d:bba2:5117 with SMTP id
 d75a77b69052e-55eab5ab254mr120770901cf.57.1797248279225; 
 Mon, 14 Dec 2026 03:37:59 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc29f65e3bsm245239865e9.0.2026.12.14.03.37.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 14 Dec 2026 03:37:58 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S . Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v2] hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
Date: Mon, 14 Dec 2026 12:37:57 +0100
Message-ID: <20261214113757.21260-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX4j3dUypfBLfc
 xehOH6TO8xYG8wZG8m2jBKgaCc2tVg25LCOEeZ2K2P1uysIv8rcyABsSrO3vDJH3VdlSHnasMOt
 5G1kGCFL4qfAEtisLkK2z5k9px+VBWtQEYTSgmLuTfda6gHDQPLbnyroPN+O5jrV1iVXZXnLiQX
 dr7NmS6rqHymtWK+U8nur/QvJWEBqAXDSZNNlg1+hg/mkYpi8IYOlitMmav316fauTLqC7Oo5EH
 o3RmmPvAvXrttpNgIBOQzJtkUJkdtvEZbWc/y3TLy/XZY6w8pwqg+7xMyDE8Ap0cvmlx2JyZl9E
 Oo7NNeF6EAoSUD4GK2/PJaDdxQi5pVZgFWoEiIgRmv+sRmmjT0XQSmfhGIVXX6O7mSDyuE1HkP6
 XqSj8KuEtCjf8Gb68uiw+oHTJxkbkhQzA3h+nQPqHbQu8wYEDdcJO1+DAMK4TzZer1seHi3Ya+Y
 zbJixSRSK3RC0Yto4TQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd518 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=69wJf7TsAAAA:8 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=ICzqfQu7EohGNAxWtX0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: MJtJ4gRsMsV4_31nzpCiQ3x-ULd9VPxB
X-Proofpoint-ORIG-GUID: MJtJ4gRsMsV4_31nzpCiQ3x-ULd9VPxB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX9VfbaolKBBqy
 kUrGeo96+JOcFTGAyN7pJiSmONKXDFuyxqpE0+NKzb5XwdRZDrP2BiWvJ5AKbH6QykDoqeie1eM
 h223pVwY/4GJ7DrtCjB/wIDIFwlIbhM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140046
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
Acked-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
v2: Use Marc-André's suggestion
---
 hw/core/qdev-fw.c | 41 +++++++++++++++++------------------------
 1 file changed, 17 insertions(+), 24 deletions(-)

diff --git a/hw/core/qdev-fw.c b/hw/core/qdev-fw.c
index f1489c02dfc8..6e3deb4b4663 100644
--- a/hw/core/qdev-fw.c
+++ b/hw/core/qdev-fw.c
@@ -60,37 +60,30 @@ char *qdev_get_own_fw_dev_path_from_handler(BusState *bus, DeviceState *dev)
     return fw_path_provider_try_get_dev_path(obj, bus, dev);
 }
 
-static int qdev_get_fw_dev_path_helper(DeviceState *dev, char *p, int size)
+static void qdev_get_fw_dev_path_helper(DeviceState *dev, GString *p)
 {
-    int l = 0;
+    g_autofree char *d = NULL;
 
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
+    g_string_append_c(p, '/');
+    g_string_append(p, d);
 }
 
 char *qdev_get_fw_dev_path(DeviceState *dev)
 {
-    char path[128];
-    int l;
+    GString *p = g_string_new(NULL);
 
-    l = qdev_get_fw_dev_path_helper(dev, path, 128);
+    qdev_get_fw_dev_path_helper(dev, p);
 
-    path[l - 1] = '\0';
-
-    return g_strdup(path);
+    return g_string_free(p, FALSE);
 }
-- 
2.55.0


