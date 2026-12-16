Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DE8606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=yR4mc3J3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdlke-0001j8-Ut; Wed, 16 Dec 2026 04:56:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdlkb-0001hr-D9
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:56:45 -0500
Received: from ci-2005a-snip6-11.eps.apple.com ([2a01:b747:3005:202::d]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdlkY-0006JG-Pt
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 04:56:44 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-60-percent-7 (Postfix) with ESMTPS id
 ABC4A18004F3; Wed, 16 Dec 2026 09:56:37 +0000 (UTC)
X-ICL-RepId: 01a27e48-4e30-7e64-84fd-0e7b9bcac6c6
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797414998; x=1828950998;
 bh=anKrLPTRdacrNuJTITth0mL9C4x6swAloZwpBnHTZ6M=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=yR4mc3J3EJ41hOFhYKnEvFoqHyi4Aio6dzfQbjnQ5sPt1iy9zy3wQcIkiiFoztH7c+JXVX7qIQzVu9udUWVe1vu2QQytRGpKKKfSJ4n5mtofkYmlWMsU62v5zqI5MJagnN221O7lqSP6UCd24fiKEqbIkhTB5w8rX8SpL5CGyCji2dYcCj6N2DyZOSgakgzCZ5h/M5hBrjqpXtLfBdRPyzqRC3WtTBg0s39m1MTYcCXZTjEimOW6LfqnBgkTkAfM5AJNQJyJsaK/eqm8YHKAQZh25eZd+xQinGDYDmGTj/Tedocb4czxAomrz75cIVdAKtT4x8OcTB5K/jFhQNL3UQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-60-percent-7 (Postfix) with ESMTPSA id
 C8EF018002C2; Wed, 16 Dec 2026 09:56:36 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: Cortex-M0+ and mps2-an383 emulation?
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net>
Date: Wed, 16 Dec 2026 10:56:24 +0100
Cc: QEMU Developers <qemu-devel@nongnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0D8720DA-B932-41B0-B1CD-3853AF4F74FF@unpredictable.fr>
References: <6ADC699F-B045-47B8-993B-2A8D24CC5C88@livius.net>
To: Liviu Ionescu <ilg@livius.net>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfX37qfxYy37PMn
 aZyLFfXDonNoEw4/BLCzjyNvYvSLJbAve0ptVhTjD1qK2m34rZXlCe/ld6M/Mp1hbIMmND1iK5u
 /SGGfaC5ScgiGlS+REH73IFrMqgeseTOqMjGJgk5sBEOQb0DvmMfnNrgHdMlJ2ESK6ZzPNI7ose
 d6yrvTG5FybFKY+kMJBrLRl2Ri5VXJAZBv/lu9p7ikazCpwvlg9ex5tnx+RajUs6ot156TS9VWM
 lNA6pST7WoxRdGoWfdEitzgb+wDhqIWMnT/Llbmlpwwqhey6PFV2G0rykBcaPp6u+FJEC+VuEOG
 Q+3bM8+/pb2TUG3DGQMVg/1iuHDYfQ6pRGJyDgpyHGe0Ew8g2f/mFfboxZlPcE=
X-Proofpoint-ORIG-GUID: HTv1bmoTwMBFtNFLnRuY3isz4rlczRYX
X-Authority-Info-Out: v=2.4 cv=UrT2pOwB c=1 sm=1 tr=0 ts=6b226055
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=S9oidJ0X30WSrBQ5NySO:22
 a=RTrrJmQsAAAA:8 a=Jej1b0m6qRySdcCl4WAA:9 a=CjuIK1q_8ugA:10
 a=o1-vqYI9JGCGap585iG4:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXyPfP/jEW7ZOZ
 GCilBZNBibGhxOVS0H1WTISym3958cv1vM5fSV1BRoFC/rH0qm9vMxxqtRBxAUDuPP1EhopHHTf
 jkNKAOdyb0EZO0Wl1oL6Xqz4sUA3wsI=
X-Proofpoint-GUID: HTv1bmoTwMBFtNFLnRuY3isz4rlczRYX
X-JNJ: AAAAAAABwIvSsMDOmMcQltg/9pspKGh2LPZlH49oJyrtiL6aVnL4EWzygGa8pe4bcyL3fj
 ZtrZcxs1JYick0FZu5roFF+8m2VHXWQVs+Mb2k3XYbfFqzoIPrmP1yGmgubUYVRuWXsb+7
 JIU9Su627hYSjM/uDf+T0n4n0DBgrakoYfcoJMlpfcCFpsmwOqOaBkXBm63HoTYx5Wge+Z
 E5CXPN9aP4RLPJLiZV47m+UVPVRFQmhwBkDkFL887BMbZBqBHshK7Ez3Y8DdsJRLSfD/e3
 dBhX/TsYFhtxZJzOspAI880QMVjfGX+J1qIszKRmjS317tUIDP7t74K822ztgMu9Y8zvln
 qd40NeJQVu9PLrwCrBxSDz6fUyOj4yjupETDE0fSj2a803JBhpw8OlS3JhjKyOF0ATFjFI
 TnrC7eN+VO2DmpwjYGXt1I0B+yP/heHi91dXvc6cW4q3tcXfKL/rTrbuu8WNShGvyR/FKB
 Lu4y5JJwDZ/dRWCfc6zharxJqklZY0PHiKZrJ++pUD5uCwhmC5DtqIRaDiIQSIp25aqzAQ
 ESz4v7J9WNqIFu87o+O3tzEfUAhf02zO8EjZesafy2YzDbKnmbjaZfFmIcU6ZboGZFmBPa
 LvTQ1rWu+i1bFfy3GYLMW/xD8+u2pczIGPrn0xOiRSsVJtUmTLn9qefDcnr60RCpuZXv38
 5Sy6L/50U1zAoy7iqmIWoAzg7y6EYVOs8DzLkWM7bQHcmALw97xaVMaxlPv0h71PXVtU7J
 Zb9MaY7P88LzhgaD6It7y94udeVoxfZEgLD7mnEucdk3Vv89Wla4mvxjGxXR0mz1e1U80u
 Mj5d8L5oG7bVbwE8MycTBdpl786u6xmbwkXJTR9iEZtsjJgbx17yc+jkd819Lwc1CHVohR
 vIDz4p9qu22xALcylLMB9o2Tkvfhp7qv+8O4CsIvJvcJR/Pwc+JCk7dam7rvhIk4K+/FzC
 eFSh1em28vhowuEwJwsR9xqM+O1Ws7HTv7mKi5YS9lkbPrimEsjK/bwlBE09/X9ItkPtJB
 9r62MEW9THARM8mIMcdiLEPV9hURERhtkRc1o4Mm5TPFIstJwBUdPn7FPobF4+auAfzxfn
 odGnja4nQ2PKyv6cY1H0sd8PENX9eK+BJxpRC9ig0458wFIoHGQRq1KiJ2p6JPMdd7bnAP
 qigErF71ikoED5KO65bd05dxyubkWge5YydGTyHhdUR5T1uxm9zPmjlc3xseGvQjVd5l0t
 iiN/SRG07xUlJf2jbaiq4DufKdHd6xA51cSDjONyhy16kWR5HXXy0PQeMmxpAPql/UBWSc
 2q+5paPdeFCvW6iBjhzOJxj5VPKjBQrMjHLjH7Edu8bKlWx4UyKvJoCeNcB6rvWNBWVgok
 ivk=
Received-SPF: pass client-ip=2a01:b747:3005:202::d;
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



> On 15. Dec 2026, at 22:07, Liviu Ionescu <ilg@livius.net> wrote:
>=20
> Hi,
>=20
> For my very extensive tests, I successfully use =
mps2-an385/an386/an500/an505, but I would also need a Cortex-M0+ board, =
like mps2-an383.
>=20
> I did a quick preliminary study and apparently the effort to do this =
is reasonable.
>=20
> If I manage to make it functional in my qemu fork, would you accept it =
upstream?

Hi,

You might want tolook at the patches in the list for=20
the RP2040 (and the  separate one for Cortex-M0+ too).

mps2-an383 support would be welcome too.

>=20
>=20
> Regards,
>=20
> Liviu
>=20
>=20


