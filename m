Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5B6606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y532iAJy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhiWOu/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKq-0008Hz-EQ; Thu, 17 Dec 2026 17:52:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeJ3w-00086u-0V
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:31:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeJ3t-0000qq-77
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:30:55 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJaKuF2445517
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=KEGksCtVk42fHdK+kpCAJp
 f3BW0X4N82zH1K/yAFXU4=; b=Y532iAJytpZ87oTAMpge0LQQOdc78xKDGCw2vl
 fAxpMnwPv7ZPjrkhYQxqQhCJ5K4IU4JkypQIA5+MiRq1Uk7fx5qJmFU9bAWNK+bW
 mdBmjSEA4TxCKGrtt60UGSEFpEXvME5wEysiDhD6AodeZiNBZT0OlnINaV30WDjo
 9ljkh82vB5hGajIRKWZb9e6Xm9zOBrveAbM+YbT6fGbOfwTBKoWKIZhzs335GkX9
 uRlIqoPv3ujcIgf7ye3CCb1AgUm8cjVDgPn2/2SEILXwq8mEsRevhVKBfEtLnGIx
 wr2xFSyA57cB6hsiC5rJ7CcMkElR+49BuvlEnAN6gdeM31Dw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvek38x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:30:46 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7dd77526ff0so171775137.2
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797543045; x=1798147845; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KEGksCtVk42fHdK+kpCAJpf3BW0X4N82zH1K/yAFXU4=;
 b=IhiWOu/lpEO+20FfOqY52WUHgSTHING8iLYCve9UM+1XP67jB9mEcvO7bqTC1pqacz
 iZGV9ewl8GtmmeE6WCII94sl3SR69DT1U0y+InbqHZJZzqVe1mGm47bko7OtnqusbEFo
 WZ+fWfijt/TRb3n8bS4zLn1J8xMqo/UWCpbn/GWZPJpoat4MsKCUEmfMNYSH3Mjv8a02
 0B4D5kyjxgulKs8wRC0j9Gdrk/s32g+drphgvng3uTtjp94bC4SPPoNA/toACfnacibF
 OqO8uHjKfBRM5W1TOcBuaIbsuvMckd5/X6e12ZjgebnH+NO21EBXyPUEegaoidEVuBa8
 FmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543045; x=1798147845;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KEGksCtVk42fHdK+kpCAJpf3BW0X4N82zH1K/yAFXU4=;
 b=o6JxnBNT3/v86DUZ3w4f1GkZ9p/6uT9bBg6HSb/CtL9tenbSCAThhJJV8PvN3E9Ryz
 hkBtS1O5eyONynDDQDreDtwznFF3aQmUI9W8XQkl7hEBeHo2PQNrr6obU9QiBduUrfXm
 USpO0v/6Uw/jJ+yepoq9iQnJOagMGbZKtmbKgcrsiGMXR6adawNwAEGxN8nzSDsLiGlK
 gN+3sns2k774j/Fy0Xm5ML5JwzGfrxRgcB+jEW5+bhvFlzGdXXGq0pho84h7njpsaL+0
 zgkS5XfWiTgZLLv0cTanLU4RnfqFtt0JiseZi6jUNSuRTReXPMroeZiA+cKs4ttLW0rH
 dzcg==
X-Gm-Message-State: AB4q+uF4Q2Qrky8dbkaESyg3HozLuF5xOaAagenZ1KyZ945BczxEmgxS
 LBRKKjvWVRyFWbh7WmOKLwIlJoxOvU2dZzDhwOpqcdir/M72Ffw3oubsLu9Tq+Uk/2Mhs3uMmjC
 3dUeHm0G7iihX9OXodjqht1tbFYCBMsZOQBvh2JPqYVXz7GLjhJponCGoFa6Znuj7cUiH
X-Gm-Gg: AZFdTZfsqW/A3yHw0WATwdtl5yWk9iPSa9PLWZOlYrSzQNUo5MLTvZVxQz7M+rAvrYx
 DB17p4hDx0ZZAKZWvdNW5thEnIjnJN9CdVQxy2ROnYkgv6esWRDCiwomiztA8bf+bRpeqprO7TL
 tGeMwuWQyCRTHM3BKeB5WxXHBidQX0Sztot3HCe8WgWbqVNn6zBbKnpPBxtQy+rS9waHPZiYmdR
 PDtdNA1TbYeB6DnjLyEdST4q5A4AGE3MqTxucfePeTaxSgCnVYQzu8XU1hdH0xb0vG/e9pnpzCN
 DTkHIfHJGe1s71jsqY3lj+IwEG+6emTVFC98KRZ3HNMe5G99b670FQWSOhy6gmjziG4iNISSqzv
 Ntilb5EVGZNyo2h9xgFckDaZrxrYz7sqD4s/KWg/lelGMMoxi23aLqP0vvn9p7WGvgJZYAnFPP0
 M18s4fWTyffntjou0Fun8cZqUT
