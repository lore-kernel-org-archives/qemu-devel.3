Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A13F606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BzAdSCbp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbo7a-0007FS-QU; Thu, 10 Dec 2026 19:04:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbo7V-0007Ez-81
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:04:17 -0500
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbo7T-0007zG-Ih
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:04:17 -0500
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-70059e4dab6so93095eaf.3
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:04:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796947453; cv=none;
 d=google.com; s=arc-20260327;
 b=H8fu/GlRIkhkcpHS2zDQinI6o8u//3PksIiaYs9OaegnZCpbMxuCU8CuEWEi46aGsh
 hGRd+SI9uZmuDCYUdDxSuLDTPDN8aFFOtW8kk48m+BnlkhG8Gnc1ZR6T00NwO0Tl8Ph7
 70NJC85fn4hbeJ/1qRLRK9v6WRpGqg8zD5qoHxrak6rcVWyw555huzOs0h/dKWZ4hRTo
 l8ENv6NWvzbJkW5RH8ClMrzAndfD9aInV/TaWqAlVI+hxsqo/1WZxASRP0EYWjgt1Ka+
 7HhrJHyLR9rZv1CFn5DVqtVqO/tHeZSwjQSTSGaugoEbOWNr39+P9XO9U3vCPdQn9BAt
 IbdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=JF/WDY6tn2S3nq8CUxg0rcdQNfrNFoJzTO/nIAC5h9g=;
 fh=sOJL0yHTEuDA5sMAM8rteuQBki1q/PG2V+5lXTORPQA=;
 b=UBIDqsYn1gdCkVkcybkI80ons1YY5QjI8ccjnBonSvB8iuduVmWmbysiQpoFQySZR2
 HNaYJeEwo4EyW2O0NR3bAzfBAIW5D9cNzDkMQGLhqNbvL3BrzWNj9+Y8FM8BCl8DfDit
 nQpznO7Ff1SUulank4cpOoIOT6IOjDOTlrhXJoKkA4ChslAzT7snK/b43Aq00ZTwmbDp
 q3HUlmN/0NQgiFf42o7fgVmUpiejgSa9tWMFj0xsZt7mQ7W1vx2Gpx256wG8PeKbi7XM
 7LrG52+4oBhwPvMK/6DTKD5ZGwbd7M2dox/IfauKULSnIn7i4kYBqcxUdW4f3bLSsHzl
 Ff9Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947453; x=1797552253; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JF/WDY6tn2S3nq8CUxg0rcdQNfrNFoJzTO/nIAC5h9g=;
 b=BzAdSCbpp0TfFH30cBfc/z23oYd9pc/rY8Q7YCY9xvl7C6uhVlHucXkfrFwVhPKhpv
 SIM4wCXkAAYUHc3bsUgxsP2qqYF+u4nHjYoDPLdgIVwcPLCyBhABrWF4xDVQdxSjpZT/
 C39Djfvc1hapimhJmFOLYwSoIL/ryRkpd7KvgrbsShIGs5zWsbMfwFiA5tjkQoc7ynpo
 L/D9cLJI4QR1gJNU1A/dlepwwwL65eR+rsOHDywWGnPQxtzncrdGS1aSkKCJrBJb/2kH
 PdtNLUV+0fP/VNSPio5tIR0nB6ODGMUTPG9p/b2WjPpHRnanZcwFR5EKji6KU7OLntWw
 louA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947453; x=1797552253;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JF/WDY6tn2S3nq8CUxg0rcdQNfrNFoJzTO/nIAC5h9g=;
 b=GPf7PE91tcauV3Sq+uiQYA0PZoofH16bHP2Ur+zEV6pakKFIU4Sq/a2j401PKWHGDf
 pcNs9J2HBf2m46lEZ/+WnnBNFiLjdccilde0/KdzSBmrGMXucjHMkUbjObu9r3rQaqhn
 YiQG/XrKOipYfk5tmDyvdwnSkh2XXDZTYl4DeMPrNNy+16vVREK1aSCvbyYpOo2gAi5s
 Q+vex/0/PNubMjTAmptQj1GIFFOmsBQ3TLR15xIdBukMtvttFkhOEo24hFH9lva+PYbq
 l3nQx2a5vT5hAbY2p+DlMQCzDSwupOXXJzA3nWNPrNxgrBznyCvqINRgKXUfeZW12efX
 X5kA==
X-Gm-Message-State: APuU4Z/6/e7zYnY6CrwaFH8tYvESjsJMuhcT44K7lm7Sue5oFkWmvarq
 fXazncT52nk4htk6sKNgFxnhzj4PqVz6lVzne4bJm2jMXxqXJjT326nVJxg7LAACrEtywLKjeij
 JcQ9EtO+3ntSqEZT8qR0M8eiHBmdxy/xSUNw4P4NrDA==
