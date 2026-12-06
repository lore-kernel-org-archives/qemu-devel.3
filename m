Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CB9606A68D
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZyoTDYJq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9cGHFFY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaAYG-0005oh-18; Sun, 06 Dec 2026 06:37:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaAYA-0005oG-Jl
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:37:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaAY9-0003Ay-1H
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:37:02 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALeE43925357
 for <qemu-devel@nongnu.org>; Sun, 6 Dec 2026 11:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OeWB9KKQxp5p30sz/W6mrH8R1/Ob0D3vQz5+vJzq080=; b=ZyoTDYJq2vyq0s38
 ZXfZv90ohUAaFo+orCiFjKTqsEAXsJ3adXKgan4ywVLsw86zSMmEdf9q0in1Kxdg
 omW9NgYtwc+t5VPG4cjQqEYp2dBs5Od8lbxYRudE2xXwc0Vso/CVR/8nHuSRa+1/
 c/ELg2bYwWeFtsYCf6D+od0vLqafyXpAh61XOU5j0GD0vEzC170oatbFrbxhE7SX
 3Zx/XF3JeyZlGwjLhb6+MsVynJXj/1N4ftLCBpttLqJE/tsTvIO87o7YO8bKC6Rv
 Y5soZ/5hIanKF92tWrI9v1Fh3i3jisTIXPknJMG8bknTkTA+Pf9+Dtf2fWg5lT3u
 5tRU+Q==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3exs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 11:36:57 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-9213659143bso51250276d6.0
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 03:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796557016; x=1797161816; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OeWB9KKQxp5p30sz/W6mrH8R1/Ob0D3vQz5+vJzq080=;
 b=D9cGHFFY4wxCqvUoHXfGGgWQYbXfq+BhIT2UVh0yX+dlvIAJ/COiFUYUUyOJXPh4rg
 5pMygGu34XMevl6uVHM+qKQO4VVyx6Y5vzqAZkQYoRtMiYJtZq+UOMiJ7vE/OZAqzaV4
 ozZcKbF5YG+oWauN1Aes6/xgTHeWG1/nvzp9PPMnzM5eIrznJprbKlSk1IbtaVQLfEzj
 BcpFQJdgKsLDwoZ7BC3iZQB73JYMSQCKRTgI/zIDir6m92by95ABwWHfEWQPqsQhJecM
 SwxpCaUPfXFR4xm8b/SEsFJX50rXCDp2yEFb+1t7jNPJJ8zZ3o+WDBEElDTKiK3jNNq4
 1t1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796557016; x=1797161816;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OeWB9KKQxp5p30sz/W6mrH8R1/Ob0D3vQz5+vJzq080=;
 b=fkLD9Uzsdo6ZKTy44ea9z4V4cUBdINvAMPVhElF2Xr+QdjnhtRRpAa4cO08I0KX/fB
 nxEHh8VG3tykXaRYCvx1ITbJAv59h0LYxBeFZ6+Ldcj0i6t2Yl63yS4C9iH4QT5gP5sc
 rLxoFnwso7QauwbhOdVILeLwS0jcecdc0mq2Zkg5xgJ0LP4Z0ajkQH14Kd3hJjX+EeWj
 Hby+TIFmBNq1Iy++B9LPzK1/8jQq7YujTvc0vlHl9yVLdpjuKp+Df5Xy4NZCR4b99Qsj
 kesprYf2oq3J6XnSFV8X7J67CPKUMLEDn4r76GGgFIqFONJBBUeMVqQMdY9wg9Qg0zbK
 KSqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGKnRa/7w0Y06tzJaC8cjexUYCr3cOKH7E//x37lZezCykSkRhx6SXohlRKujrfZ9k/0dvu9OJyCG2k@nongnu.org
X-Gm-Message-State: APuU4Z9+VmMloe/L75lEldzNoa1PkeYAh21GAhdt+QFf/1wME6x89Fyi
 NTe1IKoGFs63RN781x4wF6rQ1Lmd0lhR1YXU3sRxv4h4oFtKKYfsW1O8a8deMQ62/ZouEi3Yogu
 jr4McTyj6e4cEPlAihsHYZOLDVZ+a9ncVaw7m1RtuBiRpdC7vudcmF10oMA==
X-Gm-Gg: AZFdTZeCJ7otCVd3/msSzag6ECYVY5W+Azy2ZmV8GGjesVaZiTTx5ORj6oI+xgQcfI2
 Cj2QysLYE4yaedUo8ySA0Fwid/n578gWXsYx49QQ1vQWLsBGEEgsnFmrwG/25DibuSeWv6+t263
 jnJlB/wo+9ZY1L8IP0kGxA5e4pHpdf3XHHSzcQQivhSjPa6xwC5lC8P5AGT+QlD2I/fegmbx8r2
 5X8DTRFQOt/dNSbfInuen989xZ5o7897AIdaxEqpK6AaUbY3ITZmREjl4/qxgOzS3da/E95AsNV
 f8zyDqIfX29HhFVJj1dLbEQPq191FmtlQJ+sx/Uaww+Ubbdr5m2jY3fb6TkIDZA2J4ZbS5qX5GU
 A5vNOrASwsUCZUE9JtNFbTtFNy9Ljl8Ag5jDphf3K3gHJVi4sxDUDI7zSmcvXSq1moKFCp0/33c
 3XisOGgwEnT75EZhs/lZ8T
