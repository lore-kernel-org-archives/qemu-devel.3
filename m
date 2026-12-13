Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248B0606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KXZezqdP;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hMR7UYjP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcj13-00087V-PU; Sun, 13 Dec 2026 07:49:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xcj0r-00086w-IX
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:49:18 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xcj0p-0002nC-17
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 07:49:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797166149;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=iAxrundn6TE0amYheNVbBe0OImt6aVmdP5CyYlux1jw=;
 b=KXZezqdPoqsWE4o+R8IQV7vuCP7q4DA/cdM+oySEyf+/euiJChVrwGy2EVlUMmqQSO19XI
 wRKEIUYOyQb+J0XqbHZscfKZH64YTHo852uzWrOeoUy4nHlU8rQS/I8wR/5r8jAof7FBta
 FlH6mgob2myahaE5MZfdoglVn5xqv3E=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-HT402qebOKuHIkxDjUSFRg-1; Sun, 13 Dec 2026 12:49:07 +0000
X-MC-Unique: HT402qebOKuHIkxDjUSFRg-1
X-Mimecast-MFC-AGG-ID: HT402qebOKuHIkxDjUSFRg_1797166146
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-3adfca7c1faso900881fa.2
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 04:49:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166145; cv=none;
 d=google.com; s=arc-20260327;
 b=olVtBdYkrMOjEwx7xfNXTEFq2Nwrr62RssqnUHcfZwm2WU1w4OxTXzlO/54nEnfS2H
 nuZC33ha92aHBUrvIMmdojcQVkwhdvbtKTcaIMM9DlpKcWYOS7UcpDOtYnBYZIDTHGHe
 p0Y9i9UnaZcemWQEpkTk2S6pTvyxt8E+EVPbKgMkgbJvUYDcPI1bhAs09Sp2rWr3Gjqy
 D6QepF/FdYovHygLwnUKRNY3sDisEIkxr5be0ZTWIWk0+tAG+Bte5s1SAkU3joOY9BDf
 2PfzNJII4LmgqdFTfRsgbIBSEoWLCwx81yHMb6OMKB1xzzdX1jH6HgZ/NP0QG8V7uZGv
 0oRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=iAxrundn6TE0amYheNVbBe0OImt6aVmdP5CyYlux1jw=;
 fh=yo/t/i7ODWD85+T9SzdAvQjRG7f0gjSliuLYx+ujI/M=;
 b=YJpcwYVyro55245pzU6FVD+i2J0FBXwFljUgUPkuuJqKL8WpB28hZ+ldB9TSD82Wzm
 nm8orWMZifl61q/DN0k2lyorcGL81cUbmYwepEMYfHDeOiuA3ussrgWqH7a0tZ5Pirln
 moAbtDUUmapgGpMkb2hbSKC11xpbK5upBqwb7wS8r3VLgpI71/tJhiqpctMrtNL27J70
 fvnAzDCPAbCHzAf+Bwkm4PDi1CdBLFiclScRFgrqXF2D1OakoNYoV9OhHbTc9NiV8nuN
 tIcAxPNoXz+1TryM7raZwfbYH+g10/Ojp1bhUJrvtyO7O/8CMMSiTWCWM/Wc2wXobCwy
 DH1Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797166145; x=1797770945; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iAxrundn6TE0amYheNVbBe0OImt6aVmdP5CyYlux1jw=;
 b=hMR7UYjPKO5RyB9qJTavim+W6C7lE7wv7yerAFZpb4HR2EiO2YofS59Df3uDyQtp2H
 j/t8bOC4hGP84zPPcWFLDnRFONzI1eKakeSVag/ocz8R9R7cTDD+myYtqVaThQ0GlfKK
 GfNuERsm4hhg0bUMW424OM/YLWQ7RZOrIOU1cfMP+qG6C6cWkqAcVE3NXEMJMKV8cgdZ
 mae9RyXA07Y5DHa8sG6gR7z2FWPYPqQgHVresNBZ/NbeWHkz8sU+2mL2ZsweICk4NH9P
 RBTMqx1BgjLL7LAJXijt5zIKbBigtN2TvKcQundT3zbykm+LhyoLEsWoE7eatIFic8W5
 LXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797166145; x=1797770945;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iAxrundn6TE0amYheNVbBe0OImt6aVmdP5CyYlux1jw=;
 b=rQhrhUQAMgSRykYyKP2Y3DfTf30CRL2ArbFd6xw/3uIxtwKsfwhNVCVThGoFcqusGn
 zES7x5hXco+cSW6PB3bd+aUL0+6O0CQTxyoIBclt4oWxUoxck0MG8LRAnjj2Nt587H75
 CukFsSAhLVxBo46Cv8FOSB5zzDbBwe/LLUmQyfQkB8PRlumnmiXMRE3Pcya2y+qedY+Z
 4Tjk8G62SFY92ZSZvCdXEEJFxr4s/ZLnXvykhu280e6a2mm0DZYhzZudvsuUIvNHRha+
 RlgAOFy6k+o7Ji8dtjJY9MxAZb/LwV8gTLQGybwz74ADf5XyO/AaGHWrv+kQ5Wgp5RVW
 FD1Q==
