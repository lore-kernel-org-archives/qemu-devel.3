Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D412606A332
	for <qemu-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gu2zQ6ij;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4uFkD8c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaAdF-0006h2-44; Sun, 06 Dec 2026 06:42:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaAdD-0006gD-FL
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:42:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaAdB-0002nM-Pt
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 06:42:15 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AL0B7346516
 for <qemu-devel@nongnu.org>; Sun, 6 Dec 2026 11:42:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 noyvF43qCQE8k0MuDdwy/Oab8lif3OQ3vldNSFfemlc=; b=gu2zQ6ijPBDGt/JW
 O0O98qtEhOwW01mM79bkdjcAGhlvXnjycEt/E0ldrAXAY8jEnS9x7c6/ri4E1t2W
 koLJGY00A0aFMc6Y3p43oIZvQR6HP+Uh9OJk9uysRsPz8BDosX/NiGbZHkZxsFJh
 onAMaAUmV21nATVTxTzUpH3+CxJaTLcYmwExh6745aBW4Et6hczcSwUt8UcCllAo
 FPxSTunSCxcZuQHm1Br3RXtrsGRAOSSyFWmoq97mVQ5Sw6pbrZ987ydxWkXTgO4j
 sZOb8sqtwjAbijGTScIUcT5FOUP+RCgSIG4Dg55Bqo6DfiT86SQKXLt9/9EJv193
 jXZjhA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3f1v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 11:42:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f2c0e6653so427718485a.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 03:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796557331; x=1797162131; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=noyvF43qCQE8k0MuDdwy/Oab8lif3OQ3vldNSFfemlc=;
 b=a4uFkD8c/GBWYR1FRknG0pHRVFOMhzoG88pJF47NjMEADLHSQivlTf++t/Pldz4HlP
 dHjoZHezBuF7Ft+nRuny/41Ttu2aeDLLpjDrnhBZuJn1AdVrDakEQn+qhGqGx3MBQEzQ
 1/Vd1TQVwFys7666SOLgLDga2ezkHDIrxjwC1euQ0s8q/I40g6/Yprll1qgekFAp7MWk
 gXX0z55IdYn+JEdaWnMdF+/Et1w6cqMeRum8bbC/2AjeVe0j4Rp3Q/NvqI5KLPhRl2ys
 fYZNIO+zr/RNneDMO/WG/uMF3YEtqD6j6y91cyWm0NEd+81HPcEd/VrZG8+VkbmV9VmW
 N1Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796557331; x=1797162131;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=noyvF43qCQE8k0MuDdwy/Oab8lif3OQ3vldNSFfemlc=;
 b=a6tJee4H95YYm8H5EkvzjLRaYZxfx902XupKKkAJHfE+B43drhTR/I5goqtDb6+Pcb
 EGZaIvkkb10e6vj1c1SOP3e9Tc+fd0QFWzkEldG+Cw8s/cUlpCT92BKcrG6s5th8b3Ub
 kMHZCIgntTlTOg5/UAGcWPbHm/pr2fJtOpmIMXBxwVkhWKo3EAlgwgtJ2rc3qgWPwsPv
 OSs5N5UlLTXMM9tz176n+CZZV8mkSMvGrsoDXn2UXA04V6+lfXduTegxoS5JFfjovMAT
 k1FwKDPArThGYwjfV6ZCx4uSpxEKaN5FCxIZ9ps5cW0DBFq/wXRhe08DyWJ/WkwAie1d
 5J0A==
X-Forwarded-Encrypted: i=1;
 AL+hErGryp2SGatWC58d7sJneV1E7wzFPagtnk9aNRAiB99lYdJF5wkjTFZVI3ltC8i64Qsl319uWaxd8Y+I@nongnu.org
X-Gm-Message-State: APuU4Z+OkiUjyKnU39r8Lykn4rqp2XtULC71JqlzojWoJc0eeoL6KnG8
 dy88Cj3We7Y5bMqbhvO8AjslNf+/O2yDtViDtn4IPP6scaXmKBDpoNDWxvcIBdeYjyFmUCSdZtP
 sjp5wpNHuQ2Miey4ooiQXL5iil0Sm/cRVYhZXtYNyuD+qmpLmHyFq+5FdcA==
