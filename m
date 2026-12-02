Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FFB606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qaVR+eds
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkOj-00040C-0F; Wed, 02 Dec 2026 08:29:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYkOg-0003yk-0v
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:29:22 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xYkOd-00008U-Al
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:29:21 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67ea52372f7so1736085d50.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:29:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796218158; cv=none;
 d=google.com; s=arc-20260327;
 b=P/Md85wYbA9eSfLNi58QWZAJw33WbKabwZOd0KKUUlpwo3PF2tAx+OdvCZRuzFdbGo
 f7IrXUK6dKSeaIvAoc/YshrQi3zBgkwnUkQh4ox8IwXc9jQaMG+o44pJDDhKa36ovnbD
 lneeJhRTwT2BSp1uHEC8uUDHzI9mMOjEL8reYl2fMkHh9p/BIZy1RHE6tFomra0ZCnrr
 L/iSLV0V1rIxG+Wpf9Q4W0fDY8MJdXQsg2QOopwUV6+eYS3/a7XslhKJpW8rnXohUPgU
 70z7aUQsPhrHMdafkZMp/wDuYPvucfe0pjWcCtrYJz8VpnFFr9HIIBCANVP/LCLetWE5
 rTNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=KpOgjARi8d5V7RMh7OtBwCkCHIniQ5AiDjUuDDT6EkI=;
 fh=7CTitiEYriuGIhO2rLfhBqGDRjmeIVGpqYFQBXdL50w=;
 b=C3KA10kjKeS5bOmgLlGMwVKo6yXho7fmi8PJIs8RefhAn6dA6y8RXPQ2DXykEmwAOR
 84FGLnlo5aUoG9egBl6XtKl2gSqgaoYwU6LMgeXCDTPbufteY9v6AkyZ66AFaNJuIa4C
 un6sqSSyxABAeYMn986hSBJX2lv1KMPRqR1KXMqRnQhsck534eUnnT56eEW7+KHpKHN7
 NuCFgs3CiPXQ+p3PrTjnzZrPGa89iYF1je2GOPMu0sAW2QB5xS9e8ohpJ2mZ62dBeR8p
 TGcB7DMIUex9j2/ShoUf8YHlfGCyqtQlJUpW9XLPGmzhZ3oKIRqNV29Jfn063pDKFCMx
 9vhA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796218158; x=1796822958; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KpOgjARi8d5V7RMh7OtBwCkCHIniQ5AiDjUuDDT6EkI=;
 b=qaVR+edsSRYgJ1LxfjY4y8/6gdPV4lIoNWC2W1YBZIZv57TNeezcPNx77M5zIrAcHd
 PEIRMugU+xm10/2VGr/D+c+yA8qLwPjgAf2CsU7Xl0J8/Ia/O1EUggp7q0JiJ0Ic0qyJ
 2BvNGDIkyiA4u3L7Ag6mc04dLJ1oyHGZOkcK233I47rX3a4aeoEL8f0TUDKAnOFrb5Lw
 bBTo6bYWrDAqDhoAyZ3Mt8179Djuw+xfrJgnPQ4bTmihaSKtRzfS5fDHSjSa+O0UjqIO
 Vh10CB0mm0shcTrsl1COfDbDbIvhWTTZJbO6h/ZvYjX232hxnQJmmvUgKYoRayoGSsO6
 iuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218158; x=1796822958;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KpOgjARi8d5V7RMh7OtBwCkCHIniQ5AiDjUuDDT6EkI=;
 b=a1y4qEpiD6fI3Mb0yQ4zuygFE+7ze/sThulN3TEKXwrgcrrQtQph9fLhqlf+VC6OlW
 PAN01V8/pDjarGKxrOQjRY2+N1cALm727Dd3A7D6tKbOVO/sdIYKBknJJ8XjTJGpltLs
 jv5ayK4ZIFIKpB5HhhOTuis6MX7AGBQzCW2mit5vcJYzhCHkfrFayVCbI2g5KvFvff5i
 9TcR6PitjijgVcrzOqj/uMiZS3UvqjC5bPlw+kG5Tv7Fv4B7YupBOEK4zVzKLN6koVxr
 p/Au+fgQ1kzgkYgXFbFnkuC26rZxNyvw80ue64b6w+OTwpl2nZ+A8tme33H34wGkP6K2
 lauQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE+52gtU55Wdji9GWCdPurz3Hp4Nm7HpDiqkLVtESxeh+nOvcN8ryPgvEVoQ+WtKMUsMNfq58dQ783A@nongnu.org
X-Gm-Message-State: APuU4Z8q2iKC7GJ0SlATIjPuM+W0q+E4UwjX94PSpeacFPDKRAvu7aHi
 ltri4PbQHASNWbtk/cTgOJPySI/W7FKvxcvke689GTjzbxzH5YzTA0SMg0U7/FX4W72yWVa6XyI
 AnPYTbxZXqFar05oXxwLGMfbvl8RKv3+rWSzpameoDQ==
