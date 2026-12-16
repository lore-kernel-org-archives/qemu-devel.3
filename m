Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB524606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k1BWy1jt;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cEbSSV0Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBB-0006LB-3K; Wed, 16 Dec 2026 18:13:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyB9-0006KX-K2
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:12:59 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyB7-00021Y-Np
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:12:59 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6elm461350
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=N4F92CkB/BOLyA0ViEtqVe
 8RIGK7u155X0UX4QMKwGU=; b=k1BWy1jtUWl+zvhIRYj1sJtMONC4Y1gO0PSyTZ
 iRZuie6E2LpCvD7M2F8FW2kVfnqs66eyrvAitCZUkB0phAt/G4tcQ8yky+vcY4vZ
 AFlVMs/bvJI7zspquUMIkpy3L09UPb27f5tdgIO8xK9Yg0cIouQvTN9pC4lcHDqo
 2zSa++ZwyvTTcvWNe3s2c5NWX3lzAg1FRc1xTZENWnpfkSf8whrhP2Xl+mAmr78F
 hUq7ysvGCckZhg/w0VU93+nCCP90Owcz/ff6wjSXSI555Q1Q3Phta3PnrqsGv5BC
 H9/4SacAp/Txnd7OB8dJT2z6khG/D7EIrzie6RcB+qr9JZwg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhcra-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:54 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b5d5f81059so72695c88.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462773; x=1798067573; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=N4F92CkB/BOLyA0ViEtqVe8RIGK7u155X0UX4QMKwGU=;
 b=cEbSSV0YqqGeTeeeKUgLd7UNClr2pTned9XKhQy2ZhBPJw0W8Q+12cz3YAEPNfKEq0
 RE9rcoW17gWI5ufnOM7o59YidwhU+3DReFHyI38q15TnxXKhq7pGCyQSlzmsW9nLr8k5
 9yZNWXvyA3BINIWKrfrMMmxO+laY+xxMhUsEZpHq+u1hkxa/RjmbM/+SJ/m33uMKmIMc
 OOA0QrgMJgxWvzesnNvokBiMNLxPjvhXCNOrAOa+a4opTQ9rHrLvGcVaO84ATgF1f10s
 Psm65vmSrsNHqvc0y2EroW8N4XiLBxIPlO9eORVl0lOkxi+0bk9O+h2+nIb6lpni12uA
 y/lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462773; x=1798067573;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=N4F92CkB/BOLyA0ViEtqVe8RIGK7u155X0UX4QMKwGU=;
 b=FYDXlE+I4UKr+/YPP4V0vbgAq08sX3Bimhk0rdeBU92gcA9UrgZ5GYqY1dh1GN7Ahu
 vqwIVsARG+ndGcq9xicCh6p/MRh5vGlvZ4UVzba8L/0ca2me+JmgoFlksK4o6GmAC4zb
 UQD/u0q5icvTUzRtRZFda97QinligNvBLIDw5/0k9B+SnKga685+oWYBd7ogOcilTtBZ
 LKezyqSB6qkkOr1zOjzhv9WXV5Z2CxjnCWZTKnvyK2T+JfMjB8sB1mZzEHRP65PvB/WF
 3LfHPamjlfVMaIKUQEuG9jDbkZGjEXvJmC6U5LJk16zGl1DR9JBoozjOpG139yPBcqc+
 c24g==
X-Gm-Message-State: AB4q+uFQbTYTE751rwsWjgqAbErEUldZo/mlIX3KPboopibv33uzzhKc
 BMrFrGuK1c6PjFCmSzBsYLeO0GRipYiKYQO5X4ksZLOdh6US2lBbLhe/3V0biJb4dhrqT19+W1u
 8xHDF1/O1idSTZ0qnDsZSoqScdt8MQKJXc7xbN2voP4rT6OplkavJspE9Ombx466aEg==
