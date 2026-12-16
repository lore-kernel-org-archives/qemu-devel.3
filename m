Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8912C606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A3Iy9muR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YIesdT/S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdd3p-0004AY-9e; Tue, 15 Dec 2026 19:40:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3g-00047J-1T
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdd3b-0003KJ-0Y
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:39:51 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG0EVqi1968157
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=PwM8p1vwG4Es5Esuffvt/l+P43+m35/iWSY
 yRwfVmhA=; b=A3Iy9muRZaI8pA8c3wTVMK5J6HYxkXzvyPBZYeLKAgmeRP7xCND
 /7JMRPeyA01kNXGUpIBHfsmlxks77aCiViuPmPtUVn2moI8c2oqqVNSS3tIgaxZP
 6E1+W7h3dP1sti6inpg1z/kjED6j0NFi7+GjbRledp2BNq+YYQoKMmu8tpB9V5Vu
 gr2tCxpNJj2mm4pZw16PF8YX3R+LIUa5mv/Yfy053rv+xsw9sX/t9fpkO0zKeQC0
 AeoWg68NaQQ3qBu51xep7HGa7tMyEqRj4b2Q0JlJnnfnNPWUxmV3q/YCv39V2zyQ
 TLTrBGLSvAkkyih/HVBnt3EncLDjDtjk87g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7r2bj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 00:39:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-560292e4c75so26853891cf.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797381581; x=1797986381; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PwM8p1vwG4Es5Esuffvt/l+P43+m35/iWSYyRwfVmhA=;
 b=YIesdT/SpoOaI2sP0Ej88oijE+a0YfKw2cKEdXeQgXSGyQUJzbx6MSCwMyFUBafgHw
 oDrKLR8ofRwqccfFJ42HJhGwMS4WwemTkkzjlQOSHwmJ7fzPwg7MiTHJo0/Kgn5id3Wf
 2ya+eDyQnOhLuD/G0x+btENMiMoE89+Skgek18ziTjGjATB7LH8vuWbDaCFLAv5TiN90
 qu3aftfg9gKi/jK3vw6iGWCMzQinz5Bh85UniFD47scc0R65LrLEKpXvv4sLVVuadiT+
 NMl0dseEZg5WJjeoTB6Kki0MMZmoAZ2SV1/aGpFxITIUSfvtOOmlMI41p6iMszmkspXy
 s4PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797381581; x=1797986381;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PwM8p1vwG4Es5Esuffvt/l+P43+m35/iWSYyRwfVmhA=;
 b=q01N8hPeQC96L6v0rCfHm4DgW/2bpX+Xd3sjLiZe+cCX+z3NiqQrx7rFTlJjT5NMC4
 7Qh4/NZjLTFqz1O+4gSIPn1axaJz6GogpxpQfIzP99t6ICmQKAs+D2meKDGsPWPh5/p9
 enfP4I9Ti8EBsLVirfhVHCiYHDg8XTXuwChuiffvjMcwvakAtyLp9PPyv2ljzhn1AUMH
 T70+bDFreQYUzB7zf8i1iuEO1ISwb7ousS8M+cBOZYNYtZX19SD2tmEpMRDRxTqfCTPU
 WkvXJLvvdM2q0LvgGKaR5aX0hS3nPIxompsUIYQgHySdifNMBuQAw24mKL+qzr/QMs/k
 8qvw==
X-Gm-Message-State: AB4q+uFltW/XgyBS1D6hqOSNs3otrMVH63+znELX/1mwkHioJUf6tlhe
 lFwEdGdxykLdmVIxAjLT1N60l2LhhDea/YFiSFkQIfGKv4R5Xbdxb2xswD9+0lsOJPxwuHR/+V5
 G1GYVLPwZt+yazwXpTg4RwTkjBC0XnovJkL+jhS91eYEu0sXbUIDFND3kLMrSd8AddA==
X-Gm-Gg: AZFdTZeLncdognAhRcjbXaw8NTAIyPGnzMK4kY0Rr6qmWniDblwng6dO56RtmeugN5u
 fFwGRSoMhj1uT1t+iGlpg90lGtAhQRCw8G0YOy69na7C7x99vocnFtY1LezCc0On4fw3YWePgZk
 iNU7ke2O0xpklahHQ8fXic4n87+CA9YBj9kYPfJrhGiSU2U/XObn/hX5SyOmPPq1KB0VMaIAnoT
 70RdkZL8RXv1cLAgSMVigo7Iz3pBTKPKziWYugEfGgkaf5iaaHCNajvI7O/khZ/aYTa+qnlhH4X
 ZkfZEDvYFVzC4Ydrb6Q9dT55nH1I5ZzGwghMb8Tui11tKRBOwC8aszB/pzjq3ssX2atzT7gH42N
 zxQZrP3aPA23cW01fW0Q1wrBDJSPg6CbUPqEN8llQkF2YHgh7/KEXu5HPour/NNVgC6yWUiH671
 +QUqWwwThByYky5/2EM4kagcVbII2goeDlnB5Sj4XIuQ==
