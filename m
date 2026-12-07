Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D30606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fhjn4DgV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eiLKemRD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagO9-00066v-Pu; Mon, 07 Dec 2026 16:36:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagO5-00066M-VQ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagO0-0002Fa-Kh
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:36:43 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7LE3rG1516160
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 21:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OVfgVlPqXXpy4vhoL0uCjkooIbV/RpatOEBkJeO9Zb4=; b=Fhjn4DgVltEoPj1G
 /b7oc7AJkCjU/FgDJWdyzVfbucs5zvIJ8ryJhB8XT8KNVMsduRqv0rtGwjkUyd+K
 Q2BItFR3SIX9S8aXHQ/6rYePE9XrUmXxBUDTZRq5l9ZpQZYWYR9yDSdt7ut/UeVT
 +iJo7UFdvfmQkeYyG1PSgm3nqYFfsIH0LfY0dxR3+Pmba9KL6AGv/azaf9hVyRQP
 Plz3RTg9dW/7mguaQvkQDgQmerrJ8eVcino65sL4SXSVM8L/VTpxHxSPH2WpimlQ
 amAI8C33B+OTL8dNF0OolKcbVDUfjcLr/Uus7oVR07x6AJRkEJ3P7xuoz05T3tpc
 T3tSrg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm8256-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 21:36:38 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7cc4149b885so2935337137.2
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796679398; x=1797284198; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OVfgVlPqXXpy4vhoL0uCjkooIbV/RpatOEBkJeO9Zb4=;
 b=eiLKemRDV+bO2dfPFug53bH+0517HDxVVCoum4JCMY7J0BeezyUwBFdaXrWNaFm2qD
 VMWJJvtxNfBfTxQgVGQC58a3gaKdMU4nc40Lf5UEHb7AW7TdSpZ0AutGsSedg47RRt8n
 csLtBOnQGXZdyZ6UYp/tVxq4BTNvi1KxCgPHkRLh1e/jsMT3CNeec0xRIusZt4tesKSe
 hdZGux/zJqns7t+O8clbzlSCGRbZqSmICw689ppf0DVYTujbrXz5r683Hlv6WRda2OZY
 /Mi65yR7Y3TxpNuA6+AWGGUN01XkkSdoXJ7m1xjhaQYUDBEoOKIwrXbhh0SgkOEFU5Fx
 ebZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796679398; x=1797284198;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OVfgVlPqXXpy4vhoL0uCjkooIbV/RpatOEBkJeO9Zb4=;
 b=IWQ9caJT6EzW/2KY/sVWs6aur9lyWxg+yzptBxj0aLVZjuO5ENd3JGNMp7b93cDZDw
 b+Ok5vmSp2xn6ckNt6Q8g+pkkoWQSTG06KlpCKnB5CBa3pW7LhbAcQWMfneaYTdDrEl3
 Z2seKIXfW49buISjA58WxJrJL5ozmrMjHqSCjCCIbMQnltPL9w6znCg9b3P8yJEGKpT0
 4p1A6hDwYfZ4brTfaHwi4DMa/97QWqHvx76FEJV1f8QsWZj4riMFFG7ywbt11yupuKyJ
 X7uXMsBOjB43MTeBDJmp9UXeknvid67kplfdFQLBFU+daTAu1cD/yFtAOdLE1Bf3yYNO
 ZOlw==
X-Gm-Message-State: AB4q+uHrgNjHZk+5ZNogfiVCvPkYmsqZSakd9aYv6ZWgQK2RV0u7Am3x
 Qu29cqkjIxST1Uhuflu9t3yCIWm20+LAT0oOy0z+cv7Wk8LmFaZ4zOJzmKG71p5xKzh6lR8wpNH
 kzVoU6UW8+ATQ1HjiNPfXARL6fuQQbML/RwraRJw0XYg/QsmPhfhQXp/yrs90RSWxWFSC
