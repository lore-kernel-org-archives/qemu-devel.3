Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1E6606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h20Q4mrL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DG2A8gJM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxEa-0000Dp-Gs; Tue, 08 Dec 2026 10:36:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxET-0000CF-5J
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:35:58 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxER-00017U-Ee
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:35:56 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjsIx1972226
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 15:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9qXXtbxZO/873O7cs5+etEKuO/8hlNz+gXQmGmrmAHA=; b=h20Q4mrLbqIDAKcU
 YJMRaIR0IqO8217PgqhwUfC/sggNAsJ8x1+PpL4aXcK4+7HxP9osmJ/4twt+7IqL
 I3YUrOqcxjkDMjIQ8UvObVxrUwoewQoJJTVrP4sFCjAZCPSazNLwc1Lzm+FgIY5X
 FdhdmFBe8thmu9M3EZXdV1CfDYIMkKXe8qorVOX7vvzGbQFvpSaTsfE6BNb2X4d/
 HTs5FLLQM5Va7dzvG+BpHYWAvlKkv2kYxvXbPKoR02tt7MXWWoi+elgZODtDlN7h
 O6BOp61d0zncGodFExRd/+A7Ef5NarBN0AZcs2nfEasY6j6UQbPdIITZ11fU7mBb
 weYilA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fkhnw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:35:52 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9308eafb465so1075469385a.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796744151; x=1797348951; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9qXXtbxZO/873O7cs5+etEKuO/8hlNz+gXQmGmrmAHA=;
 b=DG2A8gJM9Jq7ufAt2owgMfSUQdJ/QWmL38fJ5abQfWYgTm7OEbfZC9foFpGRGtEdH9
 qDiADY06btKi3gUkX6q9m5r6wE/aUkjGkwLxZI+9pi2l1MJqN/xmAg85u/OER15Rc2S+
 v696F6CRYRgbv/i2pC7YdnP50Tw8jofpvTvQlPvAb+vbyIdy+EykuMhFTlUp9OfYKx5q
 9jFH3/rNAHQO3GoyvGG8pX1sfA+Dmarwj1GzabGw/HcLjUrV/eJo6H2Itr7nOoITUgAA
 o8tqskEDHxe80/YCCBQGo5o89VeAQW5xbU6Q1Ii46AINWqlZ1KppfTDb6p123EFmspjm
 f1cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744151; x=1797348951;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9qXXtbxZO/873O7cs5+etEKuO/8hlNz+gXQmGmrmAHA=;
 b=h8c/A4EpYs68TdWJ0AIG0fh5mHf8E8EwsuH1Hdprl6OKOOwWozbYvTaTpuAJUwwYj+
 Uxje99zxc/UsZLlJ5EszlbFHH9x8VIKYtWTJvR/or05YrOUX2g4+J2vppWJYNpdhejC0
 ZlUIPPJk4bsBxy63brdhHUCMwXILueZgwm5gsU0VHbyvyWCN13X4saxuxzMKQ+xMkse0
 C+IKb1xWsBpIaWXmr4IjvdaUgnomSadQ8a7EaKjCZ6aI4vsicynqsc4YeEV22+aExPL/
 Yno/3vid1XOO/cuvcfWhxHJniFIA9uoIQKufUkcRS1w6620tKHwO/I9VcqlbEcKSqgFc
 28ag==
X-Gm-Message-State: APuU4Z/MZxRQM8iQ14ASHiPECgv/Ez6vfLeTmM2Nq9PUkolGoNToFben
 zNB+9x/wgx/j3PUl2+/asKt2TxSJYER+IENZkxe6utY42m585wQJ2NrPYX4jFkfJ51Cy7W8GzRm
 7cC0zoseXP0woPdDZ/Os/Dx/nHrr+q2qfKrpvs/ofqq7PpEzNEAG08lYHa8F2titssb1m
