Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8AD606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gSzPEjcK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfta-00022h-EL; Wed, 02 Dec 2026 03:40:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xYftK-00022B-As
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:40:43 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xYftI-0004vk-HH
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:40:42 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so7372489f8f.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796200837; x=1796805637;
 darn=nongnu.org; 
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yiwSj4omOjiDAfXEVIFHNcDxEsgW+Kk5J3Js5nhsh8k=;
 b=gSzPEjcKyu2YL1XRYcuwolGIjxrlTScZ52xbtfUAJlTVSzpEgQeh83HLYufCLGBr8o
 YXm0n5frk23TYaseVrFeYINBFDwMUpnBX/SGviC2Dmfn1XKHMU9MxRuZB1jBxPtFhQ/7
 HFh0CJ9CUCEcINWDienEazwbSyAjB5HiakcTNoPpkSUrv6J8ZiPvZY6/oq+mupupiAnZ
 RU1qgcauXyH4QXRPGOuSOnaeoEs+gczndS9qXAjFTkElOT5p5G72bhLEjSGnR4024Bgu
 n2dSQ3JibOwJYTvc1pC3RPyaT01FSx8Pzgq6GIkYisYCngUzcrE6nS/ogP0F5Wg4Tt7d
 8V0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200837; x=1796805637;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yiwSj4omOjiDAfXEVIFHNcDxEsgW+Kk5J3Js5nhsh8k=;
 b=Vy5x3b9x3KODzql4q5mXZcDZ/Ti9tlCMgqfn+czjg1k4hPbC9Vu5lppfP4ICLxMrkC
 Q1gOQNoDXOLpJY18zm1R+gojKsfZlMRlowIxGqXQREkDW/SVLIMjm+BceiqF3IKMoVYq
 JL7N4e4GywYrlkMLFNBeRRkZTWFXyAslI/sVVbl65qNzNYZRywDgigCKoGPKg+tu1DiG
 9Sh1Y6meuX31+SZeL+qM/8ly11MK1oZBGKspmf1PSmc2zHFRx7J7L7tykxtoDX0NMLl0
 FgWBnVpjlB8ehhvxTZDpLdYBiY+AwryRL4fWT/77SHddcZ65NqAkS9OXDrnYZKWhD61j
 xn3g==
X-Gm-Message-State: APuU4Z/EOxInpMntDbn7rZylXXhHTWGYBCeEueWzYpj52asSDZ7obSyR
 XJX16cjTEqzgeCURFU7MWNNlsgXUShSg3XQSFbKiaS6N0WuuoL3yiuodc25PVPT1vR1YmxJimoC
 K3kzO6kgq
X-Gm-Gg: AZFdTZcaTNLVhlthFHVRaBoHpP+LqxjQO+eWD937bWxv4F72USfHa6usNqgsNKDZXcy
 cG0jkJFKlOIC5yNZ2+pgifFzUsekjXLy+cxdYuX9wp/5sXRhOU0kDsets1Xczqx07lB2WyLVgwW
 m1IFpYBvqJ+FS5KOp6oSH97wKMmutAACbCMFXFULOiX+2FB1n4N7X5/ze5NVDIQFxNbvIaQIN8y
 sqxxllwPU3bCgBeIR6IlMiuwJ0CYof2BEFFG7CDYPZ2WxfRao9VKTJs56+V+wXAAXmBqb6ubC2n
 cnbvV1T6tRs8y3UXxhmDMOMTQygzpkKy0cisE4hoZEeTXxZsLskWsmMJOjaVRZv5GS35w0/mm/k
 wTj3HKsS22ifgtpnFt7CRPlQBgPsbg3FaGOVM3Pp9iNKEQrDmSwuPMNlTkyWYUXMmSB4ukQ6Kuk
 8+IgQ2BbyHPd2+amouRAK8GNWXEfms3bqrejbgcpKkHBabV4G+aoDQwQI8Qh14oA6UkmUIpISgt
 v1RHqm89ijjxTduYEerqVu7gfEtNP2BZi7nqilJlg0JU/XJc17gspPihEdbkgcusLaLwZg1BlLz
 snGf6qI38bmN+D2D3O5MPjIbFhTmY3dMFwEPkhGm3E1eJgzipbMWuenJDqBSPBpqQQ==
X-Received: by 2002:a05:6000:200e:b0:4aa:76ce:4b9f with SMTP id
 ffacd0b85a97d-4abb6746af3mr76634315f8f.56.1796200837172; 
 Wed, 02 Dec 2026 00:40:37 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com.
 [80.187.84.240]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b5f6sm70950648f8f.34.2026.12.02.00.40.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:40:36 -0800 (PST)
Message-ID: <99e96424636a55eb9c897ab03c04d1a47666eb3c.camel@amutable.com>
Subject: Re: [PATCH] tests/functional/x86_64: fix race in NVMe live
 migration test
From: Alexander Mikhalitsyn <alex@amutable.com>
To: qemu-devel@nongnu.org, peterx@redhat.com
Cc: =?ISO-8859-1?Q?St=E9phane?= Graber <stgraber@stgraber.org>, Zhao Liu	
 <zhao1.liu@intel.com>, Klaus Jensen <its@irrelevant.dk>, Peter Xu	
 <peterx@redhat.com>, Keith Busch <kbusch@kernel.org>, Alex
 =?ISO-8859-1?Q?Benn=E9e?=	 <alex.bennee@linaro.org>, Paolo Bonzini
 <pbonzini@redhat.com>, Fabiano Rosas	 <farosas@suse.de>, Jesper Devantier
 <foss@defmacro.it>, qemu-block@nongnu.org
Date: Wed, 02 Dec 2026 09:40:35 +0100
In-Reply-To: <20261121184301.21112-1-alex@amutable.com>
References: <20261121184301.21112-1-alex@amutable.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=alex@amutable.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-11-21 at 19:43 +0100, Alexander Mikhalitsyn wrote:
> This test uses /tmp to hold test_nvme_mig_workload.pid file, which
> is a PID of a "workload" process (producing heavy read I/O).
>=20
> Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
> /tmp was using the same storage as root-filesystem (which lives on
> NVMe device).
>=20
> The problem here is that for this device we use "snapshot=3Don" mode,
> so after live migration all data that was written on the underlying
> disk is lost. It is not critical for the test itself (because it's
> read-only test by design), but very critical for the test logic
> that uses /tmp to find out the PID of the workload process to kill it
> after live migration. Absence of this file causes test to fail
> spontaneously.
>=20
> Link:
> https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@linaro.o=
rg/
> Reported-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Tested-by: Peter Xu <peterx@redhat.com>
> Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> ---
> =C2=A0tests/functional/x86_64/test_nvme_migration.py | 2 ++
> =C2=A01 file changed, 2 insertions(+)
>=20
> diff --git a/tests/functional/x86_64/test_nvme_migration.py
> b/tests/functional/x86_64/test_nvme_migration.py
> index 890f0aab6d..a8fb5f9e81 100755
> --- a/tests/functional/x86_64/test_nvme_migration.py
> +++ b/tests/functional/x86_64/test_nvme_migration.py
> @@ -94,6 +94,8 @@ def launch_source_vm(self, vm):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 exec_command_and_wait_fo=
r_pattern(self, 'mount -t sysfs
> sysfs /sys',
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 exec_command_and_wait_for_pat=
tern(self, 'mount -t tmpfs
> tmpfs /tmp',
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 prompt, vm=3Dvm)
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # Run workload before mi=
gration to check if it continues
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # to run properly after =
migration.

Gentle ping

Kind regards,
Alex

