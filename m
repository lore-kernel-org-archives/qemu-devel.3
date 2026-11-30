Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E03606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=snXhOBy1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3us-00039E-D5; Mon, 30 Nov 2026 11:07:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY3uh-00038S-BR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:07:36 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY3ue-00005t-Vl
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:07:34 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db1f6f50eso11067474d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:07:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054851; cv=none;
 d=google.com; s=arc-20260327;
 b=o9yMt2uRnxa6ffyc2fSGNSRrdhnGQG5CunKiGmXdrVpBSLjULBR1phGW6wHi7hdg8w
 wqi7pUr1919ecdED4tqiStiBl0OqjkYTWv9CdBt8oXp3OxJLumnGsyRBRaMzdSkeIv1N
 mgXz27k2/FkpV05Hz5TAwFOa5XgQ4D9D9mWzGO+aHUI7BXTMoa4GXlUqbVqq8Dt2dKQN
 WNefRcpPtUH9O6YwrgU3bN7UHlklHHk7K+RxSBFcSljiH4whGAVklA+7OSHZudKfWp8m
 PsyT4vmphR+lLouwUdVHIYpgV6Jg+qepw9aeSVlHQEsaH9+jlopHFwiCTijScJEOWjQ6
 ln2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nANOla8E+Kj/lHMUHh/idHx0J3r01soH+bqbppHc8Kk=;
 fh=Ng+SCD32ssbOJ4v+53pqIdEnltvLLxIIFX2U76MU330=;
 b=gzoN2MPwEV8UrCUWWGNYZJpcQEVgl0CucWt/HVfkZmw7W6d53KDl+MpZV+7fYD8j5/
 zl7vP5Q9wP0d5lGI9UJxhlKLYX3cJ37WTZcmaZ39vOF2Rj8XQmrWe495+hKzoZBsBssU
 rimNulGNDadRDqzZgbZxnQxZepEoJ676P9kBqDvgZO0k02RbDNND5/g8hU3OT480pFW9
 fQXxQwhJtU+uRjCpIzmflHQeXeIO1Kkn8gAfSttGDT5DgvIZXQnQb9/9TrNUw4ut0D6a
 BmFG6Ra8ouL8Sj7Gjb/KB0wvfMnd2/BGuGGy1BgA/Ftc7MHNi4leu+f/UDH7LhXkNDgK
 gHmw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796054851; x=1796659651; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nANOla8E+Kj/lHMUHh/idHx0J3r01soH+bqbppHc8Kk=;
 b=snXhOBy1yWeunYriJ2MFec5bP2D87RxFP1dOvGqlAC6KBn40Jt704SV5BHu8nOU6RN
 IWBxxAm3rw8iF9okNn22BXCy4AxK7ohGW8A4afzcgNHNm1yMiNkBNVB6Gh+ptA7YY40m
 RSRmrCPkE2khp5YOH3F9tbdfTg4NUiLQxtlHpSlcQPbe0udBTNPTlDil/0PRDpCBY+5/
 j+1cVJvui9SBYPDqYcpkg52CCuRp4UdK6Vw/WMI+O+Abetc6uH1JCrRBaO1NVXcGC2XB
 B/0EdxhvfZNLMH7yvDTcV0eR6DM7L++41gVwX1HwvUro7BGf6BaVEKyZcwCkgsCaIPQH
 rYBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796054851; x=1796659651;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nANOla8E+Kj/lHMUHh/idHx0J3r01soH+bqbppHc8Kk=;
 b=P4bSN+KCceU+XDj4M/soV2fiID2q2VxqwTDd22Wl/75S5aswFVPeKJcFuVXtZCwgEh
 NBkbxNNUopNmYXiAROq63WHKtC3ttQ48LYQiK2oKLG444uYxHqINlb/1D2f1QK6Vu1VX
 8vfp11rnnUAZBo5ROJd23DyxEJ4B/GBbg7+9mc5Yotw5H7/+ZmXt8qif+BQ00za/O0P6
 l+JNLHvJ7LLbZ3tGkfHUz1meWVBJRzLOWpDQ18Wo6G9hzVSo+BIfR3u++GhqerhgKNOC
 tYI74Ob5Ue8so2MZd3dep5xg5MrfV/wquX9TEtnVsUp01G6aDlNG7Qrdi1Y0YR7Y6Swy
 YO7w==
X-Gm-Message-State: APuU4Z92mM7I5xCLqxRYrCkRVY4OiDbqyozWmkfMdOE2y7ZfFhJh4QKq
 TX9E9I0PImgHjWktFKp2MoXMgmNCCpxOsbsEfQH0SyGuW7TxeRQJBH7OCCKkwv3OF8bY3wtejiq
 Oj0NUm0T39kxg+1EMXkPKZeymXODr1SMXo3papfA3Ug==
