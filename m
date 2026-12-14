Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D244606A321
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfCfjnrL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fv8zFv1I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdBCU-0003eG-GE; Mon, 14 Dec 2026 13:55:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdBCF-0003ap-G7
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 13:54:53 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xdBC9-00037z-NC
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 13:54:50 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAvHp1464888
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 18:54:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 iDdY3l2dD4cPBNYnJeYyUBcpx+PsEz1tPqWHZKz1EjM=; b=kfCfjnrLqJMDO6yX
 j1Swo72WCF73v5RQNeiMHtP2/Jl3WKADO+nQWRVBnygOmzWMWWJ+5ncgBNQDo3wC
 YCycHC3sRm0ho2GM3WDrsjA9qVo2ZrTN9SrLNwzqUDYryxc1TQ6YSvAoqwDtZCJI
 mKayzk454NdkZmCzfUI9DrvJaCh4y7Qsd4gMcL14tP7efDbP3GVxPyKYC2Gd/59A
 xFr+fJ/9t5psi98U4l1FHAEgP0Wpw2ZEeI8EiIu2YWFW2akNzFO4DSeKOLE/mKBq
 sm5Yn1yjBTLeK9honDI91nGH7wbjONTmpAuNK+gisyWoLPigTzPNG6CdIczgK3Zr
 512o1g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpjg05-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 18:54:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94c92342b0dso214399285a.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 10:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797274475; x=1797879275; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iDdY3l2dD4cPBNYnJeYyUBcpx+PsEz1tPqWHZKz1EjM=;
 b=fv8zFv1IWVS1by0whfjQ1AGz63oUSzipOV7aa4zNEEVd2kH3JD431wnkX/a8vPA/r5
 TvZlxMbts9eqPJNvyH2lmD8U624vRHU9bZgpdMU8nNvQBRyw3pHe/4Nu0Q6u25nkRNwM
 q+sUyiDnG1Q92iSaS9kjsQ10gWhiyfOFZNRxKUUiUdiV0N5mvwd07oPur6BJ/mVzBRg4
 pRke1TYrwaxBeou2BB7gdDW971dlxBOmKATuTCF+aEY3ARbGO7w/6QfqFIA+Vx9RbcbD
 K/FH4kkwhRBhI9FQkFVDWy1tUgc+l3RFUjPU/IHmtlHU9ZxMi8CQG16bxQV1X5SYWtF1
 DBYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797274475; x=1797879275;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iDdY3l2dD4cPBNYnJeYyUBcpx+PsEz1tPqWHZKz1EjM=;
 b=u5UN5YvpY9DBREQVt+9FasSd1I4yMyt5IOpmYK6SIyb1t0JS9tFKpdNEz44jXSgr/f
 lu2BR4dWTbH+fPO/E9pt9x5/yZPdyymrgUoi0IRDGsMrV6XPY12HLdzq++lsT5VJK+O1
 Kw/3LtO3PkWR8luI5O9LSFL5sp+08ajvKW6Nlhl6jTBJSedwU6VbOJTwiKBv7w00Lmqx
 dfMdj8NqRPJl890heEEZPdTz5LRM3blr2yrzFU7QW/j/zYILL6yFte+Y93JBPsG/TYIf
 AQMVGmB8SP4JHaknSYbYA6LkgyuDF4fd84ybuk8G07C9tzDnSkcVe6FktmN84OCU7XA3
 Aulw==
X-Forwarded-Encrypted: i=1;
 AL+hErFkwiJLmc6WTVAr7teiYDXOLkl4q0DvTNrN6+nn4FesY+94zYPSZsHJ5oR5ILIJC6DIgKAHyphHA9sG@nongnu.org
X-Gm-Message-State: APuU4Z/fPPcJq7v4Nj9dKha6bWijZ6NqxYEWB/2qqi+LuV9fknn55dmK
 TSmbZfKfJEDwqvwIht3oarMUENzc245HNR8FA9vDpUh9gKERjx4AAqYYNzNyCRmuM+S/lhref78
 x+uNZkrDdiqB2Kty1PtEkKyM1UxZmaqwf/Va50ULWxq7z1IvJaMWyspu1Iw==
