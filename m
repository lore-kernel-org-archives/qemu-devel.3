Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280C2606A32F
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r0oowukm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYugd-0000LJ-WF; Wed, 02 Dec 2026 19:28:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYugb-0000K2-8S
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:28:33 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYugY-00075F-Bd
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:28:32 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so213392b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796257709; x=1796862509; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fwqTsrwYuxSLoycE6W3m9RzN12xs8sOi1zKfzfqnYtc=;
 b=r0oowukmZttODGZ+mJEUnpeqGxw13dVS/H+uE9C6rDlqhdHLSXq5v+ScvelZG3UpCj
 msmd3/dGCPfmWfTWoqgRoFU4cYVaqyQBVRLRYSHM5mygOv7R8xzHTTDv+Azt0G6ROj/H
 8rEjNnzI33pIs3DLk0HQESQfEP/X+fR4ibMk69yBFe/qHSqo5Cg5LubfaQqc3cE3OjcY
 R3NKX6mxEwXSYxXqoSM1SLDQhSQoh7m7ZlFhYNyOUGs52wvg37YYleAUsy0vPRWxoMzs
 7RfkF6DXJzETsqAbV0JbmnsZGTLubMvN42NhBbtSK5FW41m693aKEUa3VH6RXL56YFs7
 iTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257709; x=1796862509;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fwqTsrwYuxSLoycE6W3m9RzN12xs8sOi1zKfzfqnYtc=;
 b=XFuJ4zVjZGc+PLUZjH9itnNFTPSDONKRe2vibO6bpyt3TG8wkYg6x/x/TUcvpZtnni
 FYVyCNx+bs4ooEL85TZX8KzzC6BBFAFIaS7b4P/TyQrKHSy66Tj0M0AaXlnbPs6POVNO
 TZ7J7nN3JawNqxP9O/pszwdx3zmg605tV8gvbTOkdcfANL9OhuqwPnRsNZlSoCOlYYdk
 bW0f25iiOQ2//DF2KRZeu+cL4Isj26xfHb/RC4dc46mJzwx3W+PMuqnIopKnB6kfFJJj
 VOIwUxc5Ptfx5DHB2RXUBn6tQAcq2jeceMcGERN84M4R2LLCeGZfuu3DculoRDAPVN8v
 yHTQ==
X-Gm-Message-State: APuU4Z9FauADCll8zsd1jSqCCmVzS2/IL6jZNgs+KwEpRH2y/Bl8yvjn
 TRtfecEw3zBZYVRdIA31MLEWCHx+S2t0qtVvxtHoZ6A9IOCInowLY1BDSZxizLFzzQg=
X-Gm-Gg: AZFdTZdX/YoI17dseRhynWkWJczLOI2yAHmma8qDsWrbNQDoKDhXmKETFA1cL8zCH6P
 H4/hcbIzcvsz9bHrlHs4ajaBVT/AgmcYbSf+4csJFJHL/x4WEpJL/bDVT3VKP5HEn72lTE1Td7P
 0xqhmNGLtN52TDkzYu3ijjEHgrN6i4IOeooON2zhz2B5kdU5iKFGVwzaLxD2igOSjR3CTa5cf68
 ixdxjyMjb6jyMZ2owmsrXLG6NPDp/T3pcSGFQCpOq2+7fV22HX8ivFZHr8VT/WMSSxxXizKKn38
 bOQ12z92j1PLgJi51ye6Sqg/b3P8kD6c3gwnemsbaOZ9CXBwK6QyuNURKyNSHravF3NvtctXB7x
 Oivr5hL02MOR3YNu5yeKVHpk/Uqf9GPwgxt7dNtVc33/nQhwo3vxtGYaSGMtzzROljjpTJLOy3R
 3GnRwyAmLzDwvdlGATUzjvCIUWtHtqwV8WEI+y19R3YrWIJhUZv0KVMROyMAx0RimSRL6XBpHmc
 /Q5zdhP7rrCOgzrpHZSfJYEKrA3Cz5fIO+tVpubCvz+pLwM9G2FP+7fNJ4JHHXMDTSUSTzbmPKG
 PyVwMn1AcLCOer2dTdUDFfOxzcc4ZI4e4n/Ypicaiy1ur96DAxR5ISkbSF1+t+kcizLb6xYLE+t
 RbYdSYpssKfK1VNU=
