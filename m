Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCDE606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fzGeMMZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzUZXo9a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbRbY-0007sP-OP; Wed, 09 Dec 2026 19:01:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbO-0007q4-59
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xbRbL-00033a-Ne
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 19:01:37 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9I8PAA513613
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=VVkJRRgRZhlDLWa2QEEuM5APge/e7hoMXrs
 0RzvznFE=; b=fzGeMMZvHGr9/R8h03dNB4mlfxfR9LMw8W7u0QLfPbmV4+DNbdQ
 6WKNQaEtPsUrI3CdMWCDUnnqjL0ejChEeZCddc48+c2NA33f7N4zh7xLwbUqGl1l
 m82COOdNizTikXMbeCZV/Z8OkBlLHrdL++dkdKQkK12R36pXaawB6e7wL2xYDIEt
 EhZoVqroFofq2VN4FN2t+vxkqQ6Mh8gf86BpRrh1HalgPL8/zLXQr+JXOMM2SkZp
 JPx0oghWe4H4cKs2bMtkLYRgwfyg1Zsg1XUZD6dSuLtyxa5pLdENS4cEDVGrRS6R
 gcmMmaJgrHAZqxHitS4Z2yfpx25QTn1rj+A==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k15aa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 00:01:25 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d5f78210so628956d6.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 16:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796860884; x=1797465684; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=VVkJRRgRZhlDLWa2QEEuM5APge/e7hoMXrs0RzvznFE=;
 b=AzUZXo9axACm1mVkRxxHEeFk2UQ4EGPqi/p/1hfBxdLzxPaWUI0iRk0jAum+kCLJL2
 rsE8t78Gay/m/JiHpfcVJNCyw6Bkmh/7nhRW5riecOHp18+cXr9sisHXzvquLU7Vb3nU
 jYidOWAC6GzHEsjSrKSeVcqYycBCXwOpWIAZ8uZ8IRM0+Zh/QN2mEmSV8FCaP3zte9+s
 pCCQmoGaLaFQWTF/n3ZFAbkUtBHG4CzV+YqL+srHAh6vW/iaejDjW7nOTKmZqTXWvHAS
 HpdqL9FAPgJqeiCKMLbkKR2Z/9lWW1DoSeJOVCbS7flZwuKAfzcNtuqmYnTPtsUe7mOp
 0sAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860884; x=1797465684;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VVkJRRgRZhlDLWa2QEEuM5APge/e7hoMXrs0RzvznFE=;
 b=MoTlYpMkJlj2l1R1qfcG6SvHA7fol9hKXMZmHs4a75cDOb/A/c1eekrSfNSqGWDq6P
 lIaxXuEGtP7nHsBq7isZ3gjZaq7bh+QAiPKK+sDuCr+mhh/QwtYMk6tzWSS6/a97xHxb
 DWcmmuT5P9YMDwbhdMBxsXUzp0TXWeFmbbYxmwn2ewHvABpz7DmU/aE+DkdoE0ju+2zI
 U4z/rVpjhZtMfKTc3rwPW8jGVTg4TdKf/5eNepAXFrRIn5uzlfuHVtIR79/hY6DX3YeL
 J3SogUNfAJXu+0KSyNtlaogoMritN4Jx7zI8cBrBi+x2n7ETSyo2Cm630QHC28jKd4Ld
 3P5Q==
X-Gm-Message-State: AB4q+uFNHlwtr5o+/04odvy3JbIwTuRM/3u0V1xDQ0L35iLoW4JfcpLI
 iFhAbTqT11sU/ME2+geDIr5K6rmBHvRTenIoH/fHJxbUaiVByDGVUOV7VN7QJ/FsjrRI1X57qaX
 zF0pTC1bwGMT2GAbs3rXSUVDFTn23ICf0TKe5kgWesxSqVsv9966tQ3Ox47tYayMX7A==
