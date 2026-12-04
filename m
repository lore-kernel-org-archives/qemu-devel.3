Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8B5606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OCKIKbgT;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=smizST77
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQEq-000698-G2; Fri, 04 Dec 2026 05:10:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xZQEo-00068W-Uq
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:09:58 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xZQEl-0000CY-So
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:09:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796378994;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=a3kGnz2TUqi/6+drmBM1aV4ZnzmNWW3HvK5k1jcm8dA=;
 b=OCKIKbgTdwwBTspgLVu613vylmwYo9MEK+bIlioO8hZrDDaLjGVCuZS6JriFi9ita29kvr
 /9EbGgTG+mGWApJM/SeITgaGXDbouhb0L32Qt44PH8hmsFhSbJr91G7gVizP/RXXZONLEo
 naWVGGZQg9PEp+zVi5tsogW447V4ZPw=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-333-BzWy8DXRPFiwNjWMo5ASmw-1; Fri, 4 Dec 2026 10:09:52 +0000
X-MC-Unique: BzWy8DXRPFiwNjWMo5ASmw-1
X-Mimecast-MFC-AGG-ID: BzWy8DXRPFiwNjWMo5ASmw_1796378991
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b41f4ca1bfso707143a91.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 02:09:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796378991; cv=none;
 d=google.com; s=arc-20260327;
 b=UfnJ0a/SCWMoE6pMensaHQ618/j3ftOoHukNHD94n232LhF1VgKcC3/qzVr7ftk6Qt
 Nv2m10dXWtyccSfkwY4pdVk7ysvl2LZltmcsFRKrTEsTOU6KQzEgpnNgs0EQcMAp57vj
 P6E2i/lvuNNEr9d+fs+Dyb2WzIA49lxF9Pi62RqNmYotcY3BXJ52wtm6JipYdXjAv/jO
 Rw1qx7wku24H0XIe3SXfjOAE8y8LKzVkyW1DbqMvQ6DbdPEscO+q0QVd/5mqzYTuoo2U
 09QrlGhDrrSm2ojlEkTtGe3Awzz5lYPlFnam90x++ySAhBfZHA+78qhKL2Gy+KDq9hm9
 Lyfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=a3kGnz2TUqi/6+drmBM1aV4ZnzmNWW3HvK5k1jcm8dA=;
 fh=Zhnd7NEzlkNkITNFXNLEW+uav/IqKNOU94CfuEUMwYM=;
 b=sJrF6BgctHd7yYiH2ugM5iA1+C6FaUtp4GOnJoo66sTtzKpwvXymaOT7MU869mXlvp
 RQxvVrNlNSc5gMjB4BakyMSJhs5VE7aDeDwe4mFSPqEZBQ/sDnR6rRicMau9+vc7qhbY
 0Py56k/bY80WvAYjjHDtxiVmMoWVNfKkWhYNo02MvDzYMTpdzBf9kcrfvPW4KVNgj3Qu
 abZLvfGk2X5molg9/gkSGvqOqEaiWf6YWXAsdbD+IQsbiuAnnExr7lHUgk3MUevJgwsh
 U93C1ZZnpU1q8/bpbu286OCQOw7YBoUrEMfZ/IyldV6f2yEKrF2jH8MZaB/ZuVyeKas3
 Nprw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796378991; x=1796983791; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a3kGnz2TUqi/6+drmBM1aV4ZnzmNWW3HvK5k1jcm8dA=;
 b=smizST77VKvTZaQO+fSbbpvG5vGiONlMCeHQ9vEAvlmNwjy8ZpKmZpYrcOBvANubyR
 j6N0DjCm/HDyrenQq2QlcmDfjVquKOMWWntFmdqp0V08KNKbUtQLoeYq5KuqwY2qfoWO
 p/wObp8yMASKMnUbCwqUPfKB9ZFP2lGaCB4xFGr5Xc9KxWOu6KmVUj3d65haBtsnkKuC
 3opRq1zH0tl3jc3Rc9FTQP3ozqpoQu3K8bsjDX2/FCcxljjmjG2qY34EhSl3OmsEJz0q
 dNEC4DUoj2YynOeLORoUTbvluI//m1buVwEesAm/g4bwKh0KUEDvIY40rbNGSclKSHYK
 PZdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796378991; x=1796983791;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a3kGnz2TUqi/6+drmBM1aV4ZnzmNWW3HvK5k1jcm8dA=;
 b=yEuE0zas0FLDbPBOoGctTvupvofRPJZnUnazB3cChKOmO6dROUKIVnDu8DugzW9ugd
 0Q4wfJyogo9y4GESCdxWcCVHovZxu+uMWx/WgZCs1VkciuD5eN6+pa/uPPpyu8buch7M
 zojAJelCYCZZt9pAtcWG9IwJ9WH7XfmxsURrCVT0Gmv+IvWHxeW3KO+NGOCRrzpQ20BO
 lNJUf2WwGsgVbNgGHs1WrH/Dr+1+wGjk9UBULEhn9zzw4xAQyIv5GRvf2sE7xL3xl1Xy
 bUuwm5DRi5lQgbJbbT2+liUboLEaic9fbX5xCXyxSyCC+WjodVdX0S+/TBTc8XpeRt70
 209w==
