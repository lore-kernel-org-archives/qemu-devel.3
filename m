Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA825606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Znf7lBYu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qZCWDYdA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdNHP-0003d9-75; Tue, 15 Dec 2026 02:48:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xdNHL-0003cu-Uk
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:48:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xdNHJ-0002Dm-90
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 02:48:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797320929;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=51GuRD/c4OUfg0sfcXuKf0sm/soeYlqG9wuki5I5Afo=;
 b=Znf7lBYur+vBYst+qteRaWGi4E3BbcRxIACeV6FHPfRpng3EBVo+YjlvdKz6dqSmEN/FZW
 YxftOzmNwrSsBNBKsT+FR9nTXEd3o9DaRDDMT4CQ1igOSNwAySGG240vZ3lOgMyA1jeBud
 fZ7ZnG4Pwl8532hSxstLfNbir90hyrg=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-520-muKv4mDMOpCjrIp5tjU9sg-1; Tue, 15 Dec 2026 07:48:45 +0000
X-MC-Unique: muKv4mDMOpCjrIp5tjU9sg-1
X-Mimecast-MFC-AGG-ID: muKv4mDMOpCjrIp5tjU9sg_1797320924
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3affa60157eso2183361fa.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 23:48:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797320924; cv=none;
 d=google.com; s=arc-20260327;
 b=s8hFiWIWdtKO50Dbgy1aajfgMInFK5Az+G1tkD3OhD3Nfm6pG3ioSNXwlx1ZlJCLR8
 jcRa1lm+b3nHKStEzb51lS1EGSYEM3cHICw84swVXd14yfa0I5vHDGYCw8qVaZbDgqiz
 UZOpn/RbV7UASKeLIeUswlxy2KKcvEHkARkt+sHRZZoj8i2mJ4Gk+BLj/66xFR6p8Hkz
 ibfwJnBXcQ1WYRRind0HzVmphsqdgCtaH+2Y8bnLlVuUtUSpgTUl1vxSfZocIwYZOyfI
 ZSiXSFCfxkfjCZxB6ne9YpwwvEcn+8NvRHQz4e34+yVLA5PLtnJ9xMSQIgCp5iD6ntnA
 eOVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=51GuRD/c4OUfg0sfcXuKf0sm/soeYlqG9wuki5I5Afo=;
 fh=1Mn01ebtg7TIk4KV6z5iP9uuHSzlu2aAi8AkyYBUOyc=;
 b=pKBnQQ8DRqJpoptKQ+MdLJGfZtbHRA5zmV0nj5nA0xyZTpbn3UF9DO4Qw6Ep8ocjgK
 2Uhsge7X4AWH/AkjX1uCHKnbPw2kCEA8cjjV7UV7a2MV68V94iuS9uVkHUnZ49n3en9T
 VZ/MCPoknOEDACrDs7l5X6xB5cW1I2A2PzdcunclHqru6J9fuxalvKi+xf09Ho6Q9iHI
 qKvBLtwgp5Rgjq/++xotKLz9iscvUcIsf6FYSgwmCZJ0/MBFQxGj1X4oGI66NtgtuLN6
 5Fu8+A8v+NmdItCQOPQTlUCEHpmBu2yz6gHQx4l744rG+CDUwqytX1aE7sJetpC8JFCm
 l1bg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797320924; x=1797925724; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=51GuRD/c4OUfg0sfcXuKf0sm/soeYlqG9wuki5I5Afo=;
 b=qZCWDYdAYIDdnLRiC8Yx0Mr4dD78rIlGM9fI3CuOT6VVxIgcb1Cp8G9E+tKJ9dVUDP
 q6Uru/WmRfsuZ0SNABgepMM+LJW5E80PVEQGnrHRaOr37zgFbNlmChHcQKFHOuDpSiCS
 NiZJftCTgMjRgMTRyottuQnvddizMWEYEpy4i1OOCDwFbzibFsXL5/AULTRkY1qD/M8R
 Ouzyw9sqd8uZDXjyoHq5lKRi29xbgqc4XSzAwdeOggQEXIae8C13BYoCjVKYB6pP384A
 qw1JBwpdSxGw1QtPy7wbJHWRR8yH9+M64e0jj357vmBIa8TltNhIuf6rkpXPZPq62b+P
 1I1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320924; x=1797925724;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=51GuRD/c4OUfg0sfcXuKf0sm/soeYlqG9wuki5I5Afo=;
 b=PpD9AmEjV/QUCXYV0+9WdXdZwEwZBGSaZN+Jwgj8DthpuxQEtbhQSYrzFdPlG2wWqq
 tgLDc/q66C6hpCYCyBGxhRq3+I4V5urcQUZgynYxZUuymf4cyDRuL/seuZu0fIs7YlgI
 uMxWv5Xi4lQS17++wP5nSfleWVGS4HYprAg5/8e7hylhZmv/JHtw/1F2y7+lHJpuPyQ5
 0XJp9EQE1JLOdvVXAqrvsJ2nqAlH1ExNaUGRN7ushOOBEwHsnRpUZVI3/zi39Au/zvyb
 3Ae9Snl+IB/DBMMwM6UapMrfwWQXXbfPn0dQ4gdqqPr76LtjjHMRGLHpFmR6hQCPMqaW
 QU9w==
