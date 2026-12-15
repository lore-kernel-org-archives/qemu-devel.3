Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE08606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M0zgi/jP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUXcU+mG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xda3t-0003Ih-3n; Tue, 15 Dec 2026 16:27:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xda3f-0003D5-Q5
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:27:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xda3d-0002h8-Th
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 16:27:39 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGOXT1178496
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=pDGqEfRO7PwUTWaUzUbKkC
 dbrjT6g8/EGNk7tq3oaNU=; b=M0zgi/jPRTJPJB6yspEly/+9MZ0IOQpv9MiPvr
 eRv5/7Q6UYR8DU8LBsKD8nLLILsRbiqi+hXNFL+7qcnFrEYpsuVi4cGrA1f5uqfv
 iarCRsfG9TetuwfR4kzyxcMQU+QnPeAKGqbvHdWZsU5S7t0U2TO3pSHZEP9/8H/e
 uWnkd+3gke6Qp0fYF4Xjcj6NGMPxgy/3gz4rmPIX5HncbdxSvfo2zEgLcGe6EarO
 yggA54uVZC07p3OhT3YpPZNYtGjJhr6vlwCoPG8eMU0g9V6Ycq69ELA8eF/fb+vC
 ZwQv3aNBihb3t0twOoZP3nSS/iV8PkeYRh+UC3U9EYmV+b6g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcfrfkx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 21:27:36 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7db2b6d1803so828505137.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 13:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797370056; x=1797974856; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=pDGqEfRO7PwUTWaUzUbKkCdbrjT6g8/EGNk7tq3oaNU=;
 b=GUXcU+mGmOwDkvwhfQOGJON6frsyPSow/If0WrHLeZI3hozmBvbmNZ1Ujio0qlNiXX
 C80q5SIVPs5V/IFIvign3LodKmIxDX0DDY6A3S3Hi3w7iZXHhZpb17pOQUF0C6C8bjej
 D6RsOYLZW04lc6VbBitofD0anoeFqmZw4TN+roeucDgFOml5t/4gYXrhXenZQVqehHaU
 5+WXKwQ9DnI5HutqEsgYKnjjGAa1qQ8F5jd+3lZg3B8JdmQdtABFMHYyCN0mdb5InogY
 z6U70pEyL8M53T05nfWlNoHwFVxxfv8OfWPOOoDQgzI/99PQTvGvJT7jg2aPPvYTnkjc
 wmWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797370056; x=1797974856;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pDGqEfRO7PwUTWaUzUbKkCdbrjT6g8/EGNk7tq3oaNU=;
 b=DUVdXLCiCX+oFQU513mqyQzpGU9IChGMMXP61pp/CiIceNGYBZfHZNDOL7wR45hEa1
 bCIoDymEG+dwDgNSama9Z60w/nQDpJTmpAOF/T+8xmRUY0PT6dVMX6yY8aiPTZbTeFAb
 1vo+zwVZiwmp5qFI2C2pOKKWE97F9z3DzIYpR7qHMRWaEljTMAVgkku7yp4YhmQQcbBY
 1GgjKMUgSp7uXjU+aHDl5Fx6VIJaxHjePuDImwOiYsaNGimJEoIQ9zDBGLwkVjoCWNe7
 d8IC7P4LrUTGbuvOXmkYC8w+UK3KPu87FKXoS6LZdgIk0mZF+ZVVhuWuEzG5womtuXEQ
 S3jQ==
X-Gm-Message-State: AB4q+uFX8vCwY5lxDgDyhS26STB73lbIcbQLiXe/i9A3Gl7QLFy4MzIT
 lAhK0wOF1OlK640igAXl2V1gAVxSWTO1GSDv8GRSl0HtQm82O3sWL4MO3bf0W9xQhq9IzgqwqE9
 tXIqd1USyhuNSd28dsi1nlOBZJbmwbU1BzGlU3aFR9IgI1lGOKGxX2WRga3FkO1ayaBA7
X-Gm-Gg: AZFdTZfLBR29yFYsVSfUPxaX1WEYiK6aplvzWS3q6WOfjaHImr2B7RxW+tJbB+lqZSQ
 RiwicfNqN0oOzBJQefysZfuUrMiys8IgPWOEaN7UpXFIjsIB/guSyHPn1ZupMoFNDm1FOP4DwwX
 Y055P+o9RswztcZcKrNOub3dnB2pNsgx4jC7RyXfYzoBB/MfWDwfGrFIyIF3N4CfMSDVja426a8
 JikXNE3V7ZBIDUTx9i0Y1ynwRMhH8YAQUKzwjhuoRavwlr+/vdFeo7g1LbXWY/2hbK6/bXJlliY
 QBeEiwT50n9JYv8mjEGBv2smVBzwCkVcFKob/5QgQ8NUP2pr4/gRS3eMQe+zjws5Ea8iTDfYiG9
 vYk/FKzyimVHTOr6h0ezlSwch6IP51RZYyTy7CHaNv7HEINFztqAYHSnqGxhFzcAgaBOLFbsUd0
 gXAXJ4rLZG4G3WzgRc/zOirkt+
