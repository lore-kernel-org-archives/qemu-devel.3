Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1B3606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 07:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pb5y0DBj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBdravh1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ19w-0003mc-7o; Thu, 03 Dec 2026 02:23:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ19g-0003lU-2O
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:23:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xZ19e-0003Ii-K1
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 02:22:59 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B36k0wc2683707
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 07:22:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=K+Lv6g/0N0cJ2iEai4HGts
 E3V49L62rPUQmRRbrnJlA=; b=pb5y0DBjijUcp6VdVgs5DrAQUlRJj9ym5nzxnH
 8ptJu4kayDy5arix6SUZModXW2zQoAw6njZlYx5Hpmd/ZnjPY99ZzvLy5wjd5Y4x
 Dp9pbdEoOZQ0afVXHMNhhqSlKg1Mw0tJWXjsZbT3HQWM6sCfe9OuPaqCx0sClp8F
 iC0bFqFq1VcPgNkqsOvGuxmTaTIaMekMU/bXYID9DqYlZEbp5C1YTMW6XcfinTK8
 EbIfhf4GTt9wJ2UAh0rfExEv9xB2Li1LCwDYIZcA3HxYtyrNJVtUooR+O8gjIWO3
 wvqm0jsy3KlYQRDgHBValuytK09ISwJZiOeOd4MRJGkvwxHg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbucj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:22:55 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d2eba206f4so7725944137.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 23:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796282574; x=1796887374; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K+Lv6g/0N0cJ2iEai4HGtsE3V49L62rPUQmRRbrnJlA=;
 b=EBdravh1mh7xaZrsZ5nizp34WhFd2bzE+leJtG9pg79QspY4p+zFbbClB+bV+AWjaJ
 mXPxIyJcVPoW/TuhVmyVYVQFKf2EONoC8DC7cXp5KHT6DHYFL5UblDM4onhTfMUrSlCd
 ns2lAapn8e/2Sc/XJMGTY4pTb2qFqVNDwrJs2sSf/EmxWJjtefcc+6lsgdoyHKg/bYvI
 MPNR7wO104fnTiOzMf7uWzgNhtlH2Ukcm9LaLac2cKABfVSKE/qhsAekM0BgEe45ap0v
 svxBQ7mRTrMeDuPrDBYOOWTTP76tycNvTCYe378fc0+wgHeMd/f7OKcxp+hUz8CcSHJj
 KwMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796282574; x=1796887374;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K+Lv6g/0N0cJ2iEai4HGtsE3V49L62rPUQmRRbrnJlA=;
 b=WGrw80kU+pMY04gBiQf2lsiOQUPMkGphW9kTWEOUOmaBN+jyyH9k2+n+7QhpEprPl/
 hjstrO55TDSNBmnaNgU/1cJW589N2/yuDOIOGrxm7t8xzIID8senmfL/sFZiGAQmVnRe
 NIBktsu9LQBS2pK6U0A7g8Oc2QVtDoe8Pp2XR46YHK67FZkpFl2KMF/WcrGW6NYaEPQ0
 oZkJth/h/y8nrF7rWFRl58X3OxXPFs5jdk0dAQ68AokecTQ8L4kVNBYRx3NpwUnrbUC2
 vU11NgeIImi6eASH+KW4Up9qEEK3FrxzHzxbZGSkj3691qHrlXKxBCpe9Jmpy/ZfhHZN
 nCeQ==
X-Gm-Message-State: APuU4Z/d/8h+on2NEaqRSbBQoZtaKjAaroEOMoT0RcKMSdZ4qhrdVVgG
 MnQTJ4UA21T8zJEC8nzNDuwUm9K4EOmeqiH1JMWbYw+vblhE6Bub6j8ZvWtxsESMclMzFxq8ZXP
 CZr3+F0yPRyWzJVQXdRsPLnVy1I7B+ayAmQMbvqfrrrMZGYdNHGAwJhtZk4ob8gQaNg==