X-Gm-Message-State: AB4q+uFOcPkBif9m5u6ghU04qUh9GIa3xP/H6tg71+ZLAKE/n5RQRoIJ
 +rVwc0FUX4yDHEtQskZbG9AkC/QYtpu7cG3XzDkXKXSQL/tM6chhfMY6IFcC6qIm6nRvIFR7tmQ
 QnnBJm/3BtFI/EGXeQdnrIr1334gTbawj1GvQ/8nIsUkdrmt+kCjaqrGoeqFdxpHw2MFxyZru46
 mDEYeo/9Ahy9SZUL9Y+qmWI8odREqRjHM=
X-Gm-Gg: AZFdTZeP5JGHhl8/k63GjevoEkiPXoMvQKo0vN+QaXfa98DzrK/OnmglmK8K35KZUpf
 5++Pla7NRytQONdoxKol5dZgMyqFkMeR6WI+MmGb5PPV4A/x7vj7fRt+3sHFXfoLKAFk15BQWYw
 qHNaVB9x9DDvNW3YwMmZqJYPkZqHWpbz4r5Oohp/8Na0uHzPnSiaifAMzIqBs1v8SJaLtk9M0WX
 7HAW0AB7MQxB0oOfuXnq9CJ1lhLAw==
X-Received: by 2002:a05:6512:3d19:b0:5c3:a01a:ee8 with SMTP id
 2adb3069b0e04-5c51891ecfcmr2302048e87.22.1797320924004; 
 Mon, 14 Dec 2026 23:48:44 -0800 (PST)
X-Received: by 2002:a05:6512:3d19:b0:5c3:a01a:ee8 with SMTP id
 2adb3069b0e04-5c51891ecfcmr2302036e87.22.1797320923663; Mon, 14 Dec 2026
 23:48:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213142148.3153232-1-eashurov@redhat.com>
 <20261213142148.3153232-2-eashurov@redhat.com>
 <87o6ao73l3.fsf@pond.sub.org>
In-Reply-To: <87o6ao73l3.fsf@pond.sub.org>
From: Elizabeth Ashurov <eashurov@redhat.com>
Date: Tue, 15 Dec 2026 09:48:32 +0200
X-Gm-Features: Aa3M54oHhyYhv3NYwGmr1goXfOQIKHRTnEsstax65jYovV2AuzGp6LcojhhiD9c
Message-ID: <CAK957kEWeodSWYzZ7E6LULkiP37nzqf+u+6K_9bZT_EqQOFJRQ@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] qga: Add guest-get-driver-packages command for
 Windows
To: Markus Armbruster <armbru@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, michael.roth@amd.com, 
 dholler@redhat.com, fdeutsch@redhat.com, yvugenfi@redhat.com, 
 kramdoss@redhat.com, fmatousc@redhat.com
