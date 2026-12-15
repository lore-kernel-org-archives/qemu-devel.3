Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD30606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnvIDoi6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bEZsKRzE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdMtZ-0007qZ-Vl; Tue, 15 Dec 2026 02:24:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMtT-0007qC-Px
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:24:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdMtR-0002O6-Th
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:24:15 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF4twmj1465479
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:24:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 SG/ydSCs8U56lBw6ra7+3hOvwdNsPszWh06r/ai8NS8=; b=TnvIDoi69inxK1gU
 HxP0ClMAfibdcDV32MlpkHsCd+peCzz7vN1hk1kx0ERooxrSjFb2pqG2IF4mXBqe
 Ezzi4ezn0WQhUEQP830YH3O95QhLnGztb932r754SDD5MevO7tyGjJsMGcpODMos
 IwqWyZRxXIqNFl9F4gORyCH369+4q0no4GZ965m+t7LA9pJ0d0GA4UiRNXs4bW2p
 XNJZ4uz45KYlCUNeFt0vQYzUxk5lUybaCLjG2Wr3ctvRRy9t8w6BwZVtYw2Dk3TQ
 pbC7DuEQiZW6aFAm3nQN2mLlcQWG8rEF99sLmGV+NunZf4sIZB4juokckSGCpuz8
 0NdOJw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40gaw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:24:11 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55f803d850aso6914651cf.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 23:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797319450; x=1797924250; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SG/ydSCs8U56lBw6ra7+3hOvwdNsPszWh06r/ai8NS8=;
 b=bEZsKRzEqZ6am7DqVnHNOR1EBAjCd8UkV1FJobfYqVqqwhNn+3YI4MNwGrERAdZ724
 Gvmqcl+r6pNgW1/9CrlPGj/XOb30oZcWnKfBBRR/19Mudgw79Tco45QGz3dAxunF1wdm
 Vmv1DEdmTXa8A2dATY2dG2+kz89fFaK7qqeRZ8Z7B6wQt0D6FMZXJFsC+8QngcSZFba9
 60BMyjsh5oeVUMsx0K3RrpqTmzZnxHWSpurpvs7jqk3SX3l9v5TivdVhaGYiVwesKZ4j
 Pp58xGLTOUdqA0QezzKHqjXSFuNtxn9xKAyKgtKmYP8zTSCYL6eSrTzqeHfH2TW5wuWk
 rV7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797319450; x=1797924250;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SG/ydSCs8U56lBw6ra7+3hOvwdNsPszWh06r/ai8NS8=;
 b=PCyY6nnfTGKHej5cLMhhnzmIfyGeWUshn9cbd6PvsmTXXnwRNoxfTgbTvFVxSONOfg
 EfBN3DwqXGnAiWD1btxSCiKvMf5GKxp1PLq5rn12boz6L6UV5Sw/NTHOPDuEA09HW83a
 faMI7EbbhFhHlBm9ZX4nCIDVxNkim6bo0MsyiS8E/Y6OwotV+ETv6i0xTzn3dsyOdQSP
 aRoSjIUYVpy9KHivlr2oFmKGSk5GQiCNcmbN/BNojfrgn5hc6spkVTXas4sedu0soYmV
 XU19dUOrJShLP4Q3BxTDaYw2kN72s1VUJdawgo4U2VSWNcESHs5Wp+zmHWMK9R6szRgk
 N0tg==
X-Forwarded-Encrypted: i=1;
 AL+hErHAdVM+9tAzcgAnbDCr5kcC4ooEnKiEOB4RLdOimaxlyMEW9xchuHJ7XJ4qXRythuAOm5k0U/MXKWJf@nongnu.org
X-Gm-Message-State: APuU4Z9rLZRZmryBchkJlfb1yhOHLUOnJzwpKlpmbmw8TzbuGx75730N
 nMfR0ChH81Owos22vCG2qCU9I9t/+8Czavzvi25AAQ4/7ZJE+Shf0MDLMLQQuITQ8txko6lBwIS
 qR9FHCY29fpqzrLTeXusDVxVIxvYX8zpXORVtzVoWKQOqoB7adJ/33TPtsw==
X-Gm-Gg: AZFdTZfflq/HdNdVxI8NCiMzwqm7ql8ejUf77ibdussMLawvOxb3+jMxqdSQ3pHujOB
 RvhU3obMDcsUUzon9j+E/QmUaMwvzQtmNa+wuFN2rYEMn9UYuPRIQ6ueKrnk5Kpo6QOVH1UxlHp
 5Nbdd6mTwZ52J0bWId8mTeD5sonxVGKRkssYwlr3oqbDZ5jleDm2pd4I4bJEyxGYJrCmcpg9YyW
 VcCzGK6XVuaQXVtPuo0WgX5CLktRa+PVuyVmtVNyma4h0POy3F43N9wBH/al+cy1/414OLGnn21
 ienZ38j9GzqaBMNUg3NffPQg56GA1R0rqZpON0XR3sublCHw5wl5Lxl1pZFY57C9gXCAjVjPrCY
 tg+/Mr1ik4KlSrjgW+3l9SOQMU7LTv9BDbTvT5R33iX/mXmY1Xh4mnoUCu4502PpGAlTkg6ihXR
 1oFPjA7bFNhsrxKlL1/Q==
