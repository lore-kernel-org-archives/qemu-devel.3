Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0400606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=S8Os7bG7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYBRG-00066V-Sk; Mon, 30 Nov 2026 19:09:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBRE-00065e-QO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:09:40 -0500
Received: from ci-2002a-snip6-11.eps.apple.com ([2a01:b747:3005:206::d]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xYBRC-0007fX-DY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 19:09:40 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-60-percent-0 (Postfix) with ESMTPS id
 DA45B180051D; Tue, 01 Dec 2026 00:09:36 +0000 (UTC)
X-ICL-RepId: 01a22eef-7d13-7ff8-8583-0d9bb23d3596
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796083777; x=1827619777;
 bh=nvtqgSd3dJGfC2qzyyY6x/yOluRUlV/dzekxth0Rc1k=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=S8Os7bG7fg7MW+6K94h48OZaSCXQScDqe5EBE2DORCohdcyDtxx+TT+9ewFJunFNBse7wiL5pOkEehyK/rb9NtjThTRJaoufDPVTb257+CeRCfnfFJjDUWA0mEVXWOk0Kg8AU/7RYSthBTb+cC5RgkiltEEjrkXySkrgr5mzv5OT6uFXPggozcJ4ofD5ZR4qnOKuZAXD51mMEvNbpYRJcUnbxxtByVwwsgKkESN7VgHmdLdRMpcQ2kkpp/r2AhumsRsdn+MJuidj/F9T57I4JNTkF82Kiw/tui+cqD4TpdeH04t16D7AKr1fwKJXnYdq5qs7z4C4AtWeO7J/GBjg/A==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-60-percent-0 (Postfix) with ESMTPSA id
 CA6241800171; Tue, 01 Dec 2026 00:09:35 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [RFC PATCH 00/11] Implementing FEAT_BTIE
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261201000426.84449-1-mohamed@unpredictable.fr>
Date: Tue, 1 Dec 2026 01:09:23 +0100
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?utf-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <58AE46BB-3EE7-4504-B66E-73E5BCE134CC@unpredictable.fr>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Authority-Info-Out: v=2.4 cv=AfgkjHXG c=1 sm=1 tr=0 ts=6b0e1041
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22 a=XqUgTU364RIWfhS-Fj-h:22
 a=7CQSdrXTAAAA:8 a=GaQpPoNlAAAA:8 a=KKAkSRfTAAAA:8 a=NEAV23lmAAAA:8
 a=_xgodEac6JEBEI2uCrgA:9 a=QEXdDO2ut3YA:10 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=xF5q_uoM5gZT5J3czcBi:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: HVR5V1fNfroEi_whKvYkchDkztztL4FG
X-Proofpoint-GUID: HVR5V1fNfroEi_whKvYkchDkztztL4FG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfXzvnP6U6M72hO
 GVWcHSPSn1K7iW4R6r8kKxdCl6eXwtwEYWFCdK7tNQ3eS22nlewjAM0Rn7hvNYK40NEeq0TIY79
 N1cukIQQCSxwbMhChCLdLoCg8tdw47k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMCBTYWx0ZWRfX9WDjRmcXDbFo
 0k50gGGC7MLcX9cTQYL/p+kFqeuVAfym+rSKopeY2d1gYWIUud4VgZEEmB0xb4Oe5DrmFc9NnC/
 yJtV+dpZm7BVRLu67Un2G927KUGKDg3CQoPz7/W1uAFs/LOCHLPpv1MomMyGT7nsfFCZ8IYmGHS
 SsYuJIO81UTXfi1sZse1PnrykT6mpwCCiyQBjoBikhwhDtN+SMXZ3J+PqslrnVJti7oPjfh8z+m
 IRQEZtRYTMhSw+pMqh65cK3XEHfU+gxqhlC1VMN4eJKpAPhrJgeB2Ka0v8Gouopin5CtF/ze+x6
 ArdrY6n9Ek4wnbLc9TlH2UGM3sFX9U36BtYaKREwsJdbCbJ/NOIjP942tDnHP4=
X-JNJ: AAAAAAABoSpoSiD3r4+dxayFMBADzU9DksXZuq/ICPXfviw1f8tTa2CCmpmktaBtSElUJy
 gXGkhqg13mfQHMXiLWP+0Uh6Jo1+Xh077RHdRJnaXX0QoKbedZzcmDYUvuVkgv7uXqxVQM
 oIKUyPBGY3L62W6y7eaT/ttuiWBYUhU/IYPqnKqd49/atp8Kf4oPee0AAqzcvrqO1u3CDb
 0Lo3mot/BQxrK02UHaY0/N+kcVarGK4AMMV3JCR5zL7l3J9+5An5L4vFb4SiUFU3hoy4wo
 ALr3lcoDKebG8H9X7ZYqRVpir39N7CR66PKu9rkkcc2a5vWmVo3gk2eUjykxYdENgpWOFA
 t5lPtEHgJ9pe1C7YOirPa26Snrs0axJKlFvgJyUW00vVdtHV2+K/7eHoUq8g9gTO2J8SGr
 IElOiyztMj5yyyLJ4MMNBgGJL6mzXbYQtkX3opo8MyFwxZZwWjF0QcIvUrcGTzLBstwSe+
 7nFoIvFNWkT9CJfv6WW7GI2WMGVN6NNVhbQyEwK8nADFDWjj3wvSzADdmn/fLDKVuMXsPe
 XaE67RsOtzQ0pzqKuHujbEXFOdwvxBMx94cSXUs4KAW6nffWCXUuXcg8XVdIeu8y6jmmZe
 bGnzl1HiEPfbEY0ITwg9Iwkde0NT4Wpcq/wWHIYpGtJ5Px8olPHXairWDR+MNLJ3k3iDr0
 DFDgEtz5tDf24QFiUAbqs/ejY3+yk7R4KUfgnI6RD6VYPy9AMrYSfvEFGqVCqrD5rg1wHJ
 5b+N8dl0kMhxyNOXghTDWXGtq6ZB73FYfp0TE87+7P2lK15aYGUUhM7twxlkesS2BVOXsd
 YN5VhJW3lUXhWFOjMTLw9T+puFhZUZO/tex7o+lVNWvuhwScTCGeFDdWbdSU8FwnkTOlk7
 Z84PaJ3XkFP8IZhrbwhHYo0dzrPPppPA2KAxZXIb4CfOXtkuRen6VLsOYcqive2IZs66Gf
 7j7sXZc7dWOJxIyd5YxVI/L6PeLHUgE58FATRo2qsPF0aa2JL5E+1QFr2KLk4M+HZCKWok
 uwdPNpoxBLRWWSp8AWiCcDXiOzdx+e3mr0CaUCfHgAqg7tSb2bfXJXYjC5xpJaGydnL7lm
 gZnNo5KA0pgHobvQeRfho0X5DRL7yjrMrvZPkQ3R4/iUtEIZ8RPzwY2KAxADOMXdysbw+C
 JHhGvI8XhwYDIjkEbQNms5/iZIC/UWNNlWfiFX6bWIY0G4tOxWZgQznwCyhqEKApYLrNoC
 ePwIadxJiR3O4Ind3NnNySYA6Gx2sKZ0xL9MplMSKAF8lrIkhxD1SLmKwJjZJg9MLvIwzo
 SjctiNwdlZsCgCAiyhpJaN+OcxvJSa4wRVMPqIeinGiujEXwJem3qKn9QVBYemdu3Hxr7I
 lt4rcwR35iIxhdpe4nkCsiPHPDcdzdG4PJZ0uQ6zbQ==
Received-SPF: pass client-ip=2a01:b747:3005:206::d;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 1. Dec 2026, at 01:04, Mohamed Mediouni <mohamed@unpredictable.fr> =
wrote:
>=20
> FEAT_BTIE is an Arm extension part of Future Architecture =
Technologies.
>=20
> It has a high level overview documentation at:
> =
https://support.arm.com/documentation/109697/2026_09/Feature-descriptions/=
Future-Architecture-Technologies?lang=3Den
>=20
> And is documented more in detail in the Arm FAT system register and =
instruction documentation,
> together with the pseudocode in the XML provided as part of the =
Exploration Tools.
>=20
> FEAT_BTIE is a prerequisite for FEAT_S1POE2.

Oops, to clarify this patchset applies on top of Richard Henderson=E2=80=99=
s=20
target/arm: Use tcg_gen_goto_jc* for aarch64 series at
=
https://patchew.org/QEMU/20261030194318.319310-1-richard.henderson@linaro.=
org/

Did push a tag to GitHub at =
https://github.com/mediouni-m/qemu/tree/btie-v1

>=20
> Mohamed Mediouni (11):
>  target/arm: ptw: implement enhanced guarded page bit
>  target/arm: cpu: handle 3-bit BTYPE
>  target/arm: translate-a64: query whether the page is an EGP
>  target/arm: translate-a64: implementing btype_destination_ok for BTIE
>  target/arm: translate-a64: determine BTI state ahead of time
>  target/arm: translate-a64: set btype on returns
>  target/arm: translate-a64: set BTYPE for b/bl
>  target/arm: translate-a64: set BTYPE on conditional branches
>  target/arm: translate-a64: set BTYPE for an always taken B.cond
>  target/arm: translate-a64: rework BTI for BR
>  target/arm: cpu64: add FAT architecture
>=20
> include/hw/core/cpu.h            |   4 +
> target/arm/cpu-features.h        |   5 +
> target/arm/cpu.h                 |  12 +-
> target/arm/internals.h           |   1 +
> target/arm/ptw.c                 |  34 +++--
> target/arm/tcg/cpu64.c           |  21 ++++
> target/arm/tcg/helper-a64-defs.h |   3 +-
> target/arm/tcg/helper-a64.c      |  41 ++----
> target/arm/tcg/translate-a64.c   | 207 ++++++++++++++++++++++++++++---
> target/arm/tcg/translate.h       |   2 +
> 10 files changed, 265 insertions(+), 65 deletions(-)
>=20
> --=20
> 2.54.0 (Apple Git-157)
>=20