X-Gm-Gg: AZFdTZfzGoscLOyxQ5RlKUCObBNlnua9+Rp0rAew8Tjo+Wr9mvSQUOGU5mICG9mutr1
 Ar0Rxt2l/5OsjW1n2ti8bQZAuZ7knxXC0w8ZwjYlMvJkaW4579kFyCsiSZcfcKKvUZNE/bQlHDd
 kSCbhcgvFNAWObptdwlJVd2BGsuDCjDM65+kHzetn4hJD7vG24ij6VNqhvntFgyFccUsXfKd3Wb
 hIrmjblaVIsmtxAEcwJhprzQC7X8hQXJoKokntha+Rls9eUsikktRBoHuJDgeNN1ZdOQ4u1kBd8
 QFeZrMSChrkfeOu7ilMHWrkjuVAAvmPY6lzbrBxRXdW9aEt7sN0GQyRBDXfU7dzu+4dmciRX/Ne
 MD26O3hI23VJ+lZOSz20EszN2qPm/P/RnNhxN13JPl115WDIBpe8iw/Pj/hDHmjwnPj/btSTIGM
 0Mgt3huRZ0c7Pvow==
X-Received: by 2002:a05:6102:390d:b0:7db:1d04:1bd5 with SMTP id
 ada2fe7eead31-7db1d041fc0mr4086786137.19.1796679397723; 
 Mon, 07 Dec 2026 13:36:37 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:1d04:1bd5 with SMTP id
 ada2fe7eead31-7db1d041fc0mr4086769137.19.1796679397285; 
 Mon, 07 Dec 2026 13:36:37 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435d9e6sm25307503f8f.48.2026.12.07.13.36.36
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 13:36:36 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-stable@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH for-11.2 v2 2/2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Date: Mon,  7 Dec 2026 22:36:13 +0100
Message-ID: <20261207213619.22553-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207213619.22553-1-philmd@oss.qualcomm.com>
References: <20261207213619.22553-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b1726e6 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=p0WdMEafAAAA:8 a=KKAkSRfTAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=NDoJRqu3gjU1YLAsrAgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=cvBusfyB2V15izCimMoJ:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX/FZfVyDbMy5M
 ESPWisECYcSRvWSPh+B7v31HqDEmPtDRCk6AWpXoLW/Z0Xrp7K/627jjZXcH9Z0Avf0myxelZWc
 iCwRkhfnfmxUup/QFvXRd9SVRYcgfBA=
X-Proofpoint-GUID: 1cHD-oLn3WtOxzCBDNRmIVbZTy-QxVmQ
X-Proofpoint-ORIG-GUID: 1cHD-oLn3WtOxzCBDNRmIVbZTy-QxVmQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX/AgqC9MkVKK9
 ZZOMj2JwbYDD7v4/Lo2H8H0ZFlXaxj/grGTQ8TV2nsiyBEjEotuR443DJSGQ89SO/thXYr51HHK
 IVOLJw3OcExIowxGuSXTfkXwkFDOx1ApxUr1+BNB7n6Y+7PhHiN/UasJZ0lphA5sQArH2RAl4mV
 W7jafBw1HAIotDbpwLmNWV29uuzthZYVmgba0eQXCKj6qEWWh5Z3djpujwdnZ0gObosxp2vLGCa
 i664QQED0hmz2CpawAqGU1sVAGcWphBJlgNTmVLSI/vMkNZ2CfsOX2AUHuXA+nIAiZtWxFLo6G8
 kscm3KvJMi7udQPqhRIsaIl3YMfCHe+aXJP3PGdV71VsKNkUe1qihpU6uHkNJvhNKlZ3d4NLf67
 14E8BVIp1SiQF1nMiuu2sl5dqSiHfw40u4elLhuL7o6H6FHOMY5EQN3a5bUKW8TlityWa4GCYyy
 KOvhQvdchmdznaJXV1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070076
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
v2: Due to previous patch, dropped:
'''The same problem also exists in net_stream_data_send(), though this
   one hasn't been observed to cause problems in the wild.'''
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


