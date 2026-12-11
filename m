Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436B2606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a59iMo4I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboNG-0006dv-G5; Thu, 10 Dec 2026 19:20:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xboNB-0006Yq-63
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:20:29 -0500
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xboN7-0000MM-NK
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:20:28 -0500
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-70b875f6f1fso514310eaf.2
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:20:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796948424; cv=none;
 d=google.com; s=arc-20260327;
 b=rHk/AIJGH/+Ig4tzDK9DFDxvkYvMZK6vUEtGY3bx3IYu27gLUgGLnRGBUGF59xGcN+
 zWKjvFyaUCKtf9EpzTGn0LA4htq3KuFuP6OiReNnII26YIFVCGGYrGpjKdC4bCrmJHSq
 HnhWsPOTqFPaGoi/0QWJDKyNHpdFg0fYPXxxT4+q/2SfTjkbYYp55l6OBLhre+CH5yky
 OwI+m/Uu74zDnUYpb5dASRfZw79gRfI2MTvj+9a9sVOfq2t6qtJZm11bnRjXHhqZ/JDf
 FYq3HHhF0jnP6ILSPuWo5xP9DJQ8WYdlvcAkXSFOeTwhrcHXa+B+1UcvSgWHxUN+9a7b
 zpHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=X4tulbJQ551zPBsabhljMs+ihBXmh4/mDjHTPmowRR4=;
 fh=sOJL0yHTEuDA5sMAM8rteuQBki1q/PG2V+5lXTORPQA=;
 b=MK3h3C0/mC52rniuj4XgGOpIwNR1/vTRcCNokJlaZCI3d4u/to1074pqCv00ePAsj3
 Qm7IvfBX0hC5W59fbiLDmejZuBd2FCWbv+n/kl84P/deJYWj5weytEYeFdvQVOntJIdR
 RCb2KPiQTkFJ89zL0aI2u0CBRLzSPJzFZIqAsm+U7JKU5GhgOcWFxfK++Ts8dRHpDLGj
 fGLyPGY5LfZDeiFxy/YXJd9fhOvJD8QRQLymR5rHR18ZVxQHCuDVKKCxWfYR2zjq6iVo
 WGMsodrRPd6QgVPpkWAxr0s92XOKuSTNJCebzLne4I7yED5AUryWy33dHV2onvkVXYio
 +Tvg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796948424; x=1797553224; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X4tulbJQ551zPBsabhljMs+ihBXmh4/mDjHTPmowRR4=;
 b=a59iMo4ImlUcKbcCXE2TOywJGnN8WpJKPMT/MwE+R5UgIqIVQP8a1WOEPaA7BGP9p/
 jaiRcGAeKa1AXJyafIOk7OL7JpMq/01Lk01dpxJzUNdjV8IVgi6RXX49xlu1pvJANrHF
 /GDkeErvGizvKCyg9ov554Uwcrmeg5CAxc+Kxo+3sDholEEqLIEXFCW5NpB0CNVJvihC
 rZC1c9CDb/+C3j2wrqjLm+bf6aLkV2P9glDoW/5k/MZ0XoN7d6rfIjO0dnUWZebQEMHE
 2ar9k+q/D/im8VFRe/y2lDbQ6uAqqc39FsxDeNHB6R24y/0ZbBq6YowXUTLttFem6CoF
 f8hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796948424; x=1797553224;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=X4tulbJQ551zPBsabhljMs+ihBXmh4/mDjHTPmowRR4=;
 b=osNfaVh5RA7k/IPPqkifT1WjsAAzfSl3dS6IwLl1UlmqiLDo3Pa3fDZLpnldls9UmS
 A9zVjVlclVfTZ5NobJ8QJTeoig6Tw+Ey5dVWz47hVjlQLVQCFuR3lgXumEkjgw75s/cJ
 ZUPDaK4dbIrtmgE7gDpU8LPZa4NMh/OSfjNuxOSj58EVWmdNwWL7F+ERdLevS7y0I0uU
 3436UYf1SYRKhp06ASAeV0cFuHkl7jA2QBT77CVqk2erFyad0quFZBuWRfFfjTbqna7e
 iPkdNFnyZ5MC9jSHttpXGmjAlZZVRh/Me5mVWKb3rh1OkHFVh8lJ1aWqbhW1OG5WLWNs
 t4KQ==
X-Gm-Message-State: APuU4Z8Fq2UH3XlIHGmqRTErkK11qZh7Fd06b1XZjIT7cFfz4+2Xj3ax
 zsUD39rkLtrKkZgrjP9THmyDye1l8NbrMaiKfuSlM5kdJ3IoHxMSEP0m7ovoy9XzJXcbRiAs7Oi
 Bc+vzbxJOY5gFYVchQDmTMArklhrCbL2M9nroxHnidw==
X-Gm-Gg: AZFdTZcZ2riw4n0tmmyzDOviWsCnLMpQmFORLBWYXlLaUd3Bqy3VeydKc2mHcm4G4wN
 VD0OYZvxmcwjHvwQeF3X1+NwQcBlluNur3IQMstCZNkZiN2cHWoGcJwNkFBNojF2oxP95ZoMCIX
 RvNgjcuPBFSYA4DLaDxYKLJW8zjmMRjpv54+zQ1/MF1AjH/YhCiRkrnd7FPwC19sZn1ZME4Nh/R
 vkkb3Ilm3QWi5wJEp6nmJg0QPbhW++0nkP4diIl6i97xL8rpegtSQamO4XPqCRMtYBvV0FIblGN
 u8zoNgcfGhFF09H48zcIZC4idsxvBp9pC7oA2d7AxCzHD6hep4pYOeJtQ5DE5n5RSUiG4eEci2k
 sMe8o5nf440wufQ9GhQ23TxNeXdQNC2pTLbF5IB7FguEL287ahDRnshI2XeK+0c42oEKDtMpO4O
 1b/IR5Lkbp3viTpzP9JDhwFcBu0WZ+6Cv/
