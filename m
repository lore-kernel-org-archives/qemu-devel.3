Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A20E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nXbv1bTp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBgbtdwt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48W-0002bk-6W; Tue, 08 Dec 2026 17:58:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48U-0002bE-9Z
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48R-0000oz-Vj
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:14 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KjmZV025313
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=UqIoQ8liIwB7Q4MmUh73n0
 q+Uxm3BomHlsJI2chzMmA=; b=nXbv1bTpsd6Sdp/wIBWPoQwtixd/mo2gfWRwKa
 IN/w17Cek0KNvwFOi3bGzqnewJ5rbixKaQtHjjjf+RAVEgaiBndYrOqsmmkHX9m1
 QuyepkNSlINVZSOHYXGAsdAk8bSTTYLzKAgFFUMiUUfWyDqtjKhDURonv2Idyx+F
 VOM0vHrddIqkA/P3IfS9l93gWIDAnRqWb25AIqrVs8xiCi/9OK9MJBI263HDbRtG
 59RsZCQdedRFne+l5Cak7N/K+txll5b7PgZCOFn2sLMS459YJ2uhHDu2YK61AP3c
 8/Z1FEO9Q0RgHJ1VVcHdLzlxdAMNoFNP/jpzQbcfgd2x1e8w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer8kc9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:09 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-387504b29bfso814325eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770689; x=1797375489; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UqIoQ8liIwB7Q4MmUh73n0q+Uxm3BomHlsJI2chzMmA=;
 b=MBgbtdwtAtlXyyRvsGFPmPLSd9/J0XL33mk1PQvEYHDIh7TOa6blZ9n9kXkFDfWpRL
 g/YzaESeGMHw2NlXfvaUnrxogUwz7uRTnxhbsLCIEvef+ucwWeS731MejcDP/dIbLz5Q
 PyxbakCId4OvqNb6HM6KdUCzwQyo4D+Sz8z0p2c++ue9/e0YPGycLEpI/7KORyk5b3yB
 u/0q6t1WPk6lWEjzl7UJYKitT4MLUf6QHm6xZksqxLng1gcqJtd7SEZjFA4CipmAOPei
 j4SJT1kXffg+i6DwAPAQ/sf/BAqmtoV5G0nzdCEfg1bwv3GhTQpBo7/E5Hu8RGydRmo1
 MNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770689; x=1797375489;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UqIoQ8liIwB7Q4MmUh73n0q+Uxm3BomHlsJI2chzMmA=;
 b=hOAiLqSECD6GHlrErQaxsVKHZbgfXvxkWskHPEXtGnRZHSfKLVUek+yqOLX5fCIbzV
 IdtSvcVuL2avIfb4jHwfiay71QhQEh3hyWutki7mXS6qwu31oLaKczcpQ0f+iXjFysmz
 H+E3OKcAPNGiPYdk1tjfJ+K217RDTTNgoeSDcY8Mt5hEomfY0m9ywBpOFnzXCO2RZaUL
 EwN+wP8nGKGshb/tkvj5W7gIFQOLzUXuD9QoBZD6SeT4PMEgEIxmc0MAAnz4vwv+m9FM
 J0qdMVHm2Fcwuv9ViYwKTT4Hq7wrac+/GaMgLRiTZ915XfdlhEI7EJc8kSu9xnz7LOBP
 fnbQ==
X-Gm-Message-State: AB4q+uF6QNXO2ozktFZwu6NYLaUj2iAv/v1f3e3xz2tUik5FXvgz71yC
 EG+3/tIfTyeG+i9HeMjOrEjqWk7m6N7+8cKYzSqxJK7149Wic2JJa1e0iFWSiz7gXRaEfr67uQE
 8GuiaQHb6g9O/ZvFV0qJz/WMb2ZGtTZZCVERncGTVQQPDWpC2i8qzL18HOsWZYPTWfg==
X-Gm-Gg: AZFdTZfRGkvwNOvwQy83Fr3DCFq67hGLIYOjwIi+9akkvq4YnY2L8XMqp7MaYMrW9qv
 wx8ILvEy1dC09dWgaAahy/bU9zaIgW1EKPtwRbVFZLOAt8iuHrDxWK0PCW2vIPVaLs+5bfrPCH0
 ZS5WRZXHc6nKqddOi/GMs50Im9qhGvcUkim1r576rfh5HyN2DK2ay6H9Jhf25Py1/ZLacbhihCT
 32scET48T+JHHFQUSDLsj+xFIJ+QuSeG3aP6fph39TPM9FFrpS/0kuAbYea82LqSfzXHVbPi+2/
 iCF0NAKChbYpOsu/x51SsRJwX9DCD+poF7HsdwevVZd8gchdNCpCTuXdLYRQ3D6wxdUltl3vuvX
 f5G4qP1nTJh6HwjxxFwe3/ZZ92h0sj8YLv+abdHzT8VNJuCqu8ipzo2U7n/7IAv5ZPtXoy8BTaS
 nbg9iUx9xu9wSGOx8HtSsNXFlszC+MbCLwNg==
