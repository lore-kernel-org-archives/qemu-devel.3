Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8F2606A68C
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=odq+7pGC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfaOK-0007ZZ-PW; Mon, 21 Dec 2026 05:13:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xfaOJ-0007ZL-Dp
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 05:13:15 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xfaOH-0001hS-Ap
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 05:13:15 -0500
DKIM2-Signature: i=1; m=1; t=1797847991; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:Xoo+gE9aeQM9FmB7hwlDAYOFQtVh
 9Bmi7k2Fxowu/W53dBHmH5P+YKFu9OTegd22uq5kLaAJRYC0zpO4PwNi2nQnkBB5GQV9q//qjwK
 0vyGuSceHqH38xnaAN+JcJdAKlLjuuSyXMcmjzP93LtToebE0cYnfGLP79hKVSVnZur4wzZMEPg
 n0H1suJwAFAq91xsW85VHHTDgHkXxUx72auzdovCfsjGxCf2jpllhvcYoQf6MCeHD+4ypjGkKg4
 LgUY+tAoThcUZorYLJkrhdk6OoOwZfFra/EDQwtElMrvBkrVgeJy1rVT6VipuraJqUMGFNZh2De
 vZXB1BSE9pIZDA==;
Message-Instance: m=1; h=sha256: ODYv+z9oLj9WFP/RLRh4upbLyrBYgT8/5veCziqPHqE=:
 j8jXwrSNL5vTUBb1aj+N85asbo4H5AvtYRyYBsiw3E8=, sha512:
 XAWBJND76T5DL+Iys4OpZVKSaUjL5Y68dIai8ptDzHwp1KdB/snF3HMDcVcPOMMtWcLhvk4LIpnGSHjQVBTblw==:
 h8cIFz92+2RJJuRZmlKa7Em6t5rqQLbvZFnjyNwXlN69swYELV+m5bvFcehgc9otl9NZHpbi92QAz9bdDzxAOQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797847985; x=1798452785; i=deller@gmx.de;
 bh=j8jXwrSNL5vTUBb1aj+N85asbo4H5AvtYRyYBsiw3E8=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=odq+7pGCcR/Cn8WUpU+wQvaWhmW/yOfeXCpj9jz/Ix3wDYulMFKMEfz8eX121EFb
 YlGZPno3rCbPd1lnzbkibMF/6RGMfistdHDxgBCSddRN6qxn8fvi+98S/UQZH4Ues
 HVnmXvEpIr/88Yyl4MUXTGPyTE3QZ78QQBCkrFh9gYXCsG7Ezp9aOALdHlOKO699j
 xvtqQDu9rWPalvx5Ji+w0piWj+PeB8jh1cx471Iio5b25LLOkpn8Z9D8hEr7CAbrh
 ZjkaFCB2RfHKPysUtklyJJZDseBQ5yLDC/PiCrd5nfyJqPlaFSKlFomC8X1+vpuWq
 iJhoK4cQY1Jz50Tstg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MIMfW-1xcErN2uE0-00HZId; Mon, 21
 Dec 2026 11:13:05 +0100
Message-ID: <c781660d-470e-457e-8e7a-2ab7e9f868f7@gmx.de>
Date: Mon, 21 Dec 2026 11:13:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] Harmony fix
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org,
 Keith Monahan <keith@techtravels.org>
References: <20261220042304.5127-1-deller@kernel.org>
 <74cadb91-1e1c-4ecb-b9e7-aa9a6daf392c@linaro.org>
 <216e7d68-70ea-4dce-ad4c-a10825793c23@oss.qualcomm.com>
 <f5fbc3a2-7f5b-4710-98fc-10a820042bc7@gmx.de>
 <04985c29-2bd8-4cbe-a873-e580f042f26f@oss.qualcomm.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <04985c29-2bd8-4cbe-a873-e580f042f26f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vK4X5i+GjYLCDr8Ifeuxfp8gUec/rd/rqmuIrlkw8OVRCIGROPf
 GiLlJxZJ/HhRTmLx+7A6KadJI6m/fSl+cHIJI+kRN2CXw2x4KLJ/Yeu+hxGQvlrDbBZWRYh
 ddIfMnHZzx99YyQ3HzysZSVZeTbHe9XDl9lh8uJ9LwHdr7pKTlOgrf/O8z/1iSnb98yKO2P
 H6fplGax2hWfNc2XnpV4g==
UI-OutboundReport: notjunk:1;M01:P0:oLTh1CUT2JU=;nwNUCNCyvsM8qlkF0A9Wn/rPM1r
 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
Received-SPF: pass client-ip=212.227.15.15; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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

On 12/21/26 11:01, Philippe Mathieu-Daud=C3=A9 wrote:
> On 21/12/26 10:37, Helge Deller wrote:
>> On 12/21/26 10:12, Philippe Mathieu-Daud=C3=A9 wrote:
>>> On 21/12/26 09:52, Richard Henderson wrote:
>>>> On 12/20/26 15:23, Helge Deller wrote:
>>>>> From: Helge Deller<deller@gmx.de>
>>>>>
>>>>> The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0=
f1b0e49:
>>>>>
>>>>> =C2=A0=C2=A0 Merge tag 'mkulke-pull-20261218' ofhttps://github.com/m=
kulke/qemu into staging (2026-12-20 13:22:04 +1100)
>>>>>
>>>>> are available in the Git repository at:
>>>>>
>>>>> =C2=A0=C2=A0 https://github.com/hdeller/qemu-hppa.git tags/harmony-f=
ix-pull- request
>>>>>
>>>>> for you to fetch changes up to af5b7419dc4dddfa826159edc3b50a6ffe487=
09b:
>>>>>
>>>>> =C2=A0=C2=A0 hw/audio/harmony: don't fail without a sound card (2026=
-12-20 05:12:14 +0100)
>>>>>
>>>>> ----------------------------------------------------------------
>>>>> harmony regression fix
>>>>>
>>>>> The new harmony driver introduced a regression in the CI for s390x.
>>>>> Warn if the voice can not be connected instead of erroring out.
>>>
>>> Maybe use review process before pull request?
>> Yes, that would be beneficial.
>> Can you describe, how I can do that?
>=20
> This is described in our developper documentation:
> https://www.qemu.org/docs/master/devel/submitting-a-patch.html#id21
>=20
> You are aware of it, contributing since at least 10 years ;)
Heck, yeah :-) It's that long already? :-)

No, sorry, I mixed it up...
I meant the possibility for me to manually run the CI testsuite.
Is there some documentation?

Regarding the review process:
It's a good idea, but somewhat frustrating if there is no review, even
on generic patches.
As example, the "lsi53c895 driver fixes" patches I sent, which is still
waiting for review (I will fix the AI tags in there at least).

Helge

