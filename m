Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7515B606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M2Bt91kW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2rp-0001Uy-Sm; Mon, 30 Nov 2026 10:00:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY2ro-0001UZ-Ov
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:00:32 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY2rm-0005GH-CL
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:00:32 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-6798eb0d190so8387659d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050829; cv=none;
 d=google.com; s=arc-20260327;
 b=cLPPywI9N/5oJGKTAawrM9qh3r9DBqQdv7pVFEWawt9QW/vr64/p9+Ol/Vd8O0nAIJ
 V1uuEaZHoRu/JpfGwK8pU1iv9gut1uoYSDuBn23K5knwvHog8kLBkUkamEwvX1J/36Hv
 DrRP0vgR/Jg3oV+vKfy2qcfQMd+5n59nM0/mo+Fqa+S67TzdTsTXDJ68CuuKkhSmHs9S
 lzZGdIVAnkM3EezrfAb5FfHB0SfMmoSjF4UUjDUVFjuwIC7m04CL0sU7kZJCgG8KCO80
 NWOrJ73B0SZ5VxpVJNrJ1nH1T7Dz7vM7H3qMSVjfNoh+U1zHrNEOdGBNDjldJ2M95saE
 pV0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NcwyUJE4UyRUk03I6o6GVQYi7zmdt9Nlzh2I7LNwhv8=;
 fh=d3QeICklPo6sjBWaIkEbwP8SCqw2pslJ7xZDTXXh15g=;
 b=A5WuV68fEPsEyuBLVM58OPAwospw75K+feO1rbO2d7k9wBxIvtH2kQRfVE/yWCd3n5
 qyDnvrQBmxzSbrjApluMg/It15QyMsm57INwD5SKGoo6FUwgFjO/vrtj1FBMLSzEtcZd
 YEVyXsfDnZkMGOimM7oJJOcZJE4/eNjLuiCB58+vLv59DGMubzon8z+QMg8PDIOdYuTi
 +pBoZ2MN8g+U+h8woeAF/dJqyukr07JFNd3N8/EU2q5CFbtwPXwsuQ+exT75jzPn2XCX
 wfhWYnGrqK2wS3pMp7tNH5BwVzO2wWES2Fy3V5hXdj7w5WCOYIbYJsGjl1m2hkfU4oXs
 RrZw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796050829; x=1796655629; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NcwyUJE4UyRUk03I6o6GVQYi7zmdt9Nlzh2I7LNwhv8=;
 b=M2Bt91kWGzW1/JhNFWCHeuqTirbq+BQweWTVC8w7nHDS3mFUEsYcoqMef6Lkiuc9zA
 d7ydC1OXVwfvxj2h4bkaVFgZHGzuHOM5NRBFKpMPv/w5/8xGfMf/Ye4HKugYU7OK46KV
 ZDb9AOOQF5bdHF2LrPZiO6Bas4OrIXmJKiMI/3VdiHKnhrfVuD0EUvvnpOLnmvRpRsmr
 9bKpun3BuUXYSwnDzlQ4161UKt1oeOcYuDTfayhPzBJwKnbAjX7psTNCCjWpuiINA+Zv
 TcxsB5IjICXb635zRBW7oAS8KZcOdykjZp9Ga3nhVSF6O2So3xiB/81XJzXzKuyqRgDw
 Lx8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050829; x=1796655629;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NcwyUJE4UyRUk03I6o6GVQYi7zmdt9Nlzh2I7LNwhv8=;
 b=cEHVziyn4J5NyFIff2JG7VDn2cwM3yy2hPOJi6JaFzliKbV0eUwrgbR644wG4/2X1/
 /Z8KzYbMgMn9FnOZQR/WM8Cy/TllFMTB9CIj6Pj+zAi/mN1TATQ5MUVuFamSEDULi0iH
 SJX4c6sd1eQhWhIKWiAB0yP5/BlGFP7qJyMrrVE50nHWrVG3Waymu0H0Bl99LBZIwIGA
 kGTTmVwCXMkfiEt0mLLYRSFeX5Ps8JbbHeRq/9qNwPbhwcab5nI2w4+CNE0tI4+xIWAH
 65AQkIRElM54sOpY3kodd2BUYRG/ZutkVJqBf5izwG+tRZDvF8Tb37dDCou+ckgDAZPL
 1gsw==
X-Forwarded-Encrypted: i=1;
 AL+hErFrJAqu3KuSSrbl06NYcqc6HwNJZ1mNmj3DE+EMxXkMKv4ElXYHsvoNFO8MMNI47f173f3TwPWq0fUw@nongnu.org
X-Gm-Message-State: APuU4Z+tzssYr3RJiZdcNTk95zqk1NXxm1TobgZUWo5k7g9q302rEKn1
 e83Y/EUMMRH/Q8xhcK41FcAeFM0/AvR9wueYQhofn+RMXrGy4XbUrAzT4hrLOgxlEe6IdcEOxib
 4sdKVRWtAoOp7PggOBoXvqiNMN95awHZTkoDkAJJr9A==
