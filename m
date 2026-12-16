Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED872606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=LzTW6hQo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdruv-0001rT-72; Wed, 16 Dec 2026 11:31:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrtf-0001QA-Ba
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:30:41 -0500
Received: from mr-2001f-snip6-2.eps.apple.com ([2a01:b747:3000:200::3e]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrtc-0000rT-Hm
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:30:30 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPS id
 E9E991804851; Wed, 16 Dec 2026 16:30:25 +0000 (UTC)
X-ICL-RepId: 01a27fb0-d890-7ff5-818c-fc21ee97f3bb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438627; x=1828974627;
 bh=9tbS0ZaYw6Roa91asQ0nXVdPzQ5fE6CbDhYlJa1mDXc=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=LzTW6hQoGdeC4+z3pAiP41hOH5sxAGwgdBYkjYOzD4tU8h/9ErkeYxFmBSMwksLICNDLRNalEianPFdcoO7XOO09gECFPCrP2oY2i7PAJIiASx0IWbXa8uDBgA3zkjOduhgXsu9kVK37zTwZj8crRs0Xjy66Di9PoHmNmLNemnrbN6FxpJxLCcOSBT+MsVh4qBJGr1//Wrw0FfwCcNEDABMc1dCvT9u2X6KXMAuvfALf/iDFPht7tiIReRQKfBS8GFSREcFTYLdWXrEaxeEInGqAnHuS0IgDmf92MxtsCRFsw97moPNmYz9zLMsFnbzBbJGUB6thGj8KL9FQNBMc0A==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPSA id
 3D81418009CA; Wed, 16 Dec 2026 16:30:23 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 07/31] hw/arm/mpam: Add MPAM MSC register map
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-8-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:30:12 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <632C3064-BB5A-4F2B-9680-0C08FACBDCFE@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-8-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Authority-Info-Out: v=2.4 cv=Z9N5j3RA c=1 sm=1 tr=0 ts=6b22bca2
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22 a=wG_hwgY8LjaoynV9rlWb:22
 a=GaQpPoNlAAAA:8 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=C2Zbkxji1b4KQPQJtrYA:9 a=CjuIK1q_8ugA:10 a=xF5q_uoM5gZT5J3czcBi:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: OgFxx0ITJ3wcko3hdKp3qZSwl54DxizB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXw7p9DtZY/4+E
 gMgR+V/Oi2eXcqVnBY+p6+Z9Axpf9PHUyDGsP5pUipxWHuwJLtjuROXIbTBeZfF+/b0Bhpck4St
 uoLLLt/84d5jrf0sckUdRh/EKmEa9nM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX4lMOjWNE/wpk
 xJgleFi6ZowiOdl5olzu7+ugPNDfLIxd4hHzlzLbwkhW4tbdViVMK/1ZLnUGcvrHsNle/wZyUGl
 Md3Zx6OxcFqM8yR9WtgQnV9XVKyuKURx1ePLBDz5wiH40uSRBaGdzC8wCPmSxM/RHpjp2Kmqqvw
 JTy7UTtHqWKlViff5Laq10f5WSHDx0khZA3UTXYRu3oYbtwIs+7byTE5ANl4JpNk5ZYb8pNtcr6
 RzBCnHm1w+R8dM+Lis1Xaa/lDoAlmjdmXUXk+DP81MkWaRTUwF3wuKPLasO11qJxa8BhUzAUX+H
 Vrk/D5kOPKbtGoY+/IeQ8VNDLvBRRfcNDSFfjxe8liWbPx/pv/pxv6rNqh7j4A=
