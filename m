Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C01606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U+Lhf2kB;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=J2nuG0ya
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xav4J-0001uI-Ok; Tue, 08 Dec 2026 08:17:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xav4H-0001tW-GL
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:17:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmatousc@redhat.com>)
 id 1xav4F-00069h-FI
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 08:17:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796735834;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=V+OhqrPajsdIN18OTZi6hUwucMgWUweBATRI37Dd3Jw=;
 b=U+Lhf2kBAOdmYMiWE9qUhUDD84LfrdJT5Lwo2IlyDTX4ZNp1IjxNs8yCJZJl8yzNYg3qc0
 SwXHl0bO6YSEIX06/Br5srZGLiy/1kgp+DTDxhe9gLJsRvNL/YM2YwLBWTAALNBb6sKwrf
 SprtAEaayGSXIn+/XfiIv0Ww7nrJC74=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-158-PDXDlngbPkCkuBRUK1a0SA-1; Tue, 8 Dec 2026 13:16:01 +0000
X-MC-Unique: PDXDlngbPkCkuBRUK1a0SA-1
X-Mimecast-MFC-AGG-ID: PDXDlngbPkCkuBRUK1a0SA_1796735760
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-c505ee61160so40720766b.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 05:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796735760; x=1797340560; darn=nongnu.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=V+OhqrPajsdIN18OTZi6hUwucMgWUweBATRI37Dd3Jw=;
 b=J2nuG0yaWro2lTpwE5VUYMsOz2jjZvNt6/eRIJAMPgizNBCOyPoM/bLhSJaNV22Qai
 YwsSZo0utxvEnLDFJvMwtvf51T9bFqsdGV2w5wAyFsGwPoA32jJp3m6/Qai27SnkvRRU
 jr9ftYr7Xqln2binYqCA94JcpDXFC6TAZxN2lzpH13utesp25/OgHmjDsvl3tdhbj3AE
 ZmayiTx6iQASeOKzOjX4vRsjNAc9gJbeJt0DdLmpgaGQauDCKrZUxk8cnan8zVRGdk0/
 OK3KNGMc+hsl881vPKV41IGAgdFGEedYDd+IDgUDjLujKfpirReJcsFpOHzUknsI7k7k
 P5kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796735760; x=1797340560;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=V+OhqrPajsdIN18OTZi6hUwucMgWUweBATRI37Dd3Jw=;
 b=McA24APqOHOZsYrgjDeS1xDZh5zy42Kk7YONnbE2XEsbP+SqOCnlD/MNyHqGm6/psW
 fcto4C1HvnxhV1dzp6BPbzFFFAtYzAoHvnfNe3JcBbeMfsX1lVIEINtSSfq3RrbxicvW
 2g3F/tLJtGDmXDK1YB/twGTENtZ11CUELslF+/YxcFoO6xc3l6FASef0DfMpwTkge4lO
 o8XFWYsSjgeKZ7lxoqCXKMXCzpBuTg9ePBVJC/P1Wo2vhYrfDJbzeMusrwM6+mKTGKHD
 pC3uxgkcX/f/ZMf5rMBeVtcFfisF21CY1QENaMnrT/NSvCTp9Sj8IrbqYWCm5dpgveN8
 pTOg==
X-Forwarded-Encrypted: i=1;
 AL+hErHLpNEq0+xuMxycRZ8wFwklAihnalNsLj2fVxqTqOaJIz4Kn9q1OZUnCfRVEIqQHlMeRB7aNnngvLHp@nongnu.org
X-Gm-Message-State: APuU4Z+4LrMJwiRUjHB1c1oGkf9hRp8xj0v0pAVwIJMs2q25SlqrfkCa
 w7WvYKp0m20bpJ9zB7kgOSxYC+JMfyUQ67zewXz10dnrzct8SpQQjfG4ICdHS9H36EdWlG+/thb
 hKKUk8o/HYhLQSlOPp5XtfeysipuZFuQYU7/QH0IANnErJnorrAWV9Suo
