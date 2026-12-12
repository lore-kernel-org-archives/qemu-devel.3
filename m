Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177CF606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FkPQFDER;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DtLwJ42o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcQwk-0000WP-Py; Sat, 12 Dec 2026 12:31:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwU-0000Ps-PS
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 12:31:31 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwS-0007oc-Ns
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 12:31:30 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Wq22983208
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 17:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UGs+7LJNx6bPmYUINu5+fBQ6RldXSmSoJ/GiXJhDsJ8=; b=FkPQFDERdi1H9S4o
 i8MickhOKVsrgGAhlULZUdWAIBLFPRUt/7V+Q+USyMkd3Mf1P6CLZFQnRPgqlaEV
 W5iKjtntpJAYg7F+dM0LDp9FeN4Ui0wbCYPFgKRBiGUW3SLp336pIYfcbSaemCNs
 AhtTHbmHz2ys0dS6xe5/de5IXiPrPIX81XvEmosOjs6/23GwgyJAHj2o4eqv6Ikp
 y3quTJ02569YiNJMbVoTLIYvxPY2PvzwNc+57BhViuGJWJpb/m3ZQgEj3/h9qcCY
 82xD9Y5woRHiQiwDnCnkzIt4z4/3oefLQqo0shyRf3QqrFhFpeP58ZhBAKiiKGtC
 /R0MXw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh962c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 17:31:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d2c49c3d9so30093721cf.3
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 09:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096687; x=1797701487; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UGs+7LJNx6bPmYUINu5+fBQ6RldXSmSoJ/GiXJhDsJ8=;
 b=DtLwJ42op4+9B4rl+3xvPgAlq2j7HuXN1XSnyFytKTCdhmOfLk+o+zkjG/l3HehmqK
 5/Di1mXOglrcksF3OUNnANOxn1Kdfs0cdurQC3IosyxCYMFzimmj3wr/NN7pO85q9tWP
 9tImsAAhLWrmW+zA3tdf5lzNuNI2C3D+X7SDw/RVUwmh7OSOAtAPghSca3m1d+dmgqd7
 VvNkWCmCrciAZBuKoB4n91QfRA8Z6w3LdJzZc3Sx9hBTgMXlVwVUJJTA3rneehYQhOig
 AvzdQcdfbOcfpf2X90x5QzsEb7J0TAW+L3OqOpuIxKQI3dHm8pgMjxnTKnoSQmHi+CnL
 +G2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096687; x=1797701487;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UGs+7LJNx6bPmYUINu5+fBQ6RldXSmSoJ/GiXJhDsJ8=;
 b=JBSS3zb67E2Z1uiahB8TuFRoVkCS8kp6XZnrRln43/yJ2J0/NT8HEZC58iBG6K7qRf
 RtYr/i54LUlXuUN71ma7c8Kb6EoHSIXGEMbRxLGb2b6Q1MdzE/7Od/CvkG8Alcndiivi
 kB/ci0wd574CZOU7bKPOiv71c8ihl0IZUTYoXDKtgW5Ik00IXCtkH9ajKoHRdkE39iJc
 FuS9YVdNtPEtCGL5zZHAMUPlbfd0wjnsbNLEa4+6W9U3F+18XcB11kMeQC9PVizWsBLl
 pfIrN8QbnqvRF3flLi+HLgxhX0PY6VJK7cYh8qiajME17KnefZFPLpTttGjLmstDtRQb
 Fdyw==
X-Gm-Message-State: APuU4Z+qoVkKFknT6SVGiPmDFHT6I5jj3gewaTqWuIzN6pMfCVJAPP0d
 6MJ347LrUBcaMRs9P+TdhGc/3CrYH4Qz1JJFbFZ3qUUDLLiY6pY0PQmUFEdAfOBfqBOrCx1tCTm
 E2QcSiyK6OoyNJA7oKIDBRktDLYq/4hkcLI9oMy8HZLlCcXP8YY+w3ZYWJfggwc0a2g==
X-Gm-Gg: AZFdTZcKOzf5vVlHh5GUGbzvDPlUj1vl7fOKaFWlqiS1cZqEjrKwJS+5bd0ui/h1H4A
 mwmxDKaJDDy4JtlYBs349qfKtKgS3jKa+FGQxMuwxEZGv7p7IwN3uO7WX+/43pSfdf4rYdxjOPJ
 Nz+qdE1LRcbYrjtMixApWzYRv+MFgdb14EJQPerLJo5Pu2ToGecRoPmYPW6uHISMO+1mf/NB785
 bBwxJg9aQmJZxeCtI13c0ZuVtFrJT4CZW1+3FCabn5aCRjSbnomjaXYwqF9tfFrZmx47hqc2oOq
 IEFC1GvdwBfBnhNmcGKGfbqm0Rk80V1yInp08xd8/IrVMXp0cNm+oeOiZEvHo/vRayEun4ZjZuP
 CO+S4vR/0btyhRnRi5LC5bgC8phYjha2+vPkDO+DQSaN/Ell3UWSEdeevw73xlI9qdwuygN9vBF
 AYKDANLCF50vGgcF3R4c7RuQb1
