Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD7A606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 09:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJ3ZhPD8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ3II-000420-EI; Thu, 03 Dec 2026 04:40:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3IG-00041E-Vo
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:40:01 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <drifabdelmalekmohamedsaid@gmail.com>)
 id 1xZ3IF-0002av-AP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 04:40:00 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c51c294cef6so817518266b.3
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796290797; cv=none;
 d=google.com; s=arc-20260327;
 b=jR2G4wn9cB1nvFyp2t6gM2ZSl7Quwmgw8j/2lg7Jn3e8u5SIiUm46nP9wJfhOSOw6G
 YmrPi55ugaM0HJKeq/gHjrQjuAfpYeMEsR9ZmRrIRHRBS8IUOrXOqzmlDo4czcp+hzIT
 fwjv4Xyk/Go7reB3S50U70yMgVuxX5WTmVe5qdM8nr+uF6pNZxM2+kq03u4maXzV2oEc
 YwQxJuCwNQ7+lY26pFfmLtVk625zxNcTrOz+DSiOFjwYGDCMwHOpNfl6zVubBHifsNPQ
 DXy62v2wWmVLbwXtqW35/A4ZAasCkVgDmILV9SrBcX89zruXn186a+ZtQeRJLyAZfG49
 aJ1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6o9OQSMmF7qBS5l53c1Cxpzy7ewhTVi4A2BB44kEfSE=;
 fh=H51xl4ogd4TN10lhvWEHwiX2g94PvysPj381n/N9mUI=;
 b=o+HSazZz+hxJLi1/90Jy+xfa7SeXgRJBhjd1Ax0q9xctpqidzwKSQ/BzxbvdAbtPFB
 jQUg+MTNz+hv6vkrEkP6nqhTSEgzKQeBZKDmAVnAfCL8ouIc7ysBVjXEfcc6RwFJJe9q
 h63v+AnGP7dm/5e8GpoypSO/4JHgUaG83WywB1991ByBakwh1p5Zyvk0r38vNwnTHyb3
 bC4cJl1+JYoZkHErCXathqXcL7TjIHDGidWLFN2t0p0MDxW0OWnb43H39P/tpjsutW5s
 ca/ZjFhmnsaJUdK2fJ1guxpz8N7uaFh57PXT2bmUgDsc7jq6P2rMOfy3M7NfHUQ/OzN9
 ckvw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796290797; x=1796895597; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6o9OQSMmF7qBS5l53c1Cxpzy7ewhTVi4A2BB44kEfSE=;
 b=kJ3ZhPD8Q9Rqxw+yU+wiC/D2b8/P7Wsn6R+e1EEZwYoq6N8oDdpbWGxKgL+z+SA/ny
 o2IOMDzDCJW9y4yyY+GzFAsLgbFZfihTu21M3BD8jsDJs/cT1Ah/X4PbJWn7d/jJjP1l
 sEH+Nmzmfsn2bvCwSrbUIgFC6J4pJSr/3NOePA1jafZXxI5wPAdaKZ5eybN521XRz0x6
 gKTBp2mLHbIX+aYXT3AamfGqgDHE3SUfyTAnQAhtHwJJnojXteSDBOkj4Q4Bw4EG+FKM
 +8DdifghV+rnYkyMI++Q1MCRvYq73aOz3x5NdMkuhQg1YdqobjzgLVAhzJ2W8QL/uYQ6
 kT/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290797; x=1796895597;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6o9OQSMmF7qBS5l53c1Cxpzy7ewhTVi4A2BB44kEfSE=;
 b=AShxf/BKycJiKJ9cuyz0YB6kXUcYcO7/2rw2a61KBIqZmSyQx8pj6QFRfY+yUz682L
 GmSD1TeUtWgiDjbFibTRWcwV7HWJomvhTlZM5be131sYQY7zSZK22fPCE7bJ5iZfSoZZ
 02a6QFsIjdSuJTExmdY9Z5Ffy+GMnwjAjHLNP3UQ4hAl0aJcDUx6AjbufnqISgA3ykNT
 0wlbS5HaWI73mNTL9f9wf1wVQxXVuc2o2iM3WpjFq4w38LurXwL2V9o8WjaqU+nry3gI
 bn+obOQoLWaQM0yCRAQHw+2xHpI9P2uFsxxCVf8ItDEUlhDtcvwy0Jycx2US7mS9TZMm
 0Ibg==
X-Gm-Message-State: APuU4Z+n6QA4beXMX91QCgm1yxT2EtGR5IIc0i9b5dviWvUPlYM8+41v
 kyWIBae6ABc6Bcq9A821/+93NJCPL1Uwkpn9yD9MfzNGp/aQuo0m/jGJpXv6BA8mnw1GGrzUeK+
 cn1b9uIOBhN1ZYbrIACacGp1a0fEBub5HYLyL
