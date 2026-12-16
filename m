Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD24606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eU3s+lQU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OZ7nO2Sq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr4z-0000dx-PQ; Wed, 16 Dec 2026 10:38:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdr4N-0000Gy-03
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:37:38 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdr4G-0000ok-SG
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:37:27 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbJQM258920
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:37:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KQbhdcAP2qGMvKsvjBw2kXS/REJ+8dYJehVaNWcMXng=; b=eU3s+lQUnDWT3/ek
 KCxcOR6M5a1tEkZDqk9oBCMych3Y1xctvDBX4zPakbf/xj6cPzFbr/CIbmYf4ScK
 ongrNeV3zQpSOz0amH0f7/FIIGGAlZL4wWHvxJb9A5z/Tr/oiT19vkTmD2khx+PM
 SqN9G9sAKNATnmxQP8KX2PZkH99lmmcBPKYRCM+TsGexbXEDgiCU9Wmphn5N+eOZ
 jRPfVduVuJWEwVaSeNm8xU83H1gbnuufBeFUYREuE3VP47hdrcqNgAV/Hk5blpUk
 m9nIfGASjquh2sR0CDj/gFutCxbfezDxlCPtdYcyBk5uTLpv4/81oCqiIMAdgoWt
 WNjwfQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hev5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:37:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so2002833a91.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435441; x=1798040241; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KQbhdcAP2qGMvKsvjBw2kXS/REJ+8dYJehVaNWcMXng=;
 b=OZ7nO2Sqq+TuKb4IdWAWL+Vp5Lt+0RzP3FRTskPzxfSvaUJ6eQrFPzajjCT4NYVPtW
 YWeaI6QP6a3PC0by2OP7PXYK4U/W7BTcdZZlgj9voLPqr1OGqKGgG6+96ntX4vO7tIXt
 A6G1yq2GIjpgWcbiF/7PiCSy8zqDDNvach/MdXoBPI77M7Arjz8vKzzB6PF605QzBeRD
 6W+t9mcy2jxsvdItmagaFG84JK/iXYS80ZQoaRCnk9vVHPt6qZciwo1bMX9XQo68/6PG
 FgVSQy68S0vdB6lX6Q9IaXLdpA/f7KxgHk2MHRg0cEOdPAFD6p/2LQC223QdfnkXA8xy
 zNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435441; x=1798040241;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KQbhdcAP2qGMvKsvjBw2kXS/REJ+8dYJehVaNWcMXng=;
 b=zIBnkeqyY4+MTM/ptR36q/48K+V+XCa2suaKO6hU3yOSFmE6bYlU9BEt2ezjoo0Nsq
 OH5QWBDEM61wLSKCvgAzxNxjshf899e5e9zNBq5jM60tMg8+NGTg8zqKlOX9qf8J9q29
 lOz72n356aeJIJ8MIVUeia8L/9OzgUxQPqwAuD34vJtQlUX2IFRtsXsQC/ry9QutsGug
 3W/6Bl407eOMVG6EDUwZDF7mMpOX8Q/ZHso5Wg7nB6+ywSsVIJkzcxMquF4oH2ZbsfhY
 R9dBKtjD4cfljR2TVOELXJ7pE0JIoc2jda83cJg0RbXFChnnUKYehlqmrGoiowH6YFvB
 G32Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE2khmTNZUMfgK7eNQ2/CaYFcWKpI6s8WumTcbHPzpGSRQ4mL6D8/gfVmoMFMvQadkEojmzNAcSshkg@nongnu.org
X-Gm-Message-State: AB4q+uGAG4EuPLppe0j1+01YWYclkFVvMWPS7/iwB++A9kq7bW8LlUGj
 KZooScE/9lSvj+zDbIGRdSvYBjUGrMUbI/G73nkA6oRAAPVkV68MlgmbtLO8bv+i8apLnLehXEi
 OeumvT8NL+iiQsgVKKRtdkfgSJamZd4BzX/pUQTM5giJvs8F3z68OA8qKOw==
X-Gm-Gg: AZFdTZdo/2YaS/iRbUoyPNWrYhmiLwwgGTzMMu1fvsBfM1qI24ig+cPrihGoijPr9pP
 1w7ZkqJvAPQbu4npvKLFoQRICpbd2ysq4/ikPAsrWOZ5Xy9FkYSpw4/YBNlxPWbG5Q1zj4Nubnt
 XgdxJNFSLCzo108H90NSdKqnCfd9QNRL53uOSqlod2HD0K2CtHI8Elk/iYbPzWAonSCknsGI2MD
 +Q3xcz6fapwVUniqzVjql8e1qDhy7gYODXdi1b5oT55YG+KN/2PTrE340Dy1t+oSAM/WAarnsU0
 jblxCvjY9F1qhgJhrO8f8hnIhrVUAOB3uLLgc8Q3ceiXbQEINBd4ijlYe36GTMXJPhwIXipYbXi
 WAlpi/q0wR4iq/TKl6Pf5pHTIELKvIkgkrlxhzzhWO6DPEQh/sPNuW2OrH4cJp3tCwmbyC8MU/T
 IlhLAfQHHtM0/9fJS0rny016KFcApRQioKlUgDPepnlx4oXF4TiFus/g==
