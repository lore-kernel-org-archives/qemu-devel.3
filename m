Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C4B606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l+pJcS5y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z3L1rYBs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc51N-0007P5-EQ; Fri, 11 Dec 2026 13:07:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc51F-0007Nu-KY
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:06:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc51C-0008RK-HI
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:06:57 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuepR2579762
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CxaTsnxm8Ah24AuXnvPfe7oqcL+hoy9CbdrQPH/HSwE=; b=l+pJcS5yG+CMGUVr
 Yp2n01ryGTw3YjirP85JLZv6eBWUrxK0I6SRShBzB/Vo11NdX/+WsQc6KRiSoo5x
 OqUoMtc6u2wa9Y4KRfqKrcssU917UCbt88RMS/r4TS2TXmy3FbcxbfkJsSpQMg5K
 VdDYMHqoIjvyDQ3TXYSoY+/xB0j3mD3dtJtnZe6iUJcmYqCrdF8yZoKIicwotd+x
 EHrXC7OzdLuggYttPTuGS4HleLgF0zdE7hJgWrNBldjDLDOFxMs01+ay7rZy1yTW
 ZfFJXILHc+PlcFroSeEmd5w3wROkEJ6Rw5anUZuRsyqWFOxYJbSTJ4lP8mmxyBWR
 XxE0uA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukjmn5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:06:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d62b80650so34338301cf.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797012412; x=1797617212; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CxaTsnxm8Ah24AuXnvPfe7oqcL+hoy9CbdrQPH/HSwE=;
 b=Z3L1rYBsZzmEPnit46wYDc64+9LUm2mOOGEvjXbNuMb4r+2rvgG2mWK8FZFX1uedaG
 io6RR24JK1wTBxTVs0gc6i0qswa2GPnKUNnB0RgRQy1PtVa648Gm8t18MVGuvu4v8Slp
 Q3yzjfiHunCij53eBI3N9hZpBCM+A9AgXNaz6n3euBs1aUqV2ZxXiJKQqti6qpaDCewo
 VH/zuM8NvJyL3PLvxip3SA8DPZraOmYP1ERVlvRSzHE9I4ZPPlwWR60BpTcc/8biXn3a
 /Cbzu6dxJG18N9tV/ct1s2yXmxINY9gQe1Biw3aysz5GHuMzHI5WQn3UVoyZ46Qh8IkD
 FJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797012412; x=1797617212;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CxaTsnxm8Ah24AuXnvPfe7oqcL+hoy9CbdrQPH/HSwE=;
 b=fzq8KizLaSq+7aQSd8XuK/CAweW8rPJOcoeTL9j5kj3UyNI2pdj0BV5FuO98J/tIvm
 Qn+rV7FMbQzxcMdEm2XYsFd3r2CYxzZTN0kccmEvo/j7pLOi11DmNk65lqhYztStaMDW
 fmwraXZSxDXG0GcvAUlJ5ALrGBuEVssurwj0OQdyV4SOwNjyAgLpdvTdDlpHHFgzsc5F
 XiHe0qFE4Aw/AVEH9uLgnVvl62c7gaCGQNnZC8X2x8AP/RO8QDONXsNervHpV8FlLqQE
 lXO4Oj4/djqyLArv2W5Ny5g5HXiYaI+Vd/hzOpv1TWR1FKJYC6xBKIZNXvGlAWpK//40
 CmoA==
X-Forwarded-Encrypted: i=1;
 AL+hErE2l/WVgfj4KlONtlkCyyliV5MFyn4Gxua7HY4jSBUkYGrRLGMfHiIMp62eFIrJV2Xs8efhz0lu+7OL@nongnu.org
X-Gm-Message-State: APuU4Z+/oZCkt+br6mA+FBNTtCJHCx1agjNa+SC0V0upEt/o53Ws8H0G
 oe9Yij0lcpdRW+8kjrTco79qzqCbwXPQ/r/Yspxbfq9p0ILvGaPTrXGNs6WHrQlsSvud/vzFIow
 lHyfPYQcHhitX0GkHzu6x6BIinXzoMszRdXdKQxId4mIJ3U9wGIRmxS9yRw==
