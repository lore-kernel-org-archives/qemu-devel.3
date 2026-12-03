Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B678B606A680
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=NwGzs/v4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4dw-00028i-ML; Thu, 03 Dec 2026 06:06:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xZ4ds-00028L-OA
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:06:25 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xZ4dq-0004nU-VV
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:06:24 -0500
DKIM2-Signature: i=1; m=1; t=1796295979; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:DwL8UPS+0o7N5zZLuD1RC56m1pKc
 DKzHr/p7GX4NjPaVEMHVBDD/5cr9rgE9JJe5J3deL9G2CN3XXvMJZGK0QI0n3rEhuv1yEdr2O5o
 cHBxa8ObaCN6QaF/KnxbLaiVm+mGr7VxhRD/fJ4eEQd0m6Qq3SAoNJNr20G1jhNwJGlStur5c1x
 ch5EU93oE02H2748rxR634AiiynF+BKdt05gOKbIp5cB3T4B58ILEf3/IJgDfSxpL0ggsLW7vVg
 zQlxRMxFv3UGQgjDjKnQ8a6hYH0prPfGZr3HuBBUGaYFn/xM02j3Y8uGIeJwqwMsWXOb/gVDKGB
 oUttp4kraN5m6g==;
Message-Instance: m=1; h=sha256: SGFG4qsCzse2+W+elMXc46PAVIemYCmCdhYnnVHD8gE=:
 dKG3O3wacnOf9zatBfmzPhm0xUnWWkS3w2Zwzzv9JxI=, sha512:
 74pz0Lk6MFwwx4TdyA31X9ahuux5k1NZlSTV++e5JPhsSzmYdFY7u1dLng6VkB+AjLfpcE2M0HcUKOboFcND7Q==:
 CCZbGkOYwL59BIEjVkLjO2aYH6NHCwm3fyewZul447ikrbGOPmrKRHBd+6lplHn7FqtQP8L5/+vMfHxD1sfpIA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796295979; x=1796900779; i=deller@gmx.de;
 bh=dKG3O3wacnOf9zatBfmzPhm0xUnWWkS3w2Zwzzv9JxI=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=NwGzs/v4O8rcZR+daWX350EDDUqdROvV5rSy6jL1fc2suq4WF8hwk6kjhS+D3WzO
 a7vaaNn5m8B0kKfHChRmTiJu30V6aIfjyxxYB3k5hzodiO/E6spMW+9E9LGbKLl/Q
 UGU4UWllz5JVT5n9gRsXx5KsSQUcVYxUAh68b37KYfxqeQ0hND5MjNlrI8R7nShHk
 F8zhaN4A9OHpryG1RmRWPtddNIJQmr19PaM3GqAj+8I1C6hnPwECShVvhMD8Oqwjd
 wQvkzFM5Z+yM1bKbaKNmK/SW6Y+KiyZ3i4YdJtnmDjJi+iS6I+YuNQ4eY94Ubwkou
 gLyX8eQfTH9E+z3vCg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N4hzj-1ya94n3cMJ-0169K2; Thu, 03
 Dec 2026 12:06:18 +0100
Message-ID: <591de1b4-3343-4b1e-9b56-2fc4216ef1e6@gmx.de>
Date: Thu, 3 Dec 2026 12:06:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 0/4] Hppa fixes patches
To: Michael Tokarev <mjt@tls.msk.ru>, Helge Deller <deller@kernel.org>,
 qemu-devel@nongnu.org
Cc: "Kirill A . Korinsky" <kirill@korins.ky>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261201232154.3178-1-deller@kernel.org>
 <58d3179f-952f-4ee5-9106-4bddd3c8db89@tls.msk.ru>
 <d340037e-5324-4aff-8ad2-47db59bec05f@tls.msk.ru>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <d340037e-5324-4aff-8ad2-47db59bec05f@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/1U4XbFtkn02W/O9Vi2suoiTUvknzI3ZfFBr9OkHzm2mTWtHzK9
 As2a8ik6wCJ2We120E+/uxYXMJnsHlZPSKdlCqW9qBg5EQKe6vZxbZg5ITIMrWFqAsK8jyX
 XHJrF4JETiLvR6ejYA6DfFU1ybLXcnsqUTQ4OxpxdviRHUbf5XHnonphWqAlgSoxCxiBMPf
 76BMlychMkpoiNJDUJLwg==
UI-OutboundReport: notjunk:1;M01:P0:fmI4g+n7otw=;1th/GVUVVWMDLC0zETyCppgXltc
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 09:58, Michael Tokarev wrote:
> On 12/3/26 11:56, Michael Tokarev wrote:
> ..
>> the effort to back-port the first 3.=C2=A0 The main omission
>> seems to be
>>
>> =C2=A0=C2=A0 508cfc77153 target/hppa: restore lazy FPU context isolatio=
n
>>
>> which, when picked up too, makes everything to apply cleanly,
>> and this one feels like a bugfix too.
>>
>> Or do we not care about hppa in stable series, especially in
>> older stable qemu series like 10.0.x?
> Or maybe it's the other way 'round, and we should pick other
> hppa fixes too :)
I'm happy if you can pick up all. But this then includes the new
firmware too, which is a little bigger...

Helge

