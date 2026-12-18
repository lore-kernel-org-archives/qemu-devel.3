Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F4F60A2602
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GX2Zs92H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Htov38Iy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZmZ-0007Yv-0T; Fri, 18 Dec 2026 10:22:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <himanshu.chauhan@oss.qualcomm.com>)
 id 1xeZmW-0007Y9-Ir
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:22:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <himanshu.chauhan@oss.qualcomm.com>)
 id 1xeZmU-0003TR-Tp
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 10:22:04 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIEbpSv2856089
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 15:22:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=Irr6x3F8aZXTiC5aS+3WpRhHm7CSsbXDUxS
 RZ/yApmg=; b=GX2Zs92HDQJkeIIfsDJgdj1xt0Ldg7l5KqxWavJygemZlT1qlF/
 N9GvQK36gNBvEgMeaccH35mNBhVBzAbYK62JKH8FG79KKwds+NA5Sip8inkHOIiE
 3x5E4TgPjQGkWr4EKdDJ1ns0cWr1I77/mzoV4FOyT2r9aWXEry4NkwXOEIvqSrN/
 lG6wXMsP0bpIWaP6bAFLLKywiV77mBRkHzyaGBdMMgGSBHQRoyK1XA/OF6Eopt3v
 QBb/e8uFHghXtnaRfULhQQjyE+Oq1k6Ymtlu95iEU6BL1XJBCdzv2A3Ax6nT63aw
 +x7yw/XCumSzkJz5GmRpKk9FHpPXMsgYOKA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp26cw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 15:22:00 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-375bac6bd21so829825eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 07:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797607319; x=1798212119; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Irr6x3F8aZXTiC5aS+3WpRhHm7CSsbXDUxSRZ/yApmg=;
 b=Htov38IypiEYrnHruee7Z3Wn60NY+QthkOyRuCyoG4tCED/jFTcZZ+Lyg/zsjDinHS
 8MG4NuGSOMHaiDASAChP6wxXDL6OLJF6CsShjAIr8Vo/G6lDcm18z7sZuqIBi4sIrWo7
 UgkRwaL9UujKxC5ErOpo+G6HcpeHAfNzVRNl0Q67vwQFWAJD5datNwx1/U1F/3enNKNk
 K4AO04u8vJ18KRX9fQf0muzSQT2aRAMGJ5JNgwAsBDYQeqSqXjuGUzidmHNAa5De4cua
 jdozprImNL/cgjCp7ozlbwq/m1FNt8DddxecuzDOGf1PdtAUR8lmrPebaVgwLFgWQiNf
 G2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607319; x=1798212119;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Irr6x3F8aZXTiC5aS+3WpRhHm7CSsbXDUxSRZ/yApmg=;
 b=EWsCDxs3FaXNcsVYtghvSm+0myOjiwp26gGvS5r7vs39Gn/+q+TpL9Yu1GZkK0kLs2
 OibLRztCh2Pb6EIZHfRZUwPbwqhA2CyOvckadOsdHQl/K5nEqyVZQIQziSGdIHaSkY3O
 mxAJ2rr8cNhkRpwAMDUSFCbFfigOmtbJdpfkntWkKpqUehwKt9OplhRXI0VN1uX4EcBm
 pdSF9HpLCIl6eXCJPD6nfm7kTX0pgJxWzRVL7/13yj5P7aWwLt1+dH5cnbN4daMKsRhp
 Ua9OZMPzgvqOUPhhYNXGOm2vn4BiywJFcg/0irdvQ8afwAv/1Iu0cHp0DUq4C5wK8FaG
 eRyg==
X-Gm-Message-State: AB4q+uGUaRi/wvJPcLGgG/vv+e9v/hXsOj21SIvbfQfoU2JJaRzbkrg7
 aOjtTafJC7CUEtKJpTvGxS7oggmvlOl4nRCz1ht1GKFGI9tp9QB4Gpt+JpI2NvXHtghAKxY9WqV
 aqf/ssvrZHd5jnqjq6vC01yYXq2enKJTFmjffflhxzs2cFptYETOgrH0EZi9/Bn3jQQ==
X-Gm-Gg: AZFdTZdzTg33w5daIA/7soL9/dyp6O8sDjFQl1CWsV5OKQUHLxTF8xiXhnvJuuxc/3W
 5euhdJscWaUgsf5l8KMZk3e86Nq0PsbxFoHuXhB4aBv/IoT1kvymxwYHzo4C/sqs6MwqEbzni7c
 vdi0F69qqXzld6+CScM1P4N7hWafgxy4s3x/uZPN48029ZzLuDJh007kgWxMsxmtFA+QS4oVs8m
 2UxCtn0PtLGbwxHwhgqDJvu4MD00lP1anZFC5YyfFy7jldbdSrRC8eJN6X5tMifwfYHIvUaRFGR
 1LRQKyCNCAp+Z8phPysP0lU3hj6b0/PTkVU1BtKuiTzM98zhnmyz73S/cTziwPZqNgwjwsZMhTH
 BMojp9qhsgOF/CclP0TMbIH02JCzNsNDAu2OI/SqswDhMAKGNbZuIRP9oWXVYAFLqujEkjT2aBK
 cbApoFO+UkExU555UlY9f/xEIbQFlGIl71a/L/OfXKNHIqmjPsijbwgTUdhp0HK3ga+N2phl1I7
 tHsM8iXvpY=