X-Received: by 2002:a05:622a:1aa6:b0:55b:f4da:4626 with SMTP id
 d75a77b69052e-5603ddc027dmr22983371cf.41.1797381580673; 
 Tue, 15 Dec 2026 16:39:40 -0800 (PST)
X-Received: by 2002:a05:622a:1aa6:b0:55b:f4da:4626 with SMTP id
 d75a77b69052e-5603ddc027dmr22982951cf.41.1797381580204; 
 Tue, 15 Dec 2026 16:39:40 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09dffdsm7151491cf.14.2026.12.15.16.39.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:39:39 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH v3 00/11] target/riscv: Gitlab fixes super pack 2.0
Date: Tue, 15 Dec 2026 21:39:23 -0300
Message-ID: <20261216003935.8783-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5V2U/L50yhYH
 M4gT8Jygel8ZbO8Ndmpi/XEmJ/i/FUhVmrDP/idhLJyhcjnw00kkHXmG7I+EL26r9g3QbfTKgnT
 AH2EB9rWcEImdnfTG4HSxya6xlY+Ickr8CphqjCLV0F5P9wH4T8oo2ZQIS5ZBK33ktxQ2h+R3tv
 iThc26Iv6vT6EQqkhNnJ/HOHF4USsSnghrwcp4XElfum3RAy1EeZOTpW4nU7JQVXnj+uJYoXjCN
 FFQjwtrJSb9NWusy8yAEFZ5k4iL4Fzyy8+CJ6YCt5n4W6Yf3MH/524VbWrs/54U9qOBg6IKLFJE
 OKyjhIqpIGhZMRUESYdFnLE6Wsnv2DtvhRfwPnXtLBRTLbGx593jwLz/aTeit/iIJY9njRPCPUZ
 auUZlcbKJKWxn7itB2/UA2WpcUuXsFSlhryWxMeHpRmfD3ZepkQ9Tc3WoSNSHrXcs9WWjIG7Vd9
 tim+EM4ysTXR2Okx68g==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b21ddcd cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=xM3FzLwGEKB_TPmVm5AA:9 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9Nn/BNggruGN
 eoqEg942hNSJW1FgGVrBw+HnLvB6kpQyCPJne1OVdPJBM9tL713EBf8oc3hddf5gTTf+nJsnubD
 o8THIeL5tCIWkkV9DUXuE7C+Lf9M0zg=
X-Proofpoint-ORIG-GUID: LAVDo0GoyqOkjbWcOC4HLpEDZSrQGEDf
X-Proofpoint-GUID: LAVDo0GoyqOkjbWcOC4HLpEDZSrQGEDf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

Hi,

In this version we removed references to AI model names from patches 9
and 10.

No other changes made.  Patches based on alistair/riscv-to-apply.next.

Changes in v3:
- patches 9, 10:
  - do not mention AI model/brand in code and commit msg
- v2 link: https://lore.kernel.org/qemu-devel/20261214162923.3653-1-daniel.barboza@oss.qualcomm.com/

Daniel Henrique Barboza (11):
  target/riscv/csr.c: make htinst writable
  target/riscv: do not write hstatus WPRI bits
  target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
  target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
  target/riscv: remove fault_pte_addr from get_physical_address()
  target/riscv: check excp_cause before using env->guest_phys_fault_addr
  target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
  target/riscv/tcg: use 'write_gva' to write mstatus.GVA
  target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode
    traps
  target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
  target/riscv: accept zfh and zvfh for fli.h

 target/riscv/cpu_bits.h                       |  11 +-
 target/riscv/tcg/cpu_helper.c                 |  84 ++++++----
 target/riscv/tcg/csr.c                        |  30 ++--
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |   6 +-
 target/riscv/tcg/pmp.c                        |  31 ++++
 tests/tcg/riscv64/system/meson.build          |  50 ++++++
 tests/tcg/riscv64/test-fli.S                  |  89 +++++++++++
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S     | 113 ++++++++++++++
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S      | 129 ++++++++++++++++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S   |  84 ++++++++++
 tests/tcg/riscv64/test-hstatus-wpri.S         |  53 +++++++
 tests/tcg/riscv64/test-htinst-w.S             |  54 +++++++
 .../riscv64/test-htval-zero-access-fault.S    | 143 ++++++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S      |  91 +++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S  | 113 ++++++++++++++
 tests/tcg/riscv64/test-pmpaddr-reserved.S     |  72 +++++++++
 16 files changed, 1105 insertions(+), 48 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S
 create mode 100644 tests/tcg/riscv64/test-htval-zero-access-fault.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

-- 
2.43.0


