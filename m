Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC42A606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=ftgHSoz+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd3S5-0003At-HJ; Mon, 14 Dec 2026 05:38:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xd3Ru-000395-Cs
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 05:38:32 -0500
Received: from pv-2005f-snip6-11.eps.apple.com ([2a01:b747:3003:202::3d]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xd3Rq-0001pf-MP
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 05:38:28 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-2 (Postfix) with ESMTPS id
 984A8180009D; Mon, 14 Dec 2026 10:38:17 +0000 (UTC)
X-ICL-RepId: 01a27421-bac6-795c-89c0-6f1168321569
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797244702; x=1828780702;
 bh=MaooqZHMB0t8jf8nGtFwZ5R9Qj3JRgGg8EPNosLOvdc=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=ftgHSoz+B8Q2HT3Crs43Ealzuc3JIei2d/6PJWAlPEZQDhAmh2CB0kKMtnVhrDm+mdJhBooAAic8oX+dvn3a2zae+jTUoN2cwDz5koVL1AYpBeMRCQ8jltHMbBsIRhRv2XnQuThp+phrBYhGYX9UBcT818yY+K/PBc9kywbG83PwXqB76tiaj0peJoO6q934cKHLTMGOwn2AmmdN3KlJsCcLjSZ0Px27SvGTkHH+YByJkY56KKSYpXlCY4DFWd5eWy/UjHeikBuKfnty5NMHd6tdmg5KB0mFGhNwmfDWH5b44lMsJYtPqR8r1NDSEeLjBYQ9b6B5wiL8NYt56X1ttA==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-2 (Postfix) with ESMTPSA id
 C1E431800182; Mon, 14 Dec 2026 10:38:14 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] target/i386/mshv: feature-gate tsc-deadline msr
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <ax-_se_6mf19SVx8@example.com>
Date: Mon, 14 Dec 2026 11:38:02 +0100
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 =?utf-8?Q?Doru_Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>,
 =?utf-8?Q?Doru_Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>, Wei Liu <wei.liu@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <BF08B5E9-DAB5-4208-98B6-98F3A6198B4B@unpredictable.fr>
References: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
 <4116E001-948B-425E-8DE5-9DB65E3CF71E@unpredictable.fr>
 <ax-_se_6mf19SVx8@example.com>
To: Magnus Kulke <magnuskulke@linux.microsoft.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX+DVRyup7eslK
 jsgKursk18nXh5BJ8vzuKgaD75E6ocyqg19kpgnLPsiTKP29w/TdjcIirNkI+svTnU4elj89jMx
 7JDOchF8LuvNPieezR1ppu/A9oTCBUg=
X-Proofpoint-GUID: 4UDZk3SLUueb7bccBRfMTvrRCKV1TRw1
X-Authority-Info-Out: v=2.4 cv=AvR7T+9P c=1 sm=1 tr=0 ts=6b1fc71a
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22 a=Da-wPGOzCPo0rgK0bsWi:22
 a=yMhMjlubAAAA:8 a=UHCWTwdp4OxpLKtEpgAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX6GFka9OR/XzF
 I0jPgDKoXmXZc5dboqCMbpk8Lxz/O6fzfC8Ztb4CQDzvpLuBt+q8YTyxU6bG97sve9bP5IqWYiv
 ko1AjFGxzmYaa1XeQqsG/SrVYQy3L7E3c0k7HP+7WgUMQ1SlzbkR9YxNqVbkg4NZ7eTE2D5SZtW
 nIwo0C7NX6P259nwEa0Vdwan3KWVoF/Ere83JjcnGh+jfMWJJnba8BXcLoOQNP254vMha2oxipz
 5cHHGYPraa7RlDgwq6L8R/We9YG9pMdO70xk+jN7vP+Zl0snsqWoGNouKTnaKLyPHVvhKH3ov9i
 GdWBuiHZrr18G5FGQTODqmsonHlqAA8kFg+K80pX9xVoDCjjbd4+8Na2swHVTE=