X-Received: by 2002:a05:622a:343:b0:533:438a:2aa9 with SMTP id
 d75a77b69052e-55eab5db7a1mr25527741cf.61.1797096686865; 
 Sat, 12 Dec 2026 09:31:26 -0800 (PST)
X-Received: by 2002:a05:622a:343:b0:533:438a:2aa9 with SMTP id
 d75a77b69052e-55eab5db7a1mr25527351cf.61.1797096686447; 
 Sat, 12 Dec 2026 09:31:26 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a774a88sm150183035e9.5.2026.12.12.09.31.25
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 09:31:25 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-arm@nongnu.org,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 3/3] hw/arm/msf2: Give the UARTs and the SPI flash a QOM
 parent
Date: Sat, 12 Dec 2026 18:31:00 +0100
Message-ID: <20261212173101.92523-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212173101.92523-1-philmd@oss.qualcomm.com>
References: <20261212173101.92523-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX3T8wR2UVV1Da
 sqoE71Y22iCoS86r+iaiy7SrYtIMj75NzMIkwqr0zKVvoeiNerabRB0Ueh8zg89JHYlOqnkyMzp
 wvHXtGbd5ulgO8OiB6EA3SA6d8p+DmswExSKxDoPkkBxw3scVpXq6WIrVnslVc1uMVbU7fgS25b
 sCcZi6ypZYBm8gu4QeeJd2ng11htB47uE7TwrBXNw92nhxvlG9Kt4Wt80QrwbBqsLtufzqBdkk9
 hR3RK4cCMqpiXGlLiypX7c6xxl4DIUTkiK6gA0p2mmokhykkWIIwgyHxgJzxGUwaSyRLWoZrnXh
 OgYkJ//HzyQ2ceNEBPYfrjORYJSVo/g0/I0Ckup5rcAU/2EwjCcQL4Vq7pEi3N1d7k8LxrjGVef
 pLQA0LT8oEYBGZkZ57r8qGGFUUCaCRlrSB6DKxip6RRAYNfDEL/TL36EVq4WgaoKSaDNvfykDx+
 smdNA8Cb7YLNh9MljlA==
X-Proofpoint-GUID: YuNQrs5HMUjmeb5zXIeMRcl6iKqagQqW
X-Proofpoint-ORIG-GUID: YuNQrs5HMUjmeb5zXIeMRcl6iKqagQqW
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d84ef cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=BgTHhWdXoxLgqyGgbGMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX97du+IJJGgRI
 XGQl5yoD3vMXOiM8oK7Olvf49oKv7IUftD0RLzYFHhWBwJhWNFqqBfd6qTfG1lHtebKdoWA1P/v
 sgSK/HQNdw8ge0YHtHaQCi5Hfz1jgBM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120069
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

Create the UARTs with serial_mm_create() as children of the SoC,
and parent the SPI flash to the machine, instead of leaving them
under /machine/unattached.

No functional change, besides the QOM paths.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/msf2-soc.c | 8 +++++---
 hw/arm/msf2-som.c | 1 +
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/hw/arm/msf2-soc.c b/hw/arm/msf2-soc.c
index 0fac5eb8108d..a4a2a1b211c7 100644
--- a/hw/arm/msf2-soc.c
+++ b/hw/arm/msf2-soc.c
@@ -160,9 +160,11 @@ static void m2sxxx_soc_realize(DeviceState *dev_soc, Error **errp)
 
     for (i = 0; i < MSF2_NUM_UARTS; i++) {
         if (serial_hd(i)) {
-            serial_mm_init(get_system_memory(), uart_addr[i], 2,
-                           qdev_get_gpio_in(armv7m, uart_irq[i]),
-                           115200, serial_hd(i), DEVICE_NATIVE_ENDIAN);
+            g_autofree char *name = g_strdup_printf("uart%d", i);
+
+            serial_mm_create(OBJECT(s), name, uart_addr[i], 2,
+                             qdev_get_gpio_in(armv7m, uart_irq[i]),
+                             115200, serial_hd(i), DEVICE_NATIVE_ENDIAN);
         }
     }
 
diff --git a/hw/arm/msf2-som.c b/hw/arm/msf2-som.c
index 1372d7f628ae..067dc33975e7 100644
--- a/hw/arm/msf2-som.c
+++ b/hw/arm/msf2-som.c
@@ -83,6 +83,7 @@ static void emcraft_sf2_s2s010_init(MachineState *machine)
     /* Attach SPI flash to SPI0 controller */
     spi_bus = qdev_get_child_bus(dev, "spi0");
     spi_flash = qdev_new("s25sl12801"); /* Spansion S25FL128SDPBHICO */
+    object_property_add_child(OBJECT(machine), "flash", OBJECT(spi_flash));
     qdev_prop_set_uint8(spi_flash, "spansion-cr2nv", 0x8);
     if (dinfo) {
         qdev_prop_set_drive_err(spi_flash, "drive",
-- 
2.55.0