X-Received: by 2002:aa7:88cb:0:b0:899:529e:dc9d with SMTP id
 d2e1a72fcca58-8dcc9b7b553mr323101b3a.1.1796257708540; 
 Wed, 02 Dec 2026 16:28:28 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c14fsm22652966b3a.15.2026.12.02.16.28.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 16:28:28 -0800 (PST)
Message-ID: <80de6667-a072-4b98-9654-546c4d6b494f@linaro.org>
Date: Wed, 2 Dec 2026 16:28:26 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/24] accel/tcg: Widen TranslationBlock::flags to 64 bits
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Anton Johansson <anjo@rev.ng>
Cc: qemu-devel@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
 <20261126233604.67722-4-philmd@oss.qualcomm.com>
 <awlUl2by0PPZ2K7N@hive.localdomain>
 <2f8ed23c-8994-4ce5-9bbb-4ffc333c98b5@oss.qualcomm.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <2f8ed23c-8994-4ce5-9bbb-4ffc333c98b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 04:30, Philippe Mathieu-Daudé wrote:
> On 27/11/26 12:03, Anton Johansson via qemu development wrote:
>> On 27/11/26, Philippe Mathieu-Daudé wrote:
>>> 32-bit host support was removed in v11.0.0 (with commit 372ec46b9f
>>> "meson: Reject 32-bit hosts"), so there is no reason to keep the TB
>>> flags 32-bit. The wider field fills the 4-byte hole between icount
>>> and tc, leaving sizeof(TranslationBlock) unchanged. Widen
>>> TCGTBCPUState::flags too.
>>>
>>> Feed the upper 32 bits into the TB hash, and adapt format string.
>>>
>>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>> ---
>>>   accel/tcg/tb-hash.h              | 5 +++--
>>>   include/accel/tcg/tb-cpu-state.h | 2 +-
>>>   include/exec/translation-block.h | 2 +-
>>>   accel/tcg/cpu-exec.c             | 2 +-
>>>   4 files changed, 6 insertions(+), 5 deletions(-)
>>>
>>> diff --git a/accel/tcg/tb-hash.h b/accel/tcg/tb-hash.h
>>> index f7b159f04cb6..819b594618aa 100644
>>> --- a/accel/tcg/tb-hash.h
>>> +++ b/accel/tcg/tb-hash.h
>>> @@ -63,9 +63,10 @@ static inline unsigned int 
>>> tb_jmp_cache_hash_func(vaddr pc)
>>>   static inline
>>>   uint32_t tb_hash_func(tb_page_addr_t phys_pc, vaddr pc,
>>> -                      uint32_t flags, uint64_t flags2, uint32_t 
>>> cf_mask)
>>> +                      uint64_t flags, uint64_t flags2, uint32_t 
>>> cf_mask)
>>>   {
>>> -    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask);
>>> +    /* Fold the upper flag bits into the cf_mask slot. */
>>> +    return qemu_xxhash8(phys_pc, pc, flags2, flags, cf_mask ^ (flags 
>>> >> 32));
>>>   }
>>
>>  From what I can tell, while cf_mask ^ (flags >> 32) does increase the
>> probability for hash collisions it should still be extremely rare.
>> Currently the only possibility for extra collision is with the riscv 
>> ALTFMT,
>> BIG_ENDIAN, SDEXT_STEP fields and CF_COUNT_MASK, from what I can tell.
> 
> Hmm qemu_xxhash8() takes 256 bits, but the lookup key needs 288.
> 
> IIUC your analysis, better to hash the upper 32-bit flags and xor them,
> so they don't share slot with cflags, as:
> 
>     return qemu_xxhash8(phys_pc, pc, flags2, flags, cflags)
>            ^ qemu_xxhash2(flags >> 32).
> 
> ?
> 
> Cost is of one extra xxhash32 on a tb_jmp_cache miss.
> 
> I'll rename the misleading 'cf_mask' argument upon respin, we pass
> the full cflags since bf253ac606de ("accel/tcg: drop the use of
> CF_HASH_MASK and rename params").

I think this is ok for now.

We might want to examine other hashing methods for these 36 bytes.  E.g. 
host aes acceleration insns, with or without a zero key.  C.f.

https://github.com/golang/gofrontend/blob/master/libgo/runtime/aeshash.c


r~

