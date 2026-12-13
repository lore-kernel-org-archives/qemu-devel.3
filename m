Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41E5606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Arh43vqS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXfEWNNJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcsHp-0006mV-FX; Sun, 13 Dec 2026 17:43:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsHn-0006ly-CN
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:43:19 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsHm-0007Y1-01
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:43:19 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDESmcH069163
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:43:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Gp1svBvrD+QAVeZlDwDC6f4OlR++exgsVl4ZjTQOKvA=; b=Arh43vqSRpyq0fx2
 hnJboXHeIJg+Qk48UIEOds7Q6zSKYbTgbOvcF/Z3tifR5Jx4Yl81tuQoDpZv9tH0
 Xfxtkwd0KPqPv8MqYFh6VZza1C6JTMi12xqfxdUkWU2rn2B+efshpxVj36cZOEED
 a49/khrwKqmpKDh/vw4JANmdb8Jeg1wt+sQl/IeoGNcm3nDP1fFlIHk4cKxHih4F
 neDbNTj1Z01Q/Rbwo6c/qm7Vr2WtRdq13EbE2MOhUmwpigG8cH24hsgi+eI3TvI8
 +aZTaLVeveIvVHFieBSdPZq6xBaibhrYMhpjkZ5hREnswM5JxFqTGLxZh9+8ioNK
 yZa+/w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkumk1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:43:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55fc89a25dcso9815091cf.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 14:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797201796; x=1797806596; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gp1svBvrD+QAVeZlDwDC6f4OlR++exgsVl4ZjTQOKvA=;
 b=JXfEWNNJj3GDImiLKdEmLCUwW/B9RJeltRUgmxafOfaVc9BBz4L2YNMM/YG5APTC4X
 2IUCAa6H56NzM3IbNmGHZpRPWUVqYDI/Jp54/3BaLUPjVU2hqwnq0Cz6LkK2l168QyGl
 zqItx7BWY4jIqDqc5JN4Las5px1Z9jtZzL5/gCGFUdHVKo0MtvoYxd+MnlCsWcKo+YYA
 G34cyhYvMFhJVvPUNdRx4tmcaIkiFInuAHwurE2V4eFaFECCp94ODkvhAzaNbYBF62lI
 2sWT1RfnSfNlYSShofWqwvNNQ9e9BFdbZq8FLYrCWqyNlgpM/cHtGPE0IFhdUthfhDBd
 qcxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797201796; x=1797806596;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Gp1svBvrD+QAVeZlDwDC6f4OlR++exgsVl4ZjTQOKvA=;
 b=RcSXJA1o/grmQl0U7c0liGsyz5tcXF+aEFEbv9B33vpDzOVSQfYmYgEWhtvbGAxBRp
 VX2yHBRjF1Ucp9Hznaf7FLTden6yPipZFatl+9/f+tvoiBgwSNJNPpgOVbm2hFcacW7z
 lRECQ/UG1szSpr9Bhxxh69n0m05vr1p+7VV2IHNtMXbhVH+CBLNMSTrSZ2G/Q9NyFtaH
 UtgguzVIONDG68YFtpoQEWGNOrmJaVe1lH9y8za/tfi/kmgr9oclp8eGyyLnY20sFJw7
 4K5bh80zui17qCHpCrDLbgjPbPpED6EqPWTU01NL28rAMkg5Tt1aCeqBgf+b9Ve5J6cL
 /Itg==
X-Forwarded-Encrypted: i=1;
 AL+hErGWnMGiMFg7EL69LOLAYMoghI3lp4s8YUH7ISJxIfwMiSAnx9I6jF7uotJlyVm70ER1r1U1yf7x0OAq@nongnu.org
X-Gm-Message-State: APuU4Z/OAi9P5d6jaNkTgfogWz1R3PeKShS4VsKEzR8Mr7/wxnanYSxq
 yKJcl5Cd2KLO61/xLiuexxNknANmldjxehBNAS00Zg+gQYglLJJCvP674Efxd0TJnpMfBv2Hf3n
 G3gNQNWgtoYd4Ez8mEOV7u3mktfYbXQatiZsOhlOUn2SfsO9hGHSGdyqHC5LgK5CDQA==