Content-Type: multipart/alternative; boundary="00000000000033e0d20662a7635b"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000033e0d20662a7635b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Since the INF DriverVer only provides a date, I use midnight UTC for the
conversion.

I'll make this clearer in the documentation and add the exact epoch date.
Thanks!

On Mon, Dec 14, 2026 at 8:56=E2=80=AFAM Markus Armbruster <armbru@redhat.co=
m> wrote:

> Elizabeth Ashurov <eashurov@redhat.com> writes:
>
> > Add a new guest-get-driver-packages command that returns out-of-box
> > driver packages from the Windows Driver Store, enumerated via the
> > DISM API (DismGetDrivers).  Each entry includes the published INF
> > name, original INF name, version, provider, driver date, and class.
> >
> > Load DismApi.dll dynamically with LoadLibraryExW so that its absence
> > does not prevent qemu-ga from starting.  Initialize DISM lazily once
> > per QGA process and open a separate online DISM session for each
> > command invocation, with process cleanup registered through
> > ga_command_state_add.
> >
> > Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
>
> [...]
>
> > diff --git a/qga/qapi-schema.json b/qga/qapi-schema.json
> > index de42dfe77d..cb46dc58cd 100644
> > --- a/qga/qapi-schema.json
> > +++ b/qga/qapi-schema.json
> > @@ -1541,6 +1541,42 @@
> >    'returns': ['GuestDeviceInfo'],
> >    'if': 'CONFIG_WIN32' }
> >
> > +##
> > +# @GuestDriverPackage:
> > +#     An out-of-box driver package installed in the guest
> > +#     (a driver package not originally included in the Windows image).
> > +#
> > +# @published-name: published INF name
> > +#
> > +# @original-name: base name of the original INF file
> > +#
> > +# @version: four-part version from the package INF DriverVer entry
> > +#
> > +# @vendor: package provider from the INF metadata
> > +#
> > +# @date: package driver date, in nanoseconds since the epoch, with
> > +#     the date represented as midnight UTC
>
> What do you mean by "with the date represented as midnight UTC"?
>
> Worth spelling out when exactly the epoch was?  We do that two out of
> four times before the patch.
>
> > +#
> > +# @class: driver class from the INF metadata
> > +#
> > +# Since: 12.0
> > +##
> > +{ 'struct': 'GuestDriverPackage',
> > +  'data': { 'published-name': 'str', '*original-name': 'str',
> > +            'version': 'str', '*vendor': 'str', '*date': 'int',
> > +            '*class': 'str' },
> > +  'if': 'CONFIG_WIN32' }
> > +
> > +##
> > +# @guest-get-driver-packages:
> > +#     Retrieve out-of-box driver packages installed in the guest.
> > +#
> > +# Since: 12.0
> > +##
> > +{ 'command': 'guest-get-driver-packages',
> > +  'returns': ['GuestDriverPackage'],
> > +  'if': 'CONFIG_WIN32' }
> > +
> >  ##
> >  # @GuestAuthorizedKeys:
> >  #
>
>