X-Received: by 2002:a05:6102:5348:b0:7db:d7c:d5ec with SMTP id
 ada2fe7eead31-7dbd0330eb9mr535009137.19.1797370055615; 
 Tue, 15 Dec 2026 13:27:35 -0800 (PST)
X-Received: by 2002:a05:6102:5348:b0:7db:d7c:d5ec with SMTP id
 ada2fe7eead31-7dbd0330eb9mr534990137.19.1797370054753; 
 Tue, 15 Dec 2026 13:27:34 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c3280b0sm1050966f8f.39.2026.12.15.13.27.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 13:27:34 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH] hw/riscv/virt: Do not disable system IOMMU for sysbus devices
Date: Tue, 15 Dec 2026 22:27:32 +0100
Message-ID: <20261215212732.70369-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b21b0c8 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=yYgB0eJPEKeYqWU5zlkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: oOrpbIaGXgpfGmQyLz_-KUUTgi9-zAD7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX8G+zhq2rKNLI
 6Q/s1p3f2LTCV4Vu+AveJZhM/OxOtZ2CLrSRGbFItfu141Kf8tE4Ny541Vq6CiJwJxjlg797k0g
 5A/wXx/R7y3oS1De6+YfY/jeJVrH/Upffm25+0CLEAfjbT8RWe5qNx5ITHetKM/4zrA8V9ho3j8
 04NxnIykc3TzKiMJiIMi/1h+NWFcmmGlQIV0OG7edCzeVBywqd5SX+owFnY/DctDbbaNYVYSXYl
 jmpkdT7OU2lEZ+XnN74b1YJK0Xc/kfLtwLs7Z6Rdw6gDH09hDK9SC2kPFvEwGMlL/7inAfcoQKb
 zDc9zaeL6H0G4XrFXWEv6WQrL/qHvUV3OBBpal2z8BS01Qrm7tOutYpYLUXlllk0MjF2e2qfI4T
 L60DXwfHE61pRs0vzn3SbvKh+5VoG4lWsb4Vddz9fzbnMhK42hp/jKakYgoIozX3VStPxZxE2n9
 vlwihI160gJaDlJ0qwg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4NSBTYWx0ZWRfX+8pY4zkJcElz
 5+rHhj14uHV6eugMRp0JtMjd8unUbXJRktNDE1Sp8qBnckDDX0+L+0d7w/d+Bo32ietxroyb4kw
 wqNQX+psoH1Nl6u5KaCAGNYAQ3Rj7hM=
X-Proofpoint-ORIG-GUID: oOrpbIaGXgpfGmQyLz_-KUUTgi9-zAD7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150085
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding any device from the dynamic sysbus allow list (ramfb,
tpm-tis-device, uefi-vars-sysbus) turns iommu-sys off. This is
a side effect of the list, not intended: none of them uses the
system IOMMU. Only virtio-iommu-pci and riscv-iommu-pci conflict
with it. The sysbus devices are still handled by the machine and
linked to the platform bus.

The IOMMU is created at machine init, but the property is
flipped when the device is plugged, before the FDT is finalized.
The guest is then left with an IOMMU absent from the devicetree.

Reproducer:

  $ qemu-system-riscv64 -display none \
        -M virt,iommu-sys=on,dumpdtb=a.dtb
  $ dtc -I dtb -O dts a.dtb > a.dts
  $ qemu-system-riscv64 -display none -device ramfb \
        -M virt,iommu-sys=on,dumpdtb=b.dtb
  $ dtc -I dtb -O dts b.dtb > b.dts
  $ diff -u a.dts b.dts

Relevant part of the output (context and the random rng-seed
line omitted):

  --- a.dts
  +++ b.dts
  -        iommu@3010000 {
  -            msi-parent = <0x01>;
  -            interrupts = <0x24 0x01 0x25 0x01 0x26 0x01 0x27 0x01>;
  -            interrupt-parent = <0x03>;
  -            reg = <0x00 0x3010000 0x00 0x1000>;
  -            phandle = <0x8000>;
  -            #iommu-cells = <0x01>;
  -            compatible = "riscv,iommu";
  -        };
  -            iommu-map = <0x00 0x8000 0x00 0x10000>;

The iommu node and the PCI host bridge iommu-map are gone :/

Cc: qemu-stable@nongnu.org
Fixes: 2c12de146071 ("hw/riscv/virt: Add IOMMU as platform device if the option is set")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/riscv/virt.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index dceb3ff55e17..c70671d8f967 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -1100,13 +1100,17 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
     MachineClass *mc = MACHINE_GET_CLASS(machine);
     RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
 
-    if (device_is_dynamic_sysbus(mc, dev) ||
-        object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
         object_dynamic_cast(OBJECT(dev), TYPE_RISCV_IOMMU_PCI)) {
         s->iommu_sys = ON_OFF_AUTO_OFF;
         return HOTPLUG_HANDLER(machine);
     }
 
+    /* The sysbus devices do not conflict with the system IOMMU. */
+    if (device_is_dynamic_sysbus(mc, dev)) {
+        return HOTPLUG_HANDLER(machine);
+    }
+
     return NULL;
 }
 
-- 
2.55.0