X-Gm-Gg: AZFdTZcNUagKj/5bKeRyhKXsmuK56QRA4TNY/EmEA65QuNOUSp2yODQd+3URng5LpXg
 hL6NLQ1w6THdvun+zkveNeT/7cH3DcXYPohxaZgG6YDTrY/GN078xoc+QTKPELqwrdSu8Y5UB8q
 HuLuW++wNv0C72ISC8K7h9BBLytEkhkrdQ26zACldzentCgSiD+dz9u6+YvLEBhwNwrVoQ9rsqZ
 UushLxDBT1VHnu0lhr+vtNOjlLkz0qK7bPoq3ByZQ6reJICKAZExMOJJwKehBEDOHCuLZX10ogV
 +Cdu9VA4NfvEwdFDbwFcJOumBXXjhezXpT6xvhWqobReRqUzr5RW9Jj8TgHP1qqoF4LoP9FzJxg
 T4HcRRxRVWsrUFWzvbnsav5H/KBf5fQsMGJ1fitUs/S2fWBdiOM4U9XNHAQF4aIXta6X7iGgnYZ
 RVZyqpzU/i8yQc0nvUcztS5RMQLn/+KyAWOO2tnR+u
X-Received: by 2002:a05:620a:698a:b0:94c:99b8:1d4d with SMTP id
 af79cd13be357-94c99b82001mr573886885a.14.1797274475120; 
 Mon, 14 Dec 2026 10:54:35 -0800 (PST)
X-Received: by 2002:a05:620a:698a:b0:94c:99b8:1d4d with SMTP id
 af79cd13be357-94c99b82001mr573881285a.14.1797274474317; 
 Mon, 14 Dec 2026 10:54:34 -0800 (PST)
Received: from [192.168.68.102] (189-68-253-95.dsl.telesp.net.br.
 [189.68.253.95]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94c273227c8sm455333785a.17.2026.12.14.10.54.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 10:54:33 -0800 (PST)
Message-ID: <740b3b6b-e32c-46d2-89d2-d5d01ce4fdc7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:54:30 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] target/riscv: raise access fault for shadow stack
 accesses to non-SS pages
To: Christopher Elwood <christopher.elwood2024@gmail.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Rishab Pradeep <rishab@rispop.dev>
References: <20261212013655.11974-1-christopher.elwood2024@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212013655.11974-1-christopher.elwood2024@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NSBTYWx0ZWRfX2j9aM40ov9KK
 wUWquS0iPbm69y1W7YEubd2w5RLsl6mhJ2uSAuSGSkqY+QH505CTOkmNH+1ETLgkes3r5VuF/KA
 jJU57JjbsFopAshHp0NmzFjKtKloIT1iKm1o4QSobG5AwKEP642DHOuLmfgm/J6+GGqOa6cPphd
 vR2EgZ6OdzDvABA6+6lqYHd6flsu7g1VJYvdV2eLu4PWBXHfg8NAsm1p8L8RGM1BEOBZQRh6R3V
 ClEG2C+r/6VVLYyinjPGe0OuI6BwCbjMk8kR+xctLBUHPo+dQDik6+drAVXHXFfS7ipjLgZMegc
 kReLqB03XG1+LNlpE04+JMUPyAhKzoj5cn/6rqHPDIaNyBMZesGqdgPnd+jflBwAwC0ace3raGg
 11sB9HNRT53cc2LLtC8HtF7as4Dc65XIt4ubXDVtAsaOU1oDxjoJSqnynLm1ZWi0ZkqNmxyrMlW
 hiP3kfg/p8rUnD7Y3Ow==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b203b6c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=NtVUOMCVa3bbQ7DgozQNHA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=qfd0nYaFD-YyUfaRXjEA:9
 a=SmQFrSWiL6fE05Vm:21 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: vS0MCRbrlB6fvMvz7t7amtoQpq8A82ph
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NSBTYWx0ZWRfX8rpU5Zk+L0Km
 rpcB6r7vCtBQ2zSzwf/BNl8CabOAt4A8JKQJwulZftnRhPtCOFCQaCyfu5t68GNqoxkzZVGJ6wz
 Fks6XV799V9FMYiCshJ+UIwipFBKPOQ=
