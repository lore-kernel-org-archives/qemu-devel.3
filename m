Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71158606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EBHRlsLT;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ARGQAMKq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr0p-0005kT-P8; Wed, 16 Dec 2026 10:33:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0i-0005j2-5o
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:33:45 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0g-0004DT-IH
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:33:43 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBawu7102089
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:33:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=7zL673ZLZSiKhAQ2RAXGMk
 rO0bP0OCa8nvEUbs/7twU=; b=EBHRlsLT168EueM4X9n3BqW1BjVzPA4KhhZuVS
 CkLUXCOf6ALAoCj0JrXAZrWUir3ePXecSCSjqStuIbLCNYjktlpWJz9u/eXREz26
 niU5l0KoL6xWBGWVEuqM0GQ4XXA2QK1jDCGghgxGsYXyKJtnmKKxtdXuOR1MKdVR
 ECQPRZq9kGMMkK1D21RMoBeZX5F+lOY+FLykXot+9so2QDfY0EIhtNsKCFJcwh7E
 hX2mt+1g3tkomP1+TVDoYQOWexBG1kW186kt50lDXoGKjCsvVV2i1Gt8H+1qA8oU
 G2wL7EXOa6KOe9kClbWWRfb+Znnfa6kbTHjngHo0xqfbpjuw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscss2cq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:33:39 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-99e09f506e8so186993241.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435219; x=1798040019; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7zL673ZLZSiKhAQ2RAXGMkrO0bP0OCa8nvEUbs/7twU=;
 b=ARGQAMKq+NdtpuB5sBiexJoosEsJ9nO30Xs+ONg0qD7VCxR7WHZoR+9hZglHM/f47f
 uWRUSyegiIWk6IW1/ZJ9SSCmGHdkardUyPwJPbP2X6mdq5V18an+DVi5WhCz/HFnhy/r
 OVvpSsKt0Gt2jM6qtyPrMRlr8j/xBl3TOMEPIPloEIWR5jT/+3fXERGMAwmIbqMFt2S9
 PL5/D2/xuWVxxpy6mk4rF5Tb/XqLYt+8lZkFI4IdFakZ+qzzWV0OTzha+5AyRa9gDYRQ
 CTSROQ9BDz4kd6hE51YfCRi5aXIYmCnKDqRwpSrOiTDH6NtkTyKCv7zTze4ddVaQUDsZ
 wgnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435219; x=1798040019;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7zL673ZLZSiKhAQ2RAXGMkrO0bP0OCa8nvEUbs/7twU=;
 b=Fn5FJRGZs35rHBD3xan+pGUWmZ5WLje/6DMlWMRmmD670Q8ZzAcN+COojp6H2L4ckr
 fnsN6cOYAA61wWyvhLSc8HL7Ux5O9iyKM38WV7yDnRnOVfwvPIWgXY1mYEH2BlQDTuE3
 kxK3HowBs30pmziC4troQpQ1ct2fSTpYBqlsMkqYQFoQG8nwFnrQJK9Ss9K8qa8HnHwF
 ZLNGV+3rvJYvUo1bdNS2w7dVWA2DnDmYpt9ufAOS3RMnAzwL7saMvm36u39cJ/YdQHvU
 hOVs+HuqUZMrzYgG6vJzzYJ3X1P4Q1100eZA4gUu0d+XB9Tmkx7ksWeov+fhL6MivdAI
 VKBg==
X-Gm-Message-State: AB4q+uEHKhJwmmek9Woi3RAxZoSWKvDycGlTLGjPYqIZRFv6krqDED8v
 vRAabwH9f2r8VXpCPKBF0Sre7yVspgoOvliPn4ilLkyNdmHHJ4gIdr/GANkDZUTEEd3dtMtn0Vz
 TokrwSpQr0uJQu1qQIL4OOFWp1KulToU7LH6SzLcYGCJb8IbR0yziTvy4185dJX3FQQVH
X-Gm-Gg: AZFdTZcdgmImHHmUMXsx6zKYjZtMhsux/OZbNEjHLbc6tqxXZl+PavMZQvaq6JTtUbC
 Mf5c52OMW1wCUKwHEl7VCCT3r7LiwcY387YkCRJWmReOQUDZ+CHVJjbg8kRKxTGqnAElactLU1q
 2WmrUHub3yzqCTmns7E5ek1Ff53rZBvio6kF6SaSJPiPa6HmnZwSgo4qaGOcp4Xvj/HYJQ4if5T
 tB8SImB7B1vnhomK0X56jZYHeDMOjqKPAxIJhIOGsvSaJvzxsUHpijE7UNcLE1GENr2BmWHupiJ
 tCrz90V0WEbX9KHKvWPTCUwFSmaCiGnKbj7BTMGYyFdfWB157XZO4zHv4MgmqOIeasJHCzl2S+U
 ruu9/F7GxSVmLsRcXtuuXmoz18e6p+zlA126296WDRrsDzf/8f+XC91wCBzQmrI9Gb7nL49ifpz
 +YpciuVjJ5SVq+SdDb8Fla/rtv
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id
 ada2fe7eead31-7dbd25b72dbmr788296137.37.1797435218935; 
 Wed, 16 Dec 2026 07:33:38 -0800 (PST)
