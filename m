Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAB4606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pond.sub.org header.i=@pond.sub.org header.a=rsa-sha256 header.s=mail header.b=kbNo1QPx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbbwY-0004UT-F9; Thu, 10 Dec 2026 06:04:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbbwF-0004T7-7F; Thu, 10 Dec 2026 06:03:51 -0500
Received: from oxygen.pond.sub.org ([2a01:4f8:13b:3ad0:1::3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <armbru@pond.sub.org>)
 id 1xbbwC-0006GI-EA; Thu, 10 Dec 2026 06:03:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=pond.sub.org; s=mail;
 t=1796900609; bh=D3lbF72nJugQm4oT6H7ZXNCHIKwiJ6sosvdGya/JTUI=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=kbNo1QPxzsjZI5fcb9cgv5a70/FiP4csOEGUxmJEzzrUz886APT1xtQwt33s8aWbL
 uT2VijhbEUS4DRISo/g4XnCkYCZ3Ozc6hg7Up65AJ1mgsoZguw7GEnmSUZwQAY3plA
 Lax7Gn7dInhkQ3q0UzU3E1HMXsI6qMywtlZTPGRg=
Received: from blackfin.pond.sub.org (p4fd045cf.dip0.t-ipconnect.de
 [79.208.69.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by oxygen.pond.sub.org (Postfix) with ESMTPSA id 0865620191;
 Thu, 10 Dec 2026 12:03:29 +0100 (CET)
Received: by blackfin.pond.sub.org (Postfix, from userid 1000)
 id 3773821E6A04; Thu, 10 Dec 2026 12:03:38 +0100 (CET)
From: Markus Armbruster <armbru@pond.sub.org>
To: Khushit Shah <khushit.shah@nutanix.com>
Cc: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,  "qemu-arm@nongnu.org"
 <qemu-arm@nongnu.org>,  "peter.maydell@linaro.org"
 <peter.maydell@linaro.org>,  "eric.auger@redhat.com"
 <eric.auger@redhat.com>,  "eric.auger.pro@gmail.com"
 <eric.auger.pro@gmail.com>,  "richard.henderson@linaro.org"
 <richard.henderson@linaro.org>,  "pbonzini@redhat.com"
 <pbonzini@redhat.com>,  "philmd@oss.qualcomm.com"
 <philmd@oss.qualcomm.com>,  "eblake@redhat.com" <eblake@redhat.com>,
 "zhao1.liu@intel.com" <zhao1.liu@intel.com>,  "cohuck@redhat.com"
 <cohuck@redhat.com>,  "skolothumtho@nvidia.com" <skolothumtho@nvidia.com>,
 "mbawa@redhat.com" <mbawa@redhat.com>,  Shaju Abraham
 <shaju.abraham@nutanix.com>,  "jsnow@redhat.com" <jsnow@redhat.com>,
 "crosa@redhat.com" <crosa@redhat.com>,  "kvm@vger.kernel.org"
 <kvm@vger.kernel.org>
Subject: Re: [RFC PATCH v5 00/21] named CPU models on Arm64/KVM
In-Reply-To: <E88C69BC-EC1A-4567-876E-A4E865541FF4@nutanix.com> (Khushit
 Shah's message of "Thu, 10 Dec 2026 07:47:54 +0000")
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <87ld5xh9my.fsf@pond.sub.org>
 <E88C69BC-EC1A-4567-876E-A4E865541FF4@nutanix.com>
Date: Thu, 10 Dec 2026 12:03:38 +0100
Message-ID: <874iclgzxx.fsf@pond.sub.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a01:4f8:13b:3ad0:1::3;
 envelope-from=armbru@pond.sub.org; helo=oxygen.pond.sub.org
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Khushit Shah <khushit.shah@nutanix.com> writes:

>> On 10 Dec 2026, at 1:04=E2=80=AFPM, Markus Armbruster <armbru@pond.sub.o=
rg> wrote:
>>=20
>> !-------------------------------------------------------------------|
>>  CAUTION: External Email
>>=20
>> |-------------------------------------------------------------------!
>>=20
>> Khushit Shah <khushit.shah@nutanix.com> writes:
>>=20
>>> Hi All,
>>>=20
>>> Here is v5 of the RFC for named CPU models on Arm64/KVM.
>>>=20
>>> Based on Eric Auger's customizable host-model series:
>>> v11: https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__lore.kernel=
.org_qemu-2Ddevel_20261203171020.2594683-2D1-2Deric.auger-40redhat.com_&d=
=3DDwIBAg&c=3Ds883GpUCOChKOHiocYtGcg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86y=
rVmSMkBp0&m=3D0npE2Ck72J6yMfKV0qh9tHbTkLiz7y-69ETCIdiMr3EYUZvUf7r6Q_k7EOAna=
P1x&s=3DrKo9XDbWwM9o5n0KZmymSm3L8TpBFGUwTrZDhOYkEUg&e=3D=20
>>>=20
>>> Previous v4: https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__lor=
e.kernel.org_qemu-2Ddevel_20260921123249.1708067-2D1-2Dkhushit.shah-40nutan=
ix.com_&d=3DDwIBAg&c=3Ds883GpUCOChKOHiocYtGcg&r=3DPGWMyignA0NiDmTlyP7vOTHoz=
Bws_VN86yrVmSMkBp0&m=3D0npE2Ck72J6yMfKV0qh9tHbTkLiz7y-69ETCIdiMr3EYUZvUf7r6=
Q_k7EOAnaP1x&s=3DXVvueMB3ccL5olW9Sp3R51RVm1g_FJUcI3sKAZ7PUGw&e=3D=20
>>>=20
>>> branch: https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__github.c=
om_khushit-2Dshah-2Dnx_qemu_tree_rfc-2Dv5&d=3DDwIBAg&c=3Ds883GpUCOChKOHiocY=
tGcg&r=3DPGWMyignA0NiDmTlyP7vOTHozBws_VN86yrVmSMkBp0&m=3D0npE2Ck72J6yMfKV0q=
h9tHbTkLiz7y-69ETCIdiMr3EYUZvUf7r6Q_k7EOAnaP1x&s=3DLYdIN4heKepK6a4nrS2iL53Z=
s3ervOrJ2wDJb19bqd8&e=3D=20
>>>=20
>>> Background:
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>> Currently QEMU only supports -cpu host/max for KVM on Arm64. This blocks
>>> live migration of VMs between hosts that differ in CPU features.
>>>=20
>>> This RFC proposes hierarchical named models for Arm64 under KVM. A named
>>> model is a strict contract of the CPU features exposed to the guest, so
>>> the same model resolves to the same guest-visible ID registers on any
>>> capable host. Models can be customized further by overriding individual
>>> ID-register fields (e.g. SYSREG_ID_AA64ISAR0_EL1_SHA1=3D0).
>>>=20
>>> On top of the models, this series adds the QMP introspection support on
>>> Arm that the management layer already depends on for x86:
>>> `query-cpu-definitions` lists the models a host can run and reports
>>> blockers for the ones it cannot, `query-cpu-model-expansion` resolves a
>>> model to its full set of properties, and the new `query-cpu-props-info`
>>> reports the values the host supports for each property. The aim is feat=
ure
>>> parity with x86 so existing tooling can consume Arm named models with
>>> little change.
>>>=20
>>> TL;DR examples:
>>> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>>>  # Boot a named model
>>>  qemu-system-aarch64 -cpu grace-v1 -machine virt,accel=3Dkvm ...
>>=20
>> qemu-system-aarch64: unable to find CPU model 'grace-v1'
>>=20
>> Do I need an ARM box for this?  Or am I doing something wrong?
>>=20
>> [...]
>
> Hi,
>
> As named CPU models are KVM only for now, you need an ARM64 + KVM box
> to test named CPU models/qmp calls. And Neoverse-v2 / v3 (or Arm-v9.0
> compatible if you are happy playing with some ID regs) hardware to test
> happy paths.

Please state that clearly in future cover letters.  Thanks!

> I have only been able to test the series on Neoverse-v2/v3 hardware, it
> will be nice to test it on other hardware.
>
> Thanks,
> Khushit