X-Received: by 2002:a05:6102:2c82:b0:7dd:7711:6fe5 with SMTP id
 ada2fe7eead31-7dd7cf8e3dbmr72873137.15.1797543044884; 
 Thu, 17 Dec 2026 13:30:44 -0800 (PST)
X-Received: by 2002:a05:6102:2c82:b0:7dd:7711:6fe5 with SMTP id
 ada2fe7eead31-7dd7cf8e3dbmr72863137.15.1797543044472; 
 Thu, 17 Dec 2026 13:30:44 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eca70db00bsm4671789f8f.1.2026.12.17.13.30.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 13:30:43 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Jackson Donaldson <jcksn@duck.com>, qemu-arm@nongnu.org,
 Jackson Donaldson <jackson88044@gmail.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH] hw/misc/max78000_gcr: Reset AES from GCR_RST1 bit 10,
 not GCR_RST0
Date: Thu, 17 Dec 2026 22:30:42 +0100
Message-ID: <20261217213042.71180-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NSBTYWx0ZWRfXx5J7nftJdUBR
 U0Qd5dMMD+4u8PZpSSLcPxMSmd3GcRXVPaOwGWM4QkCdwHOYxONnOLN9dr6377kSeISRKrTlBVK
 3wnD/Eb1ai+aYWLEB6GNr6h4iiIyJTQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NSBTYWx0ZWRfX3fCHiJm1T4cf
 hWBeKyxcQIbqGWzhol8NK2nfMF1mM9ZRMTN5zlGIlj0eWLjyQXM/LVLEGcbp2unDvP+mLSiRq6H
 Y0YXv+PR6yNJGxNAfLqHmuL2Y/4o3afFTjOWe3JzB7QyKfd4U72B+5mCMVTQuUOB0mvyzX5u9JQ
 IZujZosCIQFH4H8iPjhGVhUlYjSP1hhlEPoHwjPE3VHqay6qE4GTN4vvH6xASFgOESg94PGUNlt
 QEZJYO8IliahWyBBHkIiSLbWKRyCdsmpYGeuLG+Oa+1XjDKq2YGzZl3muF2Ud2GXAmJjsvUnElN
 20gNu/TAAVmfnLXgdSehYFvFF+4QtKC8FwWTwaEgkFQkQgcwx/XZ86oZTT0hPn2eNbLZ2zh4twy
 /R5+doe+aOHl4xSnJu2Ct67I94MiPADoO3V30G4Wz1y2W13ukz5PyVjl/LqwUxbpuk9cmwlEZgY
 MAxBAoZp1/ueCvveWJw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b245486 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=syx7nHGNRCgMVOiDctgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: o8xcLW6YaZrWJj2IeOQN1IZWB-HmdGDQ
X-Proofpoint-ORIG-GUID: o8xcLW6YaZrWJj2IeOQN1IZWB-HmdGDQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170085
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AES block reset is GCR_RST1 bit 10 in the MAX78000 user guide
(section 4.5.1 and the GCR_RST1 register table), not a GCR_RST0 bit.
Bit 10 of GCR_RST0 is not defined, so writing it must not reset the
AES. Move the aes-reset pulse from the RST0 write path to the RST1
one. AES_RESET already has the RST1 bit value.

Fixes: 33dfff7e3405 ("MAX78000: AES implementation")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/max78000_gcr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/misc/max78000_gcr.c b/hw/misc/max78000_gcr.c
index e8dc59373294..6ea70f4d7fa7 100644
--- a/hw/misc/max78000_gcr.c
+++ b/hw/misc/max78000_gcr.c
@@ -162,9 +162,6 @@ static void max78000_gcr_write(void *opaque, hwaddr addr,
         if (val & TRNG_RESET) {
             device_cold_reset(s->trng);
         }
-        if (val & AES_RESET) {
-            device_cold_reset(s->aes);
-        }
         /* TODO: As other devices are implemented, add them here */
         break;
 
@@ -212,6 +209,9 @@ static void max78000_gcr_write(void *opaque, hwaddr addr,
         break;
 
     case RST1:
+        if (val & AES_RESET) {
+            device_cold_reset(s->aes);
+        }
         /* TODO: As other devices are implemented, add them here */
         s->rst1 = val;
         break;
-- 
2.55.0


