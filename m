Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F50E606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AXo8f0s3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJiEzIWD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfedS-000767-Mk; Mon, 21 Dec 2026 09:45:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfedJ-00074c-MH
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:45:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfedH-0001lO-9L
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:45:00 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBi4Za436057
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:44:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 b/S/RhSSj0Q7PBsnFHFShvhZX6oDOQkkD1rhGWkGv8k=; b=AXo8f0s3HknJ+cRK
 0uYomyMacvdtuTvdzLKE7Fa5DXtO3E42m0EbUFhTmCATW+wvAQ8sC78M3ivMyZqa
 m0dNqkjgEC8PMkYQLzkXmzvIVVYU/H5T8nSki3wnABSRILa0FkMRIXb+quIYMpZu
 vj3DfNmaoyGn3U6WwFNbSdNfFIoAiby5TU+uEeKdJ/H+Nfhj7PPUQWaqJ8JF2K71
 u7IhIsSp9McbEa4XKd2799QmAM7/d3U5aJnH1rSxXcfF0aWIDUDUrpcaYjULVB0A
 6wrmBgrOfabtvUCaRUZrlpnLbRs7lAUGWwsuUfhNsbFM5HgzmHY1SceMCs/zwfKs
 0Ske/w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3ge8j66-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 14:44:57 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923c0d7e5edso89994086d6.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 06:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797864297; x=1798469097; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b/S/RhSSj0Q7PBsnFHFShvhZX6oDOQkkD1rhGWkGv8k=;
 b=SJiEzIWDVH3BLQxmNBIYMiEQe2iGNnABpIztWVrDJ15T0LJz1AuEaRGc0bDEJ+vx/r
 J77JZmRIIqwONA6L2gJVrh4J35488+zrnRnUfsrxGg2g9PE2QesKxotSVYT6ADGzBcfT
 vE+EcblfYgXf9ngKw/mP50olCeyia9v5DEoVp39m40kHW3HveA+NmJRuUs7G5amMQsG9
 MIyWLn1L71z3jMvboXwoGGQd2NzL1avln6+DU8Z6irVwKCX7QDnvuGYdIvFTmTHjS1jS
 hqkSAjkChtc6nu1eH9WhRdnJYkYPb2MWkgWRIv1L2II1B66eNl8xUcZV3eVIgwIwQYn+
 Is2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864297; x=1798469097;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b/S/RhSSj0Q7PBsnFHFShvhZX6oDOQkkD1rhGWkGv8k=;
 b=bC0ziqgc9mCpleqDOy4xvkYCcRKDFzuCRSJRW2vHzCUZa5jRpoz6ww8u/4Sjs8hEwM
 E1QUyk25yqNyi36VTB4zffsMzw9Yxn5JzGXUMfgKL9hPQOop8VfVsZNIN/MNlOPvHT+T
 K6stqHnTFe2u7Vpj9UIZxdN2a8L8l5OvqlZqGf4y8216KyW67e+4OXQJUS/6vbi/v9ef
 Ka+41M1kdhRXppRtHi66AED3DTGhWiwSAX3GfuBFEuDfqdsNJUDBNXHcGFq1OqZIJcvF
 tZ6dKRv9/Ui7TQxwtB8ThjCrgZE1S3ZE84jRsxZdd9JqsZmDSHIP5xMP4IgTPI4iawjD
 qihg==
X-Forwarded-Encrypted: i=1;
 AL+hErF8dDtPziBAGW6SiLMEqNljE33VKi7mOZraC9lWfDCfUOt8He/am1g42vCxFX8+ktU6Zw55mJwLXMGp@nongnu.org
X-Gm-Message-State: AB4q+uFI8Bu0dAW/FxgB0c0jliuNdlBlGrNL7pdGAvgkLB7wXmHfldYQ
 RVNDHgmOMIOBU64FYDBUEHopLYYQc3sKemkHfFTy6tPfk4UqJkymJWPrU2IxLmlZR5/EiASzoPq
 EdMd1xEvBMla9v1Pr3R/grxan2hCKqDQ1lxZu/gCSOd9UF4Rj1wvwNxg9sA==
X-Gm-Gg: AZFdTZf/9JbOsz9tS8cvxe81ifwbzBFVunrd4BGV9uMEQfn98Eg3WnK0cBJDf4eZvR6
 ohZHE64/p0mkviHjXIQSwlZXBuMmWrn32Wa3ETmuIXI+1fRrYfngEdLzyFM3QycasxRAMs7OA2b
 62Ar3VLTZZBKAWX+F2eCMBvwB2T+Pn8a/rBNIQlz37wDAaLrfNaSCHfkfaYtyBUxq6cgerz2ndl
 ZrevAZGt1lnYVybfIULoafy4Xw3D6vnsU6Y0LGZGwunuwlzSqppyV7PyrmWpn4sMOrbuE9nEHkv
 M3W1SWv25b+UwL0nmpdpabQeigfgVzMs3yEXu9ZpU4b8Oozskfi0QlWRk6mOZArjcjKo+lZdWTf
 zNFmew0eciPpKnXgqLGCgpXzhkM8zKgUo9gAsl0o/8RUJThZ/QYt6wuN7ianS63LV2hSq5xARq4
 jKw/JBWuLhbxhS/zEA3g==