X-Proofpoint-GUID: vS0MCRbrlB6fvMvz7t7amtoQpq8A82ph
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140075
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 10:36 PM, Christopher Elwood wrote:
> Section 15.1.2.3 ("Shadow Stack Memory Protection") of the RISC-V
> privileged specification says:
> 
>      "Shadow stack instructions are restricted to accessing shadow stack
>      (pte.xwr=010b) pages. Should a shadow stack instruction access a
>      page that is not designated as a shadow stack page and is not
>      marked as read-only (pte.xwr=001), a store/AMO access-fault
>      exception will be invoked."
> 
> QEMU does not implement this. For sspush and ssamoswap.d in S-mode:
> 
>   - RW (xwr=011) and RWX (xwr=111) pages are written with no trap.
>   - X (xwr=100) and RX (xwr=101) pages raise a store page fault
>     (cause 15) instead of an access fault (cause 7).
> 
> SSPOPCHK loads through the same MMU index, so it is affected too: on RW,
> RWX and RX pages it raised a software-check exception (cause 18) when
> the loaded value mismatched, and on X pages a page fault.  It now raises
> a store/AMO access fault on all four, which takes priority over the
> software check.
> 
> Handle these types of pages in the leaf PTE switch of get_physical_address().
> For a first-stage shadow stack access, if accessing a page that is
> neither a shadow stack page nor a read-only page, set ss_non_ss_page
> to true. Once the U/SUM and A/D checks have passed, return the new TRANSLATE_SS_ACCESS_FAULT
> result, because those page faults take precedence over this access fault.
> riscv_cpu_tlb_fill() reports it as a store/AMO access fault.  Read-only
> pages keep raising a store page fault, and G-stage leaves are
> unaffected.
> 
> Tested: unpatched master vs. this patch on riscv64-softmmu, same base
> and configure flags.  Reproducer from #4622: exit status 255 before, 0
> after, all eight cases raising cause 7.  Scenario 3 from #4379
> (sspopchk with a mismatching value on an RW page): cause 18 before,
> cause 7 after; scenario 1 (unmapped page) stays at cause 15.  sspopchk
> on RW/RWX/X/RX pages now raises cause 7, and sspush, sspopchk and
> ssamoswap.d on SS, read-only and unmapped pages are unchanged.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4622
> 
> Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
> Co-developed-by: Rishab Pradeep <rishab@rispop.dev>
> Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
> Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
> ---

Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>

