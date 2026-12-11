Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94856606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9gMksZp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acod43Gs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc5HQ-0006QA-Lz; Fri, 11 Dec 2026 13:23:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc5HP-0006Pl-1T
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:23:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc5HM-0004nw-J8
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 13:23:38 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuJeR2579242
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:23:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 m252dOtNVCdyHLmLRvcwSu6bAUM0jVRYtll5Z9LNK+g=; b=C9gMksZpgCus8bn6
 nlkjRXhk4hGQgKBQW4S991Kxpsk+SykgUPqofJ83Bv0K3NAmxwhuTV/Cwa9V+VR7
 30Kvi1WIcZljjfA6hVgiLbhgfZjmjAyol8cLACTYNf+/N7+K4Ovx9YdDpmA2Ngw3
 7UeKkYjcHra43lf+yh7b5Fs9wVPg84FArsSzZFEsf7RxKh6bg/6uZtkjdfS0lukM
 m/POi1UU3tKC1Y59IieLqrMrcxaN2SUhWSukHMa5JqqAf1gyHvY8tOKuExe8MhoN
 2IUvv50ADnOayAOeFLJ3h8gLpBF5N62POV1X7O05wdRdugSG7ELlvbqpDheGDqD3
 qhoMiw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukjp9r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 18:23:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso1557639eec.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 10:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797013414; x=1797618214; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=m252dOtNVCdyHLmLRvcwSu6bAUM0jVRYtll5Z9LNK+g=;
 b=acod43GssqSAqjpX991sNRbOUIg7kHQTBTt6pVF57A1wxauQX12NbQ4hHiOLMzgGrx
 vd6ZgjGAGsks4JNh/UKO5amv4Uilj4FmemdzZ4cBRLb0pb0Lq1unr2p+PGLT6Dn1wuum
 3M5qp3HWyemiViQpTCcIkZoFruVw/wcXwUhxvufZsLJs8RQkfLXL6O4JS4jSXL9EKNh8
 o6OLdfmHJ3fVSbz+GXdxCQKBJI0SjeI6uQiCqcLBqUUE0ubzmK3sk7MHY/+Ew8YgX97d
 RZZ63aHvsBFUkf+n1ncgIa8SWYjzCIbANmVXyKhtvlFeMKRkUT/8FDUxyUy0LOxqVifO
 pGOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013414; x=1797618214;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m252dOtNVCdyHLmLRvcwSu6bAUM0jVRYtll5Z9LNK+g=;
 b=wmR+8nOq8BOKY2VB5xl/MAHwxpcKwO4nuv6HVIFba7d1c+TtpINSVL/tIKUYpBkgPf
 KKucz1wxqQArlcpjhSM3WUKYuUOqOdm8kz/lokVMckw/mTLUMzrFNwYycbdzkxMngJgJ
 mM5dz2RbYphI72+VVQ2HORVdkh8rjHr9RcgsKLrGstl5u+O4j+4kdfI1yGTqlZuwWozR
 HIS+qV5AYdavaO5vOrxpOXYE56xLiavo6Y5dM2vG12eFvhm6YW7hZw8hPXsxUsZNmA4r
 KpM6K5RCp2JB4m5p0h3M+W7QUTUZtCeJLWo03IB4lJ4fnZSiZ5NF+Iph55L455SVwuQk
 CoWA==
X-Forwarded-Encrypted: i=1;
 AL+hErHP1ac3Vv8/tWk7/WquXd9H03gJhtM/+U7Fetc8XWcX8SN1wEO28uVMhLwk4Mq8JS7IbezL0Lwgrxj1@nongnu.org
X-Gm-Message-State: AB4q+uE9LY8KAiB0lTi3XYa34FqQTf5zV5/7gm84kAEGljCMevZSGDSs
 H/LivjMUlALnG/8rtRmwGA9EKdAcZ3loQu3YGU36HU0cqAA2QrtbB0IFbjxoiYI87I2RWUaLMwl
 Sw6B5HNHzGWce5eJcmeMuu9YYcifcaxgAtIWlLiA2ZIxziRQvUNVn2QG0Qg==
