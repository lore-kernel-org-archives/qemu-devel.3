Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A4C606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nOqouVF2;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cs6Y23jH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeTwW-00052M-C1; Fri, 18 Dec 2026 04:08:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTwI-00051g-CY
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:07:46 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeTw9-0000C2-8p
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 04:07:38 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q5Xx3189080
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 09:07:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=w5Ri3e2akwCv9iZy2egk6f
 VgVJBZD4WvyKuYAbSy6eQ=; b=nOqouVF2je3WvDQJVAOMDdVqnqmhIGtXoeyZ2E
 7HI6WxVfZ8TxRVBaeU54h5YUaqruMeQO08l2D0BUYF0R28et7isNdKHVwPyWpDkY
 ffVtkFPBVXuxEeXiDkwx5lEMTMVjYAnd8lCEyc/mMAY3oQnYPT1n1Am30T3DtqC8
 QrqSRxV8tqwsKHtw6nQAKkqbuoNfFRm4h/hkVYyXFsBv/VDWN9DcPC4kkNJ3By6U
 ZtgaBNFg7uv+FfeOxH0xb8uVOfUInCvTUlpB8YPBKIt5igkLgZb31nKduLlH8/SR
 InMsvuhTYKojKZcIPe0MkXof73h0ePpztgAKi6Yv1CXFhHug==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313e5h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 09:07:35 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d322fbso275752485a.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 01:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797584855; x=1798189655; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=w5Ri3e2akwCv9iZy2egk6fVgVJBZD4WvyKuYAbSy6eQ=;
 b=cs6Y23jHkj7ieliAy5AoT2LIjP3x7f5CA2FeuppI64IYmKq0YbV9mL4HKtUwR6fdOO
 DDrEzeSXSEl/6iNle3L6pq3pjzxH4RC7svEO/KPpTvJDRVTvbEd2tebkZ+BxG20jLxDZ
 thea/LJtRfigLMNUudvJNA2RxhJpAGFTeAabYziWmO5NLrpnvgxAzKUQPvAE1eAkcAgV
 9eJeXlr8o4GsPQ0BssJ1W4DTFNCoWS/ygjF0USy4sRqnujlNPVKCr+tXUeXx5NLlQ7f+
 buastMNzJ04b9b2hboTMm6ONd5ZmrKxQo/KVrUucSnNtQ1RV+esRbSJzI8PkGG801tDw
 RBNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797584855; x=1798189655;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w5Ri3e2akwCv9iZy2egk6fVgVJBZD4WvyKuYAbSy6eQ=;
 b=EIUgVEjoXRRPBQ8cqyK2FE72ZrJpV9rnb+c08i5nRNNTxnzcTFov6WD6zK1H3TbF12
 SDwKHCDUNmeiLqdb/S33BXasPV1Qzga7x1b+0+ugO1FI5uqa4eT3NVpdbrxBZt12hBaz
 IJA/HXbDTJn4Ce2+jfPZymlpOCgjcAEf92ZUE9WbLYH5QEH6zVFBuM5rGmAHyYDEF5+z
 8KMhQd4CpQ2og9WHTHYw3YB8duy8T4jAIqHDBXumsS5wwzpG1hs/eDFmkVsREPG5vgjk
 dDi0wZoKx4i1/64oE8vvq5qdlzWvmlPWlDNl5mMK9SbsmsR6G+P6K+AxTm656vWYdpKf
 OBSQ==
X-Gm-Message-State: AB4q+uGJU4JFmJ6z9xNEj64CgzDcv6uot766JBTo8KbPxfVbK5g5gTG2
 mw0gcmuxHmupwJRzpBpTqbwmFOeexhx/3qblQIYwVifQj9iz6SYmbkckLjsbQmvWixI/bpWY+sC
 LyOStNX/vmiE5s5A351WQ71EbOdaoSSpLUolAR3WwvxQKPnayYMG/na3Wg9ZfFNfn0Mcu