X-Gm-Gg: AZFdTZeZ8qBpGTfw+sye+gV3pqXOaCJB1BEbyWeKDo47tNuCjWT49P/eV3sb6bEjabI
 YU8hJ8ZFqqRoeEEYXbSsU7Isyt/m2fkND21WXvuoUfeVIn/+NeuAJPfkywHEx3go1SLo0iszl5R
 rJPKfBfuzuzRMLpPsg9UsFGcxZdQtUy1dMpT0O7ChnX8GqcZnKj30Q6EHVMxFNk1ofRxzi9s49b
 Eeq+7XhXxRUH/P60j1hgKfT/GKmUslcDYDCLmVSG56CShE8d2yck52JnOIKF2aGPI9QBP8C0Q6Z
 MZ7gYDVhaClaNZ6wEao0I3SDXIZ787byO5kUhERU+pAxANzAB+yKxESaF43/hxVbZnxNko9NThC
 1I+dfcX9PyZvTZAH3cC94iQOdmmPBYnRaHrraK5qLG1zFsV9ENbiT2ZuTlQnRz/AA5nepa96nY7
 tTDnbarX6E1764ZQ==
X-Received: by 2002:a05:620a:454c:b0:947:8230:5328 with SMTP id
 af79cd13be357-94a8280441cmr2134609885a.34.1796744151573; 
 Tue, 08 Dec 2026 07:35:51 -0800 (PST)
X-Received: by 2002:a05:620a:454c:b0:947:8230:5328 with SMTP id
 af79cd13be357-94a8280441cmr2134606885a.34.1796744151085; 
 Tue, 08 Dec 2026 07:35:51 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06b5021bsm72762325e9.0.2026.12.08.07.35.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 07:35:50 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org
Subject: [PATCH for-11.2 v3 1/3] net: Handle QIO_CHANNEL_ERR_BLOCK in
 net_stream_data_send()
Date: Tue,  8 Dec 2026 16:35:37 +0100
Message-ID: <20261208153541.89661-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208153541.89661-1-philmd@oss.qualcomm.com>
References: <20261208153541.89661-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: JAnKS2cH69pYHFUE7M0Z4EVjr_BCB_3F
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1823d8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Dz0IfDPpiGIRy-gcNckA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX/pEu9I6nVezS
 9Ayn1eFtWGdxdoHb1ZDwr1X/YURxL3OOF5TXr+4O1gNivEvYg3z+bP+NFcLDmrUY3oEd34G+HiM
 o0TfRDi5DnpcFoa3gs41f4kAkaw3uB8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX9Cf0WUdChlmL
 G0Z16KEbImjGiUw1SweWvlcmnqzm5fFVQ/JrzzOOVSDSduiznjVP6lB/p0Z+aJDdR7TI+DzaTri
 Rp+pY4TkajQCMgyIhnKfGWdUwOqK8ma5z/01KsBqpNUmMsK5a4FJZvBwb93WmsakcxG9WvXqATI
 8eUsd4xk38vDcT5Nk+Y05u1tEaPsQmOltPl8056c7hCQqQ6Nhj8K9QgjKHK7VUWnp8BqqWe+Vmy
 UHqZ4tCFdj8u+F1430jcdA+1T2VlKT7QXTLAAJxD7DYmSORLU7bIMsEm8jQbkA7IF+Mc0T+n2Kn
 zG/BQ/kT6RMkh5vaJ5DjpejpRPzN5IkYRtAnlTvjRvjcMsPfik7NX94oJlUzypfSUb+vFVknA3q
 TyCu5rIRPlU4cT6ZmYCt4SRh4ubtrUbeoL77Yi91Mx7Bz9q5Q6346svOrfrjuzbSRb44CN2vinP
 hBNkWXkNsuN4xesTTTA==
X-Proofpoint-ORIG-GUID: JAnKS2cH69pYHFUE7M0Z4EVjr_BCB_3F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080055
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


