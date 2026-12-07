Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8386E606A31C
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mHMpsZ3Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C5TGfcG+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagNw-00065D-QW; Mon, 07 Dec 2026 16:36:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagNs-00064e-Pu
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagNr-0002Dx-7X
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:32 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7LDlsJ696367
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 21:36:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 O6WYtu7z+XIxhyufi3DeMlL6waeHjgSe9F7+cs3d3hQ=; b=mHMpsZ3ZleUOFPZM
 xt3iWIGWTujIOVkPUesWK4aXXde9Dy0XWhcVPN6Sn+TgL82Zl9hnp86weBFAAeSF
 M3z4f0hVzcLM/DGDH/K5nNHHQHoFCcJF1ATU/JjEC1bxbM+nhys5EYGq9ZKxEMGl
 MAlY6vjmuTGOJ4ljbT47DzBfBCuQg1UVE1DuVBiwPLW9Isaj4lPIXq6u9U8soEO8
 xfYwWB0DUR0vCIK8YC9ivwj8Iaozr+MzpnPnNUu+K6KkhD4xquseAL88pbQhyQVY
 EK8BR/iepJbfcPRA44UhmMq3niaXP2XbyysJfExzcwpaKughc7HunenY0R9DOEk8
 5r+PZw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcr2by-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 21:36:29 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99e93ada888so194563241.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796679389; x=1797284189; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O6WYtu7z+XIxhyufi3DeMlL6waeHjgSe9F7+cs3d3hQ=;
 b=C5TGfcG+hlwH4L1J7EBAGv5t3M0op9vpe8aRym42myJh1Vrpvrx4x7fm7BNOXNOiR7
 34M2PaWg99SFOB9ICbJX1LjubiTzgeHHYgD9IFhTcsFEkCVJaeHb2bScER0mAmyuCwZW
 XIvfuSitDhjF5ujrmJR7mIyRqFqQ8ocMgbevzu5oiak+mzxAjJbrXUtLa/wBZF75HWV0
 D2Lc/2afF/bJ2x9dLjVmmetZJoS0Tj4Zwu9VRwXOGNOWRuxU7tVorujq8SB2ulYMgBfM
 ewknk9RTuKIsJ3yQVUQqpXi0pW/nJcCzGc+/FqrFn9YAvlcqtOBljfDs10Dw9xAQBmD1
 7xVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796679389; x=1797284189;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O6WYtu7z+XIxhyufi3DeMlL6waeHjgSe9F7+cs3d3hQ=;
 b=a0Bou8f6G/9MGgmTz5Aq/XEtMWFChhm6LqlTN1C/fKCQpcFi98eVGf3q607zC208ij
 49F2qWSuafXhezSnAd/6YCoM0NdApIUF63P8l1fOfepa1vXpAIll8z2vJibY64m4MPBh
 q/tHog5XjuGkqNNUBT0o4dJl5lCG8P4pUMjxCtwGPeIOk9u3d177gftu2asw1eBRq8II
 lJ9bOMSshKD+fSmJDpom9sT9zDeSHzsDtqyu792p3z0RArqDg/PLOk0cifNZQK4la934
 WsmGDuOpLZjG8J8tcN4gJ0LGuGNt/Ob5IwjmEy2ZLKZ3biTgx+paP62LiYObgyclvN0o
 SFUg==
X-Gm-Message-State: AB4q+uG/4JLj62zJMVXtzWyRlgC9O1pEwZSq1TumjdcjMeHuND+Tsdtm
 u9AwJfkeaadCbTZDVLene2+IiDw89NDuhAZIOhlzhZTi72HvhEQ7qHq3jbz/bK0n5Vm/Yr23Chv
 1Pizm3TUJa0BnpHg2MRy3tl5RwrBSeeLOfq7qjddIhoeP/9/XwDCemZYVmt2HmjnE6Qu3