X-Gm-Gg: AZFdTZc9GQ4sWOUszQEckP8dm7a4u8DWp5p5ilNRGxUJH7PL81rPdvH810LVYcZDyht
 wyQ1yfpGSBJsgvbGDDj3r5SQXA6DXTE+T6Oq0aaojQcchrkyklK9TE9okL+71QawabxV47oXY4q
 XaMp0O7JOyCvWstOTMesLyilFXgSjE+o+1X9xEYQYY24VQcQ9XwTMDuARPyEwA33SOQuP8LjuQE
 zQTP4niuTXzVsbFD0RlcSZHlgmPfUSkDFaIR5IPZyhcpN9QbI6vbKNTUsDkzkNwkpqWFo9JWWbR
 jAwcqBe0rjcmlt9DfdCnRpFYkCU7byZGhdW3FDHjZjCxeyLf8gJqutyr3PzAfERsGJMdnQZVKaY
 frA2DmR4htJsW1Kt14TWVFtSGgrcoH1Cm+kpIELBnW5KTrnbohASYZUQVYg7m7c1HzS0RbiCTvF
 lU0cftxmzt108vsw==
X-Received: by 2002:a05:6102:5109:b0:7d0:6f1c:b3fc with SMTP id
 ada2fe7eead31-7d71e348043mr29878618137.0.1796282574568; 
 Wed, 02 Dec 2026 23:22:54 -0800 (PST)
X-Received: by 2002:a05:6102:5109:b0:7d0:6f1c:b3fc with SMTP id
 ada2fe7eead31-7d71e348043mr29878604137.0.1796282574026; 
 Wed, 02 Dec 2026 23:22:54 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b33a596f9csm48446469f8f.12.2026.12.02.23.22.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 23:22:53 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH RISU v2 0/2] configure: Support native OpenBSD builds
Date: Thu,  3 Dec 2026 08:22:49 +0100
Message-ID: <20261203072251.54207-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX9uT115i8qVYN
 zD9v7393o+SRne2Ilg1LZgq5IeE45P2hFWjHPlTRfcumPZVHcDaV7QYAN5z6yBvSB4AoYyUwhh1
 Bq6dQTi9AruMLynNjfin/NPH+Ydib2Q=
X-Proofpoint-GUID: j20XjfB_N2d5C-tEa00EPo6fRPo4vn6L
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b1118cf cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=L3Fl3AJCrFmF8UDf2A8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: j20XjfB_N2d5C-tEa00EPo6fRPo4vn6L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX0lgfEaDiD3KC
 ghd0KplWkDyXTRIxUc3x5lJG1Ovqmn64F5T/LFIrfR2Y7TSYri3beDZTBTbQBwWb/vhzVgfWNgk
 ntKpidmVKldJ/RdOfAf9kS7NteNENGs2EVC+4uRJt15Hgtp7iUSOO6867et7ejFj5lTrZxwKPGb
 b11Cn91bMtajFtP+mcqsGw+NJXyOBZMECfYRK42voOwnI8jWv0Eez8XcGVkUDi3OzEKGOFO8Phy
 4b3CWa0UkahYjIf6/nWE/v6gECTfDRL2W3W+nExfbr8FWJcpjd1U+8ysnxZZ/SGGi3OGD3674Ny
 3ByJpUhQPWElpvO1j2LTyHH0iDiPRLXFZGPNlhGRaEqsGDJdcpH7NkQDWJdLccsRkoMhbCBf2vM
 aMa1djMtaglrn+dFkL0FitLNQ7qx/M48h5fBQcALlil9Q5jysB/dKfdI88NIQNPpYAUDlBQ/mAQ
 AYyW4ibVGxaxadeBPYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030029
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since v1:
- use CROSS_PREFIX like QEMU (rth)
- split as 2 changes

Philippe Mathieu-Daudé (2):
  configure: Prefer cc over gcc when no compiler is set
  configure: Do not link Makefile in an in-tree build

 configure | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

-- 
2.55.0