--00000000000033e0d20662a7635b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Since the INF DriverVer only provides a date, I use mid=
night UTC for the conversion.</p><p>I&#39;ll make this clearer in the docum=
entation and add the exact epoch date. Thanks!</p></div><br><div class=3D"g=
mail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On =
Mon, Dec 14, 2026 at 8:56=E2=80=AFAM Markus Armbruster &lt;<a href=3D"mailt=
o:armbru@redhat.com">armbru@redhat.com</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px sol=
id rgb(204,204,204);padding-left:1ex">Elizabeth Ashurov &lt;<a href=3D"mail=
to:eashurov@redhat.com" target=3D"_blank">eashurov@redhat.com</a>&gt; write=
s:<br>
<br>
&gt; Add a new guest-get-driver-packages command that returns out-of-box<br=
>
&gt; driver packages from the Windows Driver Store, enumerated via the<br>
&gt; DISM API (DismGetDrivers).=C2=A0 Each entry includes the published INF=
<br>
&gt; name, original INF name, version, provider, driver date, and class.<br=
>
&gt;<br>
&gt; Load DismApi.dll dynamically with LoadLibraryExW so that its absence<b=
r>
&gt; does not prevent qemu-ga from starting.=C2=A0 Initialize DISM lazily o=
nce<br>
&gt; per QGA process and open a separate online DISM session for each<br>
&gt; command invocation, with process cleanup registered through<br>
&gt; ga_command_state_add.<br>
&gt;<br>
&gt; Signed-off-by: Elizabeth Ashurov &lt;<a href=3D"mailto:eashurov@redhat=
.com" target=3D"_blank">eashurov@redhat.com</a>&gt;<br>
<br>
[...]<br>
<br>
&gt; diff --git a/qga/qapi-schema.json b/qga/qapi-schema.json<br>
&gt; index de42dfe77d..cb46dc58cd 100644<br>
&gt; --- a/qga/qapi-schema.json<br>
&gt; +++ b/qga/qapi-schema.json<br>
&gt; @@ -1541,6 +1541,42 @@<br>
&gt;=C2=A0 =C2=A0 &#39;returns&#39;: [&#39;GuestDeviceInfo&#39;],<br>
&gt;=C2=A0 =C2=A0 &#39;if&#39;: &#39;CONFIG_WIN32&#39; }<br>
&gt;=C2=A0 <br>
&gt; +##<br>
&gt; +# @GuestDriverPackage:<br>
&gt; +#=C2=A0 =C2=A0 =C2=A0An out-of-box driver package installed in the gu=
est<br>
&gt; +#=C2=A0 =C2=A0 =C2=A0(a driver package not originally included in the=
 Windows image).<br>
&gt; +#<br>
&gt; +# @published-name: published INF name<br>
&gt; +#<br>
&gt; +# @original-name: base name of the original INF file<br>
&gt; +#<br>
&gt; +# @version: four-part version from the package INF DriverVer entry<br=
>
&gt; +#<br>
&gt; +# @vendor: package provider from the INF metadata<br>
&gt; +#<br>
&gt; +# @date: package driver date, in nanoseconds since the epoch, with<br=
>
&gt; +#=C2=A0 =C2=A0 =C2=A0the date represented as midnight UTC<br>
<br>
What do you mean by &quot;with the date represented as midnight UTC&quot;?<=
br>
<br>
Worth spelling out when exactly the epoch was?=C2=A0 We do that two out of<=
br>
four times before the patch.<br>
<br>
&gt; +#<br>
&gt; +# @class: driver class from the INF metadata<br>
&gt; +#<br>
&gt; +# Since: 12.0<br>
&gt; +##<br>
&gt; +{ &#39;struct&#39;: &#39;GuestDriverPackage&#39;,<br>
&gt; +=C2=A0 &#39;data&#39;: { &#39;published-name&#39;: &#39;str&#39;, &#3=
9;*original-name&#39;: &#39;str&#39;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;version&#39;: &#39;str=
&#39;, &#39;*vendor&#39;: &#39;str&#39;, &#39;*date&#39;: &#39;int&#39;,<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;*class&#39;: &#39;str&=
#39; },<br>
&gt; +=C2=A0 &#39;if&#39;: &#39;CONFIG_WIN32&#39; }<br>
&gt; +<br>
&gt; +##<br>
&gt; +# @guest-get-driver-packages:<br>
&gt; +#=C2=A0 =C2=A0 =C2=A0Retrieve out-of-box driver packages installed in=
 the guest.<br>
&gt; +#<br>
&gt; +# Since: 12.0<br>
&gt; +##<br>
&gt; +{ &#39;command&#39;: &#39;guest-get-driver-packages&#39;,<br>
&gt; +=C2=A0 &#39;returns&#39;: [&#39;GuestDriverPackage&#39;],<br>
&gt; +=C2=A0 &#39;if&#39;: &#39;CONFIG_WIN32&#39; }<br>
&gt; +<br>
&gt;=C2=A0 ##<br>
&gt;=C2=A0 # @GuestAuthorizedKeys:<br>
&gt;=C2=A0 #<br>
<br>
</blockquote></div>

--00000000000033e0d20662a7635b--

