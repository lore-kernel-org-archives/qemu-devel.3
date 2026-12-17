Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6E6606A32D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XiTy78g3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aOhfPapL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKEn-0001xL-M0; Thu, 17 Dec 2026 17:46:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIRu-0002ES-Be
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:51:51 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIRr-0004SI-92
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 15:51:36 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJakbV1575263
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=/i85KzjkXHfwBHesSgNvBz
 du/hqmwj5ltbRlTf/EV78=; b=XiTy78g3pdl/p+QJ4PmpLUrjLfsh/dzgY2GOd0
 xgmjnmOc3GQiWXFayZw0FemO995anc5kyPsY2uO58UyFxjFloc/3G/osHdznZG9/
 AfOe59s5DXTM/1aZ8tAOanBq1FUJfkhMDHNQdrlwX3B6FF4S26HfaIFmhnF0P1M4
 1bMm5R4vQeM4UkXi1EO3meqTrCH3QTjWelR9ppO96EHFkDNgW4yequna003MsaqX
 pjeTCgdDJeunh3XO2B7Js7w9lqQoO2WCCRtiphkyx1sVdogY5k18WNfM0lL3/hXx
 juYSo65+b4VQwb5+AknGBJYjes0ccfylSjiunIs3QTYpEU6g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm31107k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:51:30 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd7791eb0bso110183137.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 12:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797540689; x=1798145489; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/i85KzjkXHfwBHesSgNvBzdu/hqmwj5ltbRlTf/EV78=;
 b=aOhfPapLF5aLV+qZ0lHjP1/GoXgYxzu+TuzAi3763pLZNIZA4wzS+QoLTooKEpabcW
 orWRBtG8iv37plr+dOa5O/hQVwkqDUH9kaXJSQrHpUHFr2pw1N1wJfW3WWxEgyZ67EOI
 eKR+nZ9zHYlOpjzjgYpnQHBEf1bgLsuVj2a2UISEl0h2/Ocapv7X4TEp//ZgqPfR8E0g
 X2mnJqSntBKPlxB0SIIPxtzGD+YUdqnnuBxmLQga2uEWxPmuRtQLAnbHwmKFDzP144a9
 hq31TonbmbOF5B2xqi+Ml9w9pl+e3TA0HOzMapZdmRyTedO6hAmVt1qcjAm5iZV+X1c0
 AziQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797540689; x=1798145489;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/i85KzjkXHfwBHesSgNvBzdu/hqmwj5ltbRlTf/EV78=;
 b=N7k+n5NHhWP/P1uam+n5ijc7n5GlAuI8n/UwtYqvkbw3bWTrJrRNhEIOJSvyKJLfHP
 mWAujvyhnk1kDj307vFYTDrTTrUaMiCnwpUava/nUF3/bF/HYJHDYv+EZ6DTq/fTm7UJ
 BQOgqsCQlG4xAWH49yl4LIfhJz5YGjzihNhvauFIedjKMK9Qn5LANFObex9dVYe6dO+X
 N1K3ZFlbBxMivmb/+3w27290rH3+aOh5ndfvphRFFXjuMcjJxRRl0TLbzR7Cp2feP4Q8
 X7s5ZLPbjJQfTZTh3YRVWUWZwujFbsZE1UjxzY0zjnIHphKxr3fPYk2+YSrrT8semdme
 Xw1w==
X-Gm-Message-State: AB4q+uF6km4IdYggfyuPcuPsvGVjMSGDuFq8af/ZFc1Z/8aSbBfrMMrp
 J1/qui54Q8fSny95Dpe3q4FSPNW+JBKA9vx/XXqjLZFA51PzvAu7Y91B+QkCDLUXW6xIDBxCDGj
 MZHupQ3s4ybD6JeNJJXd7FkFdiDGqdoS1mfEVNSWMm5wvNJ4I0onyRjIEX3KJSNh5PehF
X-Gm-Gg: AZFdTZey2MpbmGVHLHcvUGXGFtJWMFHNP12nlsSzA7ncB5N6AaeMGQ8YXvggKwiCfPo
 Vf34Q85hzYKC0CVy756FxGZUd5tOFTejKgRXiK1QlCZKd2iVA9ZZ89rsiFj+IFYG/RkvAf8mF4J
 /bBT7r/TEV+cKXVDp065CkLhXhGMGhrsg4ol81i4DDLURT45xN46bylOulXKQGN+TidxAw1uy2e
 h07DbBKIhaW//4S9UNkhM2W+axKexifCV2BRXxPdVG8O3lXR+MhZoa22ybqCj+5Y+Is0UQqZ0C5
 M9WxnN/Jr91O1/N9oYjIH0Q5UQfhh4VbGj46DtEbQ5AP0nQWFT/RoCQ2Y/3/oPjq7LElHiIgrH7
 tkIEcwvi0+gNJrIGplCuc9QesiQYoPi/CApM2kVLw427j4w5rnm9+Q6S+7Rq7DDrefS/iRbE6rq
 4OFKWyePDuoeyA3qDcQpA/YCoN
