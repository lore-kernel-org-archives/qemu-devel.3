Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617FA606A684
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrVy/xmA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VRRMmPl2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeTVU-0005PP-9T; Fri, 18 Dec 2026 03:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTVT-0005P5-7C
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:40:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTVR-0002ww-Ad
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 03:40:02 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7QFVK2853766
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=UQLpDemjyUsQZ5yTBEQfev
 khzGcjxHdM3gM/QeRXUaI=; b=lrVy/xmANbzjuj5zHMOv9qF8CNN6rEps53a9zj
 vABYKIuN2Ci2cQ2ZEqX6tKd3SvsDN3qQHoEXFL5GEBZ+naMe6LpcxVDPEMdyb0jS
 3aZ4cuIxW5cR8J02O0hop9cz13maOwMBnHVxxR4ieaY0s5G11wzLaNFhaVntU0ql
 wwdWjkJg5TAfmdbiM311D7NRdaJ8cS1Hdgjs0LQH5Y/jkS5H9mCr0oIT8ffvobL1
 HftJiHp6MQpT2yOP+CeRafS32lZCqZSZtQWgCNvDenOP+IQ9d2vEFSZ2hXrBMtZo
 E0tYzdLOsE8D+dZm8JSbPYsJUFrZ8wP21qDNsdyqUUsUnd+A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8hkk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:39:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9308eafb465so466094985a.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 00:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797583199; x=1798187999; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UQLpDemjyUsQZ5yTBEQfevkhzGcjxHdM3gM/QeRXUaI=;
 b=VRRMmPl2yVwDhWNgIBx4EPR3z7OjdLYMuftjBuUzjQzT7VeCLvHMM89NHyE6FkZrXF
 ate8QP0TYbAGSQrtDAQPXcbPcJ0u+ms2QO423zbPDjomQfOTX5mb2E6wNnW3R2IeaKsn
 7riUb3wWB2g9DvxEc/zZD4kNZJyIngTluPrhgsRCSJNFn/tlnAcrOseINO2AefgVb0P9
 94HfMBvl+OiyBI1kbjk9gSRt5Dbc68ZrPRXP9cOZB9Of+WMHg/W33tU0WibbZ1XaGhRi
 xbEEidjO2MScZM9CPVxUBuYwaedovDjTTtlcFZjRIB9FEXVNtDnIkL9z8f4X4DMLqN/z
 Zjaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797583199; x=1798187999;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UQLpDemjyUsQZ5yTBEQfevkhzGcjxHdM3gM/QeRXUaI=;
 b=MO4cmD2Z9PObfGOHDNx6XWJCHW02sfzOe9htV37XjMaIQX0aMAtYPX/vCLiK/RHe4f
 mJyPW+ckgjfGedoJWdKulcOgFVp7etsFJb9FUF6kzOX9JErN9bnA2jr024m7Qv4ROmX5
 GWGPPR3hl8oZJ4+awTfUbfcBXVr8XKH+qZF5n7tDroB5WXqqOH27IItWVMjlx0TC6oO9
 FoZ5mAJEfHaVcmD8wt2CIfGZXEhScvftgueSK7o0sKrlNgQCfUE6keEIOhBg/wgOECFX
 JQmBlzivd9U9D6WUz9E4Db4cuOvc7pxiikKcnZNFURYCdh9XA1lD0YpsNajcpfocgdDu
 TWng==
X-Gm-Message-State: AB4q+uHni3bfhe9UJoouHxZ7dEOhfvsMab5UkNx06UYm2vkJirPoaO4y
 IOm4RuVqCG52XBdRmtwSABuYOCxny2Oz2p6lEGbzQ2kle9CAk4E9YWZHLhpI+zb83b1bakZZf6o
 p0rtpKS53ABmzyQ6QbqdlIiDvZYvWaeJzmGM4/685p3IH71xxn/TVFrbAcYtd5uT+Hpkl
X-Gm-Gg: AZFdTZeQtKJ3NqvLBJPDc39faPsDXOiJYV+TXtbpgiQJINxvQuPKMnPOIH3Ai+tk/21
 8T6J/XbJcOIH2qIKYTa4Zp0f3dxWrQ0MIG6OSXP7vosflugSpf8V74Ib9OJPGx7B5oy/QGiFTpu
 wUTogecnOdtVpFhx/3rLiHcpm+Nd0I3ZCLkZVmyZliX0f5AEBV+i8jU9AtKXhOiLnSTtsRl+u5q
 k/9QcTFdjzwhmymxnAVC3DO8Fjai9jhWdAs7YAEQSJfeVMjvng826uphscF+lQXJqolxhkwM15v
 RTVSHmYbMd+t0kH/3+LldjkI9XwSh4JB5S0jEX9k4bhDfcKYRkpDAOEOHXerJlyWpOml/6+TfX+
 0avR+eAwtYNtFUnQLqS2n0neE5LclM7VSz4XrVe8vghHgGrrqerehqLqxUxrDyElUqqR0tzCLf6
 aWsyTevN+kUyUGptJGM2XvaKNZ
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id
 af79cd13be357-94f0f7fbadcmr935451485a.3.1797583198838; 
 Fri, 18 Dec 2026 00:39:58 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94c:9233:ed53 with SMTP id
 af79cd13be357-94f0f7fbadcmr935449285a.3.1797583198417; 
 Fri, 18 Dec 2026 00:39:58 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c673sm17084374f8f.26.2026.12.18.00.39.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 00:39:57 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Luc Michel <luc.michel@amd.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/arm/xlnx-versal: Connect versal2 CRL to the SDMA and CANFD
 devices