X-Received: by 2002:a05:7300:e9cf:10b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-389bc391f8cmr835756eec.30.1796770688456; 
 Tue, 08 Dec 2026 14:58:08 -0800 (PST)
X-Received: by 2002:a05:7300:e9cf:10b0:385:ce95:2e14 with SMTP id
 5a478bee46e88-389bc391f8cmr835729eec.30.1796770687770; 
 Tue, 08 Dec 2026 14:58:07 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:07 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 00/15] heterogeneous: remove address_space_memory from hw/dma
Date: Tue,  8 Dec 2026 15:57:46 -0700
Message-ID: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX/XY6RNVV5Sap
 GQZkm/MS3iNaxtYrhjwTNE1lTiLA4x92SbR/zO6nHbOQpE55Mq8hmXrkLqYxqrTz0E/tmOefyiC
 O4DmB/08+i6Sk7f5PRIjdRHJcAXdlZkZxqO7S06XQSdOD2qRUOa50mg64W8kC1ldfg1Nf2dz3r8
 L/fVpXthft5N3/4xbjgAz5qQ7aKz8jacTNzd7WGGlkAC7B/RIeMZa+BrdR/fg2dM6u1bnlgZNaN
 s2HsUfOEZ5bxL1QTsu/L5ZmZzRP0hwcZk9PXW4VZJLF0KIC0py0yE66QJ+5e2yljC1RWMmOY1pA
 haV3hC7Kk/LCtqGyaTug8GrUpE9frgpIZsH68GvObSdgsfvKtLkwDeDxkyK6fM0BPsOz4hzNAyO
 euK1fq9vZfDrUas8pjIRthdRjm3nyAf7Q06dPi/ki7U9sCrRFoS/CAoMES1tnPQbzp61ic1vzSb
 hLtqu7mxZVbCtopamkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXyPCcoFu07aTu
 8YKWLNAoOs5J3ptbgBS5aAey9QFkVVoWxDkinaaTJ8FVD9NivSM3snlwTVVnoHZduHUL36a0clm
 +iiMpcOIyaDn9J5sHkmWi2OI7IgY58Q=
X-Proofpoint-ORIG-GUID: vhW6kjTiHwvcb4aPcHlSrOBxPYIggztN
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b188b81 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=PIIerYptlFlbp_phmZgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: vhW6kjTiHwvcb4aPcHlSrOBxPYIggztN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

Pierrick Bouvier (15):
  hw/dma/k230_gsdma: use own AddressSpace for DMA
  hw/dma/k230_gsdma: add a mandatory dma link property
  hw/dma/pl330: always create an AddressSpace for DMA
  hw/dma/xlnx_dpdma: use own AddressSpace for DMA
  hw/dma/xlnx_dpdma: add a mandatory dma link property
  hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
  hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
  hw/dma/i8257: use own AddressSpace for DMA
  hw/dma/i8257: add a mandatory dma link property
  hw/dma/sifive_pdma: use own AddressSpace for DMA
  hw/dma/sifive_pdma: add a mandatory dma link property
  hw/dma/rc4030: use own AddressSpace as DMA translation target
  hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030DMA
  hw/dma/rc4030: add a mandatory memory link property
  hw/dma/soc_dma: use own AddressSpace for DMA

 hw/arm/xilinx_zynq.c              |  2 ++
 hw/arm/xlnx-zynqmp.c              |  2 ++
 hw/dma/i82374.c                   |  3 ++-
 hw/dma/i8257.c                    | 34 +++++++++++++++++++-----
 hw/dma/k230_gsdma.c               | 43 ++++++++++++++++++++++++-------
 hw/dma/omap_dma.c                 |  9 ++++---
 hw/dma/pl330.c                    | 26 ++++++++++---------
 hw/dma/rc4030.c                   | 38 ++++++++++++++++++++-------
 hw/dma/sifive_pdma.c              | 34 ++++++++++++++++++++----
 hw/dma/soc_dma.c                  | 14 +++++-----
 hw/dma/xlnx-zynq-devcfg.c         | 33 ++++++++++++++++++++++--
 hw/dma/xlnx_dpdma.c               | 42 +++++++++++++++++++++++++-----
 hw/i386/isapc.c                   |  2 +-
 hw/isa/lpc_ich9.c                 |  2 +-
 hw/isa/piix.c                     |  3 ++-
 hw/isa/vt82c686.c                 |  3 ++-
 hw/mips/jazz.c                    |  6 ++---
 hw/riscv/k230.c                   |  2 ++
 hw/riscv/microchip_pfsoc.c        |  2 ++
 hw/riscv/sifive_u.c               |  2 ++
 include/hw/dma/i8257.h            |  5 +++-
 include/hw/dma/k230_gsdma.h       |  2 ++
 include/hw/dma/sifive_pdma.h      |  2 ++
 include/hw/dma/soc_dma.h          |  4 ++-
 include/hw/dma/xlnx-zynq-devcfg.h |  2 ++
 include/hw/dma/xlnx_dpdma.h       |  2 ++
 include/hw/mips/mips.h            |  5 ++--
 27 files changed, 251 insertions(+), 73 deletions(-)

-- 
2.47.3


