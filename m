Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3884A606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpO/pfYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3p5QhDm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdq0M-0002XZ-6L; Wed, 16 Dec 2026 09:29:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0E-0002UE-8s
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0B-0001CR-3Y
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:09 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbERo3909878
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=wza4g5OUq6aR3EdS3n7jBG
 Qcrwr/88nPsq5eAlPQGyc=; b=WpO/pfYVrdW6YSrZxfas6xsCuXt+HE0Qv8o7tJ
 yCxcOBDIx/1bdLb/UCgdl9jM7QfGiM87+wfIDiSYnDeygdcZqxQU98v3yaL4w65s
 4DlcBkFptBHUjNm6QEDfeMwNCYdQW9AIB4kXuDw33sRp3FZGO2fF+MOkZTN25Whl
 KLJL4kkE6871cSeI9qtI6y5Iok711SnHVZfXofBlb8qK+R3qrDmliEla0SLc7esq
 g1BRcmrtb0EGTIIJEQhVKvZ3SDBtLYkfmh7ZvzL2o0sV4cFK+IdcOaU/QMQc/+VD
 3T2HL1zvWBNnxIteYiRxlROnEWttFPqiUDibuBNHpT1a1ltQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh35a8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:29:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-990835cec5aso44632241.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431344; x=1798036144; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wza4g5OUq6aR3EdS3n7jBGQcrwr/88nPsq5eAlPQGyc=;
 b=U3p5QhDm7AFuM/NmP0oH7/Reh6tiB7s7GIdxgNhd/Pg1A7vpnpwibk5nTMwqqOsZfk
 ayqBUPA00sDBxBeCqcEGx7Fp9NMVIKpsU0PwDRRd2oBOrUT+ke2UPvTn91T9KoxlEtN7
 muiSgCPwnzB2Yw0RtKaeIDscyNfJ3rNoVRXC/pmJx/dAOYyfW/TpRYreW8SsvOSnbp7I
 vICdqLbuNN/g/cwZdToTL7v7UyIeM8P38poSlAR2kcZrq3rvzTnRjLbU82kf+IhexdUA
 r4DS+MrDy59TDA39Fu7ooYrLlDjpW7cqa37aivU2jy9BPNU4Pm7GkkJN3TliW5QMxYDd
 aZtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431344; x=1798036144;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wza4g5OUq6aR3EdS3n7jBGQcrwr/88nPsq5eAlPQGyc=;
 b=pICc5kMf/v1WOkmlyohhhwhrvxM+oOJ6roIvOK/VceSyhylaihWgZtEdHeXSGa4irS
 i3CN87bYs7LyRXINNQ6j8IS4GLTcM2+po3obCRIuK44G4ldgUYYlhamVbLRO0QED/yn3
 ZyxLlyyp2U+tIo/1MEwX3HlJhDGZ4oaDDhTijWBjxH9KEe8m4nwjYvoFJAIi04zknsX9
 kl+66UNCN7dYMAogoSVoZCPbKhBlfCqzuhgyEyZBF95oSv0wVLXsig0UFgxPmEjm8LJ0
 nTpIoihlsosEx6n/6GNiZIPPoXBwbuGb1Hw+6jaRH1XelQuVO0qSDSlNCBkJr9yp6Y12
 4I/w==
X-Gm-Message-State: AB4q+uG6qVnSVRqfCW5lMfSLrxPD6tnCtGHHBL8r8olYVm8EFZtL7AQ6
 BhLIDAmG5BRN/yOhSaEXDC5ZebX1H1G3L6Mrad9j6p2Y7vd6Jtl34U6WvuagFZmoGsGVM3oxrGY
 JVWzxwYl0mH6fcwhPUwjSdKGupbAN6gnbOLyfARvL70Jug0ENTx6Em2qonrA9S3agE1rA