X-Gm-Gg: AZFdTZdzjDA58IwBuZAUpdbuiydMOD5lkYOPyOWwmxH8m4WagZTj4jDDEuCXzheRsZs
 vE0M3sWYm4Hmu7/hm0/eHNbon7B7CBXRRfsX40U7CLH7AIxtEWPvFFTp6F3iZC/lX0YMeXxeUDt
 pkVR+vGEZsMiwu1Ehi6bxyCdBHuqXY6uOfTl9au8VeVaqyY0a2dvV19Q7vzuKk0nncd3ey7CHrr
 msP1ey8XhsiHHw3D2f251wsYsVFmDTLzihiIx44r6qEVw8QSi/d0Io7LeU+NW1gOl8nTOC4hKa2
 4K7Jqq7naijkFR8aXd1umw00GYCAnv0UvuAanXiHnsGr47GmvX35WP+831G8+C9GoT4By2ELJIP
 d0j/GTufgWsMUU3qUOq97CgKBO/SDm4wpHTJBIwlFc2+x2iYM5xV2vd/Lo4Hqb/IwpUXk6G4mt7
 blamcfwPzmZjxkMW15i3Q7MYNakxPE5Mk4BMgufbsmDG0=
X-Received: by 2002:a05:7301:3c8b:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-389e35d83b1mr3130595eec.6.1797013413824; 
 Fri, 11 Dec 2026 10:23:33 -0800 (PST)
X-Received: by 2002:a05:7301:3c8b:b0:386:240c:19d6 with SMTP id
 5a478bee46e88-389e35d83b1mr3130563eec.6.1797013413103; 
 Fri, 11 Dec 2026 10:23:33 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f391737fsm113732eec.13.2026.12.11.10.23.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 10:23:32 -0800 (PST)
Message-ID: <953d3027-eb7f-4442-8080-a83bcbc6b655@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:23:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: raise access fault for shadow stack
 accesses to non-SS pages
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Christopher Elwood <christopher.elwood2024@gmail.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, Tarun Patanjali <tarun.patanjali@utexas.edu>,
 Rishab Pradeep <rishab@rispop.dev>
References: <20261205073550.49756-1-christopher.elwood2024@gmail.com>
 <50404f87-9e5b-42cd-9ae3-ac3692581e00@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <50404f87-9e5b-42cd-9ae3-ac3692581e00@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XZ2jArvHHmm2AAb9NpymxZUvaKx68Xyz
X-Proofpoint-ORIG-GUID: XZ2jArvHHmm2AAb9NpymxZUvaKx68Xyz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfX7VzIEHkoM6JD
 M3QT6/aQnbIZFC9t/t6sCwIRPLtdm7kK9bgw3NUrOGQV+sNrmysYtimaR6odeWKAFFJrXgR3CBA
 ud6wgMYDaeqTbdqHsJpt26UMwakQ0iSuewqjV7EokNzq+MJWdyMYHawAwqs3h55NO3ocXSCMx7L
 Q0SJj78RcMyHeH8z6+qGTzpAxgN3WU2N91A2jlQzj+6/qOXKZsw+om/1EoXu/XbQyw+ypvottne
 CxdoemlPJJFtyWit3nuCinF2lQkTZfmQI1vH4QP2pii6E9hnDknSaj1zRXnFpmLEWWBTIIhi6zp
 jepx54zwPGEwGxqG+MD1Tu5Ar4RrZ1JC8wwk9bPaGuJ04lSwo2O86WNGEDoizKb6DvH+WGsTSHN
 Tl2UkRjAeEC3Ebs4mwbjUdpqr1mHU4UXxkAzogv6V0A1PQCyoCkU3B7WAWcyPWNCcoKTkObWrMC
 3PhkRoqn3QjQIykczzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MyBTYWx0ZWRfXxKoHqZaAKIfT
 p/fmcRW8gSPcT32LejnTSErJIdDo0WYFb7zsAZl/2nI9YgtWSD259bA3qPopw+0XqPDvvYOUszw
 bh7Ylxif2BFkwN4XTMEX1swJDYpDBTo=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c3fa6 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=9R77DAOM83GNYdJR6U4A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110073
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