X-Received: by 2002:a17:90b:254d:b0:3b8:bb1f:8e61 with SMTP id
 98e67ed59e1d1-3b94c7369f2mr2296622a91.9.1797435441064; 
 Wed, 16 Dec 2026 07:37:21 -0800 (PST)
X-Received: by 2002:a17:90b:254d:b0:3b8:bb1f:8e61 with SMTP id
 98e67ed59e1d1-3b94c7369f2mr2296589a91.9.1797435440448; 
 Wed, 16 Dec 2026 07:37:20 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351ed91esm10798870a91.7.2026.12.16.07.37.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:37:20 -0800 (PST)
Message-ID: <cdca18f9-e4ba-45db-8fcd-27ef04b108a5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 07:37:19 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] hw/dma/i8257: Fix address decrement mode and add
 'dma' link
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, qemu-ppc@nongnu.org
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216153336.84683-1-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 0MZgw5jL4cM0MRdnG8Cd_-z9jHMwDl0I
X-Proofpoint-GUID: 0MZgw5jL4cM0MRdnG8Cd_-z9jHMwDl0I
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22b032 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=lO2GRRuyabltlEn1AO8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXztF3Z5jDH570
 YsAW27F3MCD9QIKYAda78A/4oGUYica96sL+JM3jfWcgx8P7AQTzLLxOy4zGMIZH+jfO9Kk9TKT
 dM+xsnWuJffCdn478AhvBtm484cOxTI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MiBTYWx0ZWRfXxL9xheh4dSEj
 cpmSuoQweVbPJsnRDgV33SFeIgxyAY65JsWxdINvRAND+1yfm3E5hzP9hoj0CRuRAPGdUxNbt1h
 Pv02w3MqCAWxa0ORlvVwOqhD1gMyWvpiM7fm6hC3ym8eG0B8ws71zIDVMzo9wzoqfQdWEZ5O/5y
 NSn1xPMvFC5yxM1QginKkO3pZQh8tkk5Tm7+mpX5ivdXIF9WUZH4aPLXbmbZ/Zj5x4p28Uibn9i
 Iwl+p/dIpz00/ZFQJti47gx0ltinwoV1yJfGynR5fv/m91MxZEtZ222LMMNmxrEFF9sgjpWu/JC
 TBfJ+nuZXCXihkcRThQP9UfD/Dsee2aUng0or3SzxfM0F0njHBOwYLILNf12ns9k8MjcdFVyP2M
 m1suBEfCDtf27QSAXgRxyrH3MZA03ZHwcS/gw/BstsnBmyqs95pmEjZca9AhoU1ITuWN8OTKo6Q
 u/9YHQbmNIZ9G7ptx7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160062
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/2026 7:33 AM, Philippe Mathieu-Daudé wrote:
> Long-standing bug.
> The i8257 device models the PC's 8237A DMA controller. In address
> decrement mode, it starts one transfer unit too low and reorders
> the data wrongly, corrupting guest memory and device buffers.
> 
> Patches 1-2 factor out the address computation and memory accesses,
> patch 3 fixes the bug.
> 
> Patches 4-5 stop the controller from hardcoding system memory:
> it gets its own address space, on a memory region the board or
> chipset provides through a mandatory 'dma' link. All callers
> pass system memory, so there is no functional change.
> 
> v1 are Pierrick's ones:
> - 20261208225801.1458801-9-pierrick.bouvier@oss.qualcomm.com
> - 20261208225801.1458801-10-pierrick.bouvier@oss.qualcomm.com
> 
> Philippe Mathieu-Daudé (3):
>   hw/dma/i8257: Factor i8257_dma_addr() out
>   hw/dma/i8257: Factor i8257_dma_rw() out
>   hw/dma/i8257: Fix transfers in address decrement mode
> 
> Pierrick Bouvier (2):
>   hw/dma/i8257: Use own AddressSpace for DMA
>   hw/dma/i8257: Add a mandatory 'dma' link property
> 
>  include/hw/dma/i8257.h |  5 ++-
>  hw/dma/i82374.c        |  3 +-
>  hw/dma/i8257.c         | 89 ++++++++++++++++++++++++++++--------------
>  hw/i386/isapc.c        |  2 +-
>  hw/isa/lpc_ich9.c      |  2 +-
>  hw/isa/piix.c          |  3 +-
>  hw/isa/vt82c686.c      |  3 +-
>  hw/mips/jazz.c         |  2 +-
>  8 files changed, 72 insertions(+), 37 deletions(-)
> 

series:
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>


