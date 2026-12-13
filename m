Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C21606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 11:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WWdWI9fp;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sJnpSsjj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xchzb-0002Ll-Lk; Sun, 13 Dec 2026 06:43:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xchzZ-0002LH-Jx
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 06:43:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xchzX-0003iY-4K
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 06:43:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797162225;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=TKdtpNUOXN05TFZw3WiYxedaqlznW9J7RqeWlSt8g4Q=;
 b=WWdWI9fp2qsse62od9PuMqdS44pfOpna5JfwAf9wqt5SesP/wNyTZ7pa8J8jBbOpAgnw0b
 3S1JbLkzjKV6/H9BJOH1ZyGccLhHU6AtIE9WwPotuqh/WYdFy/P0nCRKO5n9dXyO9y1xgB
 NAdAL3SOeUzqbcVTIfEE528e0d1s5tI=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-570-0UGFDz8lM8C8RcyXPQYM1A-1; Sun, 13 Dec 2026 11:43:42 +0000
X-MC-Unique: 0UGFDz8lM8C8RcyXPQYM1A-1
X-Mimecast-MFC-AGG-ID: 0UGFDz8lM8C8RcyXPQYM1A_1797162221
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c3a4483731so929470e87.3
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 03:43:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797162221; cv=none;
 d=google.com; s=arc-20260327;
 b=lXldqmVlB0tcwyn9IY1E/BaOGttX57sI5dKHUNA+9ko9GCynyCixM9NBWDFgYrBSh+
 TMHpAbhn7MwqAkSWWol245Mj6KfYOQPgRW1KWWNPQH5F8UtptiOBJJWgrURR2DV3blmt
 3ybE8WHF6x/B9MNYp3R1cLhhrMeKzJXX0FJP6UCRwESzwuMDxflKLHzBGmQOQd0L6ZFa
 8gG/wvlXPyO0/kQwjAuMDtqjiaTqESPjCgIQKyoLPv5SFqBbmC4r91IBCx0bdGX8Oebq
 ezqDPVnwkwB57oYZvoIm42YL0RYVvmg+mWRMxjlfzcgnIwKGQPhPgMFWB4Cp2E5lQxj5
 7/wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=TKdtpNUOXN05TFZw3WiYxedaqlznW9J7RqeWlSt8g4Q=;
 fh=yo/t/i7ODWD85+T9SzdAvQjRG7f0gjSliuLYx+ujI/M=;
 b=q28pevWpv/2DD9lHpdqQoj1WqF+0hY4I6LlCaxiQ0Bg08ldTxZFE0rPbbTBJF9DArE
 HKoJb/fq2n9jnu3ld/TzEGkScjPfdqJ88PiuMqTx7YlXySD8esONHhWIjqsDdLdqwT2x
 1nbAKoWZZgx2qA11V7eUL9k+fDTP3RYFE7sZoND3UdDgsxUUPQX51B+lCMdBTYKo16DL
 hSTuXkHjCgYoJz9CHHB4Gb0/9TtGwFQ+xsIBQ4YAT8JN1bSJRH0WR+aWkNUQ4Zzwxgm1
 qd8S7xwzlxXEXVQ1zVyw6NKMLc+0+R/PM+5782ToUZjzEF7ToXjm0gCEUHGf1zxFiweI
 CZAw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797162221; x=1797767021; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TKdtpNUOXN05TFZw3WiYxedaqlznW9J7RqeWlSt8g4Q=;
 b=sJnpSsjjzXKOM4mO1opELO+7Jd0D3f0A8WdbkthX4BlmaABU63yq5HB4zGanr0JcFs
 R8UigSemG/JlE4Ifq5s+4DbdORXoQNu8Mxn83Gr9GywN+F9gLkads/KUjw0oEAEPXBfa
 xBzoKUcAzz85DKnyz+CY5DlM6RAqu92gaxvbBriVH3uuTOUlWObayalapV5c/Bgb7OUU
 O2cZu/0kE1zpLvbfKRgl+27uesFJxdYoOKUYfelOec75x6F0gDurQcFZKwPMiotqRGks
 fHEBubO43hz6OHAzMjyAp7an6zoB1+sWPEueFuQemh+9TUtXkEs6kpBa0W715ByMGAt1
 QD5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797162221; x=1797767021;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TKdtpNUOXN05TFZw3WiYxedaqlznW9J7RqeWlSt8g4Q=;
 b=H7qrd2KqET+tg7udavZSAgzMDsZAa44w6aE0wZAIhekv9tuPUqVqLA8B6kTROMf9uw
 HrSxuql9j8FnSTSbfItXNeL6PIM4behYPSeZ0NwIeiDfEOtSwUkhgCNSTqQTD5TA8zOE
 YQGNuGs1oVIDgUN5Ou+RuDr9Y7rFdbobT3UaJsi/eSi3CQGgVxN2BlWmxjczaIMhcP9X
 0LPjcs2gwI8Is5Fi0fJPTyGUFQkbo3DbDs0CillffDT52dspeBENrRRjhR7XMIhfXM4y
 hIBOFNRYGgn2qXunouE3W20NxYWp31hHCxv/3vjNV34v0uOty0qGp5iAJivEvSROq5KB
 fo6A==
