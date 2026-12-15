Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647CD606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 01:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mQxc7h0N
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdHKm-0006bo-2i; Mon, 14 Dec 2026 20:28:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xdHKc-0006bQ-VZ; Mon, 14 Dec 2026 20:27:55 -0500
Received: from [115.124.30.111] (helo=out30-111.freemail.mail.aliyun.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zhiwei_liu@linux.alibaba.com>)
 id 1xdHKW-0004dQ-GI; Mon, 14 Dec 2026 20:27:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1797298042; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
 bh=ukF+2D8DwUtNbjYPLI0/41rpxpYJyjEeSEmJJ21FKBI=;
 b=mQxc7h0NzH74qAmC+5moUKmRxoMhNHhz/sY2QHW/j2Nf+gR0Nu0ecpn9ONEmhteg+VbGVSrprlhs5oA/byNhCHLsS1J94Q+Dsn8EfsmMMk8wbKJ5/GxuWU2Mks86aIoBf7DvCW1kC1ewKJSqyaY2pjVV9P0l9QdkmyFthr/6dZM=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R701e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033071064103;
 MF=zhiwei_liu@linux.alibaba.com; NM=1; PH=DS; RN=7; SR=0;
 TI=SMTPD_---0XHLdZT._1797298041; 
Received: from 30.166.65.6(mailfrom:zhiwei_liu@linux.alibaba.com
 fp:SMTPD_---0XHLdZT._1797298041 cluster:ay36) by smtp.aliyun-inc.com;
 Tue, 15 Dec 2026 09:27:21 +0800
Message-ID: <ad7a95d9-0915-4534-832f-5cbb67b2b82f@linux.alibaba.com>
Date: Tue, 15 Dec 2026 09:27:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] target/riscv: Keep the guest fault address zero
 for G-stage PMA errors
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <bafa103d-13ca-4117-9206-b96eaca1669d@oss.qualcomm.com>
Content-Language: en-US
From: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <bafa103d-13ca-4117-9206-b96eaca1669d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 115.124.30.111 (deferred)
Received-SPF: pass client-ip=115.124.30.111;
 envelope-from=zhiwei_liu@linux.alibaba.com;
 helo=out30-111.freemail.mail.aliyun.com
X-Spam_score_int: -166
X-Spam_score: -16.7
X-Spam_bar: ----------------
X-Spam_report: (-16.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, ENV_AND_HDR_SPF_MATCH=-0.5,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-25.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/12/26 5:03 AM, Daniel Henrique Barboza wrote:
>
>
> On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
>> In the direct G-stage path, a failed physical PTE read returns
>> TRANSLATE_PMA_FAIL. TLB fill already classifies it as an access fault.
>> However, the code that fills guest_phys_fault_addr excludes only
>> TRANSLATE_PMP_FAIL. It therefore records a guest-physical address for
>> a PMA access fault. The trap receives the right cause but an incorrect
>> nonzero htval or mtval2, suggesting a guest-page-fault address.
>>
>> Commit 8e090ecfa9e5 ("target/riscv/cpu_helper.c: add PMA access fault")
>> added the PMA result and access-fault classification. The direct
>> G-stage fault-address condition was not updated to match it.
>>
>> Use is_physical_access_fault() in that condition so PMP and PMA errors
>> both skip the guest address assignment. TLB fill clears the field on
>> entry, so skipping the assignment leaves it zero through trap delivery.
>> Real G-stage translation failures still record their guest address.
>> The PMA detection rules and access-fault cause selection do not change.
>>
>> The next commit tests this branch with VS-stage translation set to Bare
>> and an inaccessible G-stage root. This bypasses the recursive VS PTE
>> paths and isolates the fault-address problem from the earlier fixes.
>>
>> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
>> ---
>
> As we discussed in this patch:
>
> [PATCH 06/12] target/riscv: do not set guest_phys_addr_fault outside 
> of get_physical_address()

I want to confirm it once again here that this patch is still a good fix.

Zhiwei

>
> This 'else' clause is, in my opinion, bogus. 
> env->guest_phys_fault_addr should be
> set by the get_physical_address() call that precedes it, and we should 
> not touch it
> in this 'else' path.  I ended up removing the whole 'else' path in the 
> end.
>
> With that change accepted we won't need this path because the problem 
> would be
> solved.  But I would keep patch 6/6 as an additional testcase.
>
>
> Thanks,
> Daniel
>
>
>
>>   target/riscv/tcg/cpu_helper.c | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/target/riscv/tcg/cpu_helper.c 
>> b/target/riscv/tcg/cpu_helper.c
>> index 548879ee6a..0755582402 100644
>> --- a/target/riscv/tcg/cpu_helper.c
>> +++ b/target/riscv/tcg/cpu_helper.c
>> @@ -1854,7 +1854,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr 
>> address, int size,
>>                    * level exception
>>                    */
>>                   first_stage_error = false;
>> -                if (ret != TRANSLATE_PMP_FAIL) {
>> +                if (!is_physical_access_fault(ret)) {
>>                       env->guest_phys_fault_addr = (im_address |
>>                                                     (address &
>> (TARGET_PAGE_SIZE - 1))) >> 2;
>