X-Gm-Gg: AZFdTZfc+bnjL6ns4Crfo98fvsm4Kvq2BvCJzFfZObzNIBRYhFjqS7ypE44X9JwJGhU
 rNvr+fApL/Th1N9ZXuMBSdunYCYfJKN3sjLqdRtGC/BK2ByEkkq5O7ZAXS2246XQdaVeprUzvBT
 oBYbN+KP+ZP6t1Bzyt/5S4X68P/tYSrG0NHghv6B5kfUH41J67vM4KDd2hJ5Dv8P1TEkg2g7LUi
 X/VXZ8Atp/JH8jpXWNt9Od7UB+ulVKX7fHuDYi5fCm7gH4RluKkzU0WOBLWJVK07pK4WVGpmI8S
 S+iVbeWeqyIPqUsz7/q32qo07qXtEaaOztByzuh9c0GsNS2Mu9bDTrBe398WjCmSycR2Rcd63T3
 vjB4PiUI6WtfD2EpeWWvnJXAxeI38uTufcg1aFxFxuRupPxN7AlvnjzfVsBLNgO1Nn7Fxql/KmD
 mOsLvcUvxrzSXCQCtY77hOre4Gt+CRNKx7q94UsGSXPZVn
X-Received: by 2002:a05:701b:271c:b0:1b6:2cac:2268 with SMTP id
 a92af1059eb24-1b85897fdd4mr3843246c88.19.1797462773180; 
 Wed, 16 Dec 2026 15:12:53 -0800 (PST)
X-Received: by 2002:a05:701b:271c:b0:1b6:2cac:2268 with SMTP id
 a92af1059eb24-1b85897fdd4mr3843230c88.19.1797462772583; 
 Wed, 16 Dec 2026 15:12:52 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.12.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:12:52 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 00/15] heterogeneous: remove address_space_memory from
 hw/dma
Date: Wed, 16 Dec 2026 16:12:17 -0700
Message-ID: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: MXfviT2EDNbKKJ_OtKEgHFg4nHpk3qnD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxlOftvNwvmqU
 rqjfzJy4vlkBolqnqsaB7G6iO0hottwl6SkOtccFOriBg0xuVySo5id8Gtd6Uso+o9++49vZEl+
 FElTkRJy+TjC/ZgcDvAEtQM/T+yKAbc=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b231af6 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=PIIerYptlFlbp_phmZgA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: MXfviT2EDNbKKJ_OtKEgHFg4nHpk3qnD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX79JC1ZKCZE+L
 huhTlguYdNStGP+ElJ2eXdOvgbOXbiBYFWSZ9blmQyabXCeSXDepsn3FAYoeASe+dOFP6Iucm6m
 mini29Tu16LzyUd6BDYs5uM6o5PV3nkoKFEUHHBxfUwLDoff3HblK0h57xgbk+TaEW9THMEnyfc
 NPh2+mZa17MtTC7Flx83VcG73wxgJRbS9jX0g7DqNVItq7g4NO2kLoQ7RmpYclYVNDYuhWBB7Fm
 QDqmvRvF6JDNLUbVvfPM0hgrdReESioNSqRix2YK6KF5WK3YTstU/vGAKgi4g5l7uRrs8lGERBE
 BYVRimb0195d2PNkPOYlX8N5CmPspu/p95x39VUHGL0KhxXDTbZ4ZGpIv+tvbDfU8QR8h2W/u4J
 4C6jv83QBt34b/LQUtnQHhMau8Z/C7l//tGBrbp62v4BNazIgmN+O2vJT2XWWelBn+5r5XIg7tU
 gZRYXwMjSFB7oF/ZJWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160092
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

This series is the first step to remove address_space_memory and
physical_memory_{read,write} from the codebase. Indeed, with heterogeneous,
there is no notion of global memory anymore.
The long term goal is to get rid of get_system_memory also.

The plan will be the following:
- create a private address space for each device access global memory.
- When device is non user creatable, pass global memory region as a mandatory
  property. When device is user creatable, keep a fallback to create the address
  space from get_system_memory().