X-Received: by 2002:a05:7300:bb0a:b0:386:6c8e:b4f7 with SMTP id
 5a478bee46e88-38a92116911mr236722eec.12.1797607318609; 
 Fri, 18 Dec 2026 07:21:58 -0800 (PST)
X-Received: by 2002:a05:7300:bb0a:b0:386:6c8e:b4f7 with SMTP id
 5a478bee46e88-38a92116911mr236674eec.12.1797607317891; 
 Fri, 18 Dec 2026 07:21:57 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a8e6f0767sm2216300eec.11.2026.12.18.07.21.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:21:57 -0800 (PST)
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
Cc: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH v4 0/2] target/riscv: Fix icount trigger exception PC
Date: Fri, 18 Dec 2026 20:51:48 +0530
Message-ID: <20261218152150.3912737-1-himanshu.chauhan@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: k4mr1uIXJ1c3Re2-2Cg_OfFHl9Lr83fc
X-Proofpoint-ORIG-GUID: k4mr1uIXJ1c3Re2-2Cg_OfFHl9Lr83fc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX8LU2MUM5KuEb
 Z/YXmI35MIswp4G+TntnoGKsotS4BVfo+clPS+hGBB8gAzsfDWZdY1UN0xaNqcogg4A+yR3XM4G
 qzTbki5Gdl1ddRfk9wSVdpGBOam1dm6vEcEZ6X8dRAVsOxFz30REF5cLUbdfStVcryOOFnmzi3e
 WzjVqoklV6w6yycKGIISzlMaZvrcJmHXDCpxdJOdXmR+uLHTLligYOnC2nMMSrYiyXpJ99piWu6
 /EzlHhuPDBaCcuTBDfYrkJVgyUlWpAPRdXc8sMulkqRz81SCcEjwUHd8v8+tBa25vT6eKRD1xxv
 ADZBjYcWwXhlalQqANqUNbD8IUJLhuWyeIU+l1AvlrGfIN00FXLXeVviIdc8PJJismqn7GJwMZy
 3jhGrajQ2Vvg8P2LITkf/7baWUac8SvOHsrx86eedqFuKB4HZelld7G3aZ5YIpxfevOXHrDcmB3
 cQXuIiJSHIezxuQwl8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX2E5Jp0tXhgJU
 STNMfmrQaQjbLjoSwzf/pPZafuuROyQBQkaZVxzwd0Iv/J8rn2rcC9QPyxtI5fHrB0xq4ZG/jAr
 SxqFcx+GzCHr9bccAtsLymaLbzLFNj0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b254f98 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EwCL19PAiXdwFe56MGIA:9
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180061
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=himanshu.chauhan@oss.qualcomm.com;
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

Changes in v4:
 - Fix the KVM-only CI build. riscv_itrigger_enabled() is implemented
   in target/riscv/tcg/debug.c, which is omitted when TCG is disabled.

Changes in v3:
 - Split in two commits
   - guest-visible tdata CSR availability change
   - icount trigger exception PC
 - reword the commit log to properly phrase the rationale
 - Added fixes to CSR available change

Changes in v2:
 - Added fixes tag
 - Always load itrigger_enabled flag in migration load
 - Reload itrigger_enabled flag after tdata3 write
 - Refresh stale itrigger_enabled after mcontext writes

Changes in v1:
Per the Sdtrig specification, on a breakpoint exception with icount, the
xepc must contain the virtual address of the next instruction that must
be executed to preserve the program flow. So for a one-instruction
trigger must fire only after the counted instruction retires. The xepc
must contains the architectural successor PC which for a taken branch
should be the branch target and the fallthrough otherwise.

QEMU previously disabled the translated-block trigger flag when icount was
enabled and relied on timer and privilege-change callbacks to update the
count, so the trigger could fire outside instruction retirement before the
guest PC advanced, causing Linux to observe the old PC and re-enter the same
breakpoint while single-stepping with icount.

Fix this by
  - publishing the icount trigger flag in translated blocks even with
    icount enabled
  - making the helper decrement the trigger count after the
    instruction has committed its successor PC and raise the trigger
    action only then
  - privilege-change callbacks refresh cached enabled state because itriggers
    tied to privilege mode.

Also make trigger data CSR availability depend on an implemented trigger slot
rather than the currently selected trigger type, so software can disable a
trigger with type zero and still write the rest of the slot state before
selecting another supported type.

itrigger timers are completely removed as they are not required now.

Himanshu Chauhan (2):
  target/riscv: Keep tdata CSRs available for disabled slots
  target/riscv: Fix icount trigger exception PC

 target/riscv/cpu.h            |   5 +-
 target/riscv/machine.c        |   7 +-
 target/riscv/tcg/cpu_helper.c |  10 +-
 target/riscv/tcg/csr.c        |   3 +
 target/riscv/tcg/debug.c      | 171 ++++++++++------------------------
 target/riscv/tcg/tcg-cpu.c    |   7 +-
 6 files changed, 68 insertions(+), 135 deletions(-)

-- 
2.43.0