X-Received: by 2002:a05:6820:3090:b0:71b:7bb3:9443 with SMTP id
 006d021491bc7-71c4cf1c0c0mr606692eaf.19.1796948424024; Thu, 10 Dec 2026
 16:20:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-7-mohamed.mediouni@linaro.org>
 <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
 <CANB4M1i8t4d3_fj7KTkuFqUfVzyqRSDmu1VpQSV8n-n=vO=RLA@mail.gmail.com>
 <43ea940f-8ddf-4b14-9850-7ad6c5f31cec@linaro.org>
In-Reply-To: <43ea940f-8ddf-4b14-9850-7ad6c5f31cec@linaro.org>
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Date: Fri, 11 Dec 2026 01:20:12 +0100
X-Gm-Features: Aa3M54rfFTF7dlKqz32SBudXUOGdo6gjs9RAyVAXxxnHMVOThUXcD8UgVLX_XIA
Message-ID: <CANB4M1h45ijGXbA6e5qFeQMcTL8dD7dhoama3YvcJR7OhW7fTA@mail.gmail.com>
Subject: Re: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2e;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-oo1-xc2e.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 01:12, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/11/26 11:04, Mohamed Mediouni wrote:
> > On Fri, 11 Dec 2026 at 01:00, Richard Henderson
> > <richard.henderson@linaro.org> wrote:
> >>
> >> On 12/8/26 02:46, Mohamed Mediouni wrote:
> >>> FEAT_BTIE has BTI on PC-rel branches, add support.
> >>>
> >>> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> >>> ---
> >>>    target/arm/tcg/helper-a64-defs.h |  2 ++
> >>>    target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
> >>>    target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
> >>>    3 files changed, 71 insertions(+), 2 deletions(-)
> >>>
> >>> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
> >>> index a64bb67d00..c3e793927f 100644
> >>> --- a/target/arm/tcg/helper-a64-defs.h
> >>> +++ b/target/arm/tcg/helper-a64-defs.h
> >>> @@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
> >>>
> >>>    DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
> >>>    DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
> >>> +DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
> >>> +DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
> >>>
> >>>    DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> >>>    DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> >>> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
> >>> index 7e96f25033..2d60f6efee 100644
> >>> --- a/target/arm/tcg/helper-a64.c
> >>> +++ b/target/arm/tcg/helper-a64.c
> >>> @@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
> >>>         */
> >>>        env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
> >>>    }
> >>> +
> >>> +/* These are only reached when FEAT_BTIE is enabled */
> >>> +void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> >>> +{
> >>> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> >>> +
> >>> +    if (is_egp) {
> >>> +        env->btype = 0;
> >>> +    } else if (small_disp) {
> >>> +        /* Small displacement */
> >>> +        env->btype = 0;
> >>> +    } else {
> >>> +        env->btype = 5;
> >>> +    }
> >>> +}
> >>
> >> Is this correct, that btype is always 0 with egp?
> >> I'd have thought !egp would always be 0.
> >> But again, where are the docs?
> >
> > Hi,
> >
> > Quoting from the Arm XML (in the earlier email):
> >
> > BL:
> >
> > if IsFeatureImplemented(FEAT_GCS) && GCSPCREnabled(PSTATE.EL) then
> >      AddGCSRecord(PC64() + 4);
> > end;
> > if IsFeatureImplemented(FEAT_BTIE) then
> >      // Value in BTypeNext will be used to set PSTATE.BTYPE
> >      BTypeNext = if InEnhancedGuardedPage && IsOffsetShort(offset) then '000'
> >                  else '110';
> > end;
>
> That's more or less what I expected, and not what you've coded in
> HELPER(guarded_page_bl).
>
>

Checking my local branch, I have this, but I didn't sync oops.

void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
{
    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());

    if (is_egp) {
        if (small_disp) {
            /* Small displacement */
            env->btype = 0;
        } else {
            env->btype = 6;
        }
    } else {
        env->btype = 6;
    }
}

void HELPER(guarded_page_cond)(CPUARMState *env, vaddr pc, uint32_t small_disp)
{
    bool is_gp = is_guarded_page(env, pc, GETPC());

    if (is_gp) {
        if (small_disp) {
            /* Small displacement */
            env->btype = 0;
        } else {
            env->btype = 5;
        }
    } else {
        env->btype = 7;
    }
}

That said as pointed out earlier it's becoming quite a lot of helper calls...

> r~
>
> > X{64}(d) = PC64() + 4;
> >
> > let branch_conditional : boolean = FALSE;
> > BranchTo{64}(PC64() + offset, BranchType_DIRCALL, branch_conditional);
> >
> > in ISA_A64_xml_A_profile_FAT-2026-09/ISA_A64_xml_A_profile_FAT-2026-09/xhtml/bl.html
> >
> >>
> >>> +
> >>> +void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> >>> +{
> >>> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> >>> +
> >>> +    if (is_egp) {
> >>> +        if (small_disp) {
> >>> +            /* Small displacement */
> >>> +            env->btype = 0;
> >>> +        } else {
> >>> +            env->btype = 6;
> >>> +        }
> >>> +    } else {
> >>> +        env->btype = 6;
> >>> +    }
> >>> +}
> >>
> >> Long displacement is always 6, which is detected at translation.
> >> But again, seems wrong.
> >>
> >>
> >> r~
>