X-Gm-Gg: AZFdTZfz8zW9us1dG3VyikTRZ3VCTIBV8ptu6XNom6zhUgvAdit7H+FuOcWLLSKw6J0
 xp6xCKCEZ4AX0kfVj/Vi+H/mndAe6OsmGzXAFZASdCg2t7ypSu7QbKUDNbhfjEbEx+PUcoTnkt3
 XzTcwxN2dPNAKYYUuGhf5LEt0BpHgLag1ZckNIij3Gnhoanw/SEwvWfLsmlsANJiXEu1HLwzzVV
 PuiIa9WTkKASw7SBmf5sax0xuw0Lm9REiZapDSQA53D+DE/AVFvo5MO1EQ1LffLnWkCS6Es4DKD
 mTJerY9GMXWYBcB76gct7TJL4/ICuEqYyP7IxMVAgICMjjEtvKdcKbQ/ccmhDhmtIWLFNgdxmkO
 gKsw76qejePPqsJdLOayEj7PSo3D64hcX4dQxpxM/paPybVxWv+UmKmb/ADYbJxg+PVU951flKM
 hN4tXtR+uCtpW36LPRwol8
X-Received: by 2002:a05:690e:13cf:b0:67c:17fb:eca8 with SMTP id
 956f58d0204a3-67df43d06a2mr15789097d50.32.1796054850979; Mon, 30 Nov 2026
 08:07:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127144439.627586-1-peter.maydell@linaro.org>
 <20261127144439.627586-2-peter.maydell@linaro.org>
 <9f89b34e-9a32-4ee8-85c1-6fef7edea491@oss.qualcomm.com>
In-Reply-To: <9f89b34e-9a32-4ee8-85c1-6fef7edea491@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 16:07:19 +0000
X-Gm-Features: Aa3M54ov0V0IVUtw8wTwZJ5la9hpfjk_y-_0PEi2Q0kfxFb86RmwIanr4tYWFw4
Message-ID: <CAFEAcA9RPohyVUSLP5Z4914og1r4VThWXOY7q6FV6o-hu=42_g@mail.gmail.com>
Subject: Re: [PATCH for-11.2 1/3] hw/misc/mac_via: register VM change state
 handler once
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, Laurent Vivier <laurent@vivier.eu>, 
 Nicholas Piggin <npiggin@gmail.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-block@nongnu.org,
 qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 15:52, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> On 27/11/26 15:44, Peter Maydell wrote:
> > In the mac_via post-load function we register a VM change state
> > handler callback, which is a one-shot (it deletes itself when run).
> >
> > However, loading twice before the VM resumes means the post_load hook
> > adds the handler again, overwriting the old v1s->vmstate.  This can
> > result in a use-after-free on resume because the first-registered
> > callback does not delete itself (which is permitted) but the
> > second-registered callback (which is not).
> >
> > Follow the pattern used by vapic.c and only register the callback
> > if it has not already been registered.
> >
> > Cc: qemu-stable@nongnu.org
> > Fixes: eb064db94ccd62f054 ("q800: add a block backend to the PRAM")
> > Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> > ---
> >   hw/misc/mac_via.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/hw/misc/mac_via.c b/hw/misc/mac_via.c
> > index 26ee230dcc4..dfc7d304ffc 100644
> > --- a/hw/misc/mac_via.c
> > +++ b/hw/misc/mac_via.c
> > @@ -1192,7 +1192,7 @@ static int via1_post_load(void *opaque, int versi=
on_id)
> >   {
> >       MOS6522Q800VIA1State *v1s =3D MOS6522_Q800_VIA1(opaque);
> >
> > -    if (v1s->blk) {
> > +    if (v1s->blk && !v1s->vmstate) {
> >           v1s->vmstate =3D qemu_add_vm_change_state_handler(
> >                              via1_postload_update_cb, v1s);
> >       }
>
> The logic is a bit convoluted. Why do we call
> qemu_del_vm_change_state_handler in the handler, and
> clear vmstate there?

This seems to be the standard pattern for all of these "flash
or similar RAM-like device backed by a block backend". They
need to update the block backend with a blk_pwrite() after
migration, but can't do it until after the migration is
complete and bdrv_activate_all() has been called. So they
register a state-change-handler in the post-load function, which
is intended as a one-shot callback that fires when the VM
is first resumed. The one-shot part is achieved by having the
handler delete itself when it's run. (Clearing vmstate there
is not technically required I think since we shouldn't end
up in the post_load callback after the VM has resumed, but
keeping the invariant "vmstate is non-NULL if and only if
there is a handler active" is easier to reason about than
leaving a stale pointer around.)

> Can't we just call pram_update in via1_postload_update_cb,
> eventually checking v1s->blk.
> Where should qemu_del_vm_change_state_handler be called?

In the handler. This part of the existing code is correct.

thanks
-- PMM

