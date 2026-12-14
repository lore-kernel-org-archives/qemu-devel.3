Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C32B606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=SkZ4WkPA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcuT8-0000JJ-Ia; Sun, 13 Dec 2026 20:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xcuSv-0000GN-1t
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 20:02:59 -0500
Received: from mr-2003b-snip6-11.eps.apple.com ([2a01:b747:3000:202::15]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xcuSr-0007Va-Ah
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 20:02:55 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-60-percent-6 (Postfix) with ESMTPS id
 3E655180038F; Mon, 14 Dec 2026 01:02:48 +0000 (UTC)
X-ICL-RepId: 01a27212-db09-7adf-8f0b-9f2ecf14b38d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797210169; x=1828746169;
 bh=aai6hXyeV7OCG9DowGvEjqoG71y7+5BBfOVNNygprT4=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=SkZ4WkPA4nWSHxcKKNpyy5lfN0wOAqfX+4d0+kFQlsbqhKklOTA14uHZzlt7cQVypORBZkvLV5Kbv0K7ZeypsnaviQB1phljKKZmPHg12UI22zwOMXGYdi4ND2hsXV8V2GdDP+5mm37MVgEWoPBFYL3ALhZ8ngqOjk+uM0fadb+dVAwq6+6cqUmWi7ThLr/Wugw+gOyRowPW/uQTgnEaMK7RxCyg57QMZdmlr5PM6+2VtZi2Qa5Ks8UNrKUIFB3x2mI3U4P3505dXdSqhOHf0CIpALZHACLgnDhtgWY04+GLAIBif6eJKP9sLpt/NZEmnWblTMIFPcTCpdiSadHT9A==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-60-percent-6 (Postfix) with ESMTPSA id
 8474B1800110; Mon, 14 Dec 2026 01:02:46 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] target/i386/mshv: feature-gate tsc-deadline msr
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
Date: Mon, 14 Dec 2026 02:02:34 +0100
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 =?utf-8?Q?Doru_Bl=C3=A2nzeanu?= <doru.blanzeanu@microsoft.com>,
 Wei Liu <liuwe@microsoft.com>,
 =?utf-8?Q?Doru_Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>, Wei Liu <wei.liu@kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <4116E001-948B-425E-8DE5-9DB65E3CF71E@unpredictable.fr>
References: <20261211130925.321926-1-magnuskulke@linux.microsoft.com>
To: Magnus Kulke <magnuskulke@linux.microsoft.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAwMyBTYWx0ZWRfXyGmOuzUmTCRP
 vpjoW1Us49v/76bIzToy/xKt7Y3abE8lOVEnFCIi1Nv8UcWGmVt7wHsBtI23UGYH4snsY+A5zYc
 PxCVSNBzUVu9HdkC57W8grofVCpiGIY=
X-Authority-Info-Out: v=2.4 cv=FsmQbGrq c=1 sm=1 tr=0 ts=6b1f4038
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=5dLkQmbtQYkJk1E8iZFh:22
 a=yMhMjlubAAAA:8 a=liuj6kNWKF7PapgMlPAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAwMyBTYWx0ZWRfXz2CI41ctsh5Z
 j7CjckFDL/KNupqmelz8pSAzYAZejse2sZ0bwUOB4FcKxK7zfnZw4CGzUd4OkyQxCGPLgnO3ibJ
 VCfiWAOtfIed9dIbpJfq4166M/vAttajLE/rD7pzxp6bEM6ta84Ju4dWiyWS7cP9maxw2DViy2H
 tP1Tf9jyyM9wa/I2jX2FXreFnFKrOL4KLGB06dDn9e7Hx/krqZArJqt36Vk4/gkE6MrpgpESNlG
 Orz5j10JuvwteRAtX8unBunOqzDp1eqKkR2QopfThYj3buOzj7UedWRe9Nb9A8kEvZWFDpBaS+l
 gbR9isboQXjVyJUEeYw285TXXmsXAVcNuPCaSOl4w9mZah5F3bRZjECayJ8bZk=