X-Gm-Message-State: AB4q+uGDMVGC0OOZ7uws2gWfkJHa4P4NYzHkZ3Fi72zKwb/BtoLoMI5Y
 WxFMi2ZGLf96H9uBjksW4njwfd3o/ybJ+ZwYGxPsr5tVg3jR8l8L8ih6VtR+rJbx/1QW1nE0R4B
 MokQLCBZMlHYdj8QMqJqxGIXEW+VbqlLIN5ZZF5Y4SVomaTW8r4EnTjF0YT15Ft/1GJdL7lloMF
 ISSGTcBT64z9dU0jztMfZSlq7+Uk+qF4o=
X-Gm-Gg: AZFdTZew9ZQccVFQlu0pnALGLdSG2hpH6B2iUx0v3i5zVqLD4UB4SKbgRREGE1uCjs+
 SgnVud1oMH486DoUNHrjahNJgDZGop7uJskQKsiCw4dDK9jRW5QTeFYueXXHnPb0nTqtLkkrRSX
 RfQ1kvwvoEFzR0mBbkx+wAt6s953ATpcxpU/mArQa6v5nx/d72V3ZW/y5zdbg/C3cnmJTAM7nGT
 R1X721Imny64jT6chs=
X-Received: by 2002:a05:6512:3181:b0:5c3:a483:ae50 with SMTP id
 2adb3069b0e04-5c515cec8d8mr942013e87.2.1797166145564; 
 Sun, 13 Dec 2026 04:49:05 -0800 (PST)
X-Received: by 2002:a05:6512:3181:b0:5c3:a483:ae50 with SMTP id
 2adb3069b0e04-5c515cec8d8mr942008e87.2.1797166145194; Sun, 13 Dec 2026
 04:49:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119072437.1418565-1-eashurov@redhat.com>
 <20261119072437.1418565-3-eashurov@redhat.com>
 <32ce4aa92a0e12800fd8095bb24f2eb9555ea0dd.camel@redhat.com>
In-Reply-To: <32ce4aa92a0e12800fd8095bb24f2eb9555ea0dd.camel@redhat.com>
From: Elizabeth Ashurov <eashurov@redhat.com>
Date: Sun, 13 Dec 2026 14:48:53 +0200
X-Gm-Features: Aa3M54q_FzdnsJxZdW5pyPmVKwcTsQVPTVArFEAU9oUtY9SJqBYyHbY42HCQORE
Message-ID: <CAK957kHhC2qa7zKd=Xzg9vR3NEAstJvZm_m9+t3jOB3WYY7C4g@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] qga: Add guest-get-driver-services command for
 Windows
To: Felix Matouschek <fmatousc@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, michael.roth@amd.com, 
 dholler@redhat.com, armbru@redhat.com, fdeutsch@redhat.com, 
 yvugenfi@redhat.com, kramdoss@redhat.com
Content-Type: multipart/alternative; boundary="000000000000afdf9306628359d9"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1,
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

--000000000000afdf9306628359d9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Regarding the buffer, it's already 256 KiB, which is the maximum supported
by EnumServicesStatusExW, so increasing it to bytes_needed wouldn't help.

I'll address the other comments.

On Tue, Dec 8, 2026 at 3:17=E2=80=AFPM Felix Matouschek <fmatousc@redhat.co=
m> wrote:

> On Thu, Nov 19, 2026 at 09:24:37AM +0200, Elizabeth Ashurov wrote:
> [...]
> > +    windows_dir_len =3D GetWindowsDirectoryW(windows_dir,
> > +                                            ARRAY_SIZE(windows_dir));
>
> GetWindowsDirectoryW -> GetSystemWindowsDirectoryW?
>
> [...]
> > +    path_len =3D wcslen(expanded);
> > +    start =3D expanded;
> > +    while (*start =3D=3D L'\\' || *start =3D=3D L'/') {
>
> A leading '\\' is already returned above, so only '/' can get here?
>
> [...]
> > +    if (config->lpBinaryPathName =3D=3D NULL ||
> > +        config->lpBinaryPathName[0] =3D=3D L'\0') {
> > +        goto out;
> > +    }
>
> Should an empty lpBinaryPathName fall back to System32\drivers\<name>.sys=
?
>
> [...]
> > +            if (services_returned =3D=3D 0) {
> > +                error_setg(errp, "driver service enumeration made no "
> > +                           "progress (buffer needs %lu bytes)",
> bytes_needed);
> > +                goto out;
> > +            }
>
> Grow buffer to bytes_needed and retry instead of erroring out?
>
> [...]
> > +    return head;
> > +}
> > +
> > +
>
> nit: double blank line.
>
> [...]
> > -  qga_libs +=3D ['-lws2_32', '-lwinmm', '-lpowrprof', '-lwtsapi32',
> '-lwininet',
> > -               '-liphlpapi', '-lnetapi32',
> > -               '-lsetupapi', '-lcfgmgr32', '-luserenv', '-lpdh' ]
> > +  qga_libs +=3D ['-lws2_32', '-lwinmm', '-lpowrprof', '-lwtsapi32',
> > +               '-lwininet', '-liphlpapi', '-lnetapi32', '-lsetupapi',
> > +               '-lcfgmgr32', '-luserenv', '-lpdh', '-lversion' ]
>
> nit: just append '-lversion' and keep the reflow out of this patch?
>
> [...]
> > +##
> > +# @GuestDriverServiceStatus:
>
> nit: put GuestDriverServiceStatus and GuestDriverService after
> guest-get-driver-packages, so the package and service definitions don't
> interleave?
>
>