X-Proofpoint-GUID: OgFxx0ITJ3wcko3hdKp3qZSwl54DxizB
X-JNJ: AAAAAAABTwi228Knlp7D/+cj0dPMuBKM2Rl+YKI4IJLiQ9yMiFUREGP6krqMLOkdOA+CLT
 EFeVgEMXRJH0h9bGgX1coL2Sh73mPqrafW9MoW5yR//TNrZXPQfdpVCClBL2o8kVi0BaZg
 VLw+aHhmBvIA2cFSH/EHtqzjLeFoG4QXCELYFwJGYqH6zuKJaaKl0R4MaVW7I08BIc7icE
 6XS31RUNEUaN1baCxjljTWBJNhcX8o7Ti9HcgQPA3Pm2VgS3O/qCzdsVxNkI1E4BrXV0at
 YFGtinYNKCE/dAFYyKyVwriWPwFg7FCMvCBm5XXJsbKjU7+tGb2fMVoubDqJg1SNx6w+wj
 hVLTVaV5hLfdbv1ZbR9L4+9aegOOcXh2R8uXQXRO28+xzOrC0QbzFW2187BWUysAwydezC
 Hf2zMhI/n9/9p9XddKsDHWJnyYTSknxdQdrUs4PJv+m7Y8RNLyZC88SxrkBxtqxCnSb1wE
 Nk1KVbaqEeqrubyRV59Y5zl0uJlW3ory3YSah2S6OZPStlWRFRE3KlGmBFdwUtwWnEdLVs
 2UEr37kligDGgs9BJLEC5M51AeTEul4SD0jmeY4piBa5iZkSHbzrDhQwNuE/dP3qTlagcF
 mi24jncsZr+Fp95Lcud7RXUN/fX16yas+kcY4x5a/KbJsHWNJ6iztZ6ryz5MhDzurKgTJp
 wMk+pIo956JVEoeLxG9ngDmEgQWFq9RWQvkLKMBeFMPtrjTTHLecVpch4K9d6E6+QFNGh/
 L5ZDTUYb+1idfoUgk05+up+AsLDq5tLiDq7jdftIgFcGg97PrucXdEYBweSYZsQXnNmb/X
 5E3WZsm/ICa6sInXrz2oI2noGZnqcHN63TGhRYBqJgqWbdGjtdsiGNSsly1C3lc4lqgJ2T
 GHpBhIvSTwF2cAWWoNtZ2ahh7X2Rm7VMqww7yna5qklHykfU6OazK14e4xq0BgKJli
Received-SPF: pass client-ip=2a01:b747:3000:200::3e;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.mr.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UPPERCASE_50_75=0.008 autolearn=no autolearn_force=no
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
	SPF_PASS,UPPERCASE_50_75 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Declare the register layout of an MPAM 1.1 Memory System Component