X-Received: by 2002:a05:6214:d42:b0:924:9b14:b2eb with SMTP id
 6a1803df08f44-9249b14b3d6mr13018486d6.46.1797864297047; 
 Mon, 21 Dec 2026 06:44:57 -0800 (PST)
X-Received: by 2002:a05:6214:d42:b0:924:9b14:b2eb with SMTP id
 6a1803df08f44-9249b14b3d6mr13017956d6.46.1797864296597; 
 Mon, 21 Dec 2026 06:44:56 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924782180b0sm50849556d6.13.2026.12.21.06.44.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 06:44:56 -0800 (PST)
Message-ID: <7729a6a1-a72e-42ea-8722-390d54a03baa@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:44:53 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] hw/intc/riscv_aplic: zero APLIC target[i] reserved
 fields
To: irtaza-10x <irtaza.hyder@10xengineers.ai>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com
References: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
 <20261218202231.563025-3-irtaza.hyder@10xengineers.ai>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218202231.563025-3-irtaza.hyder@10xengineers.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: IiB2Td4bYrKDNH9B5Wpd8BzxZ_hKwx-h
X-Proofpoint-GUID: IiB2Td4bYrKDNH9B5Wpd8BzxZ_hKwx-h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXwaiJUhqjGHLV
 OAjoZzDXdQX2gpdTjc/X24EkIlr4YkgqTa2/fwTzyGnyv60yuwxM2C5Q76vqKo7AGIg0SiOxKvw
 YGexrMoTUKdwukpl9W5BUq1LbxZNW2xRaTolNkFHV2jKOWTvrupgJhYMwx4psnpFVpFjet8EVR8
 mSjjoQXjGHpmJokATqvopXQKTgE6e7jmJFBK+MEP6l37WjQ2+juhUOoKmI7hzmTMeF8rx81eDdL
 2lC6al1nR3O4FIQWrTsiTXeiL3GaaIpXQX7LGsP0JFrakgTsKlRqQX07jLj2oqScn2d/DOiW3hv
 KEBKSP0CrQri94SMiRmR9+n4bGwkW3HBC6YsBzldHBVsztQqNfE8tYYoxuFuVgoa5QR8jnL+SN4
 ajXh56G4miqLazMztRMZ0TL9hStFDGhrakalOKCrNI7OMZ1VFAEspIBoqnU1q4h+LbKXmG5qjam
 8LDhVHq/eeJjEFfRn0w==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b293b69 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=Zo6S9b5H0W90ty_PQeYA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXyxKQiG3mwqPX
 30FxO3hVCNSn9vsff3upRnpLhznhKq8hweWzZGhElZS55EVOYiTGYRUZPcRikG88XNW8fDz1bwJ
 TerOIT6OELTxNUp1/p4mPqAO49hg/iU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:22 PM, irtaza-10x wrote:
> The AIA specification Section 4.5.16 defines register target[i]'s
> reserved fields as:
> 1. bits 17:8 in direct delivery mode
> 2. bit 11 in MSI delivery mode.
> 
> Write to target[i] overwrote the reserved bit fields, leading to reading
> the reserved fields as 1 instead of spec mandated read-only 0.
> 
> Added hardcoded masks to ensure writes to target[i] keep reserved bits set
> to 0.
> 
> Fixes: e8f79343cfc8 ("hw/intc: Add RISC-V AIA APLIC device emulation")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5183
> Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   hw/intc/riscv_aplic.c | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
> index b35dcf2fdd..2f12eb0c3e 100644
> --- a/hw/intc/riscv_aplic.c
> +++ b/hw/intc/riscv_aplic.c
> @@ -856,8 +856,11 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
>               return;
>           }
>           if (aplic->msimode) {
> -            aplic->target[irq] = value;
> +            /* bit 11 is reserved when APLIC in msi mode */
> +            aplic->target[irq] = value & ~(1ULL << 11);
>           } else {
> +            /* bits 17:8 are reserved when APLIC in direct mode */
> +            value &= ~(0x3FFULL << 8);
>               aplic->target[irq] = (value & ~APLIC_TARGET_IPRIO_MASK) |
>                                    ((value & aplic->iprio_mask) ?
>                                     (value & aplic->iprio_mask) : 1);