X-Gm-Message-State: APuU4Z/UF95wp9aRjb2YspZ/Gf7AXJmu02/0xxiMKi9coXBPJ5BgqCT/
 iHI+82l1kdKU3ABf3pn+/Eh0dpz+001TOtCP4FbkaFM05LEJkJZCOWIme9NQPAKdVG7lsgdefT3
 Op5Ahg8P6QrGFmXqIl8JRzTzO2PnIQgi7QpHZfRSSF18/yYEDNKIlRCpEKUPGgeXexjYScpvw+1
 B3iZ5DN8JVPfJvzemyTg6NCplKCup002g=
X-Gm-Gg: AZFdTZeafeev9Y2J/d8VSyRQSjc8KBfDzTExYi4DmCp5i6aRbikLIXG6G4k8MQMrJXb
 4ur0G+Msd59/wQPEcAJE/tVK0uAtSf8cPqIsCEG9q+P1wrs6XhiLTpEC7z4cbtfcc+ufFmvjLjA
 vB4tENdT4156V4+FRlvO257MdWkMdaDlAjcfWVZzNHPAAElVvVacwD2qX8xOADh/mW5b77dEcKU
 w/HwI6Yo99v1pkJvG/XEZclfV/PIoBLzEvHqcs/bQet1klg6lBdcP2GfgGpiOh21rMyIot36hrH
 0g==
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id
 98e67ed59e1d1-3b5e0624366mr1183872a91.18.1796378991376; 
 Fri, 04 Dec 2026 02:09:51 -0800 (PST)
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id
 98e67ed59e1d1-3b5e0624366mr1183850a91.18.1796378990685; Fri, 04 Dec 2026
 02:09:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203160413.1857735-1-peter.maydell@linaro.org>
