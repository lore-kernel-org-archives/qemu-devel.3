Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B8C606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KwoUj47a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8pcwnWS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc81q-0000a6-Bh; Fri, 11 Dec 2026 16:19:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc81m-0000YB-Ma
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:19:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc81k-0000H1-Da
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:19:42 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBKubtb1764815
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:19:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 AYhfvkPEgRGkS3Qxcm/Qg45P9JM2rwa8zQk5xLR5F8Y=; b=KwoUj47apF0IYrup
 d0RDKLl8duF5ixsEO15PiTLQjv1lNyH8KReC8VsKUzCyZQ0ouqg9qh9W8YCi3YQj
 OhvJRE4WJ9A8RxEV5PfP94m6EfJiDBEuV994+5o4JJxOK/VgUNdBrPYbiTcRxdwk
 uHVck7YdgOUC/JJN07L/0+wAE33u/217zSzZFn5HuiF1em1HJU3FzqX2o1lgD3EB
 xJvH3iUzsxpiizTYUvUBzDsza8gE+Xsu6Ffov2vvtm61yWgN1WT12uZZ/rSGeIS4
 HZzgNFEb1WlVYO7wqmw+fCeGkY6fma7FM+MqNyrqhNPYMuX4BF9XzGbpLB+/MqyV
 eGxIvA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrnfr2db-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:19:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-537548d4bc0so34203411cf.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797023977; x=1797628777; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AYhfvkPEgRGkS3Qxcm/Qg45P9JM2rwa8zQk5xLR5F8Y=;
 b=T8pcwnWS8F/KTM2LBQvzmbnEgsppPJ/Fq/wwGlWRXqKB/gzMUzufiNp5uKEW0H3JEq
 qclRnmQjm9o8VurmTwn8vRdzgNwxTvRrXN3RqimHLiK9HVs2VfI1C/o1ajMFDeVTP8BR
 JLgMeSGNYFkge14y3pWyJlHecCocOMe41lJ8txun1O81uTfUkoY4viof2cmETHKFRUM/
 CNZxLT1JiCCZaFx7DO/EWXkcPtzyxQvIAj5hOeoV78kMKSAsVIVQkUrDTaihCWyuBT3Q
 Fnc1zaLhDwhwxxVGmOpiOJGwT3iAeRR5xUFTSBmTTMdDzR4GFQzngmump8BiW89aNIN2
 Rkxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797023977; x=1797628777;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AYhfvkPEgRGkS3Qxcm/Qg45P9JM2rwa8zQk5xLR5F8Y=;
 b=mxCmimPqlxwJYXY4nIkZnOXopJmZ3Sqom/Jljho1LmGFWpDGL6nG9BSsWdOqOvygcO
 wc95ge3vfO3ofpbuoPQTtzanXgIfT6l/f5zEp2KpG/7eQ/BUU6RrzYU/pivawcx/rUXY
 TdhDWnFKKINnKZPdyM+LCRoS0MM3uZl+Re0RNTxhKx9E5zebUcftLim35JW5975AeBZb
 TfdQmDJI06T0nSDPMExIp/Z87VO48G/V6StI2DwOGb4HrdRuMQm6n6QP7m5A1r/h4ea6
 E0krwpa1PekcRqOJOWs+w8Sx3HS/jThinWR2P9W5G/KJ5dOZqSZLLcA9QiTg6Q+PjbqG
 bccg==
X-Gm-Message-State: APuU4Z/Sar3aOfPLCJ90FaOHda0iFfNP7D6VdyqnNZ3F0/pTTeHovpWI
 aNALw/KR961fDmXT1G+b0ZLnswaREn59uHLKHkxA6QdfUd5RUF4SDn7uWnPjxhHeUkfqVTz+F2J
 7VRfRGwEWyUX0g2+THkK8IUxfQ3McRFryb6msMIxuDby7wEx+N/z4ok0yGCmkFW2ROA==
X-Gm-Gg: AZFdTZfDDjcl9fd07Ggcdr7wiPOs6FZ+0x7Yv1VNeQTfIRXZpeHHz/Ufujw/4KOOQTk
 thcQdjj0e2nnEzf4EaLYBfsjgXlsbvExRnOixBwblL57bAIUPYZ/Qd1/tNAszn1uZYicGkv7Kai
 6Q8KE8iHUpfgoculo8YciPsqUQAEDpSaz0KJYVxYBZKcDJfxgSGyWrfMzcmJ2dAmxoCNhwHksqg
 Q8bcsd9cqYgVpBgDdQjNApcwGf2tyu1ND2iPWEV+C0QXaXxUVnloRlO4oxr8NMSyULmIQOtcHoY
 JlsyEi577quwPEtJBZXUqze2AtQtJ1Gi/IbTBYOosPK10YUl6G7taB/1+QWZczH35tFytUrEAUE
 Yp6beWqjp6PxUoDEItfTZtnIw2nhMgb8ZIH2+HU8MBTRQRmJ7+v7WU9PXp5/DR47sjPe1BYyesf
 MZuMUvzA9h8ZftQLosLsyABTos
X-Received: by 2002:a05:622a:346:b0:55c:8dc9:401c with SMTP id
 d75a77b69052e-55e9915ad8cmr64510281cf.70.1797023977176; 
 Fri, 11 Dec 2026 13:19:37 -0800 (PST)
X-Received: by 2002:a05:622a:346:b0:55c:8dc9:401c with SMTP id
 d75a77b69052e-55e9915ad8cmr64509771cf.70.1797023976591; 
 Fri, 11 Dec 2026 13:19:36 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm75350105e9.10.2026.12.11.13.19.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 13:19:35 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 2/2] hw/arm/msf2: Give devices a QOM parent