X-Received: by 2002:a05:6102:f84:b0:7a7:19aa:f0d8 with SMTP id
 ada2fe7eead31-7dbd25b72dbmr788286137.37.1797435218434; 
 Wed, 16 Dec 2026 07:33:38 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb38a70583sm2315834f8f.15.2026.12.16.07.33.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 07:33:37 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 0/5] hw/dma/i8257: Fix address decrement mode and add 'dma'
 link
Date: Wed, 16 Dec 2026 16:33:30 +0100
Message-ID: <20261216153336.84683-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22af54 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ZOctAOsYvRM61j4zh3oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: ecTV9MCg_U-Op3qI3K2m-d4Y067v09i_
X-Proofpoint-ORIG-GUID: ecTV9MCg_U-Op3qI3K2m-d4Y067v09i_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX75UPkBX6cMUH
 d68f/rF13ZuiiDcmqaxhZChaOmBNkut3p0iuNy08hoPTWiB5i8CvfzvD8/9XxaXaNqRl8ckCE+B
 Ndw3O5/GvJmm7pMH5sMjP26nUK6/NA9n82OEBB/2h9XpuRwNc/D+35A+gpwyzo/l9zbEtOkg5p4
 k+Moysl/ksK9w6+tDB4zPmBFXUBAl8o88Ycn4zDccvjJ7oSj4kToKbPYbvbxNOG0qjSmPeChD4h
 2g5ZVWkjinOMG+yarxnnNCuOTmAyXENOBkdEUQbtU8Iv84YNl+dLr5ctgcXWtO0xoiRCdTiavMM
 e11bmftF52rMfOmlYsL1z+1KY1vkmLs5KqOC6cM3SIT6a3KskvWMeqktBcdh9/Yxix3Kflx+bem
 +yOcV/iehSD7zVPkxXj4yF/5naXt16vVIFFU88aIIh6/NrTtQ4ucnqLwybuUvVCL8p0xRDVjFaT
 Z4xqjrccNrwqykp+RMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX76NcWhgwIUyp
 Cf78Ccauu/xKuWkbbbIewdY+8KXlzOHF1N5MaZebI+/gPZohsfqPnpqHolA+nYgBDoTh038Y9ye
 WhQQ/elPxrJx/7eRQstmAAJxbDVq9hs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Long-standing bug.
The i8257 device models the PC's 8237A DMA controller. In address
decrement mode, it starts one transfer unit too low and reorders
the data wrongly, corrupting guest memory and device buffers.

Patches 1-2 factor out the address computation and memory accesses,
patch 3 fixes the bug.

Patches 4-5 stop the controller from hardcoding system memory:
it gets its own address space, on a memory region the board or
chipset provides through a mandatory 'dma' link. All callers
pass system memory, so there is no functional change.

v1 are Pierrick's ones:
- 20261208225801.1458801-9-pierrick.bouvier@oss.qualcomm.com
- 20261208225801.1458801-10-pierrick.bouvier@oss.qualcomm.com

Philippe Mathieu-Daudé (3):
  hw/dma/i8257: Factor i8257_dma_addr() out
  hw/dma/i8257: Factor i8257_dma_rw() out
  hw/dma/i8257: Fix transfers in address decrement mode

Pierrick Bouvier (2):
  hw/dma/i8257: Use own AddressSpace for DMA
  hw/dma/i8257: Add a mandatory 'dma' link property

 include/hw/dma/i8257.h |  5 ++-
 hw/dma/i82374.c        |  3 +-
 hw/dma/i8257.c         | 89 ++++++++++++++++++++++++++++--------------
 hw/i386/isapc.c        |  2 +-
 hw/isa/lpc_ich9.c      |  2 +-
 hw/isa/piix.c          |  3 +-
 hw/isa/vt82c686.c      |  3 +-
 hw/mips/jazz.c         |  2 +-
 8 files changed, 72 insertions(+), 37 deletions(-)

-- 
2.55.0