In-Reply-To: <20261203160413.1857735-1-peter.maydell@linaro.org>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Fri, 4 Dec 2026 14:09:39 +0400
X-Gm-Features: Aa3M54rC4Y58zx09kfe2SqT7B_9z1mpB15sabwDq7FioAzy5X1iB4CqqtvHCHDs
Message-ID: <CAMxuvazZrigyGvv_WzvU98jj_LvWkr4pzEb8jV5CDv1tQ_p12w@mail.gmail.com>
Subject: Re: [PATCH for-11.2?] hw/usb/ccid-card-emulated: Avoid fixed sized
 buffer for option processing
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 8:04=E2=80=AFPM Peter Maydell <peter.maydell@linaro.=
org> wrote:
>
> emulated_initialize_vcard_from_certificates() construct an argument
> string for libcacard based on the CERTIFICATES_ARGS_TEMPLATE
> format string. It uses a 200 byte buffer for this. Since it uses
> snprintf() this doesn't overflow if the user passes a long
> directory string, but it will be truncated. Not only will this
> fail to do what the user asked, it will also cause libcacard to
> try to allocate a very large buffer, because it is not careful
> in its option string parsing when it's looking for a sub-option
> terminator character that isn't present.
>
> For a command line like
>  qemu-system-x86_64 -serial stdio -display none -vga none -machine q35 \
>    -cpu Nehalem -m 1G -usb -device usb-ccid \
>    -device ccid-card-emulated,backend=3Dcertificates,db=3Dsql:/home/pm215=
/qemu/build/x86-tgt-san-dbg/tests/functional/x86_64/test_ccid_emulated.CCID=
EmulatedTest.test_ccid/scratch/certs,cert1=3Did-cert,cert2=3Dsigning-cert,c=
ert3=3Dencryption-cert
>
> emul_args is the truncated string
>   "db=3D\"sql:/home/pm215/qemu/build/x86-tgt-san-dbg/tests/functional/x86=
_64/test_ccid_emulated.CCIDEmulatedTest.test_ccid/scratch/certs\" use_hw=3D=
no soft=3D(,Virtual Reader,CAC,,id-cert,signing-cert,encrypti\000"
>
> and the address sanitizer complains:
>
> =3D=3D1738272=3D=3DERROR: AddressSanitizer: requested allocation size 0xf=
fff8000123d3923 (0xffff8000123d4928 after adjustments for alignment, red zo=
nes etc.) exceeds maximum supported size of 0x10000000000 (thread T0)
> [Detaching after fork from child process 1738297]
>     #0 0x55555769c5e3 in malloc (/home/pm215/qemu/build/x86-tgt-san-dbg/q=
emu-system-x86_64+0x21485e3) (BuildId: b25d287eb5d26e4d61d6b02c69801354717b=
3c6c)
>     #1 0x7ffff7119b79 in g_malloc /usr/src/glib2.0-2.80.0-6ubuntu3.10/deb=
ian/build/deb/../../../glib/gmem.c:100:13
>     #2 0x7ffff712fa87 in g_strndup /usr/src/glib2.0-2.80.0-6ubuntu3.10/de=
bian/build/deb/../../../glib/gstrfuncs.c:419:17
>     #3 0x7ffff5e2099f in vcard_emul_options (/lib/x86_64-linux-gnu/libcac=
ard.so.0+0xb99f) (BuildId: 6339b327365bc4d2e4a31ab390cac012fc67fa9f)
>     #4 0x55555938dfdd in emulated_initialize_vcard_from_certificates /hom=
e/pm215/qemu/build/x86-tgt-san-dbg/../../hw/usb/ccid-card-emulated.c:447:15
>     #5 0x55555938c236 in emulated_realize /home/pm215/qemu/build/x86-tgt-=
san-dbg/../../hw/usb/ccid-card-emulated.c:518:19
>     #6 0x555558ca6da7 in ccid_card_realize /home/pm215/qemu/build/x86-tgt=
-san-dbg/../../hw/usb/dev-smartcard-reader.c:1533:9
>
> Use g_strdup_printf() instead.
>
> Cc: qemu-stable@nongnu.org
> Fixes: 585738a6e62eb5 ("ccid: add ccid-card-emulated device")
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> I found this because the new ccid-emulated functional test was
> failing in my sanitizer runs due to the pathname length. It's
> possible the libcacard-side bug is fixed in a newer version
> than the one shipped with Ubuntu 24.04.
>
> This could go into 11.2 as it's a bugfix but given where we are
> in the release cycle I think it might be better waiting for 12.0,
> as the consquences are mild.

either is fine imho
Reviewed-by: Marc-Andr=C3=A9 Lureau <marcandre.lureau@redhat.com>

> ---
>  hw/usb/ccid-card-emulated.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/ccid-card-emulated.c b/hw/usb/ccid-card-emulated.c
> index 4bd5399fb6e..e43285e3826 100644
> --- a/hw/usb/ccid-card-emulated.c
> +++ b/hw/usb/ccid-card-emulated.c
> @@ -438,12 +438,13 @@ static int wrap_vcard_emul_init(VCardEmulOptions *o=
ptions)
>
>  static int emulated_initialize_vcard_from_certificates(EmulatedState *ca=
rd)
>  {
> -    char emul_args[200];
> +    g_autofree char *emul_args =3D NULL;
>      VCardEmulOptions *options =3D NULL;
>
> -    snprintf(emul_args, sizeof(emul_args) - 1, CERTIFICATES_ARGS_TEMPLAT=
E,
> -        card->db ? card->db : CERTIFICATES_DEFAULT_DB,
> -        card->cert1, card->cert2, card->cert3);
> +    emul_args =3D g_strdup_printf(CERTIFICATES_ARGS_TEMPLATE,
> +                                card->db ? card->db : CERTIFICATES_DEFAU=
LT_DB,
> +                                card->cert1, card->cert2, card->cert3);
> +
>      options =3D vcard_emul_options(emul_args);
>      if (options =3D=3D NULL) {
>          printf("%s: warning: not using certificates due to"
> --
> 2.43.0
>
>

