Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6CC606A336
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TCpk3mPE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4slPGvR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaxEP-0000Bg-2o; Tue, 08 Dec 2026 10:35:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxEM-0000BV-DJ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:35:50 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaxEK-0000fI-1b
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 10:35:50 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EjrXJ1972193
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 15:35:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=HicPXQQjsynWpu3JLKQZlc
 sMqueKwt2qxUMkeOgqh40=; b=TCpk3mPEx1fXwSdVWDCe76H8mPCWRhUsSe8zyy
 GBd7szhd4eF7VaCpY5+tpK9WrGmqKuNIvTMb4OVBzdI+9IFKpJAWmlIaNzdZzHMs
 jjjtbxxa87ekWrrFoGTayatrMbJjZo8Z3br25xLGXCkfa0om57oW6z1CEbLfXKHJ
 pAPDJ/xnUha+SEDHdcVl8TWvlcHGnhnnJAtbpTr7K2odjQhGA7YjVPihJ6HlG4//
 fA3OaHZ/1JnhveNEgk4JOImZV9VoKKO8CxYPpH2fTqKOGW6haX0E+NfsjJS6rA8v
 vLRd3CWgMqqEd17B1zlZznUYCL5Y70o0wKI9zl/U9gC/fg2A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fkhnm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 15:35:45 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9907de400a6so671339241.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796744145; x=1797348945; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HicPXQQjsynWpu3JLKQZlcsMqueKwt2qxUMkeOgqh40=;
 b=W4slPGvRl1tabvMWbPpRKF2y8hocD1giEFJpwLrYl65+5Twr17vj7B9Japewdb02XG
 r970U6bsd9bd2NI55USC9rFczzkvBHj1NlWwGrOUw4fAvKX+/bglvzT1+8/jKPhwmAlW
 MKg7KP6J9OPIYAcMN9Laf2AkUFwKVDUIWsYXlAfLjy/Lj9tqyl6JVy+cTyitYWbk8Bxb
 UnK+yz/WX2K7MplPVLGQ9aeCEQN6aTENMf4iwHdlZU+r5tEp2LVmu9vcM2t095CDzQ02
 m7q/UIOtQoapkgPGHDPCXT/TVYxQ60FjEAGnq2w/cLwSVptabl/aosfL3evIpVf3uaXb
 L0SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796744145; x=1797348945;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HicPXQQjsynWpu3JLKQZlcsMqueKwt2qxUMkeOgqh40=;
 b=qTJJsblQj+psf0cIKDFASgel2P0PDmF4Q22h7ZOjHM/HRNxtFJrRX3k5zXcDxv4eyL
 ZW7JDKYjuAVbFn7w0+r5Hd0JkENzV63LKmcQnaGSeLJ8PPZ6o29cYx22c7qjRlIa+XJQ
 RXU5TAcG9+t6eMc+Uhk1DnpFflSb7rjVXQ8wO0NXXrPCSBbSJUtCHKWJuw0vBSCqRuNu
 /WsFmrghdGy09eqaMnL1uTdMYlwLuSGWTvZAsyfXeE3e0Pf8iH4fYCzJVe+M6zBj3uwC
 XNPTWZkpYJHD4F7ltjcw7T8ROKtxIxtP/FLoWw7Ve4UiwGis3BMehxaLyRx3lMIqNjEp
 O9kw==
X-Gm-Message-State: AB4q+uGIbskyaF+gPl+tBYzUNi1+Vs/9n7+vf7UIjPK9qbUe5hSg01Cs
 D0OoZ5yvJr4LaorvpjSCPacjBKeEVB5PBkg08MljOhi26IvtXpat3DV1c+smJQ/yicNccNiFpt+
 i8x828GXIg/pGH9I2qhel4cYMH75J6YEWjtRzFG1dATaGU6I435O7W+pF3hWdbgmuhzYa
