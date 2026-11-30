Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE156606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HZuHvV99
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3go-0002z4-Sq; Mon, 30 Nov 2026 10:53:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY3gi-0002xI-ND
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:53:10 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY3gg-0002VN-Ik
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:53:08 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so109597615e9.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796053985; x=1796658785; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hLMynhS0xPc+3Vu0JRF5WPCDR1ZUCtPbgTQ3tg6+AFM=;
 b=HZuHvV99BHVyvriS+OBstwAKcSRlEYZiLrPjUHoAxUqRvh4G4AJWB49QMDnTXgw9Lj
 /5whOW3v1CkDEOpUZzHtbEyQF+S/PB8iotyqQZ5dovYldnjFmSjwumFgwjvQZXA7Etqg
 KJY9NItj2s9HimKTUAZoRAUda77949gCfWxXAE4I35lCSkWDBaerV2x/E6l7NgOE8sAv
 9dFANA4i8aIgJHvGDbtWwducq9c9fETTaKjJEhAynHGn+ujwrScGCC6Axtg126DspLjX
 hEP+nCMxi4xOD1GVvM2+3dAmHj0x9pkvtaKQ2/rjjes0KXfgQIZGciax+YRYQ/Ec1kPu
 TV3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796053985; x=1796658785;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hLMynhS0xPc+3Vu0JRF5WPCDR1ZUCtPbgTQ3tg6+AFM=;
 b=w8ox8Yt1OFq0QQF2DgMwGTqijA2jneIR/QpMQUPXMOseDZbprgJSWbKTNze+crzY9x
 nlj+5OOO1Q6UzI6HZnCGp5qS2miylElnI9Cm2DTgxVWlDQ7FZBPiHMSlDNzshdQu0H51
 jtwYEdhnKxhP1i3dUZdvh05hoyElwmFRTesdobbQjI8kk1gCJecB3oUk2eSLNvf20024
 p0EtZaEuL5vxEN4Ttay5hbxgaDhbTdMilnwR77divqbBYoD7wO1u1z0XjcZjXY1VJbwk
 aAOmFMRNakPaRuE4T6j3/1MoeBI4F0Iag/ID+vUhPcw6WpZLMLaTaDqEoLozX4YQqEgF
 yOqw==
X-Forwarded-Encrypted: i=1;
 AL+hErH+D5/yhwwprI+by67tTaGV2O21+7vOIQbgJwqQHbv/Skolt7w8hw0OlEHIhU1Zza4OtirICVbqL5a5@nongnu.org
X-Gm-Message-State: APuU4Z/p9/oH4zYZ1P9IbZ1/HqjUfDM85V6QPDl2blQmBLjg5FZdFcgJ
 7yCDTmFVYMkM5cSrOGTSIsR/VSESkWkoJZpI3KX5SLrla4Dp3IFFB/u6CyzT3fI/3/E=
X-Gm-Gg: AZFdTZcP57V3U7kmgq4rcVLolBHg+RCYdhTuYr5QqmS5Qi7Z7u2MRCsGbJlTh63pRfs
 gyjjTPQUK19qi6DWDg1OU1AEHHpcy/Inu/Vt5wo40wNC0AcNcuPm7diYsBus74FEwUIpDWJb2ET
 1snls4gG5IiguLhLd57hKGpUuENq7GJUJxQhultSEq56ySh/qwIeuBXGWVG59E6rjZzCKKGoAp+
 RIU+8EJRjRk33CRwmsqqHwgADTgrLpVcC/fX0mzsPW1co/zGlPDAtxZ3wntx3z1SXzocjqFQoKB
 QeNbPsf4YJmKnriUBe2FiKjUgcC66zxIs8IM+1jVnxERFLmWCIjaTxpbGrZoKQaJJH3+DE2PJh6
 blIQ1cAlsFYH4aVb7Xei60JQ1kQBMyRzR1lQckO4d0ZzrBF7+g62hrq0X00EbvQSKdZ0KvnY6Aw
 1f3htOl1mKxTPzmgbJXjaXRvwAeMsLmmdv3hkc4f3cmjuRyYYYSQAfCc4N7yaB15tR30kcFclfF
 9Mc61YQkPJPcraE/0HQ3cnqF6SPC7Ot+Kgd5emPOmJbvlT+4HdGMv0Ax5w8OlbaofhpRP+rDls+
 xH+xmwCKbBikbwMoTzvoJv4x+fuB
X-Received: by 2002:a05:600c:1115:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bba60271damr274339265e9.14.1796053984706; 
 Mon, 30 Nov 2026 07:53:04 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm71731797f8f.59.2026.11.30.07.53.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:53:04 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id E4D6F5F88E;
 Mon, 30 Nov 2026 15:53:02 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Frank Mehnert <frank.mehnert@gmail.com>,  qemu-devel@nongnu.org,
 qemu-arm@nongnu.org,  Frank Mehnert <frank.mehnert@kernkonzept.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