X-Gm-Gg: AZFdTZdb4J2GrQsI13bXt9liSk3+B18eQmp2iGgaHR1goxBzEE2dushyJ9ofT8izaZm
 cWhvvjLXo0TrV9ug4vYAKs3VihPtyOavCYPFXIqDIEQ+FVuoHTynzXu+7o8UlwaLxdaUMU/pc/o
 chqMc4jh8zxFtUJXSdofIWIK+Qa9bDKfgtomBbdYLkZ2YJSysapz+Nrv1tKx5HJnDyc1SOOP0UB
 OS+kJYSglNhYNWz2UMOua3ZF9/6MecGAqbhDR0L9vXjVkjw9O8Twx+B0I8XrM1lwfsLbf3e5y0z
 aC08xig9iHMUZjTWaW2BElBq0if2cZQB9kxRNCDgq6nVdYaQpNBpW2ZeaayLS1DruPPpjU8g3sr
 xGvWwS2KNotONWBBCgbaOk3Vrat0zOD0yiJbBGrRMK32DKzbkVdj94zdhNJxha/Kw5rxAbVNKv/
 5l1Q4C3sSsUtldsax1OuAANJWr
X-Received: by 2002:a05:6102:32d4:b0:7da:daa1:4725 with SMTP id
 ada2fe7eead31-7dd5f8fa96fmr83654137.6.1797431343949; 
 Wed, 16 Dec 2026 06:29:03 -0800 (PST)
X-Received: by 2002:a05:6102:32d4:b0:7da:daa1:4725 with SMTP id
 ada2fe7eead31-7dd5f8fa96fmr83644137.6.1797431343522; 
 Wed, 16 Dec 2026 06:29:03 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd934769e5sm37915785e9.1.2026.12.16.06.29.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 06:29:02 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/3] hw/arm: Remove OMAP1 dead code
Date: Wed, 16 Dec 2026 15:28:58 +0100
Message-ID: <20261216142901.61930-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: D45XNhmkTPcPL-QRkbQRFba6FkqZR3gn
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22a031 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CHFVkMye50cNIrZBxygA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: D45XNhmkTPcPL-QRkbQRFba6FkqZR3gn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX3MNCUjnliIN8
 EgQVIb54Yw6+jg1i434FTOgzvDJ6GE3RcDYm8nSRuNh3Box/v5yG3Vm3miCLOT7x3HAu6Y9RFE7
 P+c5vZqSxuh9WNb79O2+Sg9ei/lkt/o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX0T0y9ZYC+3e0
 RzPt4XXKev/6JKev4V2eGr83Z/+aN7ACOaw3C7yIPa4oXtxb5vCjjdqRxYFB/tgihlueC5oNo2F
 xn2B8RDGSgw91tl6kZikN04tARCVXg2dluBjzUSOzEFEPqAbiy27a3VxNK2PI3PUnOM3wov/Nxo
 ncEGIN/Kg7RXpqRJshtHIiq/ZwxoxRF3yYpqAQDaOW0vpi3U10kZT+034egyGP6CrPVL6mVL9pL
 y1f9aORAM6IkB5BSpkfczF+y+nAGD4vxmP8D49vxTLG9L2Yl4zhkFm5Hs5bt8tP+zGe9M7YHt3z
 bX++rPxAkgihkgjYAvpOQM6g5RMDFjJFduezr3GkXtB1TF+YxwJWG7EpUULDWMXUu/K0DcZwkDj
 iq1pd5sPS4uMFFDKQbFdpF+iN+vZ8AIexi+5RdYibI7DLoAJ+wCqZrIlfbmF8oDQsbYr28i0QPp
 +qL0vmmh4NKx5/RDbJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The unfortunateadjective surprise while reviewing pre-QDev code
in Pierrick's per-DMAC AddressSpace series [*] and realizing we
still "support" the SX1 board motivated a quick audit of unused
code we can remove.

[*] https://lore.kernel.org/qemu-devel/20261208225801.1458801-16-pierrick.bouvier@oss.qualcomm.com/

Philippe Mathieu-Daudé (3):
  hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
  hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
  hw/arm/omap1: Remove McBSP I2S codec support

 include/hw/arm/omap.h   | 32 -----------------
 include/qemu/typedefs.h |  1 -
 hw/arm/omap1.c          | 76 +++--------------------------------------
 hw/i2c/omap_i2c.c       |  6 ----
 4 files changed, 5 insertions(+), 110 deletions(-)

-- 
2.55.0