X-Gm-Gg: AZFdTZffcbYEbG3HqFJi3wZkuBOGW1eSAG106SNGe1fy/zJSpXW7geiiacJHfzkeX9T
 XbHk6sN4NS5fxFD09jVg1FukZMkUnj2GLDvCg+YF5yBcdwOTzLJcL6NCkFXY4bAqBo3KEwCADMg
 3l5LnQVV/HAo0BLILyRkrw+x9wMMEDYRPaoSAztYK1lmVCz2eIpQe+wu3ffPzS0nvkClk0r8bKw
 sKjc6YFOvXUQA8tfq5swT/aqJpUgXvXGmEF3BAYrOa4Gvd1FnQCuKU5tymRPcOxcmrrCkU/mkD4
 eVnv+pNq9AfXTWfz0CIijwO6q02OqCS0O8t6nHLk9yOxhutB3C8V39I6izPAExZ24vtBv+rUnxk
 KVnWT7/2SaEJALKpvN+KmsdKZnp3czwEiIOjxpvR68IuhWjBN991uey1OQC1nrKRbEjHcbqO0H2
 qhrw4MtwLlUHzmCQ==
X-Received: by 2002:a05:6102:40c2:20b0:7ae:c2ca:8e1 with SMTP id
 ada2fe7eead31-7daec74335dmr9077901137.11.1796744144694; 
 Tue, 08 Dec 2026 07:35:44 -0800 (PST)
X-Received: by 2002:a05:6102:40c2:20b0:7ae:c2ca:8e1 with SMTP id
 ada2fe7eead31-7daec74335dmr9077877137.11.1796744144100; 
 Tue, 08 Dec 2026 07:35:44 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435daf3sm31635980f8f.49.2026.12.08.07.35.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 07:35:43 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH for-11.2 v3 0/3] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Date: Tue,  8 Dec 2026 16:35:36 +0100
Message-ID: <20261208153541.89661-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Q3qK4axindZ3SMoAs6v_wGHix5YYAsy5
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1823d1 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=S87f6xaWJwKkEOxv6soA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX6LysTtdKOUP/
 TZQDwhPZ4XA1w6nNuEgvF1Az/ExM3hbZVaLeH4A+Xeem6djvg01RHThdl6Yeh2LA4eTluf617C5
 1MTmDm2QtTb6AEg5NbWIdSZkNhILItk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NSBTYWx0ZWRfX3jSgsmt6IAai
 khhYSj87wkZ/mduKpd/91atciLuX6e37QAAR2cJTlZsyPIZ+Q2+FsCT9MgOkniAWuvgI0q+6pQs
 UEuglPMp+h65g0nCXHAjlBGx/9L3gDZCQx9bkvx3rLj/9rsyrYUwyGlyI1Sxx6AYfFLEebXTZEi
 NUeVEKkI0lnwScUjYQgmHpgoipp6D+4cvoIPUXWO2TC0OrDhft3v7dmwpAg0WwAqcuNkpWf2efj
 Pl32c1cfhuqk3SH+kKFtyE2cOjqveQp7/3XVf/Lmr1Du3RsWBIQb3Y2LBX5zLCBC95d0gSsi29h
 RbJc/HwW/hWZM9Ft5IEu8BZI8hBxqAE1paGP4GT13rRPQKZUA8X388aMz/O6wII84MbYnP/+8Pm
 o/xlHyD6Zv2klEwYmZR6KdJi3y2mH0bP00KDr1Mh3Sf3c8gnCbiQJrPMx0/ssNZZLqy9SE5Vh0G
 sJGqXYhu7M+yLnYATcA==
X-Proofpoint-ORIG-GUID: Q3qK4axindZ3SMoAs6v_wGHix5YYAsy5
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since v2:
- Simplify logic (Peter)
- EWOULDBLOCK -> EAGAIN (Akihiko)

Respin of Peter's fix [*] with net_stream_data_send() fixed
in a preliminary patch.

[*] https://lore.kernel.org/qemu-devel/20261119183939.3421111-1-peter.maydell@linaro.org/

Peter Maydell (1):
  net: Don't assert when net_socket_send() hits EWOULDBLOCK

Philippe Mathieu-Daudé (2):
  net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()
  net: Check EAGAIN instead of EWOULDBLOCK in net_socket_send()

 net/socket.c      | 4 +++-
 net/stream_data.c | 8 +++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

-- 
2.55.0