- Once all the devices converted, we can add a safeguard in get_system_memory()
  as g_assert(!target_heterogeneous). At the moment, it's a "silent" fail, if
  global memory is not set, you just get an empty address space.

For inspiration:
- https://lore.kernel.org/qemu-devel/CAFEAcA8LnnAnTqSw5Mm_01KAORn9qVnNsWbouXpJ6X_B=sZ0hw@mail.gmail.com/
  From Peter Maydell:
  ```
  If you find the SoC device models you're using hardcode use of
  system_memory or address_space_memory you should treat those as
  bugs to be fixed.
  ```
- hw/sd/sdhci.c is an example of a device which already adopted this pattern.

Let's start small and cover hw/dma folder as an introduction.

v2
--

- use errp instead of error_abort
- code style {} in soc_dma
- s/dma_as/dma_axi/ in xlnx_dpdma
- s/i8257/i8257-dma
- use const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED in sifive_pdma_run
- s/sysmem/physmem_as
- s/Rc4030DMA/Rc4030Dma

Pierrick Bouvier (15):
  hw/dma/k230_gsdma: use own AddressSpace for DMA
  hw/dma/k230_gsdma: add a mandatory dma link property
  hw/dma/pl330: always create an AddressSpace for DMA
  hw/dma/xlnx_dpdma: use own AddressSpace for DMA
  hw/dma/xlnx_dpdma: add a mandatory dma-axi link property
  hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
  hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
  hw/dma/i8257: use own AddressSpace for DMA
  hw/dma/i8257: add a mandatory dma link property
  hw/dma/sifive_pdma: use own AddressSpace for DMA
  hw/dma/sifive_pdma: add a mandatory dma link property
  hw/dma/rc4030: use own AddressSpace as DMA translation target
  hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030Dma
  hw/dma/rc4030: add a mandatory memory link property
  hw/dma/soc_dma: use own AddressSpace for DMA

 hw/arm/xilinx_zynq.c              |  2 ++
 hw/arm/xlnx-zynqmp.c              |  4 +++
 hw/dma/i82374.c                   |  3 ++-
 hw/dma/i8257.c                    | 34 +++++++++++++++++++-----
 hw/dma/k230_gsdma.c               | 43 ++++++++++++++++++++++++-------
 hw/dma/omap_dma.c                 | 17 +++++++-----
 hw/dma/pl330.c                    | 26 ++++++++++---------
 hw/dma/rc4030.c                   | 38 ++++++++++++++++++++-------
 hw/dma/sifive_pdma.c              | 35 +++++++++++++++++++++----
 hw/dma/soc_dma.c                  | 14 +++++-----
 hw/dma/xlnx-zynq-devcfg.c         | 33 ++++++++++++++++++++++--
 hw/dma/xlnx_dpdma.c               | 42 +++++++++++++++++++++++++-----
 hw/i386/isapc.c                   |  2 +-
 hw/isa/lpc_ich9.c                 |  2 +-
 hw/isa/piix.c                     |  3 ++-
 hw/isa/vt82c686.c                 |  3 ++-
 hw/mips/jazz.c                    |  6 ++---
 hw/riscv/k230.c                   |  4 +++
 hw/riscv/microchip_pfsoc.c        |  4 +++
 hw/riscv/sifive_u.c               |  4 +++
 include/hw/dma/i8257.h            |  5 +++-
 include/hw/dma/k230_gsdma.h       |  2 ++
 include/hw/dma/sifive_pdma.h      |  2 ++
 include/hw/dma/soc_dma.h          |  4 ++-
 include/hw/dma/xlnx-zynq-devcfg.h |  2 ++
 include/hw/dma/xlnx_dpdma.h       |  2 ++
 include/hw/mips/mips.h            |  5 ++--
 27 files changed, 265 insertions(+), 76 deletions(-)

-- 
2.47.3