X-Received: by 2002:a05:620a:4386:b0:949:8901:dcab with SMTP id
 af79cd13be357-94a827f108fmr1055981485a.23.1796557016130; 
 Sun, 06 Dec 2026 03:36:56 -0800 (PST)
X-Received: by 2002:a05:620a:4386:b0:949:8901:dcab with SMTP id
 af79cd13be357-94a827f108fmr1055979385a.23.1796557015641; 
 Sun, 06 Dec 2026 03:36:55 -0800 (PST)
Received: from [10.60.206.224] (38.169.128.77.rev.sfr.net. [77.128.169.38])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a2f98sm315881715e9.9.2026.12.06.03.36.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 03:36:54 -0800 (PST)
Message-ID: <884b8709-2e8f-47b2-ae65-d9c01d2b6d04@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 12:36:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/10] hw/block: m25p80: Use 512-byte pages for fixed-page
 Spansion parts
Content-Language: en-US
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz
 <hreitz@redhat.com>, Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <20261205163305.1623319-2-bin.meng@processmission.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261205163305.1623319-2-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNyBTYWx0ZWRfX7S9Hh4cWNMdP
 unNO4QcWRf0r8+iBPKU1zZZYe1IzX5SoMX1AEGgLh4EOmtvKFh9HU7llvtLLxv/wdiUATlyUXFF
 5h4Nm3d+OZ7YP7JjQdzKzn3mvnhZaxj8siqks08mwpPkLkVEY+JrL6djDilxPD+Y8UFvNBGEnxW
 tDUSOsYw7buVEJziJWJePxT5pQ2MJV2h6GZKg0rrgMZasv43x764RUqA1wMTBn3u8mLJN3aXmtc
 Z5bsxmq+Fw+GORThPDy0V89h1yXzWPIa6F7nL6KuiIJFbL2x8b1LKuEWMXv0On+G/RvgfmIA0o/
 qOypEGsEIlVWhdD61WEsjbTdH6ZYAAyT9F6k8GHqfIK2+1sTXWEhHjgdSaf9cfmRsznLHmgxKPp
 0uCf3IyGn8Hoc0MInsUafExx8nbypF2dkoqcV4NUcFHxRrPvupHyfQY85WNcRXRH48fyi7CPfzG
 sj03bQtXxlCbgXs5P7g==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1548d9 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=S3RjK/zWY7z53hai04+spw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=FRSEYCzRAAAA:8 a=IeEUjNJNQFHmiC_oNpMA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNyBTYWx0ZWRfX8113pXWYwtmF
 PMTW6sSciTQDEGI7JXSHzPM2wczdTrYGMn0C/2AS8beUP9ydgCc6twszhm+gpebLTlKH+kBlECZ
 DDESY151qaxeJc8i/A3cqIuSXOZhllY=
X-Proofpoint-ORIG-GUID: Iv4Uu0znBwDXF1Wpfdh_zMTh20_NGDgw
X-Proofpoint-GUID: Iv4Uu0znBwDXF1Wpfdh_zMTh20_NGDgw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060037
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/12/26 17:32, Bin Meng wrote:
> S25FL256S, S25FL512S and S70FL01GS have 512-byte programming pages.
> Their device table entries have inherited the default 256-byte page
> size since they were introduced.
> 
> Set the page size for these three parts to 512 bytes so page-based
> operations use the correct device geometry.
> 
> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> ---
> 
>   hw/block/m25p80.c | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
> index 92e67fdc5e0..df26a993054 100644
> --- a/hw/block/m25p80.c
> +++ b/hw/block/m25p80.c
> @@ -289,10 +289,13 @@ static const FlashPartInfo known_devices[] = {
>        */
>       { INFO("s25sl032p",   0x010215, 0x4d00,  64 << 10,  64, ER_4K) },
>       { INFO("s25sl064p",   0x010216, 0x4d00,  64 << 10, 128, ER_4K) },
> -    { INFO("s25fl256s0",  0x010219, 0x4d00, 256 << 10, 128, 0) },
> +    { INFO("s25fl256s0",  0x010219, 0x4d00, 256 << 10, 128, 0),
> +      .page_size = 512 },

As a future cleanup we should remove the default 256B and explicitly
set .page_size, that'd reduce that kind of problems.