Date: Fri, 11 Dec 2026 22:19:19 +0100
Message-ID: <20261211211920.53434-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211211920.53434-1-philmd@oss.qualcomm.com>
References: <20261211211920.53434-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfXyDfqqPy3g20y
 tysyt82MJZRKE0nC0Ww1KAxNCW6uVBQ/OHNrpWLFCL4FriQVZbMvTURyrbDwparvsz1o4g5S1Sr
 bi1kyCkWEvovaleu40BIRJLO+Gfd45g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX6g2QGKkCM3al
 rpHN99/N0kdAEobPTp0BeK9tSCnSawHRX4x6itn0yZl2IPKrWdaaJsV7r4x83XHYp2NYlJQ7ZVQ
 kA/S/92BKQU5sNhNeaEkHe6laAVkHSQwVSC0c71dowjTKOmWc2sWADot5XXCQkGnyUXFY5A7/ZK
 4xkplvBDXj0Rlc+/J/2Ie8kNgJXoXVmoZ3DP0k8YG8jsuG0LyvJyHgmk5HLj5XGZvO3j7eH9y8T
 Ti8qxIxMNdiylhrwsXgtKbOWLgn0dnryoYDpVZFkx0i/u/djm56Xsx5lwOjiOKgdQWOGILrPu0Y
 2fnR1qvfiA8Xz1PS31U1WDScZc3eVEdpbiAtsEeR/l6Z8m+q8AFw8GtdlnKEHWPrIpUa19Aqr56
 3UGWHw7N867uNZ1f58W0DDlE/x/OnjxG/4U/lnBg/v71F/ffyMNIjOelkCgufI0K4Zh6vqUeZBd
 R3fPmN9XomvFZYTy4Ew==
X-Proofpoint-GUID: Vdh7wdRiEeYRiW2MgwQDB31Pz1bTB3lx
X-Proofpoint-ORIG-GUID: Vdh7wdRiEeYRiW2MgwQDB31Pz1bTB3lx
X-Authority-Analysis: v=2.4 cv=ZeiIpcVA c=1 sm=1 tr=0 ts=6b1c68ea cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YYb1Qx_TvbWjfFwKZAsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 phishscore=0 suspectscore=0 malwarescore=0 bulkscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Parent the SPI flash to the machine, and the UARTs and unimplemented
devices to the SoC, with stable names, instead of leaving them under
/machine/unattached. Convert the unimplemented devices to a table
passed to create_unimplemented_devices().

No functional change, besides the QOM paths.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/arm/msf2-soc.c | 33 ++++++++++++++++++++-------------
 hw/arm/msf2-som.c |  1 +
 2 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/hw/arm/msf2-soc.c b/hw/arm/msf2-soc.c
index 27d77af9dcd5..a4a2a1b211c7 100644
--- a/hw/arm/msf2-soc.c
+++ b/hw/arm/msf2-soc.c
@@ -58,6 +58,20 @@ static const int spi_irq[MSF2_NUM_SPIS] = { 2, 3 };
 static const int uart_irq[MSF2_NUM_UARTS] = { 10, 11 };
 static const int timer_irq[MSF2_NUM_TIMERS] = { 14, 15 };
 
+static const UnimplementedDeviceConfig msf2_unimp_devs[] = {
+    { "i2c_0", "i2c_0", 0x40002000, 0x1000, -1000 },
+    { "dma", "dma", 0x40003000, 0x1000, -1000 },
+    { "watchdog", "watchdog", 0x40005000, 0x1000, -1000 },
+    { "i2c_1", "i2c_1", 0x40012000, 0x1000, -1000 },
+    { "gpio", "gpio", 0x40013000, 0x1000, -1000 },
+    { "hs-dma", "hs-dma", 0x40014000, 0x1000, -1000 },
+    { "can", "can", 0x40015000, 0x1000, -1000 },
+    { "rtc", "rtc", 0x40017000, 0x1000, -1000 },
+    { "apb_config", "apb_config", 0x40020000, 0x10000, -1000 },
+    { "usb", "usb", 0x40043000, 0x1000, -1000 },
+    { }
+};
+
 static void m2sxxx_soc_initfn(Object *obj)
 {
     MSF2State *s = MSF2_SOC(obj);
@@ -146,9 +160,11 @@ static void m2sxxx_soc_realize(DeviceState *dev_soc, Error **errp)
 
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
 
@@ -210,16 +226,7 @@ static void m2sxxx_soc_realize(DeviceState *dev_soc, Error **errp)
                        qdev_get_gpio_in(armv7m, MSF2_EMAC_IRQ));
 
     /* Below devices are not modelled yet. */
-    create_unimplemented_device("i2c_0", 0x40002000, 0x1000);
-    create_unimplemented_device("dma", 0x40003000, 0x1000);
-    create_unimplemented_device("watchdog", 0x40005000, 0x1000);
-    create_unimplemented_device("i2c_1", 0x40012000, 0x1000);
-    create_unimplemented_device("gpio", 0x40013000, 0x1000);
-    create_unimplemented_device("hs-dma", 0x40014000, 0x1000);
-    create_unimplemented_device("can", 0x40015000, 0x1000);
-    create_unimplemented_device("rtc", 0x40017000, 0x1000);
-    create_unimplemented_device("apb_config", 0x40020000, 0x10000);
-    create_unimplemented_device("usb", 0x40043000, 0x1000);
+    create_unimplemented_devices(OBJECT(s), system_memory, msf2_unimp_devs);
 }
 
 static const Property m2sxxx_soc_properties[] = {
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