X-Gm-Gg: AZFdTZdPCiqsVvQaQN9KGDnyaniCpfOADn1eEJrXFA9XJpQ0ayfRzFYQMpacy8MAEIc
 wYYA9LeXTKIfpzSNbrbERXjo6eOebqG90iGIL2qtaiCH/wLzCCNYywO5HYU82Nf2njs78PpXbd3
 ROX0cewb1JVbgaa7XI/ysBtdYYeyAEifbmQ7VFwCdkY4RLTQ0Mnhu3/qELk09q0MaxD4wYTaqsb
 PI+o5C6OScBqKliFIQLI3lNEtE6cAQsIiW40Ui32oM5gm1enVEqCaA8ysBbNPzCLqLXN0/lUk0/
 JsIhClPZP5hMNn3iJ8fiLMW1bssqh4WHwNiT5Zn5Y5Nc/K+FsZKJ7I+Ccj97HOhID2uj6dzra8e
 k3jxIULdfha03hHucPxVlJMaLywSKWskIUcnat/RUrKDz7zrn1He8EN4RpBXwpdpCcIfXW6X1EG
 kmKCY4RoyMZ3TfIziSDiYu
X-Received: by 2002:a05:690e:1444:b0:67d:ab84:3bc4 with SMTP id
 956f58d0204a3-67df42bcd07mr14122572d50.4.1796050827264; Mon, 30 Nov 2026
 07:00:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
 <CAFEAcA9hm7zA3cL-VBDevT5B6bhwOK18RgjDCnWfE3047mwzrQ@mail.gmail.com>
 <875wxe5sou.fsf@draig.linaro.org>
In-Reply-To: <875wxe5sou.fsf@draig.linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 15:00:14 +0000
X-Gm-Features: Aa3M54oCgjYOXI7InsSZMaf6HW91_Lf3tAMORWyhNFB5hSvYoZ50pvgTSvwSzf4
Message-ID: <CAFEAcA_E4kgXJU7SeaH4SgZQ3LYUBXwPBj0qFYFPOBVNUeCHuw@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: Frank Mehnert <frank.mehnert@gmail.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, Frank Mehnert <frank.mehnert@kernkonzept.com>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 13:56, Alex Benn=C3=A9e <alex.bennee@linaro.org> wro=
te:
>
> Peter Maydell <peter.maydell@linaro.org> writes:
>
> > On Thu, 26 Nov 2026 at 14:33, Frank Mehnert <frank.mehnert@gmail.com> w=
rote:
> >>
> >> Since WFE may sleep on A-profile, a WFE executed outside an exclusive
> >> region halts the vCPU until an event arrives. Lock code commonly
> >> branches back to WFE after a failed store-exclusive, for example:
> >>
> >>   1: wfe
> >>      ldaxr  w1, [x0]
> >>      cbnz   w1, 1b
> >>      stxr   w2, w3, [x0]
> >>      cbnz   w2, 1b
> >>
> >> The store-exclusive clears exclusive_addr, so the following WFE sleeps=
.
> >> On hardware, the store by another PE that made the store-exclusive fai=
l
> >> cleared the global monitor of this PE, and clearing the global monitor
> >> sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
> >> completes immediately. QEMU does not model this, so with interrupts
> >> masked and no event stream the vCPU sleeps until another PE executes
> >> SEV, which such lock code never does.
> >>
> >> Set the Event Register when a store-exclusive fails, in both the
> >> AArch64 and the AArch32 translator. A failure for another reason cause=
s
> >> a spurious wakeup, which the architecture permits.
> >>
> >> Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile")
> >> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
> >> Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> >> Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
> >> ---
> >>  target/arm/tcg/translate-a64.c | 7 ++++++-
> >>  target/arm/tcg/translate.c     | 7 ++++++-
> >>  2 files changed, 12 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate=
-a64.c
> >> index 49472f7d97..45f3b3df03 100644
> >> --- a/target/arm/tcg/translate-a64.c
> >> +++ b/target/arm/tcg/translate-a64.c
> >> @@ -3531,10 +3531,15 @@ static void gen_store_exclusive(DisasContext *=
s, int rd, int rt, int rt2,
> >>          tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_val)=
;
> >>      }
> >>      tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
> >> -    tcg_gen_br(done_label);
> >> +    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
> >>
> >>      gen_set_label(fail_label);
> >>      tcg_gen_movi_i64(cpu_reg(s, rd), 1);
> >> +    /*
> >> +     * A failing store-exclusive means the global monitor was cleared=
, which
> >> +     * generates a WFE wakeup event.
> >> +     */
> >
> > We might add "Architecturally the wakeup event should have happened whe=
n
> > the store by the other CPU happened, but we do it here."
> >
> >> +    gen_event_reg();
> >>      gen_set_label(done_label);
> >>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);
> >
> > The architecture permits the global monitor to be cleared when a
> > StoreExcl() succeeds as well as when it fails. Given that gen_event_reg=
()
> > is just a byte-store, we could also unconditionally do it after the
> > done_label, to avoid the branching around. Not sure which is
> > preferable.
>
> Isn't the global monitor subtly different from the per-vcpu event
> register in this case as we are modelling the effect of it being cleared
> without properly modelling the actual global monitor itself? Or does our
> messing with cpu_exclusive_addr count?

We're quite a long way out of spec on our exclusives handling, so
anything we're doing here is in the realm of "try to make the common
cases continue to work". The interaction here is that the event register
spec defines that the CPU's event register is cleared when the global
monitor for that CPU goes from "exclusive" to "open". Since we don't
really model the global monitor we're trying to patch things up by
doing it after the fact for at least some cases where we notice that
that transition would have happened. There will still be cases
where we should have set the event register and don't, we just hope
they don't matter in practice...

> However making the store occur always still passes the test case so I
> don't have any objection if this is easier.

Given that you're allowed to set the event register for any
IMPDEF reason, setting it more often is always safe. The tradeoff
I think is between "every store exclusive takes an extra conditional
branch" and "WFE spuriously wakes up more often". As I say, I don't
know which side of that we should prefer.

thanks
-- PMM

