Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AB8606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VDuN3gEg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboFW-0003El-FQ; Thu, 10 Dec 2026 19:12:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xboFV-0003EQ-1Q
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:12:33 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xboFT-0004NC-8j
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:12:32 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so483175ad.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947949; x=1797552749; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DbsphOdJVDxnwwOSiGNFGrP/5S5zzr1ySByzt6KWiR0=;
 b=VDuN3gEgxZ+SzTbj8wgWbi4yuLMFBuKhzVCUK2k1bHyM50Aj4gmdxnMRy65IZJmYPN
 KSFS0dtu0zvjg3p1WS6FfGBo2ijwFcACsqLAaKp2XNiIYDXwB2lIqwRGfL5gAUYJxf+/
 tcvVYSX8hAZT/dty07fY30m6zaamwxosZeaJaEt7Gf0aEKuIBnveCrBlKRMuWRJDatuj
 1OV489CdDuJBEyVv3a/v9v4ukVI3PDPHbFTUEJDqaTZ5lHLatmMebf4iBZANri4tOowv
 Nbskr4VLXl/IthY+zJwPkkS0cjy0MNW5VNaRQjWjDIuuMdAe3a5iZpRe0khXbnZboKnz
 PQ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947949; x=1797552749;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DbsphOdJVDxnwwOSiGNFGrP/5S5zzr1ySByzt6KWiR0=;
 b=GZynQY7D1/UvJ0NmgjgCJZlm4OUei7wr9aMp1F6hBIPOeObeRJ+y4v04gQ/iM7ulvv
 yKdFiMStwVivjB7t2mOJQS5khGcQPEOci6hrbWYdzk/pSrpGn3zILJ/4whgpo6ZWa+sf
 M8QEQazk/LIul16iwd5t83jugx5dOQtS9YsmiqrxV5iVpdk6anFm5NZMOnb8jcg0hA8t
 K0C583A4sT3fY85L7ZRmGE05uIRxBO2mD25wWYslmd+xjrTgVflaXhFKFynVPzO9xayG
 cbjI30ByW9SVs5heNzKUnMXnlItCvEgxs+qH3ez1EaFH10WRM62SPuYIH3UPobu3uyuK
 6Uag==
X-Gm-Message-State: AB4q+uE3EG8W2evvdYc0aYlz15SreInfMdpYSNq3KYl/0LoI92m38fEz
 aJm7J85oQlNYRQZsfTHHJKQP9uAGrDTMF7fdUGv8fHzRzGs3rIgufjcbRLxwFTselFc=
X-Gm-Gg: AZFdTZcXpnPwrx6gWvN6CGlRAJswezYRF4NoeKP6b1Pp4LS5ZOL7LaFMGm9egJh2Zdb
 SY2GMq30zQYuwO51FabW6uN1JOznFY8m5VvjZUvTWJ6asH45ezDUdNOe1vWjOPRkvg9424iVUqO
 sUrSrwtCgRgB16RiFKWg8haWb9jhnS0M/9FxUIoiLDyLpKr9ONZDGEHUYhvTOzFW2JfmCKv3IMZ
 KqbVgBclILV5iDeTdaOvW99VEvyHVMyyRMgOj7JcUN6EILSVNGmdGedVB15rO2tbdUa5CKXx/LQ
 mc6nydfwzomzanzfmIq2Q/AJanBmstUCaq2k29q75oaIBadNfhI4Y0tLFj/RB2qkPheBB8Da4oo
 zhNumaP1zb2dE9NoOe0GQ1Kf0EnOmLqoivPNMajlP/IbsbX4pMW3dS1qmL3JVEEb7hMlrNtoAM8
 88rSHC1tuOW9mRhgSKROquSfK3waPENZmqBvg0yWTX5OvN/ePORLGmNxI7hrlXVOiaXuvXD/88Q
 YebB6BRZe/g3/asHGHkYFSGjMHm54LRE3c1RlnwR80A6vvMAXKh0eEsCKzrpeGtKb8QjkGOlyFl
 eKF2Uu2YHkNJpnBA0Em8ASjo0Eeue8zjnIrY687UPejTDye2PcGqpku18YirP+JG0bOaU744BqX
 iyTywCEm9Sg==