X-Gm-Message-State: AB4q+uE9gtKqlVGpWJHKZDzAhcUX7iM/Fm0IfzUBvJ1cdSjVarTi/zZC
 3B4f4FX1G2NrxZFBVyTGjYQYHnRIxLRC4m8kGWnB6u7JV5z2Lr0zcZuFJXbj8hhS/cnGrAI3idt
 Xl7jY1ucqyCtD+lo03UlmU92gfqH/kfFIoOOo+DiAEqO71hKQWqWSlsrF35i7Myswqf2QGpmF+Q
 PT7/IilohLqMp3ypxbQIJAlg2co5Oo2lY=
X-Gm-Gg: AZFdTZdKKlYOHhad9PKiuzirhe+/4yrFchtLWhcIq8tXQVa1PORwxPGv711fEmeixaH
 sUkEu/iXR89CJ/gIm5Kc7c+6sIpyBUrFT5dI/3zdifrTd5YKT3qOJyFz0tCciT2wA58Sko/fNY6
 HR6y05Jysw6PrA7o2C9cC7h1j1g+3ewGsLohgkfR/gVfdQb9JjZ/wGxRxOv2B5vkXRuBOx93fin
 KQdOu62AUNMjTlBdJY=
X-Received: by 2002:a05:6512:15a5:b0:5c3:4b2a:bb66 with SMTP id
 2adb3069b0e04-5c5189b31dcmr733715e87.57.1797162221208; 
 Sun, 13 Dec 2026 03:43:41 -0800 (PST)
X-Received: by 2002:a05:6512:15a5:b0:5c3:4b2a:bb66 with SMTP id
 2adb3069b0e04-5c5189b31dcmr733707e87.57.1797162220813; Sun, 13 Dec 2026
 03:43:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119072437.1418565-1-eashurov@redhat.com>
 <20261119072437.1418565-2-eashurov@redhat.com>
 <abd2fe4cce5bbb1a4db857ef00255b010960a78a.camel@redhat.com>
 <6e7dcb6638bdf1f593e71bf48add0c0d0f007209.camel@redhat.com>
In-Reply-To: <6e7dcb6638bdf1f593e71bf48add0c0d0f007209.camel@redhat.com>
From: Elizabeth Ashurov <eashurov@redhat.com>
Date: Sun, 13 Dec 2026 13:43:29 +0200
X-Gm-Features: Aa3M54pkqiGugPj8BFTXd2NUyzJl3JTbTse8k-KAsQ1djjvryw8IFyyB15ePQ0U
Message-ID: <CAK957kEuTOXpD2K8H_GPdn14Dok_z378iVZHXQ148HPaYRXMCQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] qga: Add guest-get-driver-packages command for
 Windows
To: Felix Matouschek <fmatousc@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, michael.roth@amd.com, 
 dholler@redhat.com, armbru@redhat.com, fdeutsch@redhat.com, 
 yvugenfi@redhat.com, kramdoss@redhat.com
Content-Type: multipart/alternative; boundary="000000000000c696890662826f03"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01,
 RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000c696890662826f03
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Felix,

Thanks for the review! I agree with your suggestions. I'll address all the
comments and add the optional date and class fields.

Thanks,
Elizabeth

On Wed, Dec 9, 2026 at 10:15=E2=80=AFAM Felix Matouschek <fmatousc@redhat.c=
om>
wrote:

> On Tue, 2026-12-08 at 14:15 +0100, Felix Matouschek wrote:
> > > +# @name: published INF name
> > > +#
> > > +# @original-name: base name of the original INF file
> > > +#
> > > +# @version: four-part version from the package INF DriverVer entry
> > > +#
> > > +# @vendor: package provider from the INF metadata
>
> One more, sorry for the split:
>
> Add optional date (ns since epoch, similar to GuestDeviceInfo.driver-date=
)
> and class (INF Class=3D)? Both come with DismDriverPackage for free and
> would allow more flexible filtering of the returned data.
>
>

--000000000000c696890662826f03
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hi Felix,</p><p>Thanks for the review! I agree with you=
r suggestions. I&#39;ll address all the comments and add the optional <code=
 dir=3D"ltr">date</code> and <code dir=3D"ltr">class</code> fields.</p><p>T=
hanks,<br>Elizabeth</p></div><br><div class=3D"gmail_quote gmail_quote_cont=
ainer"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 9, 2026 at 10:15=
=E2=80=AFAM Felix Matouschek &lt;<a href=3D"mailto:fmatousc@redhat.com">fma=
tousc@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">On Tue, 2026-12-08 at 14:15 +0100, Felix Matouschek wrote:<=
br>
&gt; &gt; +# @name: published INF name<br>
&gt; &gt; +#<br>
&gt; &gt; +# @original-name: base name of the original INF file<br>
&gt; &gt; +#<br>
&gt; &gt; +# @version: four-part version from the package INF DriverVer ent=
ry<br>
&gt; &gt; +#<br>
&gt; &gt; +# @vendor: package provider from the INF metadata<br>
<br>
One more, sorry for the split:<br>
<br>
Add optional date (ns since epoch, similar to GuestDeviceInfo.driver-date)<=
br>
and class (INF Class=3D)? Both come with DismDriverPackage for free and<br>
would allow more flexible filtering of the returned data.<br>
<br>
</blockquote></div>

--000000000000c696890662826f03--

