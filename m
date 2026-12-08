Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7F4606A33C
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXdk3lfK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Am+XWfAg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxFG-0000QK-Dg; Tue, 08 Dec 2026 10:36:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxFD-0000P9-7W
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:36:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxFB-00058J-El
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:36:42 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Ek3WU1006030
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 15:36:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7357eTOvZxcPI5m2zCJPzWtlpQTcNe+7Q28CK+kGbyg=; b=VXdk3lfKadm8jM7a
 A8xuW7XJcVhwjNwi39UjO/d+LkQ+vYG3RdvbzRa6E41yPjqI2PyN7DMw3G1k9wOD
 YuE4F59cPrkLFic5G5GaZBoPubJwZoisW5vai1USfYak0pR4lDNTYi8zGMB6ScDx
 v85Yq+6xD0AKDMRvPaoUQ6MAZ2LD8ZGVAqp48WIaBJBHRPUXvHE+AEPQcRF0YYW4
 oQYLnxsuIZypdUI4ANM9sPkBSFIwfNcueVDfsSLbpTUQQL7Nj02irptVerg5iuga
 Y1ANWcKZ0+PE9pbMFdYVIdnBeZQ+AHAq+KH4/8nbOFsl6SeU1p4+pseAAKwuNV88
 4M3GiQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee891hhm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:36:40 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a759abf35so854441985a.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796744199; x=1797348999; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7357eTOvZxcPI5m2zCJPzWtlpQTcNe+7Q28CK+kGbyg=;
 b=Am+XWfAgA2DK6vidpDd9EuV839TWqkRpBDFXdXtlUMfU7U4qHt4CSZ7uT2B9EEEjE9
 BUxFwsV51M7zxZrvPMsxH9T4p4ISm8ag8C7MEIdykFsY9IR5zRX1b2EGSGgdHn29gKHK
 w/oGUhkwIsgbpqlCrMxQ5hb5goUzJX+UdDsUp1Vzusz8Cd9MDai8ZKrVPLTxwD6NUEFd
 3km5chL2v6YmkTTi6ugaIGbXpQc67GT+4UM+V/m27LbYqFXJOQL3pFDkLywOHvnLyhKT
 N7DidlSM4cPVrzI/ZH5OA/ixbKbTrNflDKccgyPbZsxW57KiwsLaCyVH1/jL//bi5PmX
 n/hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744199; x=1797348999;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7357eTOvZxcPI5m2zCJPzWtlpQTcNe+7Q28CK+kGbyg=;
 b=KRiFJZfzPR5EaNSWbcPG7wDDQIcLbUkjuEvD/PEip4AYQjlcdh6Hsapga19ymvU/Ci
 NXVwD97iUDJ/7JkhIGygJdd9YkopXjwsiDa0JbBl480oPzwCVLAtzFDC8ViKJJW8/SRD
 7dRfgFRKxQ8TcFOpB63LyUrah7atMElKvfQqG6rZBDRiGSXfiHstSFkAJ0ECR+bLoXDf
 XQj6ngvrTvYp/UzBQsB8FCo+b9f1tUjpkfNaIBBLf/WJw5KWWHo4YraBmTs7M0f1IW+H
 WNmghHZ8MEAnP5yLkmJUJTi0leRv2eRf6AVoKjqaSvTIwRXGqQ7raZl3shcvj3ZHEYME
 pITg==
X-Gm-Message-State: APuU4Z85Q8iwa435gD1FyHlTsiJTiJpf1jTVWUYTePdyq70Rv3fIPORE
 sX50QelKWmcYfR0EUm35opvcO3tDTs3yRiMOm60UskofNlshWl4HBrj7TiiJ2S69QyCLZ1revIY
 rezcqLkbQQu1hz8d9IH4iVn9VZKI05r4bfqCQ9+A1+/4xb6eAIWQs4PRQoENexc0UPouH
X-Gm-Gg: AZFdTZcvoLMN/an2kNWelEP4u9o0E9u5TcwyFOu2vvE2VyHUB/sC82npRxf7bAwSien
 rRvZp3DN9arWbxMRuetqKYNuVxKnMK49suCj85ErR2SmjcG9grqaDiEVS7zd/w31SaEYRXmB3VU
 7rVkvzNLnMV5qwtxh7EaAidOibCfm7jx+njR7sNxcljUPg9h69uec7gWHFOXHov3GWPd5ZUi/jD
 5554Vvt+dmRuXMUn93RnLFKWEObEDBRGDV2+9VGnqMNdXsty6ggLq/6jQ9rEg15Wv08rYxL8AOj
 IljA/S2ujpUHhlAgTgmulutqX9az4NnPsrWdkWxkip53T+VSSi0Xgd0l9YdSYvCvHDo2IKzAF/O
 HhiISSmzGxRpXjmNysdPVKPFm1m+P0Vu1V0cK2eAsy7Tut1FWmbGj7BlOU9ekQo/c2ZL9siAA9m
 fR6wZ86UWbMiClJw==