X-Gm-Gg: AZFdTZfRodEYv8J6as8xvs2DU/RMK8aPvdlEVPHDulyaHFhl5B03fCSFSDUTWrWbySV
 hC/NWKIJ87tl9lq/t/yBvPfY0f12IuQdPF6u08MQ5uHPbHqj1jH343E297DeeA1YLIac2oMoAWw
 hFioTYg+yB/qhGpxKNBwMAWx4Xpw8KNcCm+rCm6kNttx/cLD3XBUULegqzxmTIGFp5ktjubP9Pu
 rIlKM1ahAocjHSu1Z347Q7NSD3EkK6JZ7GLyE34tVvGCdag7tVho+DcIJRSTCUXWk4kEfumJqWI
 IbD8kXUTIprmvK47lsiGciUl4fho6EM3kmorS47oCYeTTseO4BU2vQyvEbR4sNug+eb3Dz0hieP
 6nvt7Dl4g+xZPRvmo44lLAl31WNqi8rJBkGvXL1U6sI1SCDR/igJQUmQFeIst8NKmmz8eSP/2qi
 eTUwS2bWwQuWm+KHUbeStpakzJ9TXJ8EeDcEqF2dM=
X-Received: by 2002:a17:907:b053:20b0:c49:8fa2:4a22 with SMTP id
 a640c23a62f3a-c513acaefdfmr2408140666b.41.1796290797346; Thu, 03 Dec 2026
 01:39:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128103100.357-1-drifabdelmalekmohamedsaid@gmail.com>
 <8faacf4dcfcc5af8f16f1750be46c7e4eeac9ec9.camel@infradead.org>
In-Reply-To: <8faacf4dcfcc5af8f16f1750be46c7e4eeac9ec9.camel@infradead.org>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Thu, 3 Dec 2026 10:39:46 +0100
X-Gm-Features: Aa3M54poys0OMTaBPZDNyH34p_hsOy-We0a7VEu9wjlik7PfZMQi8svW0aK7sCs
Message-ID: <CA+xk8n_GBcPUzaM9EWdSs2Okro++zCwJnvmVHLaaMAA94m04Pw@mail.gmail.com>
Subject: Re: [PATCH RESEND] hw/i386/kvm/xen_evtchn: use lock guards
To: David Woodhouse <dwmw2@infradead.org>
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org, 
 Paul Durrant <paul@xen.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 "Michael S . Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=drifabdelmalekmohamedsaid@gmail.com;
 helo=mail-ej1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello David,

Thanks for the feedback, I just sent the v2, here is the lore link:
https://lore.kernel.org/qemu-devel/20261203093851.11510-1-drifabdelmalekmoh=
amedsaid@gmail.com/T/#u

Cordially,


On Thu, Dec 3, 2026 at 9:17=E2=80=AFAM David Woodhouse <dwmw2@infradead.org=
> wrote:
>
> On Sat, 2026-11-28 at 11:31 +0100, Drif Abdelmalek Mohamed Said wrote:
> > Replace qemu_mutex_lock()/qemu_mutex_unlock() pairs with
> > QEMU_LOCK_GUARD()/WITH_QEMU_LOCK_GUARD() in functions with error paths
> > and early returns: xen_evtchn_bind_pirq_op(), xen_physdev_unmap_pirq(),
> > xen_be_evtchn_bind_interdomain() and xen_be_evtchn_unbind().
> >
> > No functional change intended.
> >
> > Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@=
gmail.com>
>
> Thanks. I'm not a big fan of the lock guards (at least, not
> retrofitting them to existing code which already has traditional
> unlocking). But if that's the way we're going, so be it.
>
> Please could you rebase this on top of the current git HEAD though;
> some of this has changed.
>
> Also...
>
> > @@ -2140,12 +2125,10 @@ int xen_be_evtchn_unbind(struct xenevtchn_handl=
e *xc, evtchn_port_t port)
> >          return -EFAULT;
> >      }
> >
> > -    qemu_mutex_lock(&s->port_lock);
> > +    QEMU_LOCK_GUARD(&s->port_lock);
> >
> > -    if (port && port !=3D xc->be_port) {
> > -        ret =3D -EINVAL;
> > -        goto out;
> > -    }
> > +    if (port && port !=3D xc->be_port)
> > +        return -EINVAL;
>
> I'm not a great fan of this requirement either, but that return should
> have {} braces around it, shouldn't it?

