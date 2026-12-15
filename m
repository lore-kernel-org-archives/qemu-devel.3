Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C02606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VwehhXLr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUel-00011O-8D; Tue, 15 Dec 2026 10:41:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdUeY-0000wn-At
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:41:26 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdUeV-0004GD-W8
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 10:41:22 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so9590115e9.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797349277; x=1797954077; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ammwKSL3Lcv6e80R2YBZLwYTXh6BA4A4M/C8MLfsW70=;
 b=VwehhXLr6KeQEaU9DEZ7OtT548ZzmgppIYLn5zn5VX0wY/gqmYLDZNgtvHYFCHlmaz
 aMHlaUaCG6InpkvTN8aQ7tM4dzT2QuGkKLGErSjlng7bLP6wqI+IEiRh++xPlCohf5as
 26JmscAoRIb0eFHFggHJfSr7Y1rEGLGlB/4IikSXx3yg177rwtv8ceoYMAItM2PtKEzU
 dliIakGehAeVCtFO1URsPWFSz+5XHEWTsRTQhNIW/LDR6VePAZ0eO6+onYCGhjYKsBBH
 EJbMppUC1s0RAX05MN3jGuI+5zPF/qKM0y+RwBFqyaVgjQ9kjbtDYXGGRvMD4N7Ys5Nk
 AnpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349277; x=1797954077;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ammwKSL3Lcv6e80R2YBZLwYTXh6BA4A4M/C8MLfsW70=;
 b=zlcHCdgUxO84ykR0AAAW8E4HnihD9PfiaApEwMYDL343RlV6mJn0Dy7TUTNKfL516s
 VUbj5bbExWwnrpxb4S++JElYVjbl5M6j2x+/yCWyhkKGaB/pUbLda27wahc6jJS4KlGr
 H7x6DwyotzPIYgLZSW1g2fvMLRQhsVO01fcDA9+tReC2y1tDUTBdM4L4IhADMEfWiTpu
 H0fSd2bLTOw7yCsI8B2VdXEzv85K8AE6DSg6goOX4mdFR32AFKTTnDvWkVV0KZ0/vehN
 ImR/naDy1QzlX/kPsIhmnjdFEyYRtUJylk1rcQQQnLL2ZsEgYCyHzmcYeEjmQrXyll83
 LQxA==
X-Gm-Message-State: AB4q+uFxizqw9d5pQ0PPno09H7FMzervl98AiaoCA487pZJfDTCyvaGN
 ogNslCMgQdCW0jDU4fur2DFf7hIad3lAdg7Cx7zAL9kvVG8lhTQTIZJbhWKY409dn94=
X-Gm-Gg: AZFdTZeA5fCXY5+FBLh58pmIV4L5Szg/vuj+Dc+7qxHhgh52rvh1owzOvaDz5U4CjCc
 TNbyExR09KJcfq+h1LqlIQTl5Y1Leg8xgv5KT8uiUT31Qg8s/2zDY/0tgHkoF3fPPfhdvnWOXyE
 v22iEdWq4IqqIORaEU/fy2oryoDlQBdqwvOOXJzF12I6aFK5hILArM/d+jZoa5m/Lu4cp2X75ER
 pzhDlPe0Od+ln9ydiPvcQTvRAMFI2FXb8Hi7xzbS9ZbbDzzf9vm6GmaW5FxpnXAhe7pYUOvhmdr
 CH1IHMxgQxsDpAWXprj3WPiC8TYpUo/4Gx80YaEZVh78pisialhsVuW9rwxQ9f6K7W68MikMhCM
 I+gTStIOAJ6B79r7+z9V5Ap16eJPt5nz+Ev2CunAMqbseFjrboYIhqT6crvOwHBmURGGyXbfJiC
 RImggOFhEtEBUY/Wolxwv+rB1mDByE1chob2D/k/yhy60E4qt3KxoXAckEGfDGqFb/bpoupqANB
 tIfn85gq+vu0067eLK8B/SPh1AaT6JmG2a+G4q3XdH30/b288JGPmxRms+VAM7UFQjzYWJRg9hH
 iDnH9IB9g/mVZdOm3TCEJdu21OoeJNV7wW6HBDdM+Iqdkr9Y9A==
