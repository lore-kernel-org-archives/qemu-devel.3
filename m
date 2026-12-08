Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8009606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i18aTM8O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EVRLyIN/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb03y-0001ak-Ut; Tue, 08 Dec 2026 13:37:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03m-0001Ol-2a
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:37:07 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb03k-0000U2-35
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:37:05 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I79xs3401089
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:37:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Hc0rRzaUjW8RogQ6erdZsTJsv9edsJ6jRYFeQpZ0tWY=; b=i18aTM8OA19eqaYo
 zGZw/mhweq0q306PuzCj+4cxyV9f3iMmCZ12zM9OUoLROpW7zvjAlJHI0xy4e9Lb
 TbJqpIdxceb2N+7yTWo5vOLvCA1DeTtHFxSmbjmn5R1cKOYXIXbOBxnod+mOyEoK
 l7h3bA0SFU5WBnShdvs+J7vmlOxs0lVh1nD1VvAWn7Pf6ICYIJQSjwqXLpC7hRhm
 3hS4+bAJ+dS9ITYSJ3mc40mfRlWujSGRnvGlUFIndJ91v7O5eq63vrsvoItNdTR6
 PoVUl2llK2DnlEcQezWZenJqkcjBJoX/dO6LHlFLDjd1TFTx66LeiVXBp6nm5nEo
 W2/yPw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4jc6h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:37:02 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7d27e34c97dso20718137.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796755021; x=1797359821; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hc0rRzaUjW8RogQ6erdZsTJsv9edsJ6jRYFeQpZ0tWY=;
 b=EVRLyIN/Beo7O/vIIjf8hbLaV/rR7hBjoyVMiGxQt6AWfrvmL6NqtfoFAG6JQWHLhI
 PA3YDuHj/BlDUWpfp/Z6w5RtDUg+WuRTfJpo3fITi23v841xgHWbbEhrCpWtuVDKbb3x
 paP2M9t+Ht0CGqHlP8KN0XbeYIe+ARHjKOs+/Nue4sjYhNwQ7BQc6K9WQOzIJL0avE6x
 bxFvP6VsolQNSabiFv1rRwTMeR0KGFpuG5XYn5Q3PfbFsXI7ZsDvFqBAJ4KYvJbQQ9zt
 I1UxBDWMnuF/HSAKJBzL+W0oa9fwiX/WXbwKafRAcmj5b828TulDW1471b2HKP2b5ebc
 9b4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755021; x=1797359821;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Hc0rRzaUjW8RogQ6erdZsTJsv9edsJ6jRYFeQpZ0tWY=;
 b=qqxirKZ+NMvaTaKkhZ5Q7Wbp9eKrIoxJubqZyZNBD+9bXDNGqNkDARf/GeTThBMs8E
 N5rCzlXvFGANMjjraOPe1fvWuy8nqiNpkcq5tLZGzV3s1UXsNr8iuhkhf/yWtGsRYBVz
 9++Ast38mfHbpYJbZ3lP+yif+3/HHS74Mn24OeWGIeI472POCZVPmZGdIxI2zBr3t8yC
 LAiuFeScx2fsuMUE6KOPt4jEvf9nTE3Trv9IHuvPG0V6VKElhdUmxc6Oj5O8SU8D57ZU
 Akl9SIOBfA8biJImFWFctYMq24Xn47SOH6FlUnpEtx00fdGVRAziOfTmdOiY4sYwaemN
 EJOA==
X-Gm-Message-State: AB4q+uFLYIOzPJG7seaxpJt3kGaRk+FI0fj4qdtTManETfsc+La9bEHB
 i/3urrgNKbzrnAEH80P+jTA42pkX/mVU7ol0MUoGMyq45uWD+fgaXASSycXiPpcpZbeM3c7Ci86
 0Hil1L/sXG0VydKKnXOYr4Per6b9qCg7MpC5KoLZZ2DMtRmS5auhu45fdQi82y2YWKsKI
X-Gm-Gg: AZFdTZeP7EA6emA9ysaa4thffU8lg3EIoScZrFlrZmbZHlxlgOGuHNqGOpXuQvtnWB7
 ijwQ4ZUviWopXCfH745vdj6EfIUj0t4nRezQY+Cf4zh/6xjnd3PC3Uc2LaM2kemWsjOYl8zEJYk
 yZVsn8H7lH4mp3ZWmF0vekDlTU/HQFVB6NiWJGo1qGLty8MPsC7hIn8su6vpIYdzLrQxGtiY3jc
 D/v9CyIpcO1mzMNya9x7J5VFsA1TG2Z0IYVQh54RnQ1wOwNN/nDSTNvBSOhpZX1DfcG4wXR/XL+
 nRC5cEM+LhoBrX96ogbLyvy+rFKG4T4rphFJsYO0iRK2JRRbCZxfhfz1FldINZoWzeRILOGeqJ+
 R2NkPMtfJrRTs58RXdwEWJ2jEHo3pBIrL8w+EbAT4J0NFFYqrCvHL4mpURMWKXULB8tRLEtrtWF
 8VBJegLqkosJNE1w==