X-Gm-Gg: AZFdTZfhM+qv3ByzbqA6DmNgh7RDh1Q9q2GTT64VN6bjNG3su6b9UR9V6tOMR4/QCsK
 x45SU1y9grhMaWWhYVMFLpvR3flq+8nfNpE1bKotUrL05GtFlEYLZmPTNMppmRr2a5BEXVJB6od
 3d7VEKSelOUrpLuAP4FQlTon6y5jtLLbDa1JTkAPBXrCrzYKuZjIzWuouRcnOLZLkmE/n2JCdGR
 F71/n2XnZQTi2175g3CKJruSlfYfd3rQDv3Oxgi1GX/jNlvO55KuXWYmdntFc16Mrpyv6cZ8pAK
 qCcgldmGmR2TrwhMgEtpIXoExAv/A9h87X8Pdpks3AYkDX9MxLKZxBCKjpTjr6RQO7T8cvQmmAA
 VuvdGPJACAJQzyNQ1s5QW96sGHF95ka18I0QK4GR5+kLI0rN1Raa6jCGuqHhFJbANxJEc7N7bWS
 BYuv3y+3F3VNc13sHjtBD44hIiGJUgLvW8
X-Received: by 2002:a05:6820:1693:b0:71b:8238:4e2a with SMTP id
 006d021491bc7-71c4cd5b079mr629742eaf.6.1796947452831; Thu, 10 Dec 2026
 16:04:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-7-mohamed.mediouni@linaro.org>
 <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
In-Reply-To: <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Date: Fri, 11 Dec 2026 01:04:01 +0100
X-Gm-Features: Aa3M54q10BgTZXkGp1-T4pfy0v-Ezu4m2VX7gfx2OJdn61rhU1o186iXdjVGL2Q
Message-ID: <CANB4M1i8t4d3_fj7KTkuFqUfVzyqRSDmu1VpQSV8n-n=vO=RLA@mail.gmail.com>
Subject: Re: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::c2f;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-oo1-xc2f.google.com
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

On Fri, 11 Dec 2026 at 01:00, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> On 12/8/26 02:46, Mohamed Mediouni wrote:
> > FEAT_BTIE has BTI on PC-rel branches, add support.
> >
> > Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> > ---
> >   target/arm/tcg/helper-a64-defs.h |  2 ++
> >   target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
> >   target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
> >   3 files changed, 71 insertions(+), 2 deletions(-)
> >
> > diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
> > index a64bb67d00..c3e793927f 100644
> > --- a/target/arm/tcg/helper-a64-defs.h
> > +++ b/target/arm/tcg/helper-a64-defs.h
> > @@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
> >
> >   DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
> >   DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
> > +DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
> > +DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
> >
> >   DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> >   DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> > diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
> > index 7e96f25033..2d60f6efee 100644
> > --- a/target/arm/tcg/helper-a64.c
> > +++ b/target/arm/tcg/helper-a64.c
> > @@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
> >        */
> >       env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
> >   }
> > +
> > +/* These are only reached when FEAT_BTIE is enabled */
> > +void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> > +{
> > +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> > +
> > +    if (is_egp) {
> > +        env->btype = 0;
> > +    } else if (small_disp) {
> > +        /* Small displacement */
> > +        env->btype = 0;
> > +    } else {
> > +        env->btype = 5;
> > +    }
> > +}
>
> Is this correct, that btype is always 0 with egp?
> I'd have thought !egp would always be 0.
> But again, where are the docs?

Hi,

Quoting from the Arm XML (in the earlier email):

BL:

if IsFeatureImplemented(FEAT_GCS) && GCSPCREnabled(PSTATE.EL) then
    AddGCSRecord(PC64() + 4);
end;
if IsFeatureImplemented(FEAT_BTIE) then
    // Value in BTypeNext will be used to set PSTATE.BTYPE
    BTypeNext = if InEnhancedGuardedPage && IsOffsetShort(offset) then '000'
                else '110';
end;
X{64}(d) = PC64() + 4;

let branch_conditional : boolean = FALSE;
BranchTo{64}(PC64() + offset, BranchType_DIRCALL, branch_conditional);

in ISA_A64_xml_A_profile_FAT-2026-09/ISA_A64_xml_A_profile_FAT-2026-09/xhtml/bl.html

>
> > +
> > +void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> > +{
> > +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> > +
> > +    if (is_egp) {
> > +        if (small_disp) {
> > +            /* Small displacement */
> > +            env->btype = 0;
> > +        } else {
> > +            env->btype = 6;
> > +        }
> > +    } else {
> > +        env->btype = 6;
> > +    }
> > +}
>
> Long displacement is always 6, which is detected at translation.
> But again, seems wrong.
>
>
> r~