Date: Fri, 18 Dec 2026 09:39:56 +0100
Message-ID: <20261218083956.76462-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: kMJMmB-4wTm3bsp96eC5tbBwF52ZSbAS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX06w87Qou7QRp
 l4mx+H72/nNRfPCiIdHbjkW4xFCSuiUopptJrOLA/D/z/EFAzFgNj9SXKsGw/GAr1MIMeenpG03
 rwiQRtEbpUOwI1IpaSIUVEovunCY6QM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX31y3M9iboH1s
 fLAUt7gFw9ayUf4P8Oh2RDYDB4BhEG5LfAmPFOHJciPpYibWQTc1CZxRMX6tYbQKSVdzjJo7lYB
 FubZyHIb4hyN354fCIDzTsECzE2bSVY4glpfqOeKkX7CNq/aviwOXU0daR5wccqvdXZPKY1nAn+
 vLNni1UtF4XPRu31QCjb/pe53c4FhxASYR1FYGf3W2zV/c5ttgTx7D4dtoYSvHGT1kECAxTl3D9
 ECaGRpu8nbNBeOv8I70Qg/irTouT/jRzU3jRHidgQ4Gf3EprEdNsjy743stNV733xZyyAmPu6n1
 Ni9AYHAoeBD1W8DIrwcy0W7hUHBCFUNp+CFhHOjub++2UJg2Vb8zLmocbh3CDeJwc27Ihm0ha0b
 RJUKn7uMXHaxHZ51tAdoHyvRZLWz9zP+wpIk4ZkigCPaYny9fxY0u0TN2680KV/GfUo6sXiSeAu
 /iMrswKenLuOSl3jPhA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24f15f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=GAG2nbxnuASmArLokisA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: kMJMmB-4wTm3bsp96eC5tbBwF52ZSbAS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The versal2 CRL has RST_SDMA and RST_CAN0..3 registers, but the
SoC never linked the SDMA and CANFD devices to it, so their
resets did nothing.

Link the sdma[*] and canfd[*] children, and rename the CRL
"can[*]" link to "canfd[*]" to match the SoC device names.

Offsets are from AM028 (CRL Module). Mapping RST_CAN2/3 to
canfd[2]/[3] and RST_SDMA to all eight sdma[*] is unconfirmed.

CAN registers are register-API devices (mr->dev is NULL), so
accesses while held in reset are not discarded.

Fixes: 9401022bcddf ("hw/arm/xlnx-versal: reconnect the CRL to the other devices")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/xlnx-versal.c      | 5 +++++
 hw/misc/xlnx-versal-crl.c | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/hw/arm/xlnx-versal.c b/hw/arm/xlnx-versal.c
index facf92b45cc6..59f1eb416590 100644
--- a/hw/arm/xlnx-versal.c
+++ b/hw/arm/xlnx-versal.c
@@ -1693,6 +1693,11 @@ static inline void versal_create_crl(Versal *s)
     crl_connect_dev_by_name(s, obj, "uart", map->num_uart);
     crl_connect_dev_by_name(s, obj, "gem", num_gem);
     crl_connect_dev_by_name(s, obj, "usb", map->num_usb);
+    if (ver == VERSAL_VER_VERSAL2) {
+        crl_connect_dev_by_name(s, obj, map->zdma[1].name,
+                                map->zdma[1].num_chan);
+        crl_connect_dev_by_name(s, obj, "canfd", map->num_canfd);
+    }
 
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_abort);
 
diff --git a/hw/misc/xlnx-versal-crl.c b/hw/misc/xlnx-versal-crl.c
index af6bf912ad48..bf7befbabe1b 100644
--- a/hw/misc/xlnx-versal-crl.c
+++ b/hw/misc/xlnx-versal-crl.c
@@ -746,7 +746,7 @@ static void versal2_crl_init(Object *obj)
     }
 
     for (i = 0; i < ARRAY_SIZE(s->cfg.can); ++i) {
-        object_property_add_link(obj, "can[*]", TYPE_DEVICE,
+        object_property_add_link(obj, "canfd[*]", TYPE_DEVICE,
                                  (Object **)&s->cfg.can[i],
                                  qdev_prop_allow_set_link_before_realize,
                                  OBJ_PROP_LINK_STRONG);
-- 
2.55.0


