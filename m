Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313AB606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/6VMMq3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TbvlI27s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAiZ-0008Mj-LS; Thu, 03 Dec 2026 12:35:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAi2-00081U-0R
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:35:12 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sunilvl@oss.qualcomm.com>)
 id 1xZAi0-0008Sz-Fp
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:35:05 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FmMLH1101112
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 17:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=3R6eT7Hw2Wt
 sAJ79ayCVqcj3tXJGrXwBkneg9WFvZfY=; b=K/6VMMq3/6c2GwVvC1DzGedR1Zx
 i82/awfjDt3Ro/NYsHOAb8Kzb6yGEgiLPuZ6UBXKNvboUw2jHKnRDVOwYtc8etjj
 W7uP20z4lfKADVJPB4KBMq2f1cx4XwmTucn6cckHUX8Klvt4n+43SMrgQL9vmzEM
 NZQuxMs7fgeo11C2bcTCeOc30PCO5qR7RDY2I6kpDTgGc645yF+olpPyoJXilfmt
 QbFxGGSe7BJIq9CDXbU0haMO3ZELZGl2ok0CRF+i3D/iMUWgOngfy6z7UE8qTtsw
 ZzTNQFtn1ntrRaCjK1nP0DI5A/w1+vOacQdR6RhlxvliL7kX9RkXWkqs28g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqk0bs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 17:34:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso17635310eec.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 09:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796319292; x=1796924092; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3R6eT7Hw2WtsAJ79ayCVqcj3tXJGrXwBkneg9WFvZfY=;
 b=TbvlI27sWel4St7UUyqKB7YHQPfAHwLPyRs06jxj+dREjlTzq8DA9ccKkUE/ThQajA
 gXVDCo4FHMgGkpvmCkny0N22CxAi9Hj93GWHG/m7srVSsAVPfoKZ75GtDn+qJ2Y9gTPN
 qfOY8pWzCFzF/UbeRYWqc+SSyN4igg/kxxugpzudzbXNeEmUSYl3kreZiG44oplEdaTV
 Sc6BgSOClpNCgi6TBDztWLnUukOmf8l3vDYNJtPWHDpNU/qCNYw3VVfih6VdY2QdqFTl
 TPiYvuqJrLvBun6J4lN5tb96W0CN6Ojthq6+WmA9az98+wlrKvdQMVRN0+kkewD1cuxY
 4Fow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319292; x=1796924092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3R6eT7Hw2WtsAJ79ayCVqcj3tXJGrXwBkneg9WFvZfY=;
 b=Y7otU1In+/AikVsiTijCGNkZ4SASsYz2Hgh+yEKSSRK0l5liBET9BsioTWgaF9widc
 cmItkCSqThQ7vKv6EBYqj9u/7XhMcsowurEm8Wno1eqLebBP4QH7R+j5DJvLlOUzRJSQ
 mLLoBL4Taqp1R3Chtw2ggsgdglE3Bs+cgBSgjabc7MmV7l7zV4xnHS+XKrzUp/jLUm9b
 C11zUjiYdglPR1/uAd+jgIGnKkN2LHRfsqG5YEyBhUvbVdNSjEy8BpdHBugUAip3c/mA
 37JJQa7gZICrswDw7AGPF47M7Qq27LHPukzC7EeRN+7hIHEmwy3WGxCl8T+maFCThQf1
 4Zqg==
X-Gm-Message-State: APuU4Z8dB0HEPVGOlimt1QqqkF8NDWwcWSzX2DdBAJNfT8gciO+JdusV
 XY24ESCVg0TtY/EVA1DapVuSiMDlmPKpar6UaK/4RxJ9qWbeF7exoNFwMD15IHwo4wMZVh68koR
 1ytKiJHZj+1BYW7sKzVRPY1LUoX/wYHcKjCOowvbVyaodTD3GAPBXnWgcH0AH4QHiMA==
X-Gm-Gg: AZFdTZcnDinDSc2Il6dvCylLKXI2Cu5+w8USPB3PY2St4iENTChTj4RjgQhusvlmO8m
 J6874XeYI62fbCZ6r/5inZW3C/GSo9tjcliM2pfHi6vjA/9L3vti0ieLkKqzC5qo6OkseQzS1go
 TiOZpkRIiIZldwuVAZvqZJDeVwj5Tc+miBsLIHF9XEyr2FylXJc1tw2rNyNn3pm65AAYvS3qFIl
 hsfU8CO5Owk8x6BsAjQ0Aggy61XiPIoNFZw60+7kLnie+6BzpFUzso3F06VDXRl1dNOFXpVkZpm
 tomeXQvGDyclJ9s6ES1pE8U3vaRRpQ06da3FSwuqKPdwE9ZfdirirQ+79o9+RLcjPilRkHR3AC8
 l+IVjhTXGMzjg/g/bOlynoNIofuDBkZLxVUJb2fDLoBseBxF4zpYWP9JqLtYezgTHt9FG7fKxmh
 MBtl7pXQMNLcFRsWyZ4HDM/SKUczFKMqfb5HRBt0ejXvTnlxAZ29bcvKX0iRuM