> (IHI 0099 sections 4-6) with registerfields macros: the offsets, the
> field positions and the write masks for the fields software may
> program.  These are declarations only; the behaviour arrives with the
> patches that implement each register group.
>=20
> Link: =
https://patchew.org/QEMU/20230808115713.2613-1-Jonathan.Cameron@huawei.com=
/
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
> v3:
> - Copyright (c) 2023-2026 Huawei (Jonathan).
> v2:
> - Match the IHI 0099 register names, field names and addresses.
> ---
> hw/arm/Kconfig        |   4 +
> hw/arm/meson.build    |   1 +
> hw/arm/mpam.c         | 214 ++++++++++++++++++++++++++++++++++++++++++
> include/hw/arm/mpam.h |  23 +++++
> 4 files changed, 242 insertions(+)
> create mode 100644 hw/arm/mpam.c
> create mode 100644 include/hw/arm/mpam.h
>=20
> diff --git a/hw/arm/Kconfig b/hw/arm/Kconfig
> index e9f796f718..b97cdde4f3 100644
> --- a/hw/arm/Kconfig
> +++ b/hw/arm/Kconfig
> @@ -37,6 +37,7 @@ config ARM_VIRT
>     select ACPI_CXL
>     select ACPI_HMAT
>     select WDT_SBSA
> +    select MPAM
>=20
> config CUBIEBOARD
>     bool
> @@ -685,6 +686,9 @@ config ARM_SMMUV3
>     select ARM_SMMUV3_ACCEL if IOMMUFD
>     imply TEGRA241_CMDQV
>=20
> +config MPAM
> +    bool
> +
> config FSL_IMX6UL
>     bool
>     default y
> diff --git a/hw/arm/meson.build b/hw/arm/meson.build
> index f3c1b0e00f..816786b916 100644
> --- a/hw/arm/meson.build
> +++ b/hw/arm/meson.build
> @@ -108,6 +108,7 @@ arm_common_ss.add(when: 'CONFIG_RASPI', if_true: =
files(
>     'bcm2838_peripherals.c',
>     'bcm2838_pcie.c'))
> arm_common_ss.add(when: 'CONFIG_STRONGARM', if_true: =
files('strongarm.c'))
> +arm_common_ss.add(when: 'CONFIG_MPAM', if_true: files('mpam.c'))
> arm_common_ss.add(when: 'CONFIG_SX1', if_true: files('omap_sx1.c'))
> arm_common_ss.add(when: 'CONFIG_VERSATILE', if_true: =
files('versatilepb.c'))
> arm_common_ss.add(when: 'CONFIG_VEXPRESS', if_true: =
files('vexpress.c'))
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> new file mode 100644
> index 0000000000..fcf492cd8d
> --- /dev/null
> +++ b/hw/arm/mpam.c
> @@ -0,0 +1,214 @@
> +/*
> + * MPAM emulation
> + *
> + * Copyright (c) 2023-2026 Huawei
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/log.h"
> +#include "hw/core/irq.h"
> +#include "hw/core/qdev-properties.h"
> +#include "hw/core/registerfields.h"
> +#include "hw/core/sysbus.h"
> +#include "qom/object.h"
> +#include "hw/arm/mpam.h"
> +
> +REG64(MPAMF_IDR, 0)
> +    FIELD(MPAMF_IDR, PARTID_MAX, 0, 16)
> +    FIELD(MPAMF_IDR, PMG_MAX, 16, 8)
> +    FIELD(MPAMF_IDR, HAS_CCAP_PART, 24, 1)
> +    FIELD(MPAMF_IDR, HAS_CPOR_PART, 25, 1)
> +    FIELD(MPAMF_IDR, HAS_MBW_PART, 26, 1)
> +    FIELD(MPAMF_IDR, HAS_PRI_PART, 27, 1)
> +    FIELD(MPAMF_IDR, EXT, 28, 1)
> +    FIELD(MPAMF_IDR, HAS_IMPL_IDR, 29, 1)
> +    FIELD(MPAMF_IDR, HAS_MSMON, 30, 1)
> +    FIELD(MPAMF_IDR, HAS_PARTID_NRW, 31, 1)
> +    FIELD(MPAMF_IDR, HAS_RIS, 32, 1)
> +    FIELD(MPAMF_IDR, NO_IMPL_PART, 36, 1)
> +    FIELD(MPAMF_IDR, NO_IMPL_MSMON, 37, 1)
> +    FIELD(MPAMF_IDR, HAS_EXTD_ESR, 38, 1)
> +    FIELD(MPAMF_IDR, HAS_ESR, 39, 1)
> +    FIELD(MPAMF_IDR, HAS_ERR_MSI, 40, 1)
> +    FIELD(MPAMF_IDR, SP4, 41, 1)
> +    FIELD(MPAMF_IDR, HAS_ENDIS, 42, 1)
> +    FIELD(MPAMF_IDR, HAS_NFU, 43, 1)
> +    FIELD(MPAMF_IDR, RIS_MAX, 56, 4)
> +
> +REG32(MPAMF_IIDR, 0x0018)
> +    FIELD(MPAMF_IIDR, IMPLEMENTER, 0, 12)
> +    FIELD(MPAMF_IIDR, REVISION, 12, 4)
> +    FIELD(MPAMF_IIDR, VARIANT, 16, 4)
> +    FIELD(MPAMF_IIDR, PRODUCT_ID, 20, 12)
> +
> +REG32(MPAMF_AIDR, 0x0020)
> +    FIELD(MPAMF_AIDR, ARCH_MINOR_REV, 0, 4)
> +    FIELD(MPAMF_AIDR, ARCH_MAJOR_REV, 4, 4)
> +
> +REG32(MPAMF_CPOR_IDR, 0x0030)
> +    FIELD(MPAMF_CPOR_IDR, CPBM_WD, 0, 16)
> +
> +REG32(MPAMF_CCAP_IDR, 0x0038)
> +    FIELD(MPAMF_CCAP_IDR, CMAX_WD, 0, 6)
> +    FIELD(MPAMF_CCAP_IDR, CASSOC_WD, 8, 5)
> +    FIELD(MPAMF_CCAP_IDR, HAS_CASSOC, 28, 1)
> +    FIELD(MPAMF_CCAP_IDR, HAS_CMIN, 29, 1)
> +    FIELD(MPAMF_CCAP_IDR, NO_CMAX, 30, 1)
> +    FIELD(MPAMF_CCAP_IDR, HAS_CMAX_SOFTLIM, 31, 1)
> +
> +REG32(MPAMF_MBW_IDR, 0x0040)
> +    FIELD(MPAMF_MBW_IDR, BWA_WD, 0, 6)
> +    FIELD(MPAMF_MBW_IDR, HAS_MIN, 10, 1)
> +    FIELD(MPAMF_MBW_IDR, HAS_MAX, 11, 1)
> +    FIELD(MPAMF_MBW_IDR, HAS_PBM, 12, 1)
> +    FIELD(MPAMF_MBW_IDR, HAS_PROP, 13, 1)
> +    FIELD(MPAMF_MBW_IDR, WINDWR, 14, 1)
> +    FIELD(MPAMF_MBW_IDR, BWPBM_WD, 16, 13)
> +
> +REG32(MPAMF_PRI_IDR, 0x0048)
> +    FIELD(MPAMF_PRI_IDR, HAS_INTPRI, 0, 1)
> +    FIELD(MPAMF_PRI_IDR, INTPRI_0_IS_LOW, 1, 1)
> +    FIELD(MPAMF_PRI_IDR, INTPRI_WD, 4, 6)
> +    FIELD(MPAMF_PRI_IDR, HAS_DSPRI, 16, 1)
> +    FIELD(MPAMF_PRI_IDR, DSPRI_0_IS_LOW, 17, 1)
> +    FIELD(MPAMF_PRI_IDR, DSPRI_WD, 20, 6)
> +
> +REG32(MPAMF_PARTID_NRW_IDR, 0x0050)
> +    FIELD(MPAMF_PARTID_NRW_IDR, INTPARTID_MAX, 0, 16)
> +
> +REG32(MPAMF_MSMON_IDR, 0x0080)
> +    FIELD(MPAMF_MSMON_IDR, MSMON_CSU, 16, 1)
> +    FIELD(MPAMF_MSMON_IDR, MSMON_MBWU, 17, 1)
> +    FIELD(MPAMF_MSMON_IDR, HAS_OFLOW_SR, 28, 1)
> +    FIELD(MPAMF_MSMON_IDR, HAS_OFLW_MSI, 29, 1)
> +    FIELD(MPAMF_MSMON_IDR, NO_HW_OFLW_INTR, 30, 1)
> +    FIELD(MPAMF_MSMON_IDR, HAS_LOCAL_CAPT_EVNT, 31, 1)
> +
> +REG32(MPAMF_CSUMON_IDR, 0x0088)
> +    FIELD(MPAMF_CSUMON_IDR, NUM_MON, 0, 16)
> +    FIELD(MPAMF_CSUMON_IDR, HAS_OFLOW_CAPT, 24, 1)
> +    FIELD(MPAMF_CSUMON_IDR, HAS_CEVNT_OFLW, 25, 1)
> +    FIELD(MPAMF_CSUMON_IDR, HAS_OFSR, 26, 1)
> +    FIELD(MPAMF_CSUMON_IDR, HAS_OFLOW_LNKG, 27, 1)
> +    FIELD(MPAMF_CSUMON_IDR, HAS_XCL, 29, 1)
> +    FIELD(MPAMF_CSUMON_IDR, CSU_RO, 30, 1)
> +    FIELD(MPAMF_CSUMON_IDR, HAS_CAPTURE, 31, 1)
> +
> +REG32(MPAMF_MBWUMON_IDR, 0x0090)
> +    FIELD(MPAMF_MBWUMON_IDR, NUM_MON, 0, 16)
> +    FIELD(MPAMF_MBWUMON_IDR, SCALE, 16, 5)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_OFLOW_CAPT, 24, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_CEVNT_OFLW, 25, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_OFSR, 26, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_OFLOW_LNKG, 27, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_RWBW, 28, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, LWD, 29, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_LONG, 30, 1)
> +    FIELD(MPAMF_MBWUMON_IDR, HAS_CAPTURE, 31, 1)
> +
> +REG32(MPAMF_ERR_MSI_MPAM, 0x00dc)
> +REG32(MPAMF_ERR_MSI_ADDR_L, 0x00e0)
> +REG32(MPAMF_ERR_MSI_ADDR_H, 0x00e4)
> +REG32(MPAMF_ERR_MSI_DATA, 0x00e8)
> +REG32(MPAMF_ERR_MSI_ATTR, 0x00ec)
> +
> +REG32(MPAMF_ECR, 0x00f0)
> +    FIELD(MPAMF_ECR, INTEN, 0, 1)
> +#define MPAMF_ECR_WRITE_MASK ( \
> +    R_MPAMF_ECR_INTEN_MASK)
> +
> +REG64(MPAMF_ESR, 0x00f8)
> +    FIELD(MPAMF_ESR, PARTID_MON, 0, 16)
> +    FIELD(MPAMF_ESR, PMG, 16, 8)
> +    FIELD(MPAMF_ESR, ERRCODE, 24, 4)
> +    FIELD(MPAMF_ESR, OVRWR, 31, 1)
> +    FIELD(MPAMF_ESR, RIS, 32, 4)
> +
> +REG32(MPAMCFG_PART_SEL, 0x0100)
> +    FIELD(MPAMCFG_PART_SEL, PARTID_SEL, 0, 16)
> +    FIELD(MPAMCFG_PART_SEL, INTERNAL, 16, 1)
> +    FIELD(MPAMCFG_PART_SEL, RIS, 24, 4)
> +#define MPAMCFG_PART_SEL_WRITE_MASK ( \
> +    R_MPAMCFG_PART_SEL_PARTID_SEL_MASK | \
> +    R_MPAMCFG_PART_SEL_INTERNAL_MASK | \
> +    R_MPAMCFG_PART_SEL_RIS_MASK)
> +
> +REG32(MPAMCFG_CMAX, 0x0108)
> +    FIELD(MPAMCFG_CMAX, CMAX, 0, 16)
> +    FIELD(MPAMCFG_CMAX, SOFTLIM, 31, 1)
> +#define MPAMCFG_CMAX_WRITE_MASK ( \
> +    R_MPAMCFG_CMAX_CMAX_MASK | \
> +    R_MPAMCFG_CMAX_SOFTLIM_MASK)
> +
> +REG32(MPAMCFG_CMIN, 0x0110)
> +    FIELD(MPAMCFG_CMIN, CMIN, 0, 16)
> +#define MPAMCFG_CMIN_WRITE_MASK ( \
> +    R_MPAMCFG_CMIN_CMIN_MASK)
> +
> +REG32(MPAMCFG_CASSOC, 0x0118)
> +    FIELD(MPAMCFG_CASSOC, CASSOC, 0, 16)
> +#define MPAMCFG_CASSOC_WRITE_MASK ( \
> +    R_MPAMCFG_CASSOC_CASSOC_MASK)
> +
> +REG32(MPAMCFG_MBW_MIN, 0x0200)
> +    FIELD(MPAMCFG_MBW_MIN, MIN, 0, 16)
> +#define MPAMCFG_MBW_MIN_WRITE_MASK ( \
> +    R_MPAMCFG_MBW_MIN_MIN_MASK)
> +
> +REG32(MPAMCFG_MBW_MAX, 0x0208)
> +    FIELD(MPAMCFG_MBW_MAX, MAX, 0, 16)
> +    FIELD(MPAMCFG_MBW_MAX, HARDLIM, 31, 1)
> +#define MPAMCFG_MBW_MAX_WRITE_MASK ( \
> +    R_MPAMCFG_MBW_MAX_MAX_MASK | \
> +    R_MPAMCFG_MBW_MAX_HARDLIM_MASK)
> +
> +REG32(MPAMCFG_MBW_WINWD, 0x0220)
> +    FIELD(MPAMCFG_MBW_WINWD, US_FRAC, 0, 8)
> +    FIELD(MPAMCFG_MBW_WINWD, US_INT, 8, 16)
> +#define MPAMCFG_MBW_WINWD_WRITE_MASK ( \
> +    R_MPAMCFG_MBW_WINWD_US_FRAC_MASK | \
> +    R_MPAMCFG_MBW_WINWD_US_INT_MASK)
> +
> +/*
> + * MPAMCFG_EN / MPAMCFG_DIS / MPAMCFG_EN_FLAGS (0x300-0x320) are not
> + * implemented: MPAMF_IDR.HAS_ENDIS is never advertised (IHI 0099 =
9.5),
> + * so accesses fall through to the default RAZ/WI handler.
> + */
> +
> +REG32(MPAMCFG_PRI, 0x0400)
> +    FIELD(MPAMCFG_PRI, INTPRI, 0, 16)
> +    FIELD(MPAMCFG_PRI, DSPRI, 16, 16)
> +#define MPAMCFG_PRI_WRITE_MASK ( \
> +    R_MPAMCFG_PRI_INTPRI_MASK | \
> +    R_MPAMCFG_PRI_DSPRI_MASK)
> +
> +REG32(MPAMCFG_MBW_PROP, 0x0500)
> +    FIELD(MPAMCFG_MBW_PROP, STRIDEM1, 0, 16)
> +    FIELD(MPAMCFG_MBW_PROP, EN, 31, 1)
> +#define MPAMCFG_MBW_PROP_WRITE_MASK ( \
> +    R_MPAMCFG_MBW_PROP_STRIDEM1_MASK | \
> +    R_MPAMCFG_MBW_PROP_EN_MASK)
> +
> +REG32(MPAMCFG_INTPARTID, 0x0600)
> +    FIELD(MPAMCFG_INTPARTID, INTPARTID, 0, 16)
> +    FIELD(MPAMCFG_INTPARTID, INTERNAL, 16, 1)
> +#define MPAMCFG_INTPARTID_WRITE_MASK ( \
> +    R_MPAMCFG_INTPARTID_INTPARTID_MASK | \
> +    R_MPAMCFG_INTPARTID_INTERNAL_MASK)
> +
> +REG32(MPAMCFG_CPBM0, 0x1000)
> +
> +REG32(MPAMCFG_MBW_PBM0, 0x2000)
> +
> +#define TYPE_MPAM_MSC "mpam-msc"
> +/*
> + * Max number of portions this model exposes for the cache-portion =
(CPOR)
> + * bitmap and the memory-bandwidth-portion (MBW_PBM) bitmap.  IHI =
0099
> + * dimensions CPBM_WD/BWPBM_WD by these widths (see =
MPAMF_CPOR/MBW_IDR).
> + */
> +#define MPAM_MBW_PART 4
> +#define MPAM_CACHE_PART 32
> +/* Implementer 0 is reserved for software; product ID 'Q'. */
> +#define MPAM_IIDR_IMPLEMENTER 0
> diff --git a/include/hw/arm/mpam.h b/include/hw/arm/mpam.h
> new file mode 100644
> index 0000000000..815c038674
> --- /dev/null
> +++ b/include/hw/arm/mpam.h
> @@ -0,0 +1,23 @@
> +/*
> + * MPAM emulation
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#ifndef _MPAM_H_
> +#define _MPAM_H_
> +
> +#include "qom/object.h"
> +
> +#define TYPE_MPAM_MSC_MEM "mpam-msc-mem"
> +#define TYPE_MPAM_MSC_CACHE "mpam-msc-cache"
> +
> +/*
> + * MMIO window of one MSC: IHI 0099 places the register block in a 16 =
KiB
> + * region (0x4000).
> + */
> +#define MPAM_SIZE 0x4000
> +#define MPAM_MSC_SLOTS 256
> +/* IHI 0099: MPAMCFG_PART_SEL.RIS is 4 bits. */
> +#define MPAM_MSC_MAX_NUM_RIS 16
> +
> +#endif /* _MPAM_H_ */
> --=20
> 2.34.1
>=20
>=20