X-Gm-Gg: AZFdTZexAB9GoBKbs3HsJzjBT172pJmkR3/UgRnHXweGFV84qx/3dF8EKa3CGzbWHcz
 Fnli7QlPUpxk5kGMVxrPfChVF4Lu8ZqtyKG3IpnsEme7a0lyC3TJNAz984V0Gvd/tX5prO8IyBR
 QXzdMcXl5vp558O+tC1bzYRcmoHC1EYWjOQfaEOtTDQZcLr+r6GnCBHt0Y0PwhyJuVln63iVMJW
 mg+vy7nHha5gX70lVJ/HJ+Ted8jzk4OW9yU1dvW8jwZBupzdEr5Uf0GaiOR8EwTQu3v+O6csEJH
 ump3E4gjgKoMliKUYXEgR089OTAEIIgWZLdA1E8z5fK9LjIeLUoI/lUTsNX/7IpU9E4rR2Mkh86
 x1ON/ndUbY3xfn44NGu4zbU1Xz49SXd/LBzDkrcd68qHiQL9BtOaucLf494izxFAqzWrjgp74Rb
 gCI7+T1Eb6Xrw3tYahN6PLKaAhtx4whVh6bV0eOuTZlWPHLLWEsIqssBkwYtbRDyUwCa0=
X-Received: by 2002:a17:907:3f02:b0:c52:4eb6:3a76 with SMTP id
 a640c23a62f3a-c5262570dcamr888763166b.24.1796735760219; 
 Tue, 08 Dec 2026 05:16:00 -0800 (PST)
X-Received: by 2002:a17:907:3f02:b0:c52:4eb6:3a76 with SMTP id
 a640c23a62f3a-c5262570dcamr888760466b.24.1796735759864; 
 Tue, 08 Dec 2026 05:15:59 -0800 (PST)
Received: from ?IPv6:2a02:3100:5e7d:fb02::a19?
 (dynamic-2a02-3100-5e7d-fb02-0000-0000-0000-0a19.310.pool.telefonica.de.
 [2a02:3100:5e7d:fb02::a19]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b38049esm524419766b.19.2026.12.08.05.15.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:15:59 -0800 (PST)
Message-ID: <abd2fe4cce5bbb1a4db857ef00255b010960a78a.camel@redhat.com>
Subject: Re: [PATCH v5 1/2] qga: Add guest-get-driver-packages command for
 Windows
From: Felix Matouschek <fmatousc@redhat.com>
To: Elizabeth Ashurov <eashurov@redhat.com>, qemu-devel@nongnu.org
Cc: kkostiuk@redhat.com, michael.roth@amd.com, dholler@redhat.com, 
 armbru@redhat.com, fdeutsch@redhat.com, yvugenfi@redhat.com,
 kramdoss@redhat.com
Date: Tue, 08 Dec 2026 14:15:58 +0100
In-Reply-To: <20261119072437.1418565-2-eashurov@redhat.com>
References: <20261119072437.1418565-1-eashurov@redhat.com>
 <20261119072437.1418565-2-eashurov@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=170.10.133.124; envelope-from=fmatousc@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 19, 2026 at 09:24:36AM +0200, Elizabeth Ashurov wrote:
[...]
> +static void ga_cleanup_dism_api(void);
> +

Nit: moving the DISM block above ga_command_state_init() would avoid the
forward declaration.

[...]
> +    for (i =3D 0; i < count; i++) {
> +        g_autoptr(GuestDriverPackage) package =3D NULL;
> +
> +        package =3D g_new0(GuestDriverPackage, 1);
> +        package->name =3D ga_utf16_to_utf8_required(drivers[i].Published=
Name,
> +                                                  "package name", &local=
_err);
> +        if (package->name =3D=3D NULL) {
> +            goto out;
> +        }

Skip the entry instead of failing? As is, a single odd package makes the
command fail on every call, so the guest can never be inventoried.

[...]
> +out:
> +    if (drivers !=3D NULL) {
> +        hr =3D dism_api.delete(drivers);
> +        if (FAILED(hr)) {
> +            if (local_err =3D=3D NULL) {
> +                error_setg_dism(&local_err, hr,
> +                                "failed to release driver package data")=
;

Just log the error here and below? The list is already built, failing
the command because the release failed discards it.

[...]
> +# @name: published INF name
> +#
> +# @original-name: base name of the original INF file
> +#
> +# @version: four-part version from the package INF DriverVer entry
> +#
> +# @vendor: package provider from the INF metadata

name -> published-name? Pairs with original-name and matches DISM and
pnputil, name alone reads like the driver name.


