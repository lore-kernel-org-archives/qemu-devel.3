Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5884B606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jUFq66uB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYmXH-0002Gw-FK; Wed, 02 Dec 2026 10:46:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYmXF-0002GX-Tw
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:46:21 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYmXE-0002ub-Ba
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:46:21 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67c58f18765so10517779d50.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796226379; cv=none;
 d=google.com; s=arc-20260327;
 b=XE53JA48dEJld1LWGgbEUjwaMOOQfJBVxVH0zD10rjbdUC0DdJpCNDyl14fTOy1jRg
 NSHWieIDros65xPUsZ1lz8rLp194j9rUJfJKKdmVvgEtveQ9GxzWHttUAQxBpRvTXlOY
 8dm5A5BhACTdHcx5rL8kFQBTBZuy5F4JwMZ8KrXRFD3MBZdnifRJzTTgVAxVp2/qzhFV
 hGjmztnc4/adSaEGNo3vl5IWCFN4QUC5Q4xxklHpoqouNIQPG5rZE7+0teslqK0d4qiC
 CWCSXUBGIm4wFgfHNTm6viAvUBVrurPjt2PX9STohiXxngtNORmA9OFNT1M93zCSrua9
 qp+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Ea6XI65edBhdQr8vwHReNcwXSAkxMbk5B9FLkxqp7To=;
 fh=fDeHj88bRsCzjEemRASgDhQM44mpqzRUowDRjYOibbg=;
 b=qqWitwDuZ2s1jV8b0YtEmtJWGitnDXzG3VwoiLc3bawHn50nrpNLfIX6c/RJcDaMUb
 FizHl1rZn65J+6x0fA9b1tu/a08s4z1hvzLHHf0nrRDrdgyU4xgbTNvUKdwF18Pur0gk
 AkY1pc5c30ix5XllcXC1SjJmknKTXGiCVJHoc0E9GTkbUeskSz3CmGk25kul07HaM/Ou
 QuS7Q6f4KzMR6BL7MB1JLV54bl2EJY2rb/+1MPDVsT9NVwlRvCoUiDDluXzuO3Q1pIsX
 XjmzZvlJe/wl61/TARss9CMjkxHb17jSLhr7rt8KLAkg13D9zdeJsl7Srz0gpxLFlo0t
 tiPQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796226379; x=1796831179; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ea6XI65edBhdQr8vwHReNcwXSAkxMbk5B9FLkxqp7To=;
 b=jUFq66uBtLwPAnAeFElWjW+IlV1XaWNrzqSRwmAabvURe1RgE5AtbNS5rUanUs05pv
 i0xg0b/bSe33Bm4gZWb0LA/3pUV7GnAzA3XqoYYcpZ2QD4sXlXZKTFwiU7UCSg8HdbJj
 xnvmi78FeRLxwG9+BjoDXPXlu2gVkRm3OQVNLcdGxZ5ZK3PZZufI8L6jJ0F+oiVb8Uhd
 V4Y2gN9Ch4MfFXg1q6+2vU8e1i3d2QULkq4IKGsTEp/GgyUi2Z0OOeNlGlyHPTTQljEz
 DJaUOhe5ZywmE3ySFXc3OcMtPWXZ2QDY8HbdhMYEmH4EaRNNdtIF3ZEiMkgm0DAC9wYV
 y0sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796226379; x=1796831179;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ea6XI65edBhdQr8vwHReNcwXSAkxMbk5B9FLkxqp7To=;
 b=RFUWUqYrd65zQPQ7DaETewXw5zpyMCaA4ozGGfJBwTFYIoP+IsnubFYxKv610zaPyR
 cwyCDhEIBm57YraMJyB8TvXtQs7aI4CG8OFWTioESLb9w8K5ANlBDd5f5SRYmHOJZROJ
 9T0RlMCpyWL5HpjncdY0CrmkgtIJIegfKlHLshdXPv966xf5IuhMOy+HklekxV0bO7Ku
 OO5DZlJPhz0W8uS1c59U1IMqEHlrwFZose++iKFezl+s6vrvMw10A3SRqjymAsS819kS
 l5drFoLI1GWYqx0/aHtx0gFmOJImm0aZm/d8YF6uR+jxT/Zm0uqJclPiBFSgOzdXZWVv
 1aug==
X-Forwarded-Encrypted: i=1;
 AL+hErE4Wu8ilO4dKGxT5RxuBkYLOT8Bkt08y9d4kdKxQr3a2hZksf/zLU+EceS9VEyANG/vXV0+v3KTPuaa@nongnu.org
X-Gm-Message-State: APuU4Z8hWNp2KOnuHrVensQgPFE8j9k+iTTDrHu3+IFeE6IW/CZQQd9I
 5NX7a6+JHarPh4nezR6I8WDUmRNyn+w9XSEe6G/rlAskz4MbJJT27hmu6PKzYy5uSVfCu8gnB9E
 u9cJZLN8fZxlWpaKsgKEJ8KgpyogvSXThftuefrdFdQ==