X-Gm-Gg: AZFdTZeiqRbOC23eBoGodWSZ+uk5nUj18v0J13JUr1BxCJFhJOyTtw932OdoiCQfQSk
 XAlvi2+c6bAA+W81zJ/A550MjcRIN6jpx5/eCGIWtUVmi7cjgg2Su2BYC8cfvvtSf/CgpRRS8dG
 RRQzF4NiUqucLRkECbrXXDK4jyO3yfJG6dbqZAmJoxC6IK834k/klP6Fz9VVNFaagRpf24hTpeI
 961nUO/nYQ01XpQXGaNltVz7g1jy9DZrXdiVSKjLmvgkSeL7Kni6LzfJB5yJHVj10FTndBgFws8
 NyQDBFrFliw/uk0+qnPo4pW8xJWa9atn9HGJuF60YXo+uU/0CRLwhy0ytuh8wsH+S4azR0yY74v
 cA8gvJQDwXdwcy3NTBGDmSpoq/SIL+l3cXSPrV5kb5UNOPTw7yXTnM3kUl9INR3KmR2s2ZGtbgM
 3n9cXZxKuGb8MivQ==
X-Received: by 2002:a05:6102:914:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7db31787cb0mr506267137.7.1796679389012; 
 Mon, 07 Dec 2026 13:36:29 -0800 (PST)
X-Received: by 2002:a05:6102:914:b0:7b1:3ecd:3d8d with SMTP id
 ada2fe7eead31-7db31787cb0mr506249137.7.1796679388560; 
 Mon, 07 Dec 2026 13:36:28 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d2e8886eb1sm20874453f8f.1.2026.12.07.13.36.27
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 13:36:27 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH for-11.2 v2 1/2] net: Handle QIO_CHANNEL_ERR_BLOCK in
 net_stream_data_send()
Date: Mon,  7 Dec 2026 22:36:12 +0100
Message-ID: <20261207213619.22553-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207213619.22553-1-philmd@oss.qualcomm.com>
References: <20261207213619.22553-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1726dd cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=4L5L29jiBxwzJ_mCZA8A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: YycMcilHajkM9AhIiOt8G0CWANo7fDwL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX9rz/y78nKA2G
 koRUBfNudqRAkt+XK7JBfHIDeTsBusn4nAPVJCO80ShBLmPDrDMcOB5w5cUdbTQ8LrLaKZ4qh4m
 4091hw64yAlVU+CsjfqHuEheNPgGFIbC0QqfyW3R0J0y1UC2hz4ga+gLPhua8s7/sLEL7l6JCdx
 PrvdjHcVXAcW12kMzB8a8drKJn0mpcBKacmI3Hcs0d8PmTJG8ERCCbJFKWD6cBWuv2qDKh9aMTU
 aRDJryPZVL33cjmSDC7m9ftB/G6ZDAC1askeUZqBl+wmbklIVJeD+dFbfJHDTXY9a9uk4DINCC8
 gumG09piwiCWo6Giqxz7hHRRfXU27q/+zQnFoLTmuEA3wTX100P2O8iEMwi0TrotLZDTR7WzJG8
 MPeAjg0FQ83adGd9/Zb+aHsflJp4bOmWYFw2Ivwch59BJBWnXZ5aFv1hL2gv1sKk4kq/tYrqMSy
 Cbon1TijKepacpbaqZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX5ykulwJPrx50
 JbmpFkjoLgxB6Q9382esgP/hSoi6qGRScf//EqHuwTM0HVahRtHqj9OKql/mnRp5oFtZy9cw2BA
 8wz/PqOzBUxbCG45I4IhY9Eu+7FgiMc=
X-Proofpoint-GUID: YycMcilHajkM9AhIiOt8G0CWANo7fDwL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070076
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
---
 net/stream_data.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/stream_data.c b/net/stream_data.c
index 73b45da9fe30..e68c663623af 100644
--- a/net/stream_data.c
+++ b/net/stream_data.c
@@ -97,10 +97,11 @@ gboolean net_stream_data_send(QIOChannel *ioc, GIOCondition condition,
     const char *buf;
 
     size = qio_channel_read(d->ioc, buf1, sizeof(buf1), NULL);
+    if (size == QIO_CHANNEL_ERR_BLOCK) {
+        return G_SOURCE_CONTINUE;
+    }
     if (size < 0) {
-        if (errno != EWOULDBLOCK) {
-            goto eoc;
-        }
+        goto eoc;
     } else if (size == 0) {
         /* end of connection */
     eoc:
-- 
2.55.0