X-Proofpoint-ORIG-GUID: 4UDZk3SLUueb7bccBRfMTvrRCKV1TRw1
X-JNJ: AAAAAAAB5a/3evF+A7COsLh7Cs0z5BF4DL/Bq3a0an9wXZdKrenSGcG3GMxpG1XfJL5cU2
 R8oS8JdQxaGy6PHmdATt6PrOrbhmL9YCCDHw31Ke4jjgttiJHjO1S77NXrTsuGUQY71XGf
 KRJyHHnifmNMnibZiHLUMAiZ1qf1SEUP467oXJjhUJx7juhuxoqjo6+GBSdU3u46IO+eZO
 Amz/SnPHOUk22pKgd473eq6DDgeC6P64G/CcbJvszt4i00x7zAkyFoEmPsFfrdNq9LWJix
 /lk+L69mS12+cf9l8CAFE9uamtjm276F+c+msopYzHaIZJfoTFstntQAGzS+Df2xLycPY6
 UoV9zz9nRcP6gmstWiovCCpIol296j+U/GN7S8nWyThg8IkmvcIDFFKzJ4nCAOcJ3AnMlH
 Fg5oUUW0aGADun5pTNSx1c+ng/n1D3SDu/JiGTLK7Hu3pkNctj/o+GI/AD903oXI6gk1sK
 pkdFo2N0u6sb+7GmFW/UjAaVXUsJm8wrHASfZZMrTiY7UMitiQWA0rQjPcGD++fUc0FAhx
 J9Bl07mJuGG80VrpZj8LIEtu38JYIdNPyhQzxL6hwHHxQyyDmVSgthd4wc1c76eKJ2Kf0e
 Oj8KnZolBZ7so5z5x8zRq2FkDupd+ltUz7ZQIzBoTDBlPApBJJcJTJCjlMPXq2r1aga8ug
 wW9dRT2meOr1yQIX+l/WKPpXvsbRS6hmAXFETIuI+AxCXhK4rEKcaeKDCf8G+zBJS85el2
 6zaIIc0NGWYQZAZ/Vx1OLUkwBY3aCMM850N5nB7Uprsi6TDof6guTUpfPsUtnQjAWQq2NE
 L44U4DLhLZ3hqdnxb3Gr8o3/ZBAJaChLOtyYm9GgzKXDMdiNvV9CgHpVIzx6fjq733UkUF
 w/yBihMp1HWxIo8lT7vO33EmPOyBv2PuERzvm7wAMQyIFRFSWsvbPEE6NbJOrtyu6fsLU8
 89EIDvV7WKUgiLYAude6OJry40K7RAvcwMbNcHh3E6mVu65kzWfVYrKqcdaXgQ1zHfF30s
 ZlWNiSwPiAaf50vbtmRJGSxWqQ+lWPv0iL1QuZOcyd6eKaIjYaMytLSTe42ytUY5zuak5r
 5Z4k+UDAzq40ANdW3JU59u2V8DDiAg9aaYklaG4DP0cjkPUFGDWTdicdfoMhElCE/S7YAO
 Blz231Wjqr7O0o5LxF0Ih7EsT1oZ7NaUCnL2G9jDdlOvraCB9gp7lp2unBkCtBjjRthUtH
 b2TK4c8u4InIjFqqi8E5lgIyUxhtmoq62EitQoleSzULPYGMrbEMsaI+qi++1sdtNE3Czf
 LlIS3aaJ7HpmEsVTm5F6RLfYhlQysX2tF1yB7WsvsDzKK1TtVIqY7GDaTEaNrkeBiHq043
 Z9knCpanTK3kY0gmHwNIGxfuPla8hCiRVYOKXFlaeHU3mNMDrf+n3jpBx9mdyLZOHWpwHB
 BVDTlrigtW5ie+Tv6oLcn3RGdrA27AsYFmLuaZFrWQjvLt5Y8znu467sQAD/GldNyp7wRm
 ZDsb+M4w
Received-SPF: pass client-ip=2a01:b747:3003:202::3d;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.pv.icloud.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 14. Dec 2026, at 11:16, Magnus Kulke =
<magnuskulke@linux.microsoft.com> wrote:
>=20
> On 14 Dec, Mohamed Mediouni wrote:
>>=20
>>=20
>>> On 11. Dec 2026, at 14:09, Magnus Kulke =
<magnuskulke@linux.microsoft.com> wrote:
>>>=20
>>> On certain AMD SKUs a write to the TSC_DEADLINE MSR will be rejected =
by
>>> the hypervisor. QEMU fails at the VP state initialization on those
>>> instances. The hypervisor reports the support for the register in =
the
>>> processor features bitmap. We add a case to filter this MSR from =
state
>>> migrations depending on the `tsc_deadline_tmr_support` bit.
>>>=20
>>> Fixes: d540dcc5e28c ("target/i386/mshv: migrate MSRs")
>>> AI-used-for: RCA
>>> Reported-by: Feng Liang <feng.liang@microsoft.com>
>>> Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>
>>=20
>> Hi,
>>=20
>> Should this be masked from CPUID of the guest too?
>>=20
>=20
> This should already be the case if the host CPUID has the bit cleared,
> which we assume here. tsc-deadline would be filtered out in
> x86_cpu_filter_features() and thus the guest does not see it:

hi,

on WHP that=E2=80=99s not always the case=E2=80=A6 is that an assumption =
or verified on
all the affected systems?

I had a WHP version of this workaround on my pile for a while, it turns =
out
that Darwin likes using the TSC deadline timer when present and that =
resulted
in a failure to boot on those systems unless the TSC deadline CPUID bit
was manually masked.

For reference that=E2=80=99s on Ge (26200) - observed on Zen 3

>=20
> -cpu host,tsc-deadline will produce:
>=20
> qemu-system-x86_64: warning: host doesn't support requested feature: =
CPUID[eax=3D
> 01h].ECX.tsc-deadline [bit 24]
>=20
> best,
>=20
> magnus
>=20
>>> ---
>>> target/i386/mshv/msr.c | 2 ++
>>> 1 file changed, 2 insertions(+)
>>>=20
>>> diff --git a/target/i386/mshv/msr.c b/target/i386/mshv/msr.c
>>> index a06844cc99..318bf27035 100644
>>> --- a/target/i386/mshv/msr.c
>>> +++ b/target/i386/mshv/msr.c
>>> @@ -309,6 +309,8 @@ static bool msr_supported(uint32_t name)
>>>        return mshv_state->processor_features.ibrs_support;
>>>    case HV_X64_REGISTER_TSC_ADJUST:
>>>        return mshv_state->processor_features.tsc_adjust_support;
>>> +    case HV_X64_REGISTER_TSC_DEADLINE:
>>> +        return =
mshv_state->processor_features.tsc_deadline_tmr_support;
>>>    case HV_X64_REGISTER_U_CET:
>>>    case HV_X64_REGISTER_S_CET:
>>>    case HV_X64_REGISTER_PL0_SSP:
>>> --=20
>>> 2.34.1



