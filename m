Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B2E606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcJDMIih
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawJH-000613-6g; Tue, 08 Dec 2026 09:36:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xawJF-00060l-05
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:36:49 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sun4qemu@gmail.com>)
 id 1xawJD-0008WI-9p
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:36:48 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so656009866b.2
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:36:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796740605; x=1797345405; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Z4MH7uZKrz1tZkt83itdngwzMw+Zglj3cEnzVbXr8ic=;
 b=YcJDMIih88VdbmPu0qHALzirijPOiSLnHTzdcHamul2JiTlgNFwYn/hm1EQN3ouR+J
 wAwNPeLAaj0AL/S1Xp25maD3upu6xKxmLKK8enGE6rb1uCIG/4AActon5oPBurMKeAEM
 3+LwSWtJO2cFJIHH0nJd1jlQdgwb9kv6irqKnxcRRK3EOiKYBnZPZCpQdoFkMUPn+FI4
 pplPdqJUBiGyumdxaulNJcAQsQ5lRLerp0JshU9Fa2uJW3ESiF14h74lnO8gCY8y1kY6
 CM9pR9z8UzqAUHmTWfF2HoKioJUxNXJw5ubJSZRBu6ZjrOjIY/yBu1LY6I2OoOwV1Y64
 70Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796740605; x=1797345405;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Z4MH7uZKrz1tZkt83itdngwzMw+Zglj3cEnzVbXr8ic=;
 b=ektyvTxCRIVxO0GcTPeenXzX9zYA86tfdQP3KeFfffNNMI5MQt/KHed3j5Y0lq42Fc
 tKQR6+06+52WZvPErnOcZCgneEMp8SLULHQnb7+APJfHi3hsEHbKZGDccX+kb+HvPHaT
 ueyqHlJnT2TnVl6g3IJpu/OJ+lOb9sCaSsaQuC5MWjUuRzD42IWN49Aw1yw7yrEoWwl9
 MPIcnAUZN+GlAMnxjSk/dPlfE71D/hR4bWp311iXWj08gKqG3wQr9u6LnRCF9jhVbA/R
 fUIsYyNiqcKBy8cKbRpwEOnuemN//7WI8jnzVm1YL+bGZ8W3rCeY8/ZHjFUGI1umfnVr
 j3Lg==
X-Gm-Message-State: APuU4Z+sEk4aOzt1x9Y6LSWBQz55JjZ7zbvHX7v3UASSAzAcIwQ+NHEy
 QMLJWqc938pu2/PDfPQaahRINL2t0kHLnhdgsCD+OCr3q7Nl3s7MFEu6
X-Gm-Gg: AZFdTZenI3NmwLZ+4t2TvqfN1vSXAmKcozomM+2wKXUjP0z5zihkKha57FNlA+xlzkG
 5SzbasDWhZNiLxnaw4hqz6m0FbN8aikMiMHNB/PKIfUkfFR9xE1sUtGt/hM9oxxO77s++WY+D8g
 TmlKd5FT3tn60jsd7CbfIV3GoIzgB6xygEvXxG6G8Lj6I8GUeAg0BUE6EY5MLIRBI/M43AWX0X8
 ToI1IitPyc8Yjk8I2fMHneFGeFn82NaQVdza6ZH9jpWtywfG4peurgmfWBXU5t8z1rdK89fsgoA
 Ij+IsDSlxFkcp936+zyYCn4riQpjEZegzxZo6t4D/HA7MbUPOXevO++aMXQQ8E1Ojb4zW6KFJxV
 I2ROCoiWXSpBZgAVmOVCOFq6Ccbz8PlN3MNgXw7VxNWJGWUK2/0+XCobZfVvKNQTYvNYou1Tcv7
 GmWxyEoi4cN1mGKSBCso9n2m+8CefOLrEvxTFWGWFWxj0/sZx+AUK5gstAkmKSMu3MhoLIOwLZi
 S6Y5Cu3uGpeO4qUl9sqfkWHAQRtyAy8kdYVwbvGTYOWopjpW8kUR7yxeyOdImGWQ0hXDp/JZbRW
 wr4FjYSTRV3qyxbOoq3MDsipPhPY/oLa4nTkyGx4claDvekZWrB2uqSCRMNHf1s6xG/A/lA7ZBx
 6/UFyFBS0pAvzhxiYZoQnb4ICt3r1POsdHcvz4xDAHv0IX3ml5awx+qRKmqt70g==