> Changes since the second patch:
>    - Replaced the Zicfiss assembly mnemonics in test-ss-non-ss-page.S
>      with raw instruction opcodes so the test builds with cross-compilers
>      that do not support Zicfiss.
> 
>   target/riscv/cpu.h                      |   1 +
>   target/riscv/tcg/cpu_helper.c           |  36 +++-
>   tests/tcg/riscv64/system/meson.build    |   7 +
>   tests/tcg/riscv64/test-ss-non-ss-page.S | 239 ++++++++++++++++++++++++
>   4 files changed, 281 insertions(+), 2 deletions(-)
>   create mode 100644 tests/tcg/riscv64/test-ss-non-ss-page.S
> 
> diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
> index 49a1186bdbb..2dd76837a7e 100644
> --- a/target/riscv/cpu.h
> +++ b/target/riscv/cpu.h
> @@ -139,6 +139,7 @@ enum {
>       TRANSLATE_PMP_FAIL,
>       TRANSLATE_G_STAGE_FAIL,
>       TRANSLATE_PMA_FAIL,
> +    TRANSLATE_SS_ACCESS_FAULT,
>   };
>   
>   /* Extension context status */
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 58e98e975c2..efedaac6016 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1113,6 +1113,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>       target_ulong napot_mask;
>       bool is_sstack_idx = ((mmu_idx & MMU_IDX_SS_WRITE) == MMU_IDX_SS_WRITE);
>       bool sstack_page = false;
> +    bool ss_non_ss_page = false;
>   
>       if (do_svukte_check(env, first_stage, mode, virt) &&
>           !check_svukte_addr(env, addr)) {
> @@ -1438,6 +1439,20 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>               return TRANSLATE_FAIL;
>           }
>           break;
> +    case PTE_R | PTE_W:
> +    case PTE_R | PTE_W | PTE_X:
> +    case PTE_X:
> +    case PTE_R | PTE_X:
> +        /*
> +         * Zicfiss: a shadow stack access may only target a shadow stack
> +         * page (xwr=010) or a read-only page (handled above as a store
> +         * page fault). Any other leaf is a store/AMO access fault, but
> +         * only after the U/SUM and A/D page fault checks.
> +         */
> +        if (is_sstack_idx && first_stage) {
> +            ss_non_ss_page = true;
> +        }
> +        break;
>       }
>   
>       int prot = 0;
> @@ -1490,7 +1505,7 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>           return TRANSLATE_FAIL;
>       }
>   
> -    if (!((prot >> access_type) & 1)) {
> +    if (!ss_non_ss_page && !((prot >> access_type) & 1)) {
>           /*
>            * Access check failed, access check failures for shadow stack are
>            * access faults.
> @@ -1518,6 +1533,15 @@ static int get_physical_address(CPURISCVState *env, hwaddr *physical,
>           return TRANSLATE_FAIL;
>       }
>   
> +    /*
> +     * A shadow stack access to a page that is not a shadow stack
> +     * page or a read-only page results in an access fault, but the
> +     * U/SUM and A/D page fault checks take precedence over this.
> +     */
> +    if (ss_non_ss_page) {
> +        return TRANSLATE_SS_ACCESS_FAULT;
> +    }
> +
>       /* Page table updates need to be atomic with MTTCG enabled */
>       if (updated_pte != pte && !is_debug) {
>           int pmp_prot, pmp_ret;
> @@ -1780,6 +1804,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>       bool two_stage_lookup = mmuidx_2stage(mmu_idx);
>       bool two_stage_indirect_error = false;
>       int ret = TRANSLATE_FAIL;
> +    MMUAccessType fault_type = access_type;
>       privilege_mode_t mode = mmuidx_priv(mmu_idx);
>       /* default TLB page size */
>       hwaddr tlb_size = TARGET_PAGE_SIZE;
> @@ -1877,6 +1902,13 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>   
>       if (ret == TRANSLATE_PMP_FAIL || ret == TRANSLATE_PMA_FAIL) {
>           pmp_pma_violation = true;
> +    } else if (ret == TRANSLATE_SS_ACCESS_FAULT) {
> +        /*
> +         * Shadow stack accesses to non-SS pages are always store/AMO
> +         * access faults.
> +         */
> +        pmp_pma_violation = true;
> +        fault_type = MMU_DATA_STORE;
>       }
>   
>       if (ret == TRANSLATE_SUCCESS) {
> @@ -1903,7 +1935,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>           cpu_check_watchpoint(cs, address, size, MEMTXATTRS_UNSPECIFIED,
>                                wp_access, retaddr);
>   
> -        raise_mmu_exception(env, address, access_type, pmp_pma_violation,
> +        raise_mmu_exception(env, address, fault_type, pmp_pma_violation,
>                               first_stage_error, two_stage_lookup,
>                               two_stage_indirect_error);
>           cpu_loop_exit_restore(cs, retaddr);
> diff --git a/tests/tcg/riscv64/system/meson.build b/tests/tcg/riscv64/system/meson.build
> index 9edab1fd7ad..fdcf2aa6f50 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -88,6 +88,13 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-ss-non-ss-page.S': {
> +    'cflags': cflags + ['-march=rv64imafd_zicsr'],
> +    'qemu_args': ['-cpu', 'rv64,zicfiss=true,zimop=true,zcmop=true', qemu_args],
> +  },
> +}
> +
>   if 'qemu-system-riscv64' in emulators
>     tcg_tests += {
>       'riscv64-softmmu': {
> diff --git a/tests/tcg/riscv64/test-ss-non-ss-page.S b/tests/tcg/riscv64/test-ss-non-ss-page.S
> new file mode 100644
> index 00000000000..41d6a4773a9
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-ss-non-ss-page.S
> @@ -0,0 +1,239 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * Zicfiss: sspush and ssamoswap.d to a page that is not a shadow stack page.
> + *
> + * Runs in S-mode with Sv39 and menvcfg.SSE = 1. A shadow stack instruction
> + * that accesses a page which is neither a shadow stack page (xwr = 010) nor
> + * read-only (xwr = 001) must raise a store/AMO access fault (cause 7).
> + * Checked on RW (011), RWX (111), X (100) and RX (101) pages, with
> + * U = 0 and A = D = 1.
> + *
> + * The exit status is a bitmask of the cases that did not raise cause 7
> + * (0 = pass). Case numbers:
> + *   0/1: sspush/ssamoswap.d on RW    2/3: on RWX
> + *   4/5: sspush/ssamoswap.d on X     6/7: on RX
> + *
> + */
> +
> +/*
> + * Based on the assembly reproducer in issue GitLab #4622
> + * provided by Umer Shahid
> + */
> +
> +#define CSR_MENVCFG  0x30a
> +#define CSR_SSP      0x011
> +#define CSR_MNSTATUS 0x744
> +#define ENVCFG_SSE   (1 << 3)
> +
> +/* VA of the first test page: VPN2 = 5, VPN1 = 1, VPN0 = 0x100 */
> +#define SV39_VA 0x140300000
> +
> +#define PTE_V 0x01
> +#define PTE_R 0x02
> +#define PTE_W 0x04
> +#define PTE_X 0x08
> +#define PTE_A 0x40
> +#define PTE_D 0x80
> +
> +/*
> + * Machine-mode setup: trap vector, clear mstatus.MDT (Smdbltrp resets it to 1),
> + * set mnstatus.NMIE (Smrnmi; traps and is skipped on harts without it),
> + * PMP entry 0 = all of memory RWX so S/U-mode can run.
> + */
> +.macro PROLOGUE
> +  la    t0, mhandler
> +  csrw  mtvec, t0
> +  li    t0, 1
> +  slli  t0, t0, 42
> +  csrc  mstatus, t0
> +  csrsi CSR_MNSTATUS, 8
> +  li    t0, -1
> +  csrw  pmpaddr0, t0
> +  li    t0, 0x1f
> +  csrw  pmpcfg0, t0
> +.endm
> +
> +/* Clear the trap record before the instruction under test. */
> +.macro CLEAR_TRAP
> +  li    s9, 0
> +  li    s10, 0
> +  li    s11, 0
> +.endm
> +
> +/*
> + * Jump to `label` in privilege mode `mpp` (0 = U, 1 = S); code there returns
> + * to `back` in M-mode by executing ECALL.
> + */
> +.macro RUN_IN mpp, label, back
> +  la    s8, \back
> +  li    t0, 0x1800
> +  csrc  mstatus, t0
> +  li    t0, (\mpp << 11)
> +  csrs  mstatus, t0
> +  la    t0, \label
> +  csrw  mepc, t0
> +  mret
> +.endm
> +
> +/*
> + * Sv39 tables: root[2] = 1 GiB identity leaf at 0x80000000 with `idflags`
> + * (code and data); root[5] -> l1, l1[1] -> l0, so l0[0x100 + n] maps
> + * VA SV39_VA + n*4K. MAP_PAGE n, label, flags maps that VA to `label`.
> + */
> +.macro SV39_INIT idflags
> +  la    t0, pt_root
> +  li    t1, ((0x80000000 >> 12) << 10) | \idflags
> +  sd    t1, 16(t0)
> +  la    t1, pt_l1
> +  srli  t1, t1, 12
> +  slli  t1, t1, 10
> +  ori   t1, t1, PTE_V
> +  sd    t1, 40(t0)
> +  la    t0, pt_l1
> +  la    t1, pt_l0
> +  srli  t1, t1, 12
> +  slli  t1, t1, 10
> +  ori   t1, t1, PTE_V
> +  sd    t1, 8(t0)
> +.endm
> +
> +.macro MAP_PAGE n, label, flags
> +  la    t0, pt_l0
> +  li    t2, (0x100 + \n) * 8
> +  add   t0, t0, t2
> +  la    t1, \label
> +  srli  t1, t1, 12
> +  slli  t1, t1, 10
> +  ori   t1, t1, \flags
> +  sd    t1, 0(t0)
> +.endm
> +
> +.macro SATP_SV39
> +  la    t0, pt_root
> +  srli  t0, t0, 12
> +  li    t1, 8
> +  slli  t1, t1, 60
> +  or    t0, t0, t1
> +  csrw  satp, t0
> +  sfence.vma
> +.endm
> +
> +.macro CASE page, n, insn:vararg
> +  li    t0, SV39_VA + \page * 4096 + 0x800
> +  csrw  CSR_SSP, t0
> +  CLEAR_TRAP
> +  \insn
> +  la    t1, causes
> +  sd    s10, (\n * 8)(t1)
> +.endm
> +
> +.macro HANDLER_AND_FINISH
> +  .balign 64
> +mhandler:
> +  csrr  t5, mcause
> +  li    t6, 8
> +  beq   t5, t6, 1f
> +  li    t6, 9
> +  beq   t5, t6, 1f
> +  addi  s9, s9, 1
> +  mv    s10, t5
> +  csrr  s11, mtval
> +  csrr  t6, mepc
> +  addi  t6, t6, 4
> +  csrw  mepc, t6
> +  mret
> +1:
> +  jr    s8                    /* ECALL from S/U: continue in M-mode at s8 */
> +
> +finish:                       /* a0 = result code */
> +  la    a1, semihost_exit     /* SYS_EXIT(ApplicationExit, a0) */
> +  sd    a0, 8(a1)
> +  li    a0, 0x18
> +  .balign 16
> +  slli  x0, x0, 0x1f
> +  ebreak
> +  srai  x0, x0, 7
> +3:
> +  j     3b
> +.endm
> +
> +  .section .text.init
> +  .option norvc
> +  .globl _start
> +_start:
> +  PROLOGUE
> +  SV39_INIT (PTE_V|PTE_R|PTE_W|PTE_X|PTE_A|PTE_D)
> +  MAP_PAGE 0, page_rw,  (PTE_V|PTE_R|PTE_W|PTE_A|PTE_D)          /* 011 */
> +  MAP_PAGE 1, page_rwx, (PTE_V|PTE_R|PTE_W|PTE_X|PTE_A|PTE_D)    /* 111 */
> +  MAP_PAGE 2, page_x,   (PTE_V|PTE_X|PTE_A|PTE_D)                /* 100 */
> +  MAP_PAGE 3, page_rx,  (PTE_V|PTE_R|PTE_X|PTE_A|PTE_D)          /* 101 */
> +  li    t0, ENVCFG_SSE
> +  csrs  CSR_MENVCFG, t0
> +  SATP_SV39
> +  RUN_IN 1, smode, back
> +
> +/*
> + * sspush and ssamoswap.d are emitted as raw opcodes so the test builds
> + * with cross-compilers that lack zicfiss.  The original instructions
> + * are kept in the comments above each line.  Once the compilers in our
> + * containers support zicfiss, restore them, add ".option arch, +zicfiss"
> + * here and use -march=rv64imafd_zicsr_zicfiss_zimop in meson.build.
> + */
> +
> +/* S-mode: run each instruction on each page, then ecall back to M-mode. */
> +smode:
> +  li    x1, 0x1111111111111111
> +  li    a1, 0x2222222222222222
> +  /* CASE 0, 0, sspush x1 */
> +  CASE 0, 0, .word 0xce104073
> +  /* CASE 0, 1, ssamoswap.d a2, a1, (t0) */
> +  CASE 0, 1, .word 0x48b2b62f
> +  /* CASE 1, 2, sspush x1 */
> +  CASE 1, 2, .word 0xce104073
> +  /* CASE 1, 3, ssamoswap.d a2, a1, (t0) */
> +  CASE 1, 3, .word 0x48b2b62f
> +  /* CASE 2, 4, sspush x1 */
> +  CASE 2, 4, .word 0xce104073
> +  /* CASE 2, 5, ssamoswap.d a2, a1, (t0) */
> +  CASE 2, 5, .word 0x48b2b62f
> +  /* CASE 3, 6, sspush x1 */
> +  CASE 3, 6, .word 0xce104073
> +  /* CASE 3, 7, ssamoswap.d a2, a1, (t0) */
> +  CASE 3, 7, .word 0x48b2b62f
> +  ecall
> +
> +/* M-mode: a0 = bitmask of the cases whose cause is not 7. */
> +back:
> +  li    a0, 0
> +  la    t1, causes
> +  li    t2, 0
> +  li    t4, 7
> +1:
> +  ld    t3, 0(t1)
> +  beq   t3, t4, 2f
> +  li    t5, 1
> +  sll   t5, t5, t2
> +  or    a0, a0, t5
> +2:
> +  addi  t1, t1, 8
> +  addi  t2, t2, 1
> +  li    t5, 8
> +  blt   t2, t5, 1b
> +  j     finish
> +
> +  HANDLER_AND_FINISH
> +
> +  .data
> +  .balign 16
> +semihost_exit:
> +  .dword 0x20026, 0
> +
> +  .balign 4096
> +pt_root:  .zero 4096
> +pt_l1:    .zero 4096
> +pt_l0:    .zero 4096
> +page_rw:  .zero 4096
> +page_rwx: .zero 4096
> +page_x:   .zero 4096
> +page_rx:  .zero 4096
> +causes:   .zero 64