X-Proofpoint-GUID: jfvJU_LUsi3mlLZXD_MenS-9cyRhmTQ9
X-Proofpoint-ORIG-GUID: jfvJU_LUsi3mlLZXD_MenS-9cyRhmTQ9
X-JNJ: AAAAAAAB8hk6xHrkUx/JK96cVE8fDDrYUE3PTxx2RIF4pJ0ZgJZyACYQlLgd201Ddj2c7G
 +hQ1CXaBBIogBncxdxrjhxGFDuZhcL1mz4TzMCrVCBTOJabcIDPWY8RzidfcHzDTR02uw3
 zv8OTHvjUoKzUL1vJHhwFLU/Qmbc+ScYHkmHR4Dg7ZoKjpYhlvT8Afa7QBTFn+HmDCqC7L
 2DGc6CPGTdwBy7y+IY5ArdWPcbL0yyOsLygQsTVTC//49mfM2onXCz+iDIdURLjdikPrFr
 4E1xZOkVGVT/WLF3boZSOtMdvpx2v6qMSdQD01jH/D2u23u87MsABXnRf7CiH/uMFN3m6f
 +w+0PYr9jNOyrwP197wB9X25ToUoQ6MFXq0/UbTJ1X3q1WQAp941f9xzQPaWgWkbJZB0/4
 GtmqJvPBt/5atxcB5lbpForC3QxPCPTo9VW9FafuMOo6RPoLkJdR4ORyNUH1GQduvyGV3c
 LcDQ/bjFq9MbrmhQaXUiz8O+phNpOPFpI1t3AyJ7f5hnQ+yq9syg6EENWf4Zx5uTPZ0YfH
 q7GaIZhMR3gV8MVbJYWe9cvKwxn3v74oApTCrQbctzGr0Hm/dwbzrBSZFdZQoMLcYnHpKw
 xtjffC3jRkOGBQNepphuDU1ae8ik+QVthjZq2xQBELrjfKbiXAj8I6diRWA5HheYr21bCK
 kl+DncK7/VxTQ1bkO0u92ljjypIqr8UyFilQhYa/Ozf1i8fjCr6SmPIdPpJiOHpWUca50C
 +YiV5YUqaPeQR3wdokx2ATx5qvtzl6IhVt82yERCzNtArFTC+bIn6VUao6EVMYAzeEIIxo
 +YdJQjEULJxyB3dbiS3AI8Cc+zHXp+fMvS52woRyrQqmcN6HoWX5/+bG0F08VqRUPVw3DM
 QsfOv2R4OZDqN90CNrb7r6YaWtic2E5G5rcUDT4JAqrxKkvE5XsAJBtrqil69PjYASfkVg
 rST9SNyNGiqjXO8POh5+AU48488jiRrcR17xXxmpilS2qoREDG5vTO0Khe2So+hFtqGHom
 hIJTAL2hy/g86PJenY4eKzS/XJz63CgXAOnbwystgkTdxOKf15lzlyH4M1L6Dr82SL5GRL
 C12RZKc/Z8OrdDzjDo8eV6irccCBbDrXmY0S/SPXBAfJhYzrqPR33kMTs7gZ4R19E7EcHy
 N/wTHJlozNo4B7zAZtdNqFqOuN5h4nk+09/kVV6a1biFfEWC4fj/7bNYdr2LixHEKwFiGc
 BUN8uSAK9cHHzKLv1F+WK3j6x/nfhS9wTg0shq8w2qnZnQx6xOjTNy/B+r4l72UVE8uWau
 Wy4TeYy3gTazDmnOkUZFSWKZiut7r8q9wJ2ZzsMYfDpA+01H9Z0betPFfkX+UHprtaC9nL
 7X9K07sv30iarrHDa5gulbY+jTP9VrnlFrkIWO5/4OXRhsFohxCC0S+CmffUPaSwY1SxYf
 F+F02tLzA713YEB5DgYbPj1Eaq8dA+E64t
Received-SPF: pass client-ip=2a01:b747:3000:202::15;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.mr.icloud.com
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



> On 11. Dec 2026, at 14:09, Magnus Kulke =
<magnuskulke@linux.microsoft.com> wrote:
>=20
> On certain AMD SKUs a write to the TSC_DEADLINE MSR will be rejected =
by
> the hypervisor. QEMU fails at the VP state initialization on those
> instances. The hypervisor reports the support for the register in the
> processor features bitmap. We add a case to filter this MSR from state
> migrations depending on the `tsc_deadline_tmr_support` bit.
>=20
> Fixes: d540dcc5e28c ("target/i386/mshv: migrate MSRs")
> AI-used-for: RCA
> Reported-by: Feng Liang <feng.liang@microsoft.com>
> Signed-off-by: Magnus Kulke <magnuskulke@linux.microsoft.com>

Hi,

Should this be masked from CPUID of the guest too?

> ---
> target/i386/mshv/msr.c | 2 ++
> 1 file changed, 2 insertions(+)
>=20
> diff --git a/target/i386/mshv/msr.c b/target/i386/mshv/msr.c
> index a06844cc99..318bf27035 100644
> --- a/target/i386/mshv/msr.c
> +++ b/target/i386/mshv/msr.c
> @@ -309,6 +309,8 @@ static bool msr_supported(uint32_t name)
>         return mshv_state->processor_features.ibrs_support;
>     case HV_X64_REGISTER_TSC_ADJUST:
>         return mshv_state->processor_features.tsc_adjust_support;
> +    case HV_X64_REGISTER_TSC_DEADLINE:
> +        return =
mshv_state->processor_features.tsc_deadline_tmr_support;
>     case HV_X64_REGISTER_U_CET:
>     case HV_X64_REGISTER_S_CET:
>     case HV_X64_REGISTER_PL0_SSP:
> --=20
> 2.34.1
>=20
>=20