X-Received: by 2002:a17:907:6620:b0:c55:4b8a:c50f with SMTP id
 a640c23a62f3a-c554b8ace38mr513110066b.13.1796740604901; 
 Tue, 08 Dec 2026 06:36:44 -0800 (PST)
Received: from smtpclient.apple (088156177242.warszawa.vectranet.pl.
 [88.156.177.242]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55887686e1sm42350066b.43.2026.12.08.06.36.44
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 08 Dec 2026 06:36:44 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] docs/system/target-sparc64: mention sun4v-qemu-kit
From: Dmitry Pimenov <sun4qemu@gmail.com>
In-Reply-To: <B2788CCD-4F6C-4D7D-867D-02E654E0DB15@gmail.com>
Date: Tue, 8 Dec 2026 15:36:33 +0100
Cc: qemu-devel@nongnu.org, qemu-trivial@nongnu.org,
 Artyom Tarasenko <atar4qemu@gmail.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E8EF7DEC-99B2-4FD8-BFEB-352A4CA34307@gmail.com>
References: <20261114162002.1995864-3-sun4qemu@gmail.com>
 <CAAM0arP89Yr1fU5r5KPxLqAGnUt6QAy3uta7Ztoj_jm5CBZaPg@mail.gmail.com>
 <B2788CCD-4F6C-4D7D-867D-02E654E0DB15@gmail.com>
To: pierrick.bouvier@oss.qualcomm.com,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=sun4qemu@gmail.com; helo=mail-ej1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pierrick, Mark, who should pick up patches for =
docs/system/target-sparc64.rst ?

If anything is missing, wrong or needs more explanation, please let me =
know.
(Also added qemu-trivial to cc. )

This patch is Acked-by Artyom Tarasenko, Sun4v/niagara maintainer

Regards,
Dmitry.


> On 23 Nov 2026, at 10:23, Dmitry Pimenov <sun4qemu@gmail.com> wrote:
>=20
> Pierrick, Mark, a gentle ping,
>=20
> Artyom: thx for your support, I hope the project will be useful for =
the QEMU community.
>=20
> Regards,
> Dmitry
>=20
>> On 14 Nov 2026, at 17:31, Artyom Tarasenko <atar4qemu@gmail.com> =
wrote:
>>=20
>>=20
>>=20
>> =D1=81=D0=B1, 14 =D0=BD=D0=BE=D1=8F=D0=B1. 2026 =D0=B3., 17:21 Dmitry =
Pimenov <sun4qemu@gmail.com>:
>> This patch adds the reference to sun4v-qemu-kit; it builds the set
>> of firmware (hypervisor, OpenBoot and binary set of machine =
descriptions)
>> for the Niagara machine based on the OpenSPARC source code archive
>> with some changes and build tests. The kit can be used instead of
>> S10image/ firmware.
>>=20
>> Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com>
>>=20
>> Great work, Dmitry! This is really important step towards making =
OpenBoot really open.
>>=20
>> Acked-by: Artyom Tarasenko <atar4qemu@gmail.com>
>>=20
>> ---
>>=20
>> Artyom, Mark, please look at this project.
>>=20
>> docs/system/target-sparc64.rst | 4 ++++
>> 1 file changed, 4 insertions(+)
>>=20
>> diff --git a/docs/system/target-sparc64.rst =
b/docs/system/target-sparc64.rst
>> index 97e334b930..24d5883cf5 100644
>> --- a/docs/system/target-sparc64.rst
>> +++ b/docs/system/target-sparc64.rst
>> @@ -20,6 +20,10 @@ and is able to boot the disk.s10hw2 Solaris image.
>>                        -nographic -m 256 \
>>                        -drive =
if=3Dpflash,readonly=3Don,file=3D/S10image/disk.s10hw2
>>=20
>> +Alternatively, sun4v-qemu-kit =
https://github.com/unix0cc/sun4v-qemu-kit contains
>> +a set of components (hypervisor, OpenBoot and machine descriptions) =
for building
>> +the Niagara firmware based on the OpenSPARC code.
>> +
>> QEMU emulates the following peripherals:
>>=20
>> -  UltraSparc IIi APB PCI Bridge
>> --=20
>> 2.43.0
>>=20
>=20