X-Received: by 2002:a05:600c:4e14:b0:4bd:811d:5862 with SMTP id
 5b1f17b1804b1-4bd811d5dc3mr140812985e9.6.1797349277188; 
 Tue, 15 Dec 2026 07:41:17 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b546fsm88361125e9.12.2026.12.15.07.41.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:41:16 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id E9EC85F819;
 Tue, 15 Dec 2026 15:41:14 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Ole =?utf-8?Q?Andr=C3=A9?= Vadla =?utf-8?Q?Ravn=C3=A5s?= <oleavr@frida.re>
Cc: qemu-devel@nongnu.org,  Richard Henderson
 <richard.henderson@linaro.org>,  Paolo Bonzini <pbonzini@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,  Zhao
 Liu <zhao1.liu@intel.com>
Subject: Re: [PATCH 1/5] accel/tcg: Test for clean pages under the TLB lock
 on fill
In-Reply-To: <20261215140056.23902-2-oleavr@frida.re> ("Ole =?utf-8?Q?Andr?=
 =?utf-8?Q?=C3=A9?= Vadla
 =?utf-8?Q?Ravn=C3=A5s=22's?= message of "Tue, 15 Dec 2026 15:00:52 +0100")
References: <20261215140056.23902-1-oleavr@frida.re>
 <20261215140056.23902-2-oleavr@frida.re>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 15:41:14 +0000
Message-ID: <87zeu6h7qd.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x332.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ole Andr=C3=A9 Vadla Ravn=C3=A5s <oleavr@frida.re> writes:

> tlb_set_page_full() decides whether a writable RAM page needs
> TLB_NOTDIRTY before taking the TLB lock.  If another vCPU translates
> code from the page in between, tlb_protect_code() clears the dirty flag
> and flags existing entries before ours is installed, so the new entry
> lets stores to the code page through without invalidating its TBs.
>
> Do the test under the lock.  tlb_protect_code() clears the flag before
> taking the lock to flag entries, so either the test sees the page clean
> or the entry is installed by the time it is flagged.
>
> Signed-off-by: Ole Andr=C3=A9 Vadla Ravn=C3=A5s <oleavr@frida.re>
> ---
>  accel/tcg/cputlb.c | 15 ++++++++++++---
>  1 file changed, 12 insertions(+), 3 deletions(-)
>
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index d79eae5..de56e05 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -999,7 +999,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
>      hwaddr iotlb, xlat, sz, paddr_page;
>      vaddr addr_page;
>      int asidx, wp_flags, prot;
> -    bool is_ram, is_romd;
> +    bool is_ram, is_romd, may_be_clean =3D false;
>=20=20
>      assert_cpu_is_self_or_stopped(cpu);
>=20=20
> @@ -1046,8 +1046,8 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
>          if (prot & PAGE_WRITE) {
>              if (section->readonly) {
>                  write_flags |=3D TLB_DISCARD_WRITE;
> -            } else if (physical_memory_is_clean(iotlb)) {
> -                write_flags |=3D TLB_NOTDIRTY;
> +            } else {
> +                may_be_clean =3D true;
>              }
>          }
>      } else {
> @@ -1079,6 +1079,15 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
>       */
>      qemu_spin_lock(&tlb->c.lock);
>=20=20
> +    /*
> +     * tlb_protect_code() clears the dirty flag before it takes our lock=
 to
> +     * flag existing entries, so test it under the lock: either we see t=
he
> +     * page clean, or the entry is in place by the time it is flagged.
> +     */
> +    if (may_be_clean && physical_memory_is_clean(iotlb)) {
> +        write_flags |=3D TLB_NOTDIRTY;
> +    }
> +

I don't understand this move - how has the physical_memory_is_clean(iotlb) =
been
serialised by qemu_spin_lock(&tlb->c.lock)?

>      /* Note that the tlb is no longer clean.  */
>      tlb->c.dirty |=3D 1 << mmu_idx;

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