X-Received: by 2002:a17:903:468e:b0:2e9:7ff5:5462 with SMTP id
 d9443c01a7336-2f47bb2043cmr7980985ad.22.1796947949315; 
 Thu, 10 Dec 2026 16:12:29 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d61bfsm3435725ad.11.2026.12.10.16.12.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 16:12:28 -0800 (PST)
Message-ID: <43ea940f-8ddf-4b14-9850-7ad6c5f31cec@linaro.org>
Date: Fri, 11 Dec 2026 11:12:22 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-7-mohamed.mediouni@linaro.org>
 <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
 <CANB4M1i8t4d3_fj7KTkuFqUfVzyqRSDmu1VpQSV8n-n=vO=RLA@mail.gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <CANB4M1i8t4d3_fj7KTkuFqUfVzyqRSDmu1VpQSV8n-n=vO=RLA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:04, Mohamed Mediouni wrote:
> On Fri, 11 Dec 2026 at 01:00, Richard Henderson
> <richard.henderson@linaro.org> wrote:
>>
>> On 12/8/26 02:46, Mohamed Mediouni wrote:
>>> FEAT_BTIE has BTI on PC-rel branches, add support.
>>>
>>> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>>> ---
>>>    target/arm/tcg/helper-a64-defs.h |  2 ++
>>>    target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
>>>    target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
>>>    3 files changed, 71 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
>>> index a64bb67d00..c3e793927f 100644
>>> --- a/target/arm/tcg/helper-a64-defs.h
>>> +++ b/target/arm/tcg/helper-a64-defs.h
>>> @@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
>>>
>>>    DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
>>>    DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
>>> +DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
>>> +DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
>>>
>>>    DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
>>>    DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
>>> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
>>> index 7e96f25033..2d60f6efee 100644
>>> --- a/target/arm/tcg/helper-a64.c
>>> +++ b/target/arm/tcg/helper-a64.c
>>> @@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
>>>         */
>>>        env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
>>>    }
>>> +
>>> +/* These are only reached when FEAT_BTIE is enabled */
>>> +void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
>>> +{
>>> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
>>> +
>>> +    if (is_egp) {
>>> +        env->btype = 0;
>>> +    } else if (small_disp) {
>>> +        /* Small displacement */
>>> +        env->btype = 0;
>>> +    } else {
>>> +        env->btype = 5;
>>> +    }
>>> +}
>>
>> Is this correct, that btype is always 0 with egp?
>> I'd have thought !egp would always be 0.
>> But again, where are the docs?
> 
> Hi,
> 
> Quoting from the Arm XML (in the earlier email):
> 
> BL:
> 
> if IsFeatureImplemented(FEAT_GCS) && GCSPCREnabled(PSTATE.EL) then
>      AddGCSRecord(PC64() + 4);
> end;
> if IsFeatureImplemented(FEAT_BTIE) then
>      // Value in BTypeNext will be used to set PSTATE.BTYPE
>      BTypeNext = if InEnhancedGuardedPage && IsOffsetShort(offset) then '000'
>                  else '110';
> end;

That's more or less what I expected, and not what you've coded in 
HELPER(guarded_page_bl).


r~

> X{64}(d) = PC64() + 4;
> 
> let branch_conditional : boolean = FALSE;
> BranchTo{64}(PC64() + offset, BranchType_DIRCALL, branch_conditional);
> 
> in ISA_A64_xml_A_profile_FAT-2026-09/ISA_A64_xml_A_profile_FAT-2026-09/xhtml/bl.html
> 
>>
>>> +
>>> +void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
>>> +{
>>> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
>>> +
>>> +    if (is_egp) {
>>> +        if (small_disp) {
>>> +            /* Small displacement */
>>> +            env->btype = 0;
>>> +        } else {
>>> +            env->btype = 6;
>>> +        }
>>> +    } else {
>>> +        env->btype = 6;
>>> +    }
>>> +}
>>
>> Long displacement is always 6, which is detected at translation.
>> But again, seems wrong.
>>
>>
>> r~