X-Gm-Gg: AZFdTZeDI1iXjA3n1UPvyY2XSZJO7oswdge57kqIHUoDAJOvEbCo6E9dwbNNXab13Mr
 /1gyLIDk5R98skzblAEMSlhNgK03rh/tLCn1FhAQywxH72tuJrTzSagLUke1louw2uyENvYzDUR
 PD0GRkPFZ6M4VAsre+ox03dL5pDRGhRsJGK96sOos+J/woAgpfAxKQTGM/RQmOK6/L9youR2giC
 QMPF8FVN1MhGZABS2EdDV++0gUZJC7SKjPFpyROg/9FPfhlIZy0x7RqsYXZslbugpbqgEqRtGpa
 LxLmo+34kK1ujXZ7CNj4PAl7tri5TGoMeufnxi2lElxYIx11lRUSATsEudKxB/GpnXt1CxW0TiK
 IO07/kv4bjH+VNnvWuS/KKUe15748EIYo96tAxyIGRVwjgVisw6qre76roAqc55qCVSftxCRo7R
 TvG1lnyBEXoYPMl+SqhkoYUldXh57nbMvnKFdLNo8M9w==
X-Received: by 2002:a05:690e:b8e:b0:67d:a102:b8f4 with SMTP id
 956f58d0204a3-67dec16b427mr15127533d50.0.1796218157711; Wed, 02 Dec 2026
 05:29:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-4836-cpu-host-error-v3-1-e8ebdbadc4e7@gmail.com>
 <aw_daboxUBSi-_KL@redhat.com>
In-Reply-To: <aw_daboxUBSi-_KL@redhat.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 2 Dec 2026 13:29:04 +0000
X-Gm-Features: Aa3M54qdoEGZcpgwJywzeS1VyU58bGR5j8z3XvgO8MyRbsOTgv65vDRbd_9rRdY
Message-ID: <CAFEAcA8-Ksb9zC6SHZECa3wDHKpWcBku+8AXCQNqJSkKuJ3QZA@mail.gmail.com>
Subject: Re: [PATCH v3] target/i386: make error message for -cpu host more
 informative
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Cc: Andrew Nguyen <xmphyr@gmail.com>, qemu-devel@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb129.google.com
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

On Wed, 2 Dec 2026 at 08:57, Daniel P. Berrang=C3=A9 <berrange@redhat.com> =
wrote:
>
> On Tue, Dec 01, 2026 at 10:58:34PM -0600, Andrew Nguyen wrote:
> > "-cpu host" by itself is not permitted; an accelerator must be
> > provided as well. Not only did the original code for this not even
> > check if an accelerator was not being used, but it also did not list
> > the accelerators for some host OSs, notably WHPX for Windows.
> >
> > This change adds a check for a hardware accelerator and adds WHPX and
> > NVMM to the list in the error message when no accelerator is provided.
> > This change also moves the list to be returned by a function in an
> > easier-to-find spot to make appending more hardware accelerators in
> > the future easier.
> >
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4836
> >
> > Signed-off-by: Andrew Nguyen <xmphyr@gmail.com>

> > diff --git a/include/system/hw_accel.h b/include/system/hw_accel.h
> > index f0c10b6d80..04608073f7 100644
> > --- a/include/system/hw_accel.h
> > +++ b/include/system/hw_accel.h
> > @@ -54,4 +54,14 @@ static inline bool hwaccel_enabled(void)
> >          || whpx_enabled();
> >  }
> >
> > +/**
> > + * hwaccel_names:
> > + *
> > + * Returns: String of supported hardware accelerators.
> > + */
> > +static inline const char *hwaccel_names(void)
> > +{
> > +    return "kvm, hvf, whpx, or nvmm";
> > +}

> > @@ -10226,9 +10227,11 @@ static void x86_cpu_realizefn(DeviceState *dev=
, Error **errp)
> >          return;
> >      }
> >
> > -    if (xcc->host_cpuid_required && !accel_uses_host_cpuid()) {
> > +    if (xcc->host_cpuid_required && (!accel_uses_host_cpuid() ||
> > +        !hwaccel_enabled())) {
> >          g_autofree char *name =3D x86_cpu_class_get_model_name(xcc);
> > -        error_setg(&local_err, "CPU model '%s' requires KVM or HVF", n=
ame);
> > +        error_setg(&local_err, "The '%s' CPU type can only be used wit=
h "
> > +            "hardware accelerators %s", name, hwaccel_names());
>
> This results in us telling the user to enable a bunch of accelerators
> that are not available on either their architecture and/or their OS.
> The existing erorr message had that problem, and this change just
> makes it more obvious. Check the CONFIG_xxx variables to determine
> what hardware accelerator is available on the platform.

And either way we still have a problem that we were trying to avoid:
the code needs to be updated for every new accelerator we add, and
people forget to do that.

We could either:
 (1) iterate through the TYPE_ACCEL objects and call a (new) method
     on them to ask "does this accelerator support "-cpu host"
     (that method would also be usable in accel_uses_host_cpuid())
 (2) use a more generic error message that doesn't try to explicitly
     list the other options required for "-cpu host" to work

thanks
-- PMM

