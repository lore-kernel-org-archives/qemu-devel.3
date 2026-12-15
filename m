Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA77606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gKr4h40D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KuIAu/Ih
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOcY-0001Mf-Ke; Tue, 15 Dec 2026 04:14:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdOcV-0001GC-OZ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:14:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdOcT-0008Cu-76
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 04:14:51 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF5Y01d4029536
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 y8tzvf9RB5iz9+d5Wr9ZRca4s60ReVnQnBwchLI3Gj4=; b=gKr4h40DwTIWT85p
 5Hlvz07XTAU6VEu5k6IegOdRrua3JSOLc26nXsryo9wfV3OBC/iwNm5eJ6+DkUc3
 f5hlma+U6nYvy9EnNIEJI13HOHu7Xl0vM/LPAPvOpKyFNnPtVi0txKXvgkswm+o/
 LyECOGk4y32tglXquchpcXYk4Mx/6+xHYV3J9gHS3Ug+Am5ELO0hyoQVBuEp6yQq
 8CZXQ2ca69THupQa9W0Q3qxuMiTiVUvms6NmUCrlnWzZ5jbJRwgXXyrOqOGhbl9w
 pOwI4huBoitKNxbDpP9C0Q0lhku0Ob8nfzAxt0FnMpIFiw+XjZKfJqwzBtDYjvqt
 22pAEw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08uwa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 09:14:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so118903885a.2
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 01:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797326086; x=1797930886; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=y8tzvf9RB5iz9+d5Wr9ZRca4s60ReVnQnBwchLI3Gj4=;
 b=KuIAu/IhXtZYTfh3srF0z7Dn6ewlM1hV6M7GvvKny6k1S8BcpvBBfHU7SBa0ASqWln
 n7kIYA31dBc8NgZH7A2ov5UkvT0XLs7FUBbY2rgWULcpG0AxTc3cFiRTO/OgG2oe3E5O
 onzpJv4K+qpIiYBtGonvDp5UHfVYZi9SaSs4/ZcPESfDslslS9hxkIySLF46nWOyRtbO
 Gl8Uts4GfCEGVVLXZ3yTYKEaX0IY48XmaHTgWfA3WcyCvzI0mJhbhoyZNEcjQQUeSZyf
 KEuT2PVoYDsvSqs0bRs7TIFYMIcGXwuQr9LlBeJZCO4SX1GGFXPY8WVMU4IX10X5ZiVO
 UorQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797326086; x=1797930886;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y8tzvf9RB5iz9+d5Wr9ZRca4s60ReVnQnBwchLI3Gj4=;
 b=opu3GDnrl+kYx3HYOuMdGC4E5aOdxoEe2TzFg9wBzvCCwlMbNaN0noDxJphyGxKh/v
 M3wIj7thOFExCQ0lhX++4aFUNkYZ46SYQBKHLzViy6iZmfyh9sCrXM3v/kboNu70Vo/Y
 zhG4vSapCSLauKfvKrqjhU1FQF2wVRmHreaJ8NAEyMybxTr+9E1NexS7IE5AGFj5EAcI
 jYMq3AUhGpd/iUTqhoA/4R7pO6/AeocYTjGYFHPUiTKHQYOGjeSPjx95CwrT1OMyND2y
 FEnKvqGMjntul7NHZ/sXy7zm8LNmQDX8GMB0Q5tnv/vTYZ3SrsXmG1MgC402pu8nSter
 7ixw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7YfnuyoBgNj2tdAr896kRkr2ii+U6rvL8LZuC3+VLBb75lMYDE09YuDozGnZcco6R+tJhCCtLM+0u@nongnu.org
X-Gm-Message-State: APuU4Z+Y0Jwqlp8dPXp+dl2B7P+EJS8l5b+g60/kMW6IBhOh5y21w/Cc
 kztAg1N/JCGTRjyjf72ezfno8Sum5Gkb3aQ95ajg0KRDbsp1RVFo4fDn549pdn4PEoWsS0hs3sJ
 tr9WhohTM+DChAEDOiBp/oq/9+18dBGGh8ZRfvtZ+8AOUjJXuQVZwTZrmMVZKCGzXGg==
X-Gm-Gg: AZFdTZcBXxItjNOJGljTT7Q8AjFSuHGqor/p9bORvbWHuYNNIljEyuuB4MjOLmVOssj
 5bpHAbC9lOQmaNfzS5J9nX7qs0PB4G3ATf+ktJvS5E07OGDykVLbQMPHpFgod24sQxlVSh7gY19
 ScK/jWtkhajVL0tGDgPvGQlnx46vw2c2Fpwk0EknhkNtltcluqXqKU1dLWd+tdmKAsy3/kSI1UD
 mj4jKxqYphPuyoTr3K5Bkbwf/2uGMJeNozzBvFHD/vf+kKvEpftURYaBiVqWbu2P/b8LGR0S9Nq
 Hh2ja2KRKFvIqh29FRMuBScqh/YtbyK8ak+86W/Cr0mGJAAM9itBjmoekWO/Pj2dGDvKIY5X/EX
 Aw87daNjf/xKdojScj74NnTcIEetn2YzAJSq7tfma4gTOgS4GOJiufe/r34Usd+VIKSZPMezGoZ
 lDUgimYFZyJevjY3UqD64rl51xfRAsSt8P0PzDpyJU
