Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDFD606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV9IQMMU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3G+cSJw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKKi-0006aB-Dd; Thu, 17 Dec 2026 17:52:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIqn-00044D-18
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:17:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeIqk-0006vP-EV
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:17:20 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHJlvct417557
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=VXWsye8EaRpU7pzHE9qLEb
 fq3uY/j+0teZyp6aHEeAI=; b=IV9IQMMUltWtG+xADZh4zp3WykhaF6f/YvH2Rf
 jSC9OA5hjYd5GTXsVOi7iM19IghkRVnj0apkWrHr1uTf5vBrf7r6bCCusFZRvZPS
 9Z63o5UMX2L5Ekg7UFykPHdGmU0fsUkkcQQ9+s32b5WYHafuSOgeEPspysas2aVu
 yKSodQcR6zEOXe55qr1HHPY1RU6yUN/DOMwp2lxyrXsQHIIMx+GQsIQPPsy+SsSZ
 H1YvO1xEdvMyC5arTHN40Vve/wAkFnfPWIqjZPrHwq5PCUhHUAk4ujAZ3ywbN64O
 MJAH9phouFQAhi+7UoSQfu1x9XiqxMa3ZrVGJvjuKCsF6DUw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a8g2a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 21:17:15 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-9a12a8e371bso208821241.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797542235; x=1798147035; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VXWsye8EaRpU7pzHE9qLEbfq3uY/j+0teZyp6aHEeAI=;
 b=W3G+cSJwMazzWnFreSjxz24B/3Hkrly5ZSwdlOg+DQqP1xIRB5F31Z9DHt6BVWcB39
 Xl/Btla4a5De0uAr+xft0YzXD4GMWn9atxNFOEUMpVrsCCZLZFiulYtTFq2FZuSUVyDl
 +4VImY3GePLjbR+5tjZ9RfL3Ni39d4n02zYuQ3Gm5/QxO1ateKd3Qjm3Pfqgb2zwdE9s
 2zXrI6Dl5L5jTE2FfTztL/vCHUYyw6Gv0xvQyibjd8wtspl5Fas7Is/60IbqEbeoR1GY
 FdEYU6WTDG8dx2gowoiyyvPBKg0uLncQei2aqF+2MSSvfAPhhpkwFCM/xI3VIjhP0r3e
 DH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797542235; x=1798147035;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VXWsye8EaRpU7pzHE9qLEbfq3uY/j+0teZyp6aHEeAI=;
 b=xEURq7zkUf1jDtjWnVaYbtUaQAZcDvabvISKbn3P7RbFPwdTkF89FCGhRWzQmgXdpV
 hwol4nO5BCSwVCisLFhD+VJxyjgAlfzFpZOmbT8cATBFrZlT4peiJBUpU+3qBsw3jUw6
 CzYKgosK8xMbs4F7EIGdII760bzSPSsTEqbK5oEelJYCFBZT0RFa52Ien2F1hz8wDIqT
 1AdgaBkkw0WSt70UbTzk6nalqExf9cm4G7t/ybAeuEMcS5JXLtlUtpVEescX6zhYzD6r
 GIpNIrOjDE2IKUerXePiZ1JlriSuEZZS3V5SCrDCl/yCdZEie+J1JtRKb1C9+0DBfz7W
 Vaew==
X-Gm-Message-State: AB4q+uG4BDFaRnFTcOR9R0uv0vP6mvAzqD/wI0wYdz4eqK0sE2rQRLeI
 yGCrWG7RM5QfOYGBc0FpV2Pp6SNm98V95um/RXz86D603RD12F7Px9+OVERR4evfNZnCSU7ypI/
 BoTh0ZImfZn4L3jd8JCoT+SFyz45YYXtiCgBrgsRvTerhfR+SiGIjZghkpEKFYfU1nIuz
X-Gm-Gg: AZFdTZcEm5DIks7+dGlWh7S+CHU9wnngcV4i9k/hg1XoE9FFtcx7E0VI/sWDme8bWwZ
 xfHvPYiiUjhN8GvlgsXZh+7ns4KyWG7x8ZW1wC8caoYzInaEAWxB6pDDfCA+sgQim7DKB3vyHdX
 atOlAers1FUKSNXhp5+rJD0L5SZc1BRotTg6bq7rotyDOuzzluj6w7saXMyp75jlHNmc8/It3jA
 DnxO+v46sDs98huWnGvP8DukjjlvIOwJ5T/HiAR2mdawtqv0dbKSCVFT+cudJ/V9JYGDgDtw3Ny
 u7/DmHlNh1UfY/n4rUqF9PGKaffUMzOyFmMs62chugXQu4E1wsksHg8ugyCla0FAQGD31sd2qIX
 vgsNNjSiMQAHC/2E5DNWtZwWvNTr0TeCAihKwbSiqEzN8zDx5B9FFi4Ei/EFuCHGfhGi/352mL/
 e4dKjCW/ZDZXwtPzMCTar4Y0UZ