X-Received: by 2002:a05:622a:1aa2:b0:560:22c8:a182 with SMTP id
 d75a77b69052e-5602fbe8bb7mr24622901cf.10.1797319450588; 
 Mon, 14 Dec 2026 23:24:10 -0800 (PST)
X-Received: by 2002:a05:622a:1aa2:b0:560:22c8:a182 with SMTP id
 d75a77b69052e-5602fbe8bb7mr24622671cf.10.1797319450190; 
 Mon, 14 Dec 2026 23:24:10 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc6f32sm1551805f8f.40.2026.12.14.23.24.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:24:09 -0800 (PST)
Message-ID: <1222b27a-ceb4-4251-ab97-d15433a130e8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 08:24:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/9] hw/ssi: Add Spacemit K3 SPI controller
Content-Language: en-US
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 qemu-devel@nongnu.org, Joel Stanley <jms@oss.tenstorrent.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Jeuk Kim <jeuk20.kim@samsung.com>, Alistair Francis
 <alistair@alistair23.me>, Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, mps@arvanta.net,
 tgamblin@baylibre.com, w1355457260@gmail.com
References: <20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com>
 <20261129-spacemit_k3-v2-3-462c078463e9@oss.tenstorrent.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261129-spacemit_k3-v2-3-462c078463e9@oss.tenstorrent.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20eb1b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=t9496tuAAAAA:8 a=2xtvWpP_PArSNw-7s2sA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=4wQ91nGE5lQcD7eh5OX0:22
X-Proofpoint-ORIG-GUID: rs1_RNH5zF-4GUeEscYM0Eigsy3fRa5i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfXx6lBMxTP/RIN
 af4tdE70pzjUn4Mfi0ngQcTBJIaQR1ZK+s38qJ9Gkl9UWYpzNhlINdKZovJHpyEPUYDkxaxCVjJ
 Ks/WaceoyW/O0baA+nXHL1Z92zKz7tGOhhj2tkci2G65IMZMUri0skdRsea0dp9/ScU63l69c64
 CApPVnpUaLXbM2qD7P3LEtxzzDK2ROcvdots2tqCtRt/HcOGaPZyWemVILzWS+fGZp40NxjC30N
 ZlvfxiLtAuvqVSKGvyW3gNX3qnDtEKiHebSQVJKKE72Ubll0fVVBPI6hhUy0FZDWExsOkXsTQxb
 TlN0Q1ecW2XBf0RoQU6T+7mejhMcLDOYwSikPK73Z2nKR4fvSj8ex/tb2ifswkFSWfCFW31Nzry
 xSa+susoUrHt0NOozMDHPKPkEnh0T0NaVFlNmzJtudQIHuWfPJV6z1uWk3Dv1nX4+CgOQh1t267
 4yEeAAVobQfFof/dqjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOSBTYWx0ZWRfX3Lv+dyqtt4mW
 1Q9iD1x8TJ2BwWKD1v+0jslOxzWciPycY33ensOYyYFbeayx5z0ZUq+6XBxtWi9dw7bvm+Beg4n
 hPR7RrXMfmXxjxQ1nAW98e2GKJ6VtUQ=
X-Proofpoint-GUID: rs1_RNH5zF-4GUeEscYM0Eigsy3fRa5i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150029
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 29/11/26 18:09, Anirudh Srinivasan wrote:
> The Spacemit K3 SPI controller exposes 2 register regions. The first one
> exposes registers for SPI operations, along with a LUT where multiple
> operations can be programmed in one go befor execution. The second
> region is a AHB memory mapped window into the flash. Only read
> operations are implemented for this window.
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
>   MAINTAINERS                      |   2 +
>   hw/ssi/meson.build               |   1 +
>   hw/ssi/spacemit_k3_spi.c         | 309 +++++++++++++++++++++++++++++++++++++++
>   hw/ssi/trace-events              |   5 +
>   include/hw/ssi/spacemit_k3_spi.h |  55 +++++++
>   5 files changed, 372 insertions(+)


> diff --git a/hw/ssi/spacemit_k3_spi.c b/hw/ssi/spacemit_k3_spi.c
> new file mode 100644
> index 0000000000..0863f4656c
> --- /dev/null
> +++ b/hw/ssi/spacemit_k3_spi.c
> @@ -0,0 +1,309 @@
> +/*
> + * Spacemit K3 SPI Controller
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + *
> + * Copyright 2026 Anirudh Srinivasan

Since you post from @oss.tenstorrent.com,

       Copyright 2026 Tenstorrent

       Authors: Anirudh Srinivasan

?

> + */

