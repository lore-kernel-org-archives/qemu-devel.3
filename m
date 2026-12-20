Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02CA606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=clgj/gnv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf8Se-00036M-Ps; Sat, 19 Dec 2026 23:23:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xf8Sd-00036D-Ka
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:23:51 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xf8Sb-0005AV-Ej
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 23:23:51 -0500
DKIM2-Signature: i=1; m=1; t=1797740627; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:Pi0OF+k/l/quZjFXKhYkLgLXE5Ao
 vE0mzOQcLcGxeAFZIDqe4IiBWztBtoNDFBlQ98V9aba4rNzQsy00n3ZtsujrXRe17pR74AKavdJ
 O1hljxlDwm7gq7WGqSFhqdcSq4v6Bs7JfONFORdRjDQsRRqPP7krn3kXAqWHUABe/LtQk3AKjdC
 s2vF6+fBxfPiY9h29ELYOwBXdp3RhpUFbtXWD9SKyLlBEycbWWF3MdQAYqD/da3iYcK5O4lZOUv
 1Nn5kWwp/QRfr4DXZruHcu/kOGWXyFptF7v+OGLOueD49KMFNgGLbP/zGEl23N1MNTLMViEqPZL
 UorWrnaGjE8iHA==;
Message-Instance: m=1; h=sha256: aId0UsphDH8wQdOrqv+PcyQ2XuzxQ7WoyxM3MU4i+N4=:
 7fwza0ggB229Wtwu9AFYqReVrAZDYghqic5il7xvudQ=, sha512:
 PhnSWXSzXnmJEIhahQqds8e8N/p9kJUk+NdpTwVLN3ke5AhNYW9deREMLUJqSLujlZBCNhgEdpmkl4x81h0wpw==:
 EwtRhbO3P39aBjlnFOj6fsbTsIOXtotRxKjD7OXNeNUCQVxbonRDfqa7UBkcMvQ7COVLsSmBF2mlBGzHES38Ww==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797740627; x=1798345427; i=deller@gmx.de;
 bh=7fwza0ggB229Wtwu9AFYqReVrAZDYghqic5il7xvudQ=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=clgj/gnvfkmf45PEfYu6pn8/sQxbJCGkvKPlLLOk5MM4dQyYKf2zjdspykPfohax
 pYqT0Rz0i9RQ98ktPuFGpmcCxhMztYmeiRpxxA/SNat/0bLSKNeAiiC+tLHZLmuoL
 azty9R/MQ6tHmo/WHRRsFe1U1ZYmyAHt/aENP8OX4hAyALImyquFTJztJwHrGOSCm
 oY0qiDPg+fLipFK/6EzOmrDw8E47ezkuNPF5NNonHcwdw+MEZ9f64OAKEWS01yK5e
 dYlthYrY970TK5rBrWTJ26xKIFQodbMwDRmjB4CiJwtNs9/s8ErD5Wn1/C4RlvO0S
 rwqNDK4CMf3UwIluEA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MfpSb-1yKlru2IYb-00qQ0n; Sun, 20
 Dec 2026 05:23:47 +0100
Message-ID: <15421aec-fe89-4528-aced-e174235498a0@gmx.de>
Date: Sun, 20 Dec 2026 05:23:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v2 0/7] Hppa 715 updates
To: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, Mr Lalley <mr_lalley@yahoo.com>,
 Paolo Bonzini <pbonzini@redhat.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Keith Monahan <keith@techtravels.org>
References: <20261218140815.17593-1-deller@kernel.org>
 <10f90227-4839-49ca-ada8-df3208863698@linaro.org>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <10f90227-4839-49ca-ada8-df3208863698@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:GNLkAxILvW6V3mpJdZxheY9+GhpAyt7Q35Vq+nOF/PFCUdeuXTu
 Tt/LHpALpdchDD+NLg+Wti4GukO9Lrl/j+YXh1o2PrOxOmFOmG9FST7w38Ok7ZCxh5DIdhz
 vhyQi7rPdKaPKzVBkyDJi+xKTnH3zEO9NTfsAI5mfu3+lFcTRow6EOZhk+IoDc4+XCrTy49
 N69o3TrHaniCy4+Ldieeg==
UI-OutboundReport: notjunk:1;M01:P0:hWtDWTcL9fc=;RAGu7v4fjg987dMFQICTVUqqlJe
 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
Received-SPF: pass client-ip=212.227.17.20; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 01:29, Richard Henderson wrote:
> On 12/19/26 01:08, Helge Deller wrote:
>> From: Helge Deller<deller@gmx.de>
>>
>> The following changes since commit 88504569ca0b866453260fbc01f7990bbbf4=
0b47:
>>
>> =C2=A0=C2=A0 Update version for v11.2.0 release (2026-12-16 19:23:46 +1=
100)
>>
>> are available in the Git repository at:
>>
>> =C2=A0=C2=A0 https://github.com/hdeller/qemu-hppa.git tags/hppa-715-upd=
ates-pull-request
>>
>> for you to fetch changes up to 61a6e9bc1f93f17ea73ff71be1506da00d0116aa=
:
>>
>> =C2=A0=C2=A0 hw/misc: Harmony sound registers now handled by harmony dr=
iver (2026-12-18 14:57:17 +0100)
>>
>> ----------------------------------------------------------------
>> HP-PARISC machine updates
>>
>> Improve the emulation of the 716/64 machine, by:
>> - added Harmony sound emulation to LASI controller on 715 and B160L mac=
hines
>> - let hard disc show up as SEAGATE ST12400N to ease HP-UX 9.05 installa=
tion
>> - CPU will show up with 64 MHz instead of 250 MHz clock
>>
>> Thanks to Keith Monahan who contributed the Harmony sound card emulatio=
n and
>> idea for the Seagate hard disc, and to Craig Lalley who provided the pa=
tches
>> and ideas around the CPU clock improvements.
>>
>> v2:
>> - fixed small build problem in trace function in patch #4 (harmony driv=
er)
>> - fixed AI tag as suggested by BALATON Zoltan
>> - added harmony files to MAINTAINERS file
>=20
> There's an s390x regression that was hidden while the ci machine was off=
line:
>=20
> =09
>=20
> It is, amusingly, not an endian bug like you'd first guess:
>=20
>> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for=
 0
>> couldn't open play stream: No such file or directory
>> qemu-system-hppa: sndio: failed to open device
>> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for=
 0
>> couldn't open play stream: No such file or directory
>> qemu-system-hppa: sndio: failed to open device
>> qemu-system-hppa: audio: Could not create a backend for voice 'harmony.=
out'
>> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for=
 0
>> couldn't open rec stream: No such file or directory
>> qemu-system-hppa: sndio: failed to open device
>> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for=
 0
>> couldn't open rec stream: No such file or directory
>> qemu-system-hppa: sndio: failed to open device
>> qemu-system-hppa: audio: Could not create a backend for voice 'harmony.=
in'
>> qemu-system-hppa: harmony: initializing audio output failed
>=20
> We need to be more graceful about falling back to not instantiating the =
sound device or connecting the device to a /dev/null sound backend.
can you try the pull request I just sent?

Helge