On 12/11/2026 10:06 AM, Daniel Henrique Barboza wrote:
> Hi,
> 
> The code LGTM but the test won't build in any cross-cc that doesn't have
> zicfiss support:
> 
> FAILED: tests/tcg/riscv64-softmmu-test-ss-non-ss-page.test
> /usr/bin/riscv64-linux-gnu-gcc ../tests/tcg/riscv64/test-ss-non-ss-
> page.S -o tests/tcg/riscv64-softmmu-test-ss-non-ss-page.test -static -
> MMD -MF tests/tcg/riscv64-softmmu-test-ss-non-ss-page.d -Wall -Werror -
> O0 -g -fno-strict-aliasing -fno-stack-protector -nostdlib -ffreestanding
> -Wa,--noexecstack -Wl,-T ../tests/tcg/riscv64/system/../semihost.ld -
> march=rv64imafd_zicsr_zicfiss_zimop
> Assembler messages:
> Error: rv64imafd_zicfiss_zicsr_zimop: unknown prefixed ISA extension
> `zicfiss'
> 
> It wouldn't be much of a issue if it was just my cross-cc but this will
> also break in the community Gitlab as well.
>

I would add it's not only to satisfy our CI, but to ensure the test is
reproducible on all developer machines with our cc container.
The goal is to eliminate the "it works on my machine problem".

> In those cases what we usually do is to emit the insn by using ".word" or
> ".insn" raw opcodes to allow the test to be build on older CCs.  For this
> test what we're looking for is to use raw opcodes for sspush and
> ssamoswap.d,
> and then we can build the test without requiring zicfiss in march.
>

That's the right solution. Please keep the original assembly commented
so it can easily be introduced when compiler will be update.

Regards,
Pierrick

> 
> Thanks,
> Daniel
> 
> On 12/5/2026 4:35 AM, Christopher Elwood wrote:
>> Section 15.1.2.3 ("Shadow Stack Memory Protection") of the RISC-V
>> privileged specification says:
>>
>>      "Shadow stack instructions are restricted to accessing shadow stack
>>      (pte.xwr=010b) pages. Should a shadow stack instruction access a
>>      page that is not designated as a shadow stack page and is not
>>      marked as read-only (pte.xwr=001), a store/AMO access-fault
>>      exception will be invoked."
>>
>> QEMU does not implement this.  For sspush and ssamoswap.d in S-mode:
>>
>>   - RW (xwr=011) and RWX (xwr=111) pages are written with no trap.
>>   - X (xwr=100) and RX (xwr=101) pages raise a store page fault
>>     (cause 15) instead of an access fault (cause 7).
>>
>> SSPOPCHK loads through the same MMU index, so it is affected too: on RW,
>> RWX and RX pages it raised a software-check exception (cause 18) when
>> the loaded value mismatched, and on X pages a page fault.  It now raises
>> a store/AMO access fault on all four, which takes priority over the
>> software check.
>>
>> Handle these types of pages in the leaf PTE switch of
>> get_physical_address().
>> For a first-stage shadow stack access, if accessing a page that is
>> neither a shadow stack page nor a read-only page, set ss_non_ss_page
>> to true. Once the U/SUM and A/D checks have passed, return the new
>> TRANSLATE_SS_ACCESS_FAULT result, because those page faults take
>> precedence over this access fault. riscv_cpu_tlb_fill() reports it
>> as a store/AMO access fault. Read-only pages continue to raise a
>> store page fault, and G-stage leaves are unaffected.
>>
>> Tested: unpatched master vs. this patch on riscv64-softmmu, same base
>> and configure flags.  Reproducer from #4622: exit status 255 before, 0
>> after, all eight cases raising cause 7.  Scenario 3 from #4379
>> (sspopchk with a mismatching value on an RW page): cause 18 before,
>> cause 7 after; scenario 1 (unmapped page) stays at cause 15.  sspopchk
>> on RW/RWX/X/RX pages now raises cause 7, and sspush, sspopchk and
>> ssamoswap.d on SS, read-only and unmapped pages are unchanged.
>>
>> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4622
>>
>> Co-developed-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
>> Signed-off-by: Tarun Patanjali <tarun.patanjali@utexas.edu>
>> Co-developed-by: Rishab Pradeep <rishab@rispop.dev>
>> Signed-off-by: Rishab Pradeep <rishab@rispop.dev>
>> Signed-off-by: Christopher Elwood <christopher.elwood2024@gmail.com>
>> ---
>> Changes since first patch:
>>   - Moved the check for the access fault after the U/SUM and A/D page
>> fault
>>     checks to meet the specification's exception priority
>>   - Fixed formatting of Co-developed-by and Signed-off-by trailers
>>     by wrapping email addresses in angle brackets
>>   - Added TCG tests based on the assembly reproducers from GitLab
>> issue #4622
>>     target/riscv/cpu.h                      |   1 +
>>   target/riscv/tcg/cpu_helper.c           |  36 +++-
>>   tests/tcg/riscv64/system/meson.build    |   7 +
>>   tests/tcg/riscv64/test-ss-non-ss-page.S | 225 ++++++++++++++++++++++++
>>   4 files changed, 267 insertions(+), 2 deletions(-)
>>   create mode 100644 tests/tcg/riscv64/test-ss-non-ss-page.S
>>