X-Gm-Gg: AZFdTZeqKgmZihnIYw6yEQUwhxXTQKDzbHeFfWB52CcoKVJtZUPfZIHnXgiyu8+mjXm
 E/GPmtWP7kBZhiCeiSod258LVxASq/7HtNKpCrSS3S19twJsf+KlBOW2mgfhjOZHFwtwysEFQqL
 xyJtqKTQVczTGgLzaGYNu9WxOIcR7WbvO7mWaHzq2gUiLoq/VDn/W2huxMMjZtCsUlul2uSCmfw
 5CH1APa2ZYzcLZTNFWDrYQ7rML5WmmLe+ffSNwv8EJptB0k9AhLYZOOe3mcquQJWwKwkpJHyRJ7
 d5Ao3tiBjxsgLq+1vEDwdsVvQoAB47lSZds/+lhroF/3VLoJ5ly8VW7tpWD6tMjRNnNJ7cOmWLO
 hDJtr0qMcYaZ9UHa6L33ZMnl6HX+EAo27V6HGPbO+eKY5a+vYr7kmWKe1i+h3kfQViW1du94HW1
 dKDw3A7OhBarQ=
X-Received: by 2002:a05:6214:8408:b0:923:c545:aa48 with SMTP id
 6a1803df08f44-923c545aab8mr46267586d6.12.1796860884445; 
 Wed, 09 Dec 2026 16:01:24 -0800 (PST)
X-Received: by 2002:a05:6214:8408:b0:923:c545:aa48 with SMTP id
 6a1803df08f44-923c545aab8mr46267236d6.12.1796860883940; 
 Wed, 09 Dec 2026 16:01:23 -0800 (PST)
Received: from QCOM-UWl2o8bcGT.qualcomm.com ([152.250.131.216])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3027d55sm29238246d6.5.2026.12.09.16.01.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:01:23 -0800 (PST)
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, liwei1518@gmail.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Subject: [PATCH 00/12] target/riscv: Gitlab fixes super pack 2.0
Date: Wed,  9 Dec 2026 21:01:06 -0300
Message-ID: <20261210000118.1212-1-daniel.barboza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: F0dBi5jJgtganYnIhw76XZWL9kxPnehw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX7kwMK7pmP6G+
 /jSv784YB+F7IdyeXNnpSsNFsg1l3cbTfC47yacr88lc27/3Z/2bTUZ9cewinrZAYnIAeibCd2t
 SmVHsEgnVLfnWcvOqafEJmhl3TD6lE8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA5MSBTYWx0ZWRfX9/IL/oF/ZuH4
 h/TA1J3KgEIXF4zh78CwB3MAXbjKNd5ISgpG74NQXTua9kMSAHdUlv8xpGN1tx9/3fzN7tIluHC
 zaHtf+lxb3ezyG1tm0TfICQB94BW4g3JTvBlSHYtFVV4BswFJbpN+QRfYXs4Bbi6e8vNMir4Xe1
 eYiZ12Zb53cvn/LkwttkTRunaj/NQa1QRlxnUVrQxZJO6a6lsT5pXxkCb4VgW16vPq3tPDA+sYl
 mzdPhWKCAcn5ML6NJl53z+CrJg+vmL2u092Ug6zToWTAU/oGCW3BEoG1uFoJRY5do8D1aVkucG8
 SzgZK5u/GG9AbXBUyipfySWaSzXX3nt23hYfUUflghzHMPtZKelM8NcE9GOc/CphBc0FTtrgvpR
 iVfEQPa6XRwu5UA32YbGBblxgUj4ezxEVqWnvHMjmicfrR+K1C5Fuu+1sbemDQGeNlgZBknuhnF
 RSOOHWMnEoXf9yRqpgA==
X-Proofpoint-ORIG-GUID: F0dBi5jJgtganYnIhw76XZWL9kxPnehw
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ebd5 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=wX2dV7Am6Ph+F2OxIKrMVQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=p0WdMEafAAAA:8
 a=vG0VEwXiun-x23e7nKwA:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090091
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

In this fixes collection we're handling the following issues:

https://gitlab.com/qemu-project/qemu/-/work_items/4953
https://gitlab.com/qemu-project/qemu/-/work_items/4954
https://gitlab.com/qemu-project/qemu/-/work_items/4965
https://gitlab.com/qemu-project/qemu/-/work_items/4955
https://gitlab.com/qemu-project/qemu/-/work_items/4813
https://gitlab.com/qemu-project/qemu/-/work_items/4594
https://gitlab.com/qemu-project/qemu/-/work_items/4951
https://gitlab.com/qemu-project/qemu/-/work_items/4815
https://gitlab.com/qemu-project/qemu/-/work_items/4684

The reason I'm sending a fix pack instead of standalone fixes is that the
standalone fixes tend to trip on each other if applied separately.  I
think this is a more convenient way of absorving a huge fix volley in
the tree.

Bugs were fixed in no particular order, although this time I tried to
focus on issues in cpu_helper.c that were hitting the same code area.

I made use of the brand new "AI-used-for: tests" trailing in a couple of
patches.  The reproducers of some of these bugs are too annoying to
adapt/reproduce by hand.

Patches based on alistair/riscv-to-apply.next.

Daniel Henrique Barboza (12):
  target/riscv/csr.c: make htinst writable
  target/riscv: do not write hstatus WPRI bits
  target/riscv/pmp.c: move pmpaddr read masking to pmpaddr_csr_read()
  target/riscv/tcg/pmp.c: mask WARL zero bits in pmpaddr_csr_write()
  target/riscv: remove fault_pte_addr from get_physical_address()
  target/riscv: do not set guest_phys_addr_fault outside of
    get_physical_address()
  target/riscv: clear first_stage_error flag in second stage start
  target/riscv/tcg/cpu_helper.c: set write_gva for EXCP_BREAKPOINT
  target/riscv/tcg: use 'write_gva' to write mstatus.GVA
  target/riscv/tcg: do not change hstatus/htinval/htinst in VS-mode
    traps
  target/riscv/tcg: check HENVCFG_(ADUE|PBMTE) for HLV and friends
  target/riscv: accept zfh and zvfh for fli.h

 target/riscv/cpu_bits.h                       |  11 +-
 target/riscv/tcg/cpu_helper.c                 |  72 +++++-----
 target/riscv/tcg/csr.c                        |  30 ++--
 target/riscv/tcg/insn_trans/trans_rvzfa.c.inc |   6 +-
 target/riscv/tcg/pmp.c                        |  34 ++++-
 tests/tcg/riscv64/system/meson.build          |  50 +++++++
 tests/tcg/riscv64/test-fli.S                  |  89 ++++++++++++
 tests/tcg/riscv64/test-hlv-henvcfg-adue.S     | 113 +++++++++++++++
 tests/tcg/riscv64/test-hs-csrs-vs-trap.S      | 129 ++++++++++++++++++
 tests/tcg/riscv64/test-hstatus-gva-ebreak.S   |  84 ++++++++++++
 tests/tcg/riscv64/test-hstatus-wpri.S         |  53 +++++++
 tests/tcg/riscv64/test-htinst-w.S             |  54 ++++++++
 tests/tcg/riscv64/test-htval-zero.S           | 114 ++++++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-hlv.S      |  91 ++++++++++++
 tests/tcg/riscv64/test-mstatus-gva-illegal.S  | 113 +++++++++++++++
 tests/tcg/riscv64/test-pmpaddr-reserved.S     |  72 ++++++++++
 16 files changed, 1058 insertions(+), 57 deletions(-)
 create mode 100644 tests/tcg/riscv64/test-fli.S
 create mode 100644 tests/tcg/riscv64/test-hlv-henvcfg-adue.S
 create mode 100644 tests/tcg/riscv64/test-hs-csrs-vs-trap.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-gva-ebreak.S
 create mode 100644 tests/tcg/riscv64/test-hstatus-wpri.S
 create mode 100644 tests/tcg/riscv64/test-htinst-w.S
 create mode 100644 tests/tcg/riscv64/test-htval-zero.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-hlv.S
 create mode 100644 tests/tcg/riscv64/test-mstatus-gva-illegal.S
 create mode 100644 tests/tcg/riscv64/test-pmpaddr-reserved.S

-- 
2.43.0