X-Gm-Gg: AZFdTZf0W34UeGLNmUQroIi6jocl5MUBLjSqbly0LVlz25QHU2Kp1L9KDGw7cwoejem
 Tzw5lSrWuihNuwFvA5BoKU6FHWmeGwJwemmUwfF5RsbJxdTdkYq8Lpyxv+NVZXYPWQdUGqUsUy8
 Bhyf9k9z8P/CAXK46oG81if5b2wkn7vDXOjxvHUAgtxcKcpHEoOovVJI7ifp1LD60neRd+Qg6vt
 zIHpYJfIiI1g5iivhZNkLUtXMdsy/ABJpJ3FIN1hJujJXdwFDEAljVJ4tb/O8o4GuBFRcV0rVXk
 o4noOyQ4okz50hW5kZAeed9BfBLSvSN3sP4Lpes/HSvoaqq8VYBNIhA4bfGfpFsPvIkjcdtjl+0
 cyvQuBpdlkT92e9Zlpe6xTfCm5Iw5qZe3YlYmn42eVN/FkdWVDSqa/LcCMPKVkRHy9TfNb50tvu
 quWtDmkJnzduo1BJ3jkQ==
X-Received: by 2002:a05:622a:488b:b0:55e:6256:245f with SMTP id
 d75a77b69052e-55ea6b1e119mr102207761cf.16.1797201795922; 
 Sun, 13 Dec 2026 14:43:15 -0800 (PST)
X-Received: by 2002:a05:622a:488b:b0:55e:6256:245f with SMTP id
 d75a77b69052e-55ea6b1e119mr102207591cf.16.1797201795533; 
 Sun, 13 Dec 2026 14:43:15 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d261695sm5958284f8f.48.2026.12.13.14.43.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 14:43:14 -0800 (PST)
Message-ID: <339815ce-f5dc-4f69-9203-3f210546ac64@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:43:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/51] accel/tcg: Split out tlbfast_{index,entry}
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
 <20261211234202.2345016-4-richard.henderson@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211234202.2345016-4-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX7Brb6OuXWj+j
 /dABoXn7H7Z2zhEvfXS4TRa/OYR9thCP87XMrQiI49WwzqfTQCd5k44btLmCpjjARoqz91kI2Cl
 DPZAT37n9UpY++zJDP33Azatf/DQVAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX5F0jB1GfaxHc
 Dr8r4HVnuV1o6UFiqnTP2VfiTKON6gumGFdKw93Yw4TFtyAxrHArfgRoAzShucBh+zx4ZcBZYtQ
 KXXMSoXl0MldXOnMM74SkBFXcEt3ouVpERNxK3JAP7v8nxniD5gfNLmkG1bbV/zpQx5351ytN1/
 nXPLJXk90BeW34aJsvLMLuH8hckw73FWXXycllSdecP6vuNOT6sFH36M93h5WnODtHgbNSDYj4o
 A0e3DS9ND6p4iQIYmPKmY6/axeD69hRlzjSkAqDohkPmfrYjlO6vFEXZVPGJhnTPhZM5bzpLP4w
 mi1xsxm0eiGKLJWqQbnslYC2EVSuaIPG2KJCeDNrkXpvOmYtJ3rTEC3wEG+xZETpiOHiC3xNjW4
 8J3/RPXsoJsRnHJ7PXnZuxCyRh0FcebnjVjkeoPMiTevAtPYj7fSnNm0gxvENAEtRZrial1pv24
 9MUK5lANzrmQ6Dmb2dw==
X-Proofpoint-GUID: mtA1Ci4xQmPKwRpkt_UdBPLdwor2Gf_I
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f1f84 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=m8gYEI1pXT26hWUouiUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: mtA1Ci4xQmPKwRpkt_UdBPLdwor2Gf_I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130089
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 00:41, Richard Henderson wrote:
> Often we already have the CPUTLBDescFast structure pointer.
> Allows future code simplification.
> 
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---
>   accel/tcg/cputlb.c | 16 ++++++++++++----
>   1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index b56b3f1728..71417fc640 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -102,20 +102,28 @@ static inline uint64_t tlb_addr_write(const CPUTLBEntry *entry)
>       return tlb_read_idx(entry, MMU_DATA_STORE);
>   }
>   
> +static inline uintptr_t tlbfast_index(CPUTLBDescFast *fast, vaddr addr)
> +{

const CPUTLBDescFast *fast

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

> +    return (addr >> TARGET_PAGE_BITS) & (fast->mask >> CPU_TLB_ENTRY_BITS);
> +}
> +
> +static inline CPUTLBEntry *tlbfast_entry(CPUTLBDescFast *fast, vaddr addr)
> +{
> +    return fast->table + tlbfast_index(fast, addr);
> +}