X-Received: by 2002:a05:6102:5241:b0:7db:21f1:67bd with SMTP id
 ada2fe7eead31-7db48fc1cf6mr10313137.36.1796755021385; 
 Tue, 08 Dec 2026 10:37:01 -0800 (PST)
X-Received: by 2002:a05:6102:5241:b0:7db:21f1:67bd with SMTP id
 ada2fe7eead31-7db48fc1cf6mr10303137.36.1796755020909; 
 Tue, 08 Dec 2026 10:37:00 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5a54sm752230f8f.11.2026.12.08.10.37.00
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 10:37:00 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 8/9] net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()
Date: Tue,  8 Dec 2026 19:36:02 +0100
Message-ID: <20261208183603.93556-9-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208183603.93556-1-philmd@oss.qualcomm.com>
References: <20261208183603.93556-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX6u5z69xD+d9O
 zYai9jAnxR/Ixt8dr25nJpciy4PiIqmF5qjZEPTbtcax7N1mLHZA6ZVTq2yvQtt3qZXUIDeH00G
 COS1+ZvRc+30DkAab0g/NY0wQ9qosuY=
X-Proofpoint-ORIG-GUID: N79RwRNbp8K_rDsGKlhoh6-q80qQKeH1
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b184e4e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Oz4jNdGFPLS9ddvAwioA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: N79RwRNbp8K_rDsGKlhoh6-q80qQKeH1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX+a0JOVBfAHAa
 /QelD8dMEfJhArNWJjkCX9RDlfbzlc5klD9fiOrwQVKY6Dz2mvBO8eKWXLAdKbaFpxOnBJ0PXAN
 ah0ts7Ptybe0FJty5CNlhGBGrKE160N6fG5stXdxw7rnqGI6UW3/2sYR/mfiEYVN5naGu/NiOcC
 8iz8p/KHApFkbroslaT6FSC/z2WwKEZw/0fi3xOgGyScaa5YZ1jAsSkki3sGsgsdEJ5oc/+Gz4R
 vEbQOynGcQsH1dTvreLAGDVo6P33/KJABUEqLte4KVk1jyF/wEaeiToldOOTkavKda7m3bEOc58
 t0MOI3cLBOI1IS5g6Kp0f4gFjZGV1KWhvGtTFVUA6p+AImf7KmCiJSQrOZar6cfepPbGG06iTnQ
 KoCwGlQpHLLei9eBR5+0kRQpiTgkvOmYyLRfJQV+VQXQWIIQJInimcNSmCEHb3PyXGf7qbDVQjR
 t7iIZy6negX3JSj/meA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067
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

Commit 1f9c890fa3b6 ("net: stream: move to QIO to enable additional
parameters") changed a recv() call to qio_channel_read(), but kept
the errno test.
A would-block read is reported as QIO_CHANNEL_ERR_BLOCK, not -1 with
EWOULDBLOCK, so it fell through to net_fill_rstate() with a negative
size and hit its assertion. Check the QIO result instead and return
G_SOURCE_CONTINUE.

Cc: qemu-stable@nongnu.org
Fixes: 1f9c890fa3b6 ("net: stream: move to QIO to enable additional parameters")
Reported-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Message-ID: <20261208153541.89661-2-philmd@oss.qualcomm.com>
---
 net/stream_data.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/net/stream_data.c b/net/stream_data.c
index 73b45da9fe30..f376d6a1847e 100644
--- a/net/stream_data.c
+++ b/net/stream_data.c
@@ -97,11 +97,9 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOCondition condition,
     const char *buf;
 
     size = qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
-    if (size < 0) {
-        if (errno != EWOULDBLOCK) {
-            goto eoc;
-        }
-    } else if (size == 0) {
+    if (size == QIO_CHANNEL_ERR_BLOCK) {
+        return G_SOURCE_CONTINUE;
+    } else if (size <= 0) {
         /* end of connection */
     eoc:
         d->ioc_read_tag = 0;
-- 
2.55.0