--000000000000afdf9306628359d9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Regarding the buffer, it&#39;s already 256 KiB, which i=
s the maximum supported by <code>EnumServicesStatusExW</code>, so increasin=
g it to <code>bytes_needed</code> wouldn&#39;t help.</p><p>I&#39;ll address=
 the other comments.</p></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 8, 2026 at 3:17=
=E2=80=AFPM Felix Matouschek &lt;<a href=3D"mailto:fmatousc@redhat.com">fma=
tousc@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">On Thu, Nov 19, 2026 at 09:24:37AM +0200, Elizabeth Ashurov=
 wrote:<br>
[...]<br>
&gt; +=C2=A0 =C2=A0 windows_dir_len =3D GetWindowsDirectoryW(windows_dir,<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 ARRAY_SIZE(windows_dir));<br>
<br>
GetWindowsDirectoryW -&gt; GetSystemWindowsDirectoryW?<br>
<br>
[...]<br>
&gt; +=C2=A0 =C2=A0 path_len =3D wcslen(expanded);<br>
&gt; +=C2=A0 =C2=A0 start =3D expanded;<br>
&gt; +=C2=A0 =C2=A0 while (*start =3D=3D L&#39;\\&#39; || *start =3D=3D L&#=
39;/&#39;) {<br>
<br>
A leading &#39;\\&#39; is already returned above, so only &#39;/&#39; can g=
et here?<br>
<br>
[...]<br>
&gt; +=C2=A0 =C2=A0 if (config-&gt;lpBinaryPathName =3D=3D NULL ||<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 config-&gt;lpBinaryPathName[0] =3D=3D L&#=
39;\0&#39;) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out;<br>
&gt; +=C2=A0 =C2=A0 }<br>
<br>
Should an empty lpBinaryPathName fall back to System32\drivers\&lt;name&gt;=
.sys?<br>
<br>
[...]<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (services_returned =3D=
=3D 0) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 error_setg(er=
rp, &quot;driver service enumeration made no &quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;progress (buffer needs %lu bytes)&quot;, =
bytes_needed);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
Grow buffer to bytes_needed and retry instead of erroring out?<br>
<br>
[...]<br>
&gt; +=C2=A0 =C2=A0 return head;<br>
&gt; +}<br>
&gt; +<br>
&gt; +<br>
<br>
nit: double blank line.<br>
<br>
[...]<br>
&gt; -=C2=A0 qga_libs +=3D [&#39;-lws2_32&#39;, &#39;-lwinmm&#39;, &#39;-lp=
owrprof&#39;, &#39;-lwtsapi32&#39;, &#39;-lwininet&#39;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;-liphlpap=
i&#39;, &#39;-lnetapi32&#39;,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;-lsetupap=
i&#39;, &#39;-lcfgmgr32&#39;, &#39;-luserenv&#39;, &#39;-lpdh&#39; ]<br>
&gt; +=C2=A0 qga_libs +=3D [&#39;-lws2_32&#39;, &#39;-lwinmm&#39;, &#39;-lp=
owrprof&#39;, &#39;-lwtsapi32&#39;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;-lwininet=
&#39;, &#39;-liphlpapi&#39;, &#39;-lnetapi32&#39;, &#39;-lsetupapi&#39;,<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;-lcfgmgr3=
2&#39;, &#39;-luserenv&#39;, &#39;-lpdh&#39;, &#39;-lversion&#39; ]<br>
<br>
nit: just append &#39;-lversion&#39; and keep the reflow out of this patch?=
<br>
<br>
[...]<br>
&gt; +##<br>
&gt; +# @GuestDriverServiceStatus:<br>
<br>
nit: put GuestDriverServiceStatus and GuestDriverService after<br>
guest-get-driver-packages, so the package and service definitions don&#39;t=
<br>
interleave?<br>
<br>
</blockquote></div>

--000000000000afdf9306628359d9--