X-Gm-Gg: AZFdTZdRQHMRj4kNwrHLo+IXXxGcFyUnrINvz3/GtefMI2/0Aq+hQrq5uG9Et4qbghO
 Kv188Bdzf/I7nfx8EWFdNNbl4nzwDHy4SI3MSXzlSE76ldnVxIvWzStPOrVNut+3uomuFsElNmt
 ytL+BjUKMK4P2xyjx8M2hoUeCyaA8mKBPrDRInE83p3xx/YXu/s3BHsI28Qr6v3fBmLzqkXGAt4
 7pFpoLCiRWHOorUGfqfS1sOUE8QaWEZgRr8gnSu2Sz5LCaLfA7Z3qT0Sfab8t6OgNWbgsWI9kZW
 17lUNYQ55tWHJyeZe/64WasWYioPGab47CvZSLTfZ2EZlsDBqWT1Hq2OLoFhL0NH9z8sLHh8cpW
 pP1F2NJWGl4wQxJrqOTplh0TxAcIxYk0Z/1ybQ7EZOAXMK0F3yAZE1dX1QT+1GTDyqu4YWp1v7j
 EvxetYVO0W/hIPN0IYbMBm
X-Received: by 2002:a05:690e:d5b:b0:67d:f1f8:d147 with SMTP id
 956f58d0204a3-67df443b9cfmr12910959d50.42.1796226378738; Wed, 02 Dec 2026
 07:46:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260209115846.2276651-1-jim.shu@sifive.com>
 <7be3b4f7-7516-40ab-8a95-b3b4a2aea095@linaro.org>
 <CALw707rbMvg1mf1S_3qiqDWbZ0qjzgx4UJ9pUGmQODKWttKFyQ@mail.gmail.com>
 <08c5f243-5aaa-4fe2-bc71-6a3fd9a1914e@linaro.org>
 <CALw707pP_5a_EeUQLRw51nLCoFo4vKkKPGaVtJJdWEqR8K-u-A@mail.gmail.com>
 <CAFEAcA8V-eNMTF6dmR2AHwSjWj_MWaijgG_inepf62BRLYo8DQ@mail.gmail.com>
 <CALw707pb5iKy-CAnVn-npdP8NRGwaz+yZKGi2ZbjafqNLNJtKw@mail.gmail.com>
 <CALw707ozF4se+s7CUYNHY+f7xHCc5mqMiQQf+GK8eM1WrjN1qg@mail.gmail.com>
 <CAFEAcA-O1OsvisDF9CiFXvKS-2FDG=+mrxU27w+HfyQpRiF1eQ@mail.gmail.com>
 <CALw707rzojpHmatHeP5LJqhEcvd8ZiU=a2+EC23H3nvS=yZf1Q@mail.gmail.com>
 <de3aa31c-ae07-4e6b-adad-630e7e6fd74c@oss.qualcomm.com>
 <87jylr3nv2.fsf@draig.linaro.org>
 <dbfeb597-3959-4d28-a9f8-9f238ee63855@oss.qualcomm.com>
In-Reply-To: <dbfeb597-3959-4d28-a9f8-9f238ee63855@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 2 Dec 2026 15:46:06 +0000
X-Gm-Features: Aa3M54rcs1HQP-YwdzIMJQnw3WGKoURd6-tTSepUWG9vPv7D06K8QSUjGxLrR8I
Message-ID: <CAFEAcA_Kc_Q1F_2TPZqoPs4rT8h8cG024Nrep2FasP6vNqgGzA@mail.gmail.com>
Subject: Re: [PATCH] exec: Add RISC-V WorldGuard WID field to MemTxAttrs
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Jim Shu <jim.shu@sifive.com>, Richard Henderson <richard.henderson@linaro.org>,
 qemu-devel@nongnu.org, 
 qemu-riscv@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Xu <peterx@redhat.com>, David Hildenbrand <david@kernel.org>, 
 =?UTF-8?Q?Cl=C3=A9ment_Mathieu=2D=2DDrif?= <clement.mathieu--drif@eviden.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, philmd@mailo.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb132.google.com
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 14:58, Daniel Henrique Barboza
<daniel.barboza@oss.qualcomm.com> wrote:
>
>
>
> On 12/2/2026 8:48 AM, Alex Benn=C3=A9e wrote:
> > Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com> writes:
> >
> >> Hi everyone,
> >>
> >>
> >> Sorry for arriving 5 months late.  From what I read from these discuss=
ions this
> >> patch has no blockers and all we need is probably a rebase and a resen=
d as soon
> >> as the next merge window opens.  Is this a fair understanding?
> >
> > I think the general idea is ok, did you get a chance to look at my
> > previous approach that I mentioned up-thread?
>
> I did.  Seems like we can use that MemTxRequesterType approach, or someth=
ing
> close to it, to handle this WorldGuard requirement. Jim, care to comment?

No, that doesn't sound right to me. Alex's MemTxRequesterType is for
disambiguating different uses of the requester_id field (i.e.
"who is sending this transaction?". The WorldGuard information is more
like the existing Arm "space" field, it is "what are the rights
this transaction has (what can it see)?". If you need to expand the
use of requester_id then we should work on the general lines
Alex suggests, but my impression from the thread was that you
don't need that. If you don't need it then we shouldn't block
the functionality you do need behind reworking something that's
not really related/required.

thanks
-- PMM