X-Gm-Gg: AZFdTZd3V4SS0azAjP4gAop0tH0T7hpWGwqjWLZm+PZ+C/MokcjjIpiEM74MbAFnjQZ
 pC3xLiQgep3olvNdVohIBjhwSsN6ZMJwBR5/ZPKrL9MuafF+ss/o7rBciEwdt1VJ/3c+m9sz+1I
 ZWZ00Nn7SLfM1N6f05yHyNuGFAmB1akfPyLIt2/LiK/lnnufEgLeCqp+Ig0oO2vvLWDwTKtiDh6
 8LdyiJcGVh1aTz4yeLuX8ZXfFWWnrpAQk2QjkcL7f1uS8gyn9otS/Kz6ejRzrxNejbrKGWwhpX/
 GYuj9aNITQiqwqRc9HiEXshm5labAFHZ4uGzDS2I/ELz7SEChKYd9vd3eCeAXKwpO59YtOETUTE
 +Ll1ZwdJuRjezqdmH5V28nVgizzUro6QE04JQHahWdExvvL5CGwY+GYQxTzxQweFPlxmSopcRS6
 qPHDd2mpAdnC3PUyc9fFd6
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id
 af79cd13be357-94a82dd7483mr1083909185a.50.1796557331547; 
 Sun, 06 Dec 2026 03:42:11 -0800 (PST)
X-Received: by 2002:a05:620a:2913:b0:93f:167e:d990 with SMTP id
 af79cd13be357-94a82dd7483mr1083907485a.50.1796557331069; 
 Sun, 06 Dec 2026 03:42:11 -0800 (PST)
Received: from [10.60.206.224] (38.169.128.77.rev.sfr.net. [77.128.169.38])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm379775125e9.1.2026.12.06.03.42.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 03:42:10 -0800 (PST)
Message-ID: <5bedad8f-1cc3-4c68-820a-3d616e925046@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 12:42:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/10] hw/block: m25p80: Align erase addresses to the
 erase unit
Content-Language: en-US
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, Hanna Reitz
 <hreitz@redhat.com>, Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <20261205163305.1623319-10-bin.meng@processmission.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261205163305.1623319-10-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNyBTYWx0ZWRfX1yo7JuKsEyl/
 j1I9KiVWQfRTTISYybH/QKZiayKVGQUzYs8UvS44iXn6FhgQKj8kiNEjkAZbjnm4Rx5dE1MagNd
 gwF3HnrSeVqij4cpMEyTMrzB3pTjII4=
X-Proofpoint-ORIG-GUID: dcDK5BrMjlD11_cTQJLnOEwTYQiHLV_o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNyBTYWx0ZWRfX8HjVpEmLBWdj
 0dhjS1TN+ka/ElEQPXGTnCSuCP+lVnWibiCsnI0zf5TB4+j801d08T1Sw4UjYeXdGu1/0Tfuale
 O5/1/h4Yma6Ncr9C1g4SMaNDgjE8PrTrIcx5kGYFiTg/aaBDGtW8u6iy0WazBSNtuBIKTd6P3FL
 EYVaNj/dgFIirB64glUCw/800t6P/H5ODyS8BaMks1q5P36W1CULSKasRx2No9AsqpNhin9IBu6
 92fyCejp2MKYoHQp0OJkcedVJAcl4D9xXpaWK64SB5plb6E5pSgiZvdQLe+vN0f4eKoEUD6HoQs
 aj4YPzaVq+p8BNROoVVUlEQn22O4p2t4yalHX5TnldkZc/4GTwdGzNB5+7KN6U5we8dR26m2OgM
 0exB5GSY534JYFCWuBGnxMGvcj7dnFEVM1CPkk86oidW1Tuq4YM70FVDSeUpzRlBWrwfh7P9n79
 g9FYN31XcnDACBtyswA==
X-Proofpoint-GUID: dcDK5BrMjlD11_cTQJLnOEwTYQiHLV_o
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b154a14 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=S3RjK/zWY7z53hai04+spw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=FRSEYCzRAAAA:8 a=EUspDBNiAAAA:8 a=fCqTXLukf-4_lnYiyyoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060037
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
> Sector and block erase commands accept any address within the selected
> erase unit. The model uses that address directly, leaving the beginning
> of the unit untouched and erasing data beyond its end.
> 
> Align the address to the erase size before accessing the flash array
> or updating its backend. Apply the existing die erase alignment to all
> erase commands.
> 
> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> ---
> 
>   hw/block/m25p80.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
> index 2bfcda893f7..9981dd31788 100644
> --- a/hw/block/m25p80.c
> +++ b/hw/block/m25p80.c
> @@ -647,7 +647,6 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
>       case DIE_ERASE:
>           if (s->pi->die_cnt) {
>               len = s->size / s->pi->die_cnt;
> -            offset = offset & (~(len - 1));
>           } else {
>               qemu_log_mask(LOG_GUEST_ERROR, "M25P80: die erase is not supported"
>                             " by device\n");
> @@ -658,6 +657,8 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
>           abort();
>       }
>   
> +    offset &= ~(len - 1);

Being pedantic:

        assert(is_power_of_2(len));
        offset = QEMU_ALIGN_DOWN(offset, len);

Anyhow,

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


