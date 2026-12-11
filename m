Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DFC606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcQDQPU4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fOtNn2vg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc7gb-0002Uj-L5; Fri, 11 Dec 2026 15:57:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7gY-0002TC-12
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:57:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7g2-0005jP-Oj
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 15:57:16 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBKucu63094224
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vcAOUKIUgtR98QeiynoiJ6LN5jOWWL+n/9WletfjLp0=; b=EcQDQPU4ArLl2Mdy
 YIeEDBQJjP0PjFRJQLrIRKYhIQ+BgNp1nHQutXT7B1Cf3o9PesDOsmQPIg1d4gnu
 Gz7RI82efYvvkeSY7VNx2VUJj1lNEQ8JKA3w247dWwtTgegZl+mTORLzf21ayHv0
 tvjG/Pxg6XwntjY13zsUCmi3gZ3T4Mm2RJFyQZIv2M6eRUGgFfV7Tuklolfrfyqo
 oh3w79DqklDWqiyoW20sF3mdozfLjOiJkBKx4c5o67fpN92+CPaOU0t9jmcFYkrU
 45lAuL3IOJHvGsRAzJpQYbFXoB9cbjqPpAX19YAf7YMnZsya7qCPmXAjVLLlrrr1
 sqV51Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrngr02c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 20:57:13 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-921dafa1ce6so23502886d6.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 12:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797022632; x=1797627432; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vcAOUKIUgtR98QeiynoiJ6LN5jOWWL+n/9WletfjLp0=;
 b=fOtNn2vgymUsUaltUl5xdtSOZBgkNabjIl6/uWKtk1Ik0qP7JMciRn1ZSemXYobhMq
 Tf1eYpaNlJINSzCoKhweyqSA0Wq+SgmVzzZQlnli46B+PiRExt4yeTv0Qx0KJLwt7JAc
 DhO7aig4L+bgfyHRRaLQKFNtQoNWeCQdCDtTwc4/HL4k7yjZN1yYMFLRjZm+OQ0o52DM
 OXxkxTbOqzYZM3qgg+7Ayep9hbCc4vRtqXlgOJtZli+63mxLc2bSceDOjgv0kLuX2+aF
 cvg4xhiaAglZOzUgr/v1BqFFsPZYjCQAOziQ5DdQCVfPAMkOZN+209ESzKY1MYz4Q9sL
 a0eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797022632; x=1797627432;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vcAOUKIUgtR98QeiynoiJ6LN5jOWWL+n/9WletfjLp0=;
 b=ktgUnvaHHw81aChjJpG63q1ljqH6WsWiyEU00RsPDk4RTPsJjmc29MkWPCkP0tyLjp
 J2VJ9Gz8WKrVFpHPV2S2bHeu8X0BxmMkOKdLfm/HNrwlrBK60HuU+Uv7JAwgqDCZ12/n
 xbWyEA4KBNSQzo2tAZVyXD30Uoz1DsAvUNz7eUN39z6tm7/4OACwXZsIBmi41hV49OAx
 SuCZz90T/ToN0gQL84FveMC9PDAbQtZt+vH35x0URp3TBCZMhQWGZiTtYKcEfwRRZhNc
 oQvqK4ECsdygY4n8UI57eisWLxPfaBdFmg7PBFYNxrVg/GxnZprdsN2m+HIiXMhIcJ8L
 vTrw==
X-Forwarded-Encrypted: i=1;
 AL+hErHVLtpO7ARY52QiT52cmkkeRiRWgthrk+iZZAMMze0/4DRvxilcaOO8XX4KqKljGBMEqWqQShsRWrt6@nongnu.org
X-Gm-Message-State: AB4q+uH6b2qVH7tSPJRFcdSz+Px4rP3r+duechcO3Lykqvjld/Qh1XGA
 C27O7j9AGVYIby5N7NrVPpbrwcOByjROtPUeBojnKqycPrOl/cpnKy6Kjs2N07RE69b0QYYGwEG
 tsuB1+yFoGoNkLSj8uaAj1b98LMKC8/Mgs9yBTIdLzxBSdqpSCjNXzsAt3A==
X-Gm-Gg: AZFdTZf0IyOqRW3xbR5KZ6LeBnGppWRnDXyHDzur/tFpVtR0fN5dwD08mB7Ft21Mn2+
 qzBJxkenn0noj+sPCPG8B/n2cM/ShMA397E5gV3GnqPTojNUxxvj1iH8DenwQcehnP+9Bn+yZEw
 oRNu8VNAFznQx4goxWWVFwe64TILyyA1m8ivLPdydazVoGyYeYvBVSkMx/mngMx3Mtp3+pjIU75
 x81hmz7qgsQfe99qF6L0wL8AOpracChsa0rwcfFyccU5EfYwhNb+e5G2Syny+dwqynGm9HcCfUw
 Mfg3aHsunt4FwNH8I2YyN9nbTeKXBRW5qTCRf8h644GdYtG7jlK3auXHr13v5pJnmBfzDZvN3EG
 IFdcQFJC6SUMeEoEyACkkUxF5qRoeBKo/nUZgXd0/qVNnEIU6ja83h9OA1FOOp1Jpr2b0zqir66
 9HeVpym9+AOw==