X-Received: by 2002:a05:693c:69d4:b0:386:5adb:ac25 with SMTP id
 5a478bee46e88-3865adbb1d2mr35026595eec.22.1796319291962; 
 Thu, 03 Dec 2026 09:34:51 -0800 (PST)
X-Received: by 2002:a05:693c:69d4:b0:386:5adb:ac25 with SMTP id
 5a478bee46e88-3865adbb1d2mr35026573eec.22.1796319291378; 
 Thu, 03 Dec 2026 09:34:51 -0800 (PST)
Received: from hu-sunilvl-blr.qualcomm.com
 (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e99fdsm149394369eec.5.2026.12.03.09.34.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:34:51 -0800 (PST)
From: Sunil V L <sunilvl@oss.qualcomm.com>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 Drew Fustini <fustini@kernel.org>,
 Anup Patel <anup.patel@oss.qualcomm.com>,
 Prajwal N <prajwal.n@oss.qualcomm.com>,
 Shankar C <shankar.c@oss.qualcomm.com>,
 Sunil V L <sunilvl@oss.qualcomm.com>
Subject: [PATCH v3 6/6] MAINTAINERS: Update Sunil's email id
Date: Thu,  3 Dec 2026 23:03:58 +0530
Message-ID: <20261203173358.992632-8-sunilvl@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
References: <20261203173358.992632-1-sunilvl@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX0F5OFX/0fnRk
 dK9ckB7ZA8KDTRfqbBsmQfU1TXUAwtTyOp4msFb5QCPzQtVBuzjjFOPkzXVCA1qMp5+2dwf0BeM
 CfvacGx9p4BGGeE9gsBq+YNlMrL8pVh0O5EC5UearUVZGFyyNdQ3/8BD+aRbtNuxj6EXSmVxXsS
 zHBFhtkGyTkbwZnof1IXxPB9nhwTj2YNwRi42fv0RywEtD8Wd8w7yOdqN0EBXIjP+GsJ/htmfTa
 u2ipgGJyu1hjMDcZAghbyWlmrHVx7eY/RRg0pg8lCsA9zPTJj88zVxTDE0+qf7+bNC8YLSz4f7q
 scS/TWURzvlGcmcpIiXl6LCLsOZbYleUIVoJlnFtNnU97Mt41ktkoeJc2vPtXgd9+LnDD9QDyQm
 /EIj8tWlcRrcqdQ9arqMuWQZBeFni2Y2edQ7f7hccNuK+pFEH5x4ttjbiK9Ci6XqEYxLDvld9tW
 8OWnHEKW0db4qI8nCgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2OSBTYWx0ZWRfX5JnlT4Mj6cRY
 fY6NZWCLwuME0pzYmrpq3e4FyXoYzOLcHy8areLMCxqcbFt4+AGYIAeDSCyt0sBBPsH/cXpUlCj
 pwSWdkNGStvAS+6HJ0aNdGtx6hwSYsk=
X-Proofpoint-GUID: 0RVYOjUoHNBVY_vIIBGo8zhTVcBE-Jk1
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a83c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=bDdBU3oEAAAA:8 a=69wJf7TsAAAA:8 a=9gDgMEpirKkMJTtyBl8A:9
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=DN7SgORnOiO7RqxRx1GC:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: 0RVYOjUoHNBVY_vIIBGo8zhTVcBE-Jk1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=sunilvl@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update my email ID to qualcomm.

Signed-off-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70b3508c3aec..d09ca34436e4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2357,7 +2357,7 @@ S: Orphan
 F: hw/arm/virt-acpi-build.c
 
 RISC-V ACPI Subsystem
-M: Sunil V L <sunilvl@ventanamicro.com>
+M: Sunil V L <sunilvl@oss.qualcomm.com>
 L: qemu-riscv@nongnu.org
 S: Maintained
 F: hw/riscv/virt-acpi-build.c
-- 
2.43.0