X-Gm-Gg: AZFdTZfQy/a44wZ1vEpqVJNYPNlI9h1JCIYXGiteaU5SztIIRf9Czi6pjaOiiIN0T0B
 VRx8wZcskXm3skAlzH5PtaQsnCaZluSY5hvIkWMvf9GLWLcZPcbNoaOxF2spfijCyPch8uX6WiV
 62bpNROQuh0C6HXfoimEzpCuMR5fL4chbavoLuer7MJ26ZVkJPSWuQyS5HpiuYxokkhNQnCiqwX
 iR2OVht5RVkn+IZjRYeY8tYv6OaZgztgQF7Y8DpQWE+q+sXta+TxXo+O3OdPiHrTcypXrgBK2db
 xP2X89Jr5S2bTNI2O6APbR19YsdeH92yLwrAV5c5L2tTToAV7BlQKNd4byUljyn6w/P77Yaf/rC
 MSFqfqZNfRz+/Qdyg9FQ9hrktwXnGMhrYjUj8D7ER9DgNXHuNYwrCTTj7GzNA1pbrnEg1x2puez
 x0m0sfeGrvgXXQcF5OUS3WL+AG
X-Received: by 2002:a05:620a:458d:b0:94c:226b:ad60 with SMTP id
 af79cd13be357-94f0e97912cmr907908785a.2.1797584854819; 
 Fri, 18 Dec 2026 01:07:34 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:94c:226b:ad60 with SMTP id
 af79cd13be357-94f0e97912cmr907904885a.2.1797584854274; 
 Fri, 18 Dec 2026 01:07:34 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm25713115e9.3.2026.12.18.01.07.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 01:07:33 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Samuel Tardieu <sam@rfc1149.net>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/gpio/stm32l4x5_gpio: Keep external pin levels across reset
Date: Fri, 18 Dec 2026 10:07:32 +0100
Message-ID: <20261218090732.91321-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX3b3mum0Xvnq/
 E9V4gLmZCj3oRRmRwJpDpTwre1B0hteBYRTforkLAMSOC96pr1vrf7Gfc7yorGrKuF2q6f7l5bQ
 lrMrNh5t57Q1xrPCGqeiTmTxqRn5upQ=
X-Proofpoint-GUID: p2UwQVHH4EzTvQMeRFDQZuozuRy20noD
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24f7d7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=bl5qtmukoZmhcwP_mcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX31/QIhXVJlQY
 jxTPYtCNSth8atF0S/zUAQhcV5Qk+vq2vaQyO6QZeB4FX+laChmDfNfgxoCR8f14qO0mAgQkVKS
 ivth/cp6a8Dxb+sMe8Yqea6BEF5eN0z6O7kazFh5ciV+i7/XvPE0wMUsgCQ74dRkZ9xGHqWiKR4
 TomE9g5IUXmUHIDpZ2zoFChi+/8JPN/0aM8HThkF0EBkRp+LUY3u8kpMUhfmp3GgGyXbAGNChvX
 Ub2rpwlnO44Gu5v43kmxyBbCpV7N6ed6b6xCyLbTrNV2178KD0Fu2S7wEZUOhDHd3et/EzPl0DE
 fTgKzAqqb45ZxdPfJCEOhWgBc6sYCsHPZTnp6ZQ+I4Edf0vf411rpvmokCz/8icoYpY0jhTSqVH
 m1RjfxDM7VuvULcxebNPjUb+dTd8o1jczsn4A5B8yPcMi9fQBiDY9HKgXjTxBgXr7Nb+GWC6GLP
 GbxxHUpexviyPOoqOQA==
X-Proofpoint-ORIG-GUID: p2UwQVHH4EzTvQMeRFDQZuozuRy20noD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036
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

The pins are driven from outside: a reset of the GPIO
block does not disconnect them.

Fixes: 1cdcfb6e936c ("hw/gpio: Implement STM32L4x5 GPIO")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/gpio/stm32l4x5_gpio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/gpio/stm32l4x5_gpio.c b/hw/gpio/stm32l4x5_gpio.c
index e3e5bc46e77d..e0254ec79064 100644
--- a/hw/gpio/stm32l4x5_gpio.c
+++ b/hw/gpio/stm32l4x5_gpio.c
@@ -87,8 +87,6 @@ static void stm32l4x5_gpio_reset_hold(Object *obj, ResetType type)
     s->afrh = 0x00000000;
     s->ascr = 0x00000000;
 
-    s->disconnected_pins = 0xFFFF;
-    s->pins_connected_high = 0x0000;
     update_gpio_idr(s);
 }
 
@@ -424,6 +422,8 @@ static void stm32l4x5_gpio_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "GPIO: clk input must be connected");
         return;
     }
+    s->pins_connected_high = 0x0000;
+    s->disconnected_pins = 0xFFFF;
 }
 
 static const VMStateDescription vmstate_stm32l4x5_gpio = {
-- 
2.55.0


