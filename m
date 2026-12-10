Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03446606A33E
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XcfbiD3v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbnJZ-0003xl-2N; Thu, 10 Dec 2026 18:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xbnJU-0003ww-2e
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:12:37 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xbnJR-00066t-T2
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 18:12:35 -0500
DKIM2-Signature: i=1; m=1; t=1796944350; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:VxshVqKLcltsOhhR3IL1DHAX6G54
 7/yUFGndOOqCYYP/QReqGYYyficJFPx0rYya0Hn9GTqs2HW1dAhmnS/OPRD2jd0Q6L+unSVNGsI
 zfgIiUUAPDa/4jkGFcZbcR8PdTwdAQkkY5IQy1VRhfG0OEgwOEW7HpSNuCFZjlQcYVFBlDeGKJV
 AQzpU2uJobDBFeZxg+yYfJHNagxRwcFbsnBDCIcKTWhIPUschHXuQwrg+Dz5q1zwHJE9IFQvOzO
 XaslpE9QrNLfvnAYLmS4nJCqfF8MTtHWdmz+d8T6snwVFSsIjOg/KkMtd+/0q+4Zp9k0lMWiCgy
 AFhrbqWXHKcDNQ==;
Message-Instance: m=1; h=sha256: Xsz7cXdUIeMHUSgCelmCtIFXRYl1Sq1VR0/CaDymZpU=:
 /kOSMqL1Q5Bn+JvmNnhqUu+x5/huw6rQLhgfk/h4bak=, sha512:
 z5QpufqWWAKveBQQGTq4/uiu/mjLkMYCGbVtlcc4i0S93A3zSfaI1O0PhwfnLaE+HoW7/IZFjfc2ilqODc9A9Q==:
 +JMxxcRAgmc9PjTIxz2iCD5N1jrXgMCwloCe9V22DXF4db3fbUPSf00H3y9Yh0IsBFBIyK5lB937D7F/pAAMCA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796944350; x=1797549150; i=deller@gmx.de;
 bh=/kOSMqL1Q5Bn+JvmNnhqUu+x5/huw6rQLhgfk/h4bak=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=XcfbiD3va5kjovsm7FuzExCFjFi29zYTW5SU6BKqNXD0ydcFwkOcUfAS8xv0RG9Y
 Ir4oGOpaNUP71QDeZIoQSVPCZFW+VmbQYTuY9Hz4lxkuJo+pDfnD8rO+TmgFt6K/D
 DSU1yut3Js0iL4hcYyMxm4DmuzQH8HVDROvd6JpCgsxatBLGwdxaSkwnFmnDxcrdp
 DXmJNANzoZBx98HFvcrhK7dTf4oDiPvV56iCDT1ElAgvlPgSBTDp8s/X3lptZAVTF
 pBUExjqY7ILebwaQhvY27O+Iwn88A0WSZHNIFCLs7w3xPttScPxjocazgoOtOoCUR
 ngGL6o1EX7LLigMSfQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MWih0-1xvcPu2O0e-00NSRf; Fri, 11
 Dec 2026 00:12:30 +0100
Message-ID: <689c85f8-3100-498f-b4e0-e70e4f08302c@gmx.de>
Date: Fri, 11 Dec 2026 00:12:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/2] HPPA target basemod fixes
To: Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>
References: <20261210203547.10393-1-deller@kernel.org>
 <bfcf23d9-9161-4c82-9941-5847b0e1b9ad@linaro.org>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <bfcf23d9-9161-4c82-9941-5847b0e1b9ad@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Db58NK3V/zS0qeRE38opZM0w4VihDG3mPFxiKSUlmmfE3W+LDuy
 BH6EDn+7vKB9gvaIN03Dz3lgagiTY03M/g6NiM/HvfDyKsDMogL8VquGsdA5Lxv9VoLMamd
 KG8XQOwCxpWjHnpbiAfS1A+fJi7GeM42W8YKpYLps8Ru9fNiiVEqg18btuc+hzXZdNRlvgu
 yo/WVyRvC1FC1F48f1LEw==
UI-OutboundReport: notjunk:1;M01:P0:6u4sSTU/QVA=;NeWO6aFtbZ6zq+GGH5welwloACR
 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
Received-SPF: pass client-ip=212.227.15.15; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 00:06, Richard Henderson wrote:
> On 12/11/26 07:35, Helge Deller wrote:
>> From: Helge Deller <deller@gmx.de>
>>
>> The following changes since commit 20c0565dea3cafee2ac9f1e9e28b4ee2b1df=
7746:
>>
>> =C2=A0=C2=A0 Update version for v11.2.0-rc4 release (2026-12-11 07:06:0=
8 +1100)
>>
>> are available in the Git repository at:
>>
>> =C2=A0=C2=A0 https://github.com/hdeller/qemu-hppa.git tags/hppa-basemod=
-fix-pull-request
>>
>> for you to fetch changes up to d204ae41d616ca021012f6ac4eef56a11d9f12c0=
:
>>
>> =C2=A0=C2=A0 tests/tcg/hppa: Test base modification of prefetches (2026=
-12-10 21:23:23 +0100)
>>
>> ----------------------------------------------------------------
>> HPPA target base modification fix
>>
>> A patch for the hppa target which adds the missing base modification
>> for PA 2.0 prefetch instructions.
>>
>> ----------------------------------------------------------------
>>
>> Matt Turner (2):
>> =C2=A0=C2=A0 target/hppa: Fix base modification of PA 2.0 prefetches
>> =C2=A0=C2=A0 tests/tcg/hppa: Test base modification of prefetches
>>
>> =C2=A0 target/hppa/translate.c=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++++-----
>> =C2=A0 tests/tcg/hppa/meson.build |=C2=A0 1 +
>> =C2=A0 tests/tcg/hppa/prefetch.c=C2=A0 | 38 +++++++++++++++++++++++++++=
+++++++++++
>> =C2=A0 3 files changed, 43 insertions(+), 5 deletions(-)
>> =C2=A0 create mode 100644 tests/tcg/hppa/prefetch.c
>>
>=20
> This has missed 11.2.=C2=A0 It can be applied to 12.0 when the tree re-o=
pens, then pulled back to stable.
Okay.
Thanks!
Helge