X-Received: by 2002:a05:620a:4010:b0:944:192:85ef with SMTP id
 af79cd13be357-94b0030b027mr1965804085a.22.1797326086338; 
 Tue, 15 Dec 2026 01:14:46 -0800 (PST)
X-Received: by 2002:a05:620a:4010:b0:944:192:85ef with SMTP id
 af79cd13be357-94b0030b027mr1965800385a.22.1797326085822; 
 Tue, 15 Dec 2026 01:14:45 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cb2b4d698sm76247685a.0.2026.12.15.01.14.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 01:14:45 -0800 (PST)
Message-ID: <0a24e56e-5123-421d-97fc-a8f0bf552c08@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:14:41 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] target/riscv: Keep the guest fault address zero
 for G-stage PMA errors
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX6YXSkhp+QgN3
 t69jk5w7na1qIdQ5ZBy4ecv8Lk+43sodX5Ja+x2V4AXWj6NY0I4MNLGoWQwynuJM8OPhA7beQCd
 mqcA5CDaIHiC7/kxIHSFlnALLN53stBJwoZAsYvVWIHzd21Y4qIfVbH+lKSZwvkGmD2p/r4Vna3
 WkWITbi09sqXKzB0DIoEXzDWjegxqPKoa1EEHEKd5W2WW9sk/IlE1O+5YZYKHWs9jga5ljEAoEZ
 QRr8XYvZBUTLFB0yq5/TaKysvbOxRTcbPX7pbEvF5ZRxiGc0KdFve19xNApuOytpHPj2woVYTKG
 XmVWHyYpt3887OyWe3CrE9pvjG2UAFP5NofQlXuHWhvd9zJmwN5Qe6xeTObBujjE9LUdeRQBk/P
 6ZEko30VTB1qHRlfXcvUpf+GdHIT4IHwmpFpATtJtRw1jHJTuIV6u5o7fU2XiZM+/f85UlHviqB
 J6RJN8cYk3SmXZMwoRw==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210507 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=6XeE52OUF5Egdugy894A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX+JzEnZIuYkEU
 Fhg+DC7DvVSf5qWV512I3VTctB8kagd0U61vvhx2NX/fkwBCTvSv5am3o54QaPoICCzKLgVDKSw
 JBZDlnoYtQYAuYn8Vgf/cN0MEuuhSa0=
X-Proofpoint-ORIG-GUID: 2OZTpJ1sqKRUUk_igd4P2XtMMhYa7ExU
X-Proofpoint-GUID: 2OZTpJ1sqKRUUk_igd4P2XtMMhYa7ExU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> In the direct G-stage path, a failed physical PTE read returns
> TRANSLATE_PMA_FAIL. TLB fill already classifies it as an access fault.
> However, the code that fills guest_phys_fault_addr excludes only
> TRANSLATE_PMP_FAIL. It therefore records a guest-physical address for
> a PMA access fault. The trap receives the right cause but an incorrect
> nonzero htval or mtval2, suggesting a guest-page-fault address.
> 
> Commit 8e090ecfa9e5 ("target/riscv/cpu_helper.c: add PMA access fault")
> added the PMA result and access-fault classification. The direct
> G-stage fault-address condition was not updated to match it.
> 
> Use is_physical_access_fault() in that condition so PMP and PMA errors
> both skip the guest address assignment. TLB fill clears the field on
> entry, so skipping the assignment leaves it zero through trap delivery.
> Real G-stage translation failures still record their guest address.
> The PMA detection rules and access-fault cause selection do not change.
> 
> The next commit tests this branch with VS-stage translation set to Bare
> and an inaccessible G-stage root. This bypasses the recursive VS PTE
> paths and isolates the fault-address problem from the earlier fixes.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---


Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

>   target/riscv/tcg/cpu_helper.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 548879ee6a..0755582402 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1854,7 +1854,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>                    * level exception
>                    */
>                   first_stage_error = false;
> -                if (ret != TRANSLATE_PMP_FAIL) {
> +                if (!is_physical_access_fault(ret)) {
>                       env->guest_phys_fault_addr = (im_address |
>                                                     (address &
>                                                      (TARGET_PAGE_SIZE - 1))) >> 2;