X-Received: by 2002:a05:6214:ac6:b0:923:c917:9eb7 with SMTP id
 6a1803df08f44-923e53d8b0emr56375106d6.10.1797022631999; 
 Fri, 11 Dec 2026 12:57:11 -0800 (PST)
X-Received: by 2002:a05:6214:ac6:b0:923:c917:9eb7 with SMTP id
 6a1803df08f44-923e53d8b0emr56374936d6.10.1797022631434; 
 Fri, 11 Dec 2026 12:57:11 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3ee5c7dsm30080676d6.32.2026.12.11.12.57.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 12:57:10 -0800 (PST)
Message-ID: <831f9a91-ae3d-4195-b0a6-c4b1feae026a@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:57:08 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/6] target/riscv: Preserve access faults while
 translating VS PTE reads
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <80be90beaa1c95078c8cb476f21193c82e42a411.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <80be90beaa1c95078c8cb476f21193c82e42a411.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfXy8uk8/YW1s2Z
 ZXEkbVN1q6cno3Dlw9nuM0oEgfaeNjykQUdVi4MN6llVyJW6V/KDt53AVswJF2SaPM68YIsWGMv
 H5tmP2IB9If35Xbn4lp1H10QC5gixos=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfXy0wzjg7dcZ/1
 Jrk5epL+ExGnCiM18rsWVBSKt+ixCMJMu0fGPHX8sZanJ3W2OavR+JRlvaVOTA65EkowuFd5iln
 WC28ZGZtVro5xF6wkO5qP+ArqR+KBebXI9cKWKhbg3iGJH+zHy2REq+PqcFB4eLJYzo+C5suGNv
 gGCwyyS/R0FtiBc8kNxw9bPg7NZJQLw1t1+6wGiwCHhC9TZ51ROtPBjgJW2q+LZg68yCETr4l2e
 JxaM28m/4DShwpI2UJgoFEeJN2H4ftTSV9RzDR2x3z2353okLyY+FaaloFXSKFQE4WQZMCKUPZs
 0vVqc9ueafiWrJIb7v8/mT2LazLD5buQU6Wn0qdx7fIyTqJz8A4qX++MY6Ip8emxeD4NZ/yWLjT
 ApZDG1UPe/8Yu5+yKRT0OGjGN8Q/Ofml88i11pp4AUJXvnplm1kc4PBi1wcw5MlmTOMdgo/CTL8
 nWvIPS0enQl2h04J9ag==
X-Authority-Analysis: v=2.4 cv=BeFNQbt2 c=1 sm=1 tr=0 ts=6b1c63a9 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=97zPb-mt3Wm15gy8U84A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: oZyRavEUBY5wM2J4qG705lW991jjh0E9
X-Proofpoint-GUID: oZyRavEUBY5wM2J4qG705lW991jjh0E9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110083
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> With the H extension, the VS page-table walker calls G-stage translation
> to obtain the physical address of each VS PTE. A physical access to a
> G-stage PTE can fail because PMP rejects it or the memory access returns
> a PMA error. The VS walker converts either error to
> TRANSLATE_G_STAGE_FAIL and records the VS PTE's guest-physical address.
> This loses the physical access error. The original instruction fetch,
> load or store then raises a guest-page fault, with misleading fault
> address information, instead of its corresponding access fault.
> 
> Commit 8e090ecfa9e5 ("target/riscv/cpu_helper.c: add PMA access fault")
> introduced TRANSLATE_PMA_FAIL for failed physical PTE reads. That PMA
> failure result, like the existing PMP failure result, is still lost at
> this call site.
> 
> Add is_physical_access_fault() to recognize both results. Return either
> error unchanged from the recursive VS-PTE read translation before setting
> fault_pte_addr. Reuse the helper in the existing TLB-fill classification.
> The preserved result sets pmp_pma_violation, so the existing exception
> code reports an access fault for the original access type. The guest
> physical fault address remains zero. Other translation failures still
> use TRANSLATE_G_STAGE_FAIL and retain their guest-page-fault behavior.
> 
> The next commit adds a regression for this read path. A/D update
> translation and direct G-stage fault-address handling are addressed by
> later commits, each with its own regression extension.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 58e98e975c..90a3731214 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1069,6 +1069,11 @@ static bool check_svukte_addr(CPURISCVState *env, vaddr addr)
>       return !high_bit;
>   }
>   
> +static bool is_physical_access_fault(int ret)
> +{
> +    return ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL;
> +}
> +
>   /*
>    * get_physical_address - get the physical address for this virtual address
>    *
> @@ -1257,6 +1262,9 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>                                                    is_debug, false);
>   
>               if (vbase_ret != TRANSLATE_SUCCESS) {
> +                if (is_physical_access_fault(vbase_ret)) {
> +                    return vbase_ret;
> +                }
>                   if (fault_pte_addr) {
>                       *fault_pte_addr = (base + idx * ptesize) >> 2;
>                   }
> @@ -1875,7 +1883,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           }
>       }
>   
> -    if (ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL) {
> +    if (is_physical_access_fault(ret)) {
>           pmp_pma_violation = true;
>       }
>   