X-Received: by 2002:a05:6122:d18:b0:5f0:4a0e:d285 with SMTP id
 71dfb90a1353d-5f1bfb58761mr1826302e0c.14.1797542234646; 
 Thu, 17 Dec 2026 13:17:14 -0800 (PST)
X-Received: by 2002:a05:6122:d18:b0:5f0:4a0e:d285 with SMTP id
 71dfb90a1353d-5f1bfb58761mr1826257e0c.14.1797542234126; 
 Thu, 17 Dec 2026 13:17:14 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ebec508575sm6952885f8f.5.2026.12.17.13.17.12
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 13:17:12 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Cc: linux-cxl@vger.kernel.org, Anisa Su <anisa.su@samsung.com>,
 Jonathan Cameron <jic23@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Junjie Cao <junjie.cao@linux.dev>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/3] hw/cxl: Fix PERST# handling and migrate switch port state
Date: Thu, 17 Dec 2026 22:17:08 +0100
Message-ID: <20261217211711.70009-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24515b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=fLQlA88Hr3LIFeBuQlMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX23kAiaKFHm43
 A6hKHYbZEqDup4Qsh8nCPlLe26m0PCF8FhS1WwplTS9ZYVEIhZxG197Z/SuAEDVMWrIV6omjZTv
 8P79aNicZMsubkV2rK5DOo6FKG91TBM=
X-Proofpoint-GUID: lD2kGc20RpeVb68W7KSoDjF0K7x3CN8f
X-Proofpoint-ORIG-GUID: lD2kGc20RpeVb68W7KSoDjF0K7x3CN8f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NCBTYWx0ZWRfX3VyMLBBqVM3R
 +H5RcC3P0FAtV9C5C3anistbh4YDGhhrXVKmK0JPTVg9eu1I5+LUZJ4O33/5BDRbOVVPfHPOTRi
 oj4Pm5sUT0hLMYG58uwbOSy0IpGj+wMBfio89T6EShkBfamRX5Vp+zpY97R8DQmDoL8yCkQEUyQ
 LbUMQ9imnamKSX+zYj2cQgje5aYvYlxMhxnuxMq498l3PnnTnrEC5APPbHgrAeFRi/T5fnKLz5q
 9jeHioLcwmP9bf1rOomMZhbAQEfKA/lRfKQtd75xgcph/BMkpfuQm3vqzznxEO1hwWOliQwfFnn
 l5gNWYMstEd9qqksyMoEvu1bBRT9oo5IxCQKhx874MueAPzcmX88kwd+bn2RwMKO2RjH/e9PPeQ
 1QsB9GBYeo08fROZ/6HcUaSYV/0toooofQA/YkVvtWiIHM9j2tyOYr8Tmb1QPfS6DMITGSQ/bwp
 hjqHgaERQ9fSdKZ3ROg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170084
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix PERST# handling in the CXL FMAPI Physical Port Control path
and add the missing migration state for the CXL switch ports.

Get Physical Port State always reported PERST# asserted,
because link_state tested the (never NULL) perst pointer
instead of its state (patch #1).

The assert thread and the mailbox path accessed
issued_assert_perst and asrt_time without perst->lock.
Found while reading code for patch #1, not reproduced.

CXL switch upstream and downstream ports had no vmsd, so not
migrated. Add one modelled on xio3130 and gen_pcie_root_port,
plus the HDM/BI component registers.

Philippe Mathieu-Daudé (3):
  hw/cxl: Report PERST# state in the Get Physical Port State link_state
  hw/cxl: Protect PERST# assert state with its lock
  hw/pci-bridge/cxl: Add a vmsd to the switch upstream and downstream
    ports

 include/hw/cxl/cxl_port.h      |  9 +++++++++
 hw/cxl/cxl-mailbox-utils.c     | 31 ++++++++++++++++++++++---------
 hw/pci-bridge/cxl_downstream.c | 25 +++++++++++++++++++++++++
 hw/pci-bridge/cxl_upstream.c   | 22 ++++++++++++++++++++++
 4 files changed, 78 insertions(+), 9 deletions(-)

-- 
2.55.0


