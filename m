Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75ED606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=Mbx1v5q5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZRAk-0003R7-DI; Fri, 04 Dec 2026 06:09:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xZRAg-0003Qq-8X
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:09:46 -0500
Received: from ci-2006h-snip6-11.eps.apple.com ([2a01:b747:3005:201::53]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xZRAa-0002C2-9l
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 06:09:42 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-100-percent-3 (Postfix) with ESMTPS id
 5A15F18001E9; Fri, 04 Dec 2026 11:09:32 +0000 (UTC)
X-ICL-RepId: 01a240be-c1f7-7e6e-83fa-afcb81666b00
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796382575; x=1827918575;
 bh=c+9Qe6ItJDyjEXWhRrd+oP8z79I4NEMvJzhChFjATQY=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=Mbx1v5q5IUYx32AV9jjv6cvMSJFco6+YZ5tbKPWPNcl3ivEYnOTrXKRxhX+4eUBg4BXYJgaYaK+PNQxBIOKgbzvsgJoP7G0a04bMv4846bANvEwfmtJMZiG3dIw4rhwFDVaamhnTplUbo8HH8txpMWdtPJm3i8WLxhshGC3wFZHW6x8PkkitU2kDylkGoR1iXLKiW8dWwNVwFO6KRPixIoygzqhfA+pW1HfVSi22/9mcTjYzc3t+mjEpZx5V8LdQb0Of5BzgtRkJSYgSQNuLHjY3H+1CuUZS6Iey2cFJXu8P+6S/Ze2ATL5krGNQwccahsBn9iWNAUQGPcW4E+h1ig==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-100-percent-3 (Postfix) with ESMTPSA id
 D50601800258; Fri, 04 Dec 2026 11:09:31 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <bdb89ce5-d93d-420d-a66c-cf13fd9c737b@redhat.com>
Date: Fri, 4 Dec 2026 12:09:19 +0100
Cc: =?utf-8?B?IkRhbmllbCBQLiBCZXJyYW5nw6ki?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <74E9F059-256C-44F5-ABE6-A816EE6D6D24@unpredictable.fr>
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
 <axKAeQ9nMQEWtAmQ@redhat.com>
 <bdb89ce5-d93d-420d-a66c-cf13fd9c737b@redhat.com>
To: Thomas Huth <thuth@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX35D8qMbCmri3
 0n6/E/eNbvgiO8Kf3EagxSu0bXTfliWwhjGlLWy7wKJ/yL/itsCEVVjDgge7om9UVAjOlIsFdDO
 sa0lI+IGOTH63FkJvrdfKqc8P6i6PikxRhsgfvHDb0nE5OtL3zsU2S27cAZ5FkOsVclHmKYW7fT
 40PPBHcluTq9INkPG/O+0dDN+IY3ngtc/KroZAWK0fph2IEYJXwIxi5vUW26g6hLJJuC9wz4U5w
 sPufdH6yfjXpTx+6NYXcE1nDmVA8f7T5b5aayyUe2sGgp/p0rm6h8WSDN6scKzA0PVlJUyu1k83
 oN5Pt3j5KeBWGHn1jxKO3QyC3a8xxod3oVwRSwVZkFqeMwR9QnwuPPH9pEhUpE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyKQThfqZZIf+
 yRU4iHHxrgPc0aSNa/860iWegyh4GNoXAudnwbXdeMKOB0sAK5DxCeKCtYgvZxS4ryBn+crZV3L
 kW5GM64XMOiN6m+yhRo9JQdYtFcY0xE=
X-Proofpoint-ORIG-GUID: xINckdVFK1GlASshHfLnoi3eXKeDvEe1
X-Proofpoint-GUID: xINckdVFK1GlASshHfLnoi3eXKeDvEe1
X-Authority-Info-Out: v=2.4 cv=SqQFe/O0 c=1 sm=1 tr=0 ts=6b129f6d
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=RKZYdrCfCo-aMvuV6FxS:22
 a=ID6ng7r3AAAA:8 a=GaQpPoNlAAAA:8 a=20KFwNOVAAAA:8 a=asLDv5spQIOzc00zPA4A:9
 a=QEXdDO2ut3YA:10 a=AkheI1RvQwOzcTXhi5f4:22 a=xF5q_uoM5gZT5J3czcBi:22
X-JNJ: AAAAAAABK86NLZfI5TFW2nCKR+Baor1uMFndnhqP9sEqQ01domQ43He6eXmjzBOAYIxjXA
 doKL6eB1msZbdEsZ7JvMwrbIHQQTecPW3exQP3AQb1uEqFiM3+mERN++oGis4qWIoD+9UO
 300ThbyH68YyjgtF6lnrE8L4a5HqczPmNjBXZOsRvD+aftUfdX++Cu+1RjM0PZjI0nUERT
 rZMfWXxdww3ei9Z2GFYB2LxAWP+8PzB+TqmLWPomvvCeGtkIV3S72DDUozJjkAL4A8PXGY
 tKLIV0oG2jHnYvcF+B3CKGunc0+7NsMCOr09+TtDvQojRapXeRPr00O9p3MuwfT5SGiNpK
 1qSDOiPEce77LaA6vA9rnacFL9iE4cZCZKtwLdlUW+oGE6M2mYlNL3SQcxDbL8kobzdTKT
 1IulvImQ2x3GkXez8wcbGAo3x8GVrbv5GzNiu2S8g6/zGAfk60f+pJMcz8D4cIMbvkwrmG
 MQEjoUgidnjxT8YcG+6Hi3eRaea0+X7llksewi2uL8zvKuKv5g20IjB8dL4bEmgFu2Wk/O
 uQ2EQBHSkVFDTgZ3jgHsNBcbUoLBrKPY17DNVO7UIil1U7zWGPXi8fo08zMJCqvnhSpdvc
 LqDlwTVtui88jcHMwbO6dtta3NP0+t//Dth4W8KNCHlAbtpg2zs17IkcvaLisjIG3RbJna
 08TGbgImK49y34ZUW4fWRiiad/K6sFsqGjg47i8fQxWGO3Z3KKdZqB/zXgMxO09NYs6dgY
 Oznuuf0Xoi6/SVwvpXOwIV+dTtLN9CYKqrG0vnZh/KG6tdOnDH7WOpWX7mdncpUSMLtJ0c
 3mC3sJ4WOyAxY7khw9W7noM9MM5LVEgKuMJL+gvLMTqo39CtlG0K1Db+5M7mHkfwiC/PV1
 MJ2jD+sL6UAUMY1sWr3Uw3Op/qVkOeOfZtI8h/Tqf1Qyr9e6R8F+HVUE2nB1hh8WXcn7ZY
 uSSNVa4gf64UPGb2uuIQPqdR10KJy5oqrnxKY3aq83Cl6vZbDsLKuRFn7YXs55xfo5PpmI
 foL6xf7OfW2JqUDTV8T964zGu4bF2A0N86AUBLKfErd6jvjBdQedaMWEVUe8WS6TmCBoYC
 b8pDysDbqulLSfvVlKWIWklUkWgzQDQ0Tup3SgrBXn+Ft4i/fAsjvgArxAunRedPMmXzlu
 hNK5dOrxUZptxIWgbYv5kpxbQ/ukvjIe4LaUz4PU13b35Um+uzUM3X2roYbyx5cI4+IIeu
 hooxazhtnYbAd8/hVngJEEVwZM3SJN7NuS36ERgcy/4jsfGkyoQf+9/qfo4RSQzXSnBbX+
 v8+LlMUtpa4hUlrH/LER0DZ9iCWyhr68SRRB7IfFcSjAb1I4RPdY/eiizvNrH7rSxCShFe
 vjOo5f5aUXAX/Ad3hupUUDXmeY9SuIrL1dwCesE=
Received-SPF: pass client-ip=2a01:b747:3005:201::53;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 4. Dec 2026, at 11:45, Thomas Huth <thuth@redhat.com> wrote:
>=20
> Am 04.12.26 um 09:57 schrieb Daniel P. Berrang=C3=A9:
>> On Thu, Dec 03, 2026 at 04:08:58PM -0500, Badie Triki wrote:
>>> Hello QEMU maintainers,
>>>=20
>>> We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
>>> isolated, offline Linux guest.
>>>=20
>>> Could you please clarify:
>>>=20
>>> - Is WHPX covered by the QEMU virtualization security support policy
>>> in version 11.1.4?
>> No, only  KVM, Xen and Nitro accelerators are declared to provide
>> a security boundary.
> I just realized that the wording on =
https://www.qemu.org/docs/master/system/security.html#virtualization-use-c=
ase is rather unfortunate since it only mentions KVM and HVF ... we =
should maybe update that sentence there to explicitly list the =
accelerators that we consider as secure?
>=20
> Thomas
>=20
>=20

Hi,

For reference HVF itself isn=E2=80=99t considered as secure either=E2=80=A6=


Despite what the sec policy document says=E2=80=A6

There=E2=80=99s a discussion to be made about these other accelerators.

As of WHPX patches I=E2=80=99m struggling to get a review for:

=
https://patchew.org/QEMU/20261125150952.48332-1-mohamed@unpredictable.fr/
=
https://patchew.org/QEMU/20261201003224.89150-1-mohamed@unpredictable.fr/

I=E2=80=99d really like for those to make their way to 11.2 but that =
depends on a reviewer
being around.

More of a reply on the broader =E2=80=9Cis it considered as secure=E2=80=9D=
 story:

I don=E2=80=99t have all the answers yet for that, there were some =
discussions
but nothing concrete yet on whether to commit to the security policy
as-is.

The mshv backend hasn=E2=80=99t graduated to production quite yet =
either, and
that=E2=80=99s targeting the same hypervisor but from another part of =
the org
chart.

Will talk a bit more with the mshv people to see what=E2=80=99s the =
right way
to deal with this=E2=80=A6 but this is a story beyond just WHP.

But as of today, even if I write patches I have no guarantee of having
somebody else paid for it to do the review part.