X-Received: by 2002:a05:620a:3190:b0:93c:2c15:e510 with SMTP id
 af79cd13be357-94a82dec593mr2129767985a.37.1796744199245; 
 Tue, 08 Dec 2026 07:36:39 -0800 (PST)
X-Received: by 2002:a05:620a:3190:b0:93c:2c15:e510 with SMTP id
 af79cd13be357-94a82dec593mr2129763785a.37.1796744198736; 
 Tue, 08 Dec 2026 07:36:38 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bc9b05sm91786155e9.7.2026.12.08.07.36.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 07:36:38 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-stable@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH for-11.2 v3 2/3] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Date: Tue,  8 Dec 2026 16:35:38 +0100
Message-ID: <20261208153541.89661-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208153541.89661-1-philmd@oss.qualcomm.com>
References: <20261208153541.89661-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: LzSN-mN-Xus201-yPKsHp3kWxhZIQife
X-Proofpoint-ORIG-GUID: LzSN-mN-Xus201-yPKsHp3kWxhZIQife
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXyGmTqjpgqvYc
 0XwZyC+GDSDdSmiPPh3bZbpKX7hKrv4Ym7E4j4P5lGWvw2sQqCHHF0j7aCnBo1ozQoVwZYdbdsC
 1KgiPDVmGSgWsDWba4epJUxIPHJaohIVa4pSASrJt//kP+Vw9PY94GizjpolueMdepqLV/06LNx
 FJqnDdcfwpeI4KY/tnllJkpvNRfuQsGtzbbhQHCHvcdwxyJaNLuOV0181SDKAZGEFR7RT5NPQ0e
 AVVSde6acJpHyeXmVSOaEkl1rRmWwXWy/H2eYUsOHRKEqX2twHa0C6c64iqDHWMPrCzr7CE3f+u
 3RdurwEJ4xunSfvSzg6hfb4lhvILwtP/j1UFK2QAhT2xS2NtwipDbl+HUUk1+Exyz9INeLsOB/g
 OBtxcTWvBmrCbvPILE2YV9nwswVXFEHpl+UBrtEOc9MrlombCQyVPDekMhdJuNClV2UELnZaEIu
 swsaYzOjIREZJfLHTww==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b182408 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=KKAkSRfTAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=NDoJRqu3gjU1YLAsrAgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfXy0yH6i7lCE+X
 /vByC7eRfdhEriM3qzKSv1fO9zGKSgxnnz9C9JgUhWy1vfvmy9WiYI5jwlMDpI0COwwhTpUuD6r
 w6dehHE6uBukVzBWkfE0shrDen4IO0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080055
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peter Maydell <peter.maydell@linaro.org>

In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
error, we continue in the function to call net_fill_rstate() with a
negative size.  Before commit e9e0a5854b6dc, this was harmless, as
the loop in net_fill_rstate() would not execute, so it did nothing
and returned.  However, in that commit we added an assertion that
when the loop has finished it has completed handling of all the data
and the size is now zero.  That assert will fire if we get
EWOULDBLOCK and pass a negative size into net_fill_rstate().

The code as it stands today has this flow of execution because
originally net_fill_rstate() was inline inside net_socket_send(), and
so it was perhaps a bit more obvious that it would do nothing for a
negative size value.  However, now it's out-of-line it's definitely
confusing to call it in the error case.  Return early instead.

This fixes a bug where using -netdev socket for real world workloads
tends to cause QEMU to hit this assertion. This bug has been present
in the code for a decade, but recent changes to io_uring code in QEMU
in the 10.2 timeframe seem to have made it more likely to occur.

Thanks to Alistair Bayley for tracking down the cause of this bug and
suggesting the fix, and to Travis Frisinger for providing a
standalone test that triggers the assertion.

Cc: qemu-stable@nongnu.org
Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in net_fill_rstate()")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
Suggested-by: Alistair Bayley <https://gitlab.com/abayley>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 net/socket.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/socket.c b/net/socket.c
index 1ad03fc9d455..eb0fc4e404b1 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -162,8 +162,10 @@ static void net_socket_send(void *opaque)
 
     size = recv(s->fd, buf1, sizeof(buf1), 0);
     if (size < 0) {
-        if (errno != EWOULDBLOCK)
+        if (errno != EWOULDBLOCK) {
             goto eoc;
+        }
+        return;
     } else if (size == 0) {
         /* end of connection */
     eoc:
-- 
2.55.0


