Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77324606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=nhZ611Z+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfZpq-0008Ml-01; Mon, 21 Dec 2026 04:37:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xfZpk-0008MP-N7
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:37:33 -0500
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xfZpi-0004jZ-GF
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:37:32 -0500
DKIM2-Signature: i=1; m=1; t=1797845846; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:ez0TQcV2PtNBXg8Ey2N2IC7vJQJ9
 ZWI1tPllmH4EbGFxk3aGWbgLWeauiPTBr84yWBbDktPjavPB2Ri8dwReoX2oA6/77DBSQg5cegt
 vAV+R5VX060RLcdFdtcjQfP6LNHQyZF7L4YnOJ3J9pRA3jxD/qePWWuAsBwt50BlUxUKiDMuSaj
 fkezPQgfMcu9FckJc2e+qa2OKQuNey4y1HreC6w4WLKhKcob4vHhu5dFEBZf+3k/fAfit4fflqx
 HyhiVnligV3GzRToVFCjppfT9GsEU8PhItVahwltWuDuGYuW7duarRktgiMD4B7M18UWSe4oC6u
 3SgLwfrZLH9kQw==;
Message-Instance: m=1; h=sha256: AuL/kRpURAV3x5218tuGO3jtcMQt5WeErmnXVkbzew8=:
 ftB/u65QZPPC4Jff6m/Fou786t05/qii3B2m0BRvyio=, sha512:
 Ffgc108X9jwtW5cEFwCgFz5VXGcisdrhDWDdNYB2ULm6YIWwF7OD8TCN/k8xmmQ/x3VtcZ+b+aETY5wNOEptpw==:
 JQzO2sLXcPItvh9kjJUd9Zznh33uKXo79emDnLKCgSTIdO4+qsWXLnIoSDUvG6DbAUoomqHvvWufNghtVSb65A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797845840; x=1798450640; i=deller@gmx.de;
 bh=ftB/u65QZPPC4Jff6m/Fou786t05/qii3B2m0BRvyio=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=nhZ611Z+EgBxALOoT3vi8zS2GZRuEwxdkqKWP6vyMXUrC2vsqUFhWJT3551YZWeF
 6lzlu4rosDP2N/Tmeau/5HiwLAv5fNngHpqtCFZbry3YnQQ9auoYtYQZT7hvbnAe8
 65vyOfKBL5bpzTwNrz8PKuBV7Nm3iZl5KxtB7+pUu0CbOLxL/yCIh9yQHn/tjG3+f
 Plt2QjYeOu/OeQM8Zmk1fwU42VcSeaFP3XhEmXnTbqf5amB/QegyAmKi/JZ1SuXGg
 cUQ1Ir2DoMtKa2G2CzNaqlEr/NN69RDVuAYuefuY2FapGwvTA7OyYKlEo2MaiO9qs
 3PdVPoHzVuMbDjQJ+g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MpDJd-1y9vB90FhP-00ncBY; Mon, 21
 Dec 2026 10:37:20 +0100
Message-ID: <f5fbc3a2-7f5b-4710-98fc-10a820042bc7@gmx.de>
Date: Mon, 21 Dec 2026 10:37:17 +0100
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
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <216e7d68-70ea-4dce-ad4c-a10825793c23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:c6BXQM4j0cCxp4VgXTtksid1PANyBfT33bb0oa+WZwhAfSHOTAN
 7OYG8hd2zEXJ/OE28flmXIehDzihIEiKqR0tsh9JYzSqxikF4HSlyDj2h9LD9STanw4Ldft
 Nj0bj/f5+AQELpuiQEmS55AnOPPHfMRbYDu2plY6Lsp2jei88CwPtEJ5wsEKiJsk4ETUxKe
 ZgNI5DIpVEGBDGppqluzw==
UI-OutboundReport: notjunk:1;M01:P0:Dpcl/ik2VKg=;q624yZAC4SupxUStAJTTb3/0vbH
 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
Received-SPF: pass client-ip=212.227.15.19; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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

On 12/21/26 10:12, Philippe Mathieu-Daud=C3=A9 wrote:
> On 21/12/26 09:52, Richard Henderson wrote:
>> On 12/20/26 15:23, Helge Deller wrote:
>>> From: Helge Deller<deller@gmx.de>
>>>
>>> The following changes since commit e3245deb0de0f44ac2b779cda2ff21fb0f1=
b0e49:
>>>
>>> =C2=A0=C2=A0 Merge tag 'mkulke-pull-20261218' ofhttps://github.com/mku=
lke/qemu into staging (2026-12-20 13:22:04 +1100)
>>>
>>> are available in the Git repository at:
>>>
>>> =C2=A0=C2=A0 https://github.com/hdeller/qemu-hppa.git tags/harmony-fix=
-pull-request
>>>
>>> for you to fetch changes up to af5b7419dc4dddfa826159edc3b50a6ffe48709=
b:
>>>
>>> =C2=A0=C2=A0 hw/audio/harmony: don't fail without a sound card (2026-1=
2-20 05:12:14 +0100)
>>>
>>> ----------------------------------------------------------------
>>> harmony regression fix
>>>
>>> The new harmony driver introduced a regression in the CI for s390x.
>>> Warn if the voice can not be connected instead of erroring out.
>=20
> Maybe use review process before pull request?
Yes, that would be beneficial.
Can you describe, how I can do that?

Helge