In-Reply-To: <CAFEAcA_E4kgXJU7SeaH4SgZQ3LYUBXwPBj0qFYFPOBVNUeCHuw@mail.gmail.com>
 (Peter Maydell's message of "Mon, 30 Nov 2026 15:00:14 +0000")
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
 <CAFEAcA9hm7zA3cL-VBDevT5B6bhwOK18RgjDCnWfE3047mwzrQ@mail.gmail.com>
 <875wxe5sou.fsf@draig.linaro.org>
 <CAFEAcA_E4kgXJU7SeaH4SgZQ3LYUBXwPBj0qFYFPOBVNUeCHuw@mail.gmail.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 15:53:02 +0000
Message-ID: <87zeuq48pt.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x330.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Peter Maydell <peter.maydell@linaro.org> writes:

> On Mon, 30 Nov 2026 at 13:56, Alex Benn=C3=A9e <alex.bennee@linaro.org> w=
rote:
>>
>> Peter Maydell <peter.maydell@linaro.org> writes:
>>
>> > On Thu, 26 Nov 2026 at 14:33, Frank Mehnert <frank.mehnert@gmail.com> =
wrote:
>> >>
>> >> Since WFE may sleep on A-profile, a WFE executed outside an exclusive
>> >> region halts the vCPU until an event arrives. Lock code commonly
>> >> branches back to WFE after a failed store-exclusive, for example:
>> >>
>> >>   1: wfe
>> >>      ldaxr  w1, [x0]
>> >>      cbnz   w1, 1b
>> >>      stxr   w2, w3, [x0]
>> >>      cbnz   w2, 1b
>> >>
>> >> The store-exclusive clears exclusive_addr, so the following WFE sleep=
s.
>> >> On hardware, the store by another PE that made the store-exclusive fa=
il
>> >> cleared the global monitor of this PE, and clearing the global monitor
>> >> sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
>> >> completes immediately. QEMU does not model this, so with interrupts
>> >> masked and no event stream the vCPU sleeps until another PE executes
>> >> SEV, which such lock code never does.
>> >>
>> >> Set the Event Register when a store-exclusive fails, in both the
>> >> AArch64 and the AArch32 translator. A failure for another reason caus=
es
>> >> a spurious wakeup, which the architecture permits.
>> >>
>> >> Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile")
>> >> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
>> >> Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
>> >> Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
>> >> ---
>> >>  target/arm/tcg/translate-a64.c | 7 ++++++-
>> >>  target/arm/tcg/translate.c     | 7 ++++++-
>> >>  2 files changed, 12 insertions(+), 2 deletions(-)
>> >>
>> >> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translat=
e-a64.c
>> >> index 49472f7d97..45f3b3df03 100644
>> >> --- a/target/arm/tcg/translate-a64.c
>> >> +++ b/target/arm/tcg/translate-a64.c
>> >> @@ -3531,10 +3531,15 @@ static void gen_store_exclusive(DisasContext =
*s, int rd, int rt, int rt2,
>> >>          tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_val=
);
>> >>      }
>> >>      tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
>> >> -    tcg_gen_br(done_label);
>> >> +    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
>> >>
>> >>      gen_set_label(fail_label);
>> >>      tcg_gen_movi_i64(cpu_reg(s, rd), 1);
>> >> +    /*
>> >> +     * A failing store-exclusive means the global monitor was cleare=
d, which
>> >> +     * generates a WFE wakeup event.
>> >> +     */
>> >
>> > We might add "Architecturally the wakeup event should have happened wh=
en
>> > the store by the other CPU happened, but we do it here."
>> >
>> >> +    gen_event_reg();
>> >>      gen_set_label(done_label);
>> >>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);
>> >
>> > The architecture permits the global monitor to be cleared when a
>> > StoreExcl() succeeds as well as when it fails. Given that gen_event_re=
g()
>> > is just a byte-store, we could also unconditionally do it after the
>> > done_label, to avoid the branching around. Not sure which is
>> > preferable.
>>
>> Isn't the global monitor subtly different from the per-vcpu event
>> register in this case as we are modelling the effect of it being cleared
>> without properly modelling the actual global monitor itself? Or does our
>> messing with cpu_exclusive_addr count?
>
> We're quite a long way out of spec on our exclusives handling, so
> anything we're doing here is in the realm of "try to make the common
> cases continue to work". The interaction here is that the event register
> spec defines that the CPU's event register is cleared when the global
> monitor for that CPU goes from "exclusive" to "open". Since we don't
> really model the global monitor we're trying to patch things up by
> doing it after the fact for at least some cases where we notice that
> that transition would have happened. There will still be cases
> where we should have set the event register and don't, we just hope
> they don't matter in practice...
>
>> However making the store occur always still passes the test case so I
>> don't have any objection if this is easier.
>
> Given that you're allowed to set the event register for any
> IMPDEF reason, setting it more often is always safe. The tradeoff
> I think is between "every store exclusive takes an extra conditional
> branch" and "WFE spuriously wakes up more often". As I say, I don't
> know which side of that we should prefer.

WFE doesn't wake up here, the event register is local to the PE which is
currently executing a StoreExcl - it just skips the first attempt to
sleep after the StoreExcl.

Only SEV broadcasts causes the other PE's to wake up.

>
> thanks
> -- PMM

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