X-Gm-Gg: AZFdTZe4mNNepsWU35rV04pY1Tm1E6c84DTgiWLZrV9BcZro7qUFf4kP1Vtri1iFY/T
 w5XRmH2XSzvmWiDIZTT7lXeQ59IT23v1nURsaQ/73thDxP604Ic/lzzkIZonsAShvLP8m/1Wz3g
 TdTOOR8t2N6+DhY1IPXdRX5CGLjPNyGN9jhqb2eXQBzswDNzmLCLxWDx5tz4vct70a7+D0pXn1s
 MUEzldbpRlS6v41qGIqdZ9BwCUOjj43YgqdqOuJAiMf3jmVMpO2Rl/oa/GJtXD1xGJcZ8uEsuEW
 ReDy3j2Fy1Xi//07HUWaelU8EMv3Br1o//JOsQmEQ+ywIMsmvYKbIWPRSZ3SOlGXzqkU6qCE0dg
 wkNKeovf7aqbHAgZbaR4MB+r6uW/rGx6ddok5sH3vqD2qjsB8TywVIjceNt5nbhXfniz1QgVLMd
 SKFeyWEIPa5g==
X-Received: by 2002:a05:622a:549:b0:55e:7440:3cf0 with SMTP id
 d75a77b69052e-55e99173c89mr57005261cf.75.1797012412054; 
 Fri, 11 Dec 2026 10:06:52 -0800 (PST)
X-Received: by 2002:a05:622a:549:b0:55e:7440:3cf0 with SMTP id
 d75a77b69052e-55e99173c89mr57004451cf.75.1797012411217; 
 Fri, 11 Dec 2026 10:06:51 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923e3efcd95sm26184506d6.36.2026.12.11.10.06.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 10:06:50 -0800 (PST)
Message-ID: <50404f87-9e5b-42cd-9ae3-ac3692581e00@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:06:47 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: raise access fault for shadow stack
 accesses to non-SS pages
To: Christopher Elwood <christopher.elwood2024@gmail.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Rishab Pradeep <rishab@rispop.dev>
References: <20261205073550.49756-1-christopher.elwood2024@gmail.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261205073550.49756-1-christopher.elwood2024@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: x6gqDzrm1mHrEDs3qnIxWYYbzIZZUjnP
X-Proofpoint-ORIG-GUID: x6gqDzrm1mHrEDs3qnIxWYYbzIZZUjnP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfX0lSrWekT2r8h
 WRLZCaeW8NkqFs/7c0CQZyo4V60vcfDlGEdLoEqBBC9romPLg9cw2Qb8Fdl+ZkmvnWqPZObCAtT
 eUVrRyfAXc/mlWhn2IHSk3sZxO/uvuZgrlI8Lmf3jKzUTovywXAuN3RdWO4LPzJU2ezsWC/dF3K
 /RsX40/Y7hc3CA7XgjyzVboB59s8ZSpLu2sY9ya3Ycdleu2wv3jWZs1nQIRERPt4xOB9j0+ob7i
 ppZowuL+AdjnoTECQJFMKdT/ZGUjq5my6/67GFf8nvAnOdBLTDZTX10KWHMGWb6tg0jhZoiL5lX
 H1aXMIR3KmhQ4hHWsEIqXmwWX8CyXIQYyyqcbH0lM/vBYq+YbNLKHV4TJHIRimFayRlIEAxIO06
 HvGAxrf6IPR6lQdKgGJwEgadSraG8fjdP3u+lfkRxPHM8tWn4gBJZByO69RHYuw1NgRWJd/21W1
 B3/9dfXFULP4ieVurdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MiBTYWx0ZWRfX/WB8sZW51SOD
 Sg8lZBgPqOjdbKbTldZzx6W/yawIsTIAQNyRLZ2TtPCgTHl+iC6N6eUndpg3Ghlxs1BgEvdueqG
 PflO7zOHgxsNYlEN4PBWF0Dcc0VJMkk=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c3bbd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=v4ewsDM9ZPY5FmV8OB8A:9
 a=a57Jyktb9stJmKko:21 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110072
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

The code LGTM but the test won't build in any cross-cc that doesn't have
zicfiss support:

FAILED: tests/tcg/riscv64-softmmu-test-ss-non-ss-page.test
/usr/bin/riscv64-linux-gnu-gcc ../tests/tcg/riscv64/test-ss-non-ss-page.S -o tests/tcg/riscv64-softmmu-test-ss-non-ss-page.test -static -MMD -MF tests/tcg/riscv64-softmmu-test-ss-non-ss-page.d -Wall -Werror -O0 -g -fno-strict-aliasing -fno-stack-protector -nostdlib -ffreestanding -Wa,--noexecstack -Wl,-T ../tests/tcg/riscv64/system/../semihost.ld -march=rv64imafd_zicsr_zicfiss_zimop
Assembler messages:
Error: rv64imafd_zicfiss_zicsr_zimop: unknown prefixed ISA extension `zicfiss'

It wouldn't be much of a issue if it was just my cross-cc but this will
also break in the community Gitlab as well.

In those cases what we usually do is to emit the insn by using ".word" or
".insn" raw opcodes to allow the test to be build on older CCs.  For this
test what we're looking for is to use raw opcodes for sspush and ssamoswap.d,
and then we can build the test without requiring zicfiss in march.


Thanks,
Daniel

On 12/5/2026 4:35 AM, Christopher Elwood wrote:
> Section 15.1.2.3 ("Shadow Stack Memory Protection") of the RISC-V
> privileged specification says:
> 
>      "Shadow stack instructions are restricted to accessing shadow stack
>      (pte.xwr=010b) pages. Should a shadow stack instruction access a
>      page that is not designated as a shadow stack page and is not
>      marked as read-only (pte.xwr=001), a store/AMO access-fault
>      exception will be invoked."
> 
> QEMU does not implement this.  For sspush and ssamoswap.d in S-mode:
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
> to true. Once the U/SUM and A/D checks have passed, return the new
> TRANSLATE_SS_ACCESS_FAULT result, because those page faults take
> precedence over this access fault. riscv_cpu_tlb_fill() reports it
> as a store/AMO access fault. Read-only pages continue to raise a
> store page fault, and G-stage leaves are unaffected.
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
> Changes since first patch:
>   - Moved the check for the access fault after the U/SUM and A/D page fault
>     checks to meet the specification's exception priority
>   - Fixed formatting of Co-developed-by and Signed-off-by trailers
>     by wrapping email addresses in angle brackets
>   - Added TCG tests based on the assembly reproducers from GitLab issue #4622
>   
>   target/riscv/cpu.h                      |   1 +
>   target/riscv/tcg/cpu_helper.c           |  36 +++-
>   tests/tcg/riscv64/system/meson.build    |   7 +
>   tests/tcg/riscv64/test-ss-non-ss-page.S | 225 ++++++++++++++++++++++++
>   4 files changed, 267 insertions(+), 2 deletions(-)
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
> index 9edab1fd7ad..70056c849e9 100644
> --- a/tests/tcg/riscv64/system/meson.build
> +++ b/tests/tcg/riscv64/system/meson.build
> @@ -88,6 +88,13 @@ tests += {
>     }
>   }
>   
> +tests += {
> +  'test-ss-non-ss-page.S': {
> +    'cflags': cflags + ['-march=rv64imafd_zicsr_zicfiss_zimop'],
> +    'qemu_args': ['-cpu', 'rv64,zicfiss=true,zimop=true,zcmop=true', qemu_args],
> +  },
> +}
> +
>   if 'qemu-system-riscv64' in emulators
>     tcg_tests += {
>       'riscv64-softmmu': {
> diff --git a/tests/tcg/riscv64/test-ss-non-ss-page.S b/tests/tcg/riscv64/test-ss-non-ss-page.S
> new file mode 100644
> index 00000000000..1703105c5fd
> --- /dev/null
> +++ b/tests/tcg/riscv64/test-ss-non-ss-page.S
> @@ -0,0 +1,225 @@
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
> +.option arch, +zicfiss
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
> +/* S-mode: run each instruction on each page, then ecall back to M-mode. */
> +smode:
> +  li    x1, 0x1111111111111111
> +  li    a1, 0x2222222222222222
> +  CASE 0, 0, sspush x1
> +  CASE 0, 1, ssamoswap.d a2, a1, (t0)
> +  CASE 1, 2, sspush x1
> +  CASE 1, 3, ssamoswap.d a2, a1, (t0)
> +  CASE 2, 4, sspush x1
> +  CASE 2, 5, ssamoswap.d a2, a1, (t0)
> +  CASE 3, 6, sspush x1
> +  CASE 3, 7, ssamoswap.d a2, a1, (t0)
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