X-Received: by 2002:a05:6102:1490:b0:7db:c2bf:368d with SMTP id
 ada2fe7eead31-7dd6c1b12b7mr1307065137.6.1797540689498; 
 Thu, 17 Dec 2026 12:51:29 -0800 (PST)
X-Received: by 2002:a05:6102:1490:b0:7db:c2bf:368d with SMTP id
 ada2fe7eead31-7dd6c1b12b7mr1307061137.6.1797540688969; 
 Thu, 17 Dec 2026 12:51:28 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6f9bsm14247817f8f.54.2026.12.17.12.51.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 12:51:28 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>,
 Peter Maydell <peter.maydell@linaro.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/misc/xlnx-versal-crl: Report both RPU cores in
 decode_periph_rst()
Date: Thu, 17 Dec 2026 21:51:26 +0100
Message-ID: <20261217205126.67964-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MyBTYWx0ZWRfX8maeHFhAFco3
 q/hVznLZ0DOhsrpAznbxxIHshu3aBHK/Veo2eBhl1KROJDuWxdjrmnlXlwAEphdDjVRf/ECzE4S
 ZsK6zDdVtIzgOOEH745a4FOOXUPZc38=
X-Proofpoint-GUID: IKy_MlRbjvfsYRY06PTImzJAgGBKroCy
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b244b52 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=e74c4vBjFIu9C4QTP8kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MyBTYWx0ZWRfX5SQvc2I3yevV
 rH/QgZAfy4qSVJJs9ra4AVtQ6yl86J/RFbRSGP9kRH/Mf4LmLbR+rkjGn3eMtf2ir+BS9weJds4
 yuXMunpfG7PY+MKOxbC/bipmgczGjGIJ5qzQDqHiSMFOfUem12yHsIuJXbx+DpNPSTtNcK7+keA
 Dnf/59V08og8DHWfCyt4QtForNmxsEgkJeFnByx96HUpImO+3e0bY+VGsdg6HoBt8WVDUX1eVlt
 +H8BCdK1ryX4YiGPgtBK1qNsyGk0mY40+ExwwoDQM2lfOG8ozHnvIP5MDwo6PLiE5HyCHlmqgeC
 9TBNuSOPNM3HOYNrDrbZUoFhdQPYXFeGtFP8Ge+kqZ4Q0zLo52M4AfWZ7MMcVVnbeTwC4fEj6Sz
 cBJd9qK0101ue6yokF3FAp3RXAxPaI1ZZt12QMlSJ1jXe7VMW9Zf7Lo1Q+S6A2BGeqYCfavGlLu
 w5RKqjwUQWXC9A1WO7Q==
X-Proofpoint-ORIG-GUID: IKy_MlRbjvfsYRY06PTImzJAgGBKroCy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170083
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

The decoders return two RPU entries for RST_CPU_R5 and the
versal2 RST_RPU_x registers, but left *count at 1. Set it
to match the returned slice, and make crl_rst_cpu_prew()
loop over it instead of a hardcoded 2.

Fixes: ff789d1556af ("hw/misc/xlnx-versal-crl: refactor device reset logic")
Fixes: 00580a9d7151 ("hw/misc/xlnx-versal-crl: add the versal2 version")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/xlnx-versal-crl.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/misc/xlnx-versal-crl.c b/hw/misc/xlnx-versal-crl.c
index 1379974f81ea..af6bf912ad48 100644
--- a/hw/misc/xlnx-versal-crl.c
+++ b/hw/misc/xlnx-versal-crl.c
@@ -65,6 +65,7 @@ static DeviceState **versal_decode_periph_rst(XlnxVersalCRLBase *s,
 
     switch (addr) {
     case A_RST_CPU_R5:
+        *count = ARRAY_SIZE(xvc->cfg.rpu);
         return xvc->cfg.rpu;
 
     case A_RST_ADMA:
@@ -101,6 +102,7 @@ static DeviceState **versal2_decode_periph_rst(XlnxVersalCRLBase *s,
     case A_VERSAL2_RST_RPU_A ... A_VERSAL2_RST_RPU_E:
         idx = (addr - A_VERSAL2_RST_RPU_A) / sizeof(uint32_t);
         idx *= 2; /* two RPUs per RST_RPU_x registers */
+        *count = 2;
         return xvc->cfg.rpu + idx;
 
     case A_VERSAL2_RST_ADMA:
@@ -143,7 +145,7 @@ static uint64_t crl_rst_cpu_prew(RegisterInfo *reg, uint64_t val64)
 
     dev = xvcbc->decode_periph_rst(s, reg->access->addr, &count);
 
-    for (i = 0; i < 2; i++) {
+    for (i = 0; i < count; i++) {
         bool prev, new;
         uint64_t aff;
 
-- 
2.55.0


