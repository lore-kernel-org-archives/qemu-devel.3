Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7C4606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=vOWBO8Sf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdsAd-0007Fz-Um; Wed, 16 Dec 2026 11:48:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdsAK-0007Dk-Fp
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:47:50 -0500
Received: from pv-2001e-snip6-5.eps.apple.com ([2a01:b747:3003:200::2e]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdsAH-000808-DS
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:47:44 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPS id
 8AA79180037A; Wed, 16 Dec 2026 16:47:33 +0000 (UTC)
X-ICL-RepId: 01a27fc0-865b-7b00-a7b8-fb238d75d8d0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797439656; x=1828975656;
 bh=zv52kvD0y5eQ3W+zKDi1CL8NY2xc//+dvAw7pwsoKes=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=vOWBO8SfFZZGdN4oDtIH0Oru53DiDQoEpy3LR3oa1WeUWZlltqCyTgxNGYEqbpU1de/0EN7NMGFQ3M/YeY7din5Rt0cUAO2G0IKPpfN9jiSHTW4xuOpf3Seyo6rWaPeqKGJXKb/0WEWY1qrCcdGEGzm4yBx71WzZLhFTdfwsp6mfSrLu7vyDeH2dCAABQVwnDzFRTdfpMF41ZurxX3UMK93n4ucOEX7CJ69/hfrdB02RXHAS1wvYmKhNdJATUDMqAKcCbO6mEe9HDT2q/fmQiSBTpHhb5iquQ4K754PHXvrOkVo2SWjYCpNzXcG85F9hVWVWQ5uOvA2SwrjH3rVJIA==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPSA id
 3422D18002DA; Wed, 16 Dec 2026 16:47:30 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 15/31] hw/arm/mpam: Implement PRI priority partitioning
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-16-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:47:19 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <45D49BBB-C97B-4AC9-BF2C-473A0690DDEC@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-16-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX33S89y6fdbjC
 Q3k/trHLv6MrOlEbUIkSp0FIyuGnDqYfhK6HBs03M+oTc0EIJ2108Cqdsh9g64QGch848DHC8n4
 C8xx8vVwlLK6dRnJr9XMiCP6CYe+HOno/vUIG1oENZAfRWoXLkdmEcRMr8tjBspXDPI1fsb7vAX
 nGvLaI6mLmEBGi3MF0mZC8JPeCI3CtzhiEECOv03gbC+i1katZkT3MW2SDXAPeXkfIMXpa0iT6X
 LR2hAUW/lDTlWGw5HdMfVuf9eDA9VHgJc98w6/snT8fsakPiQ58dmqYsBsm7EGALV+b1iyz9e0u
 wDbYb7MI/hIOaPi4NX1fObBy22CnSGbhrJJ1mnMrHMDn2Ew5RQYRn68KVgJxt0=
X-Proofpoint-GUID: erSRfBlmlTeb8CaYtJlf4TOttRTtPszs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX+5jHz2xrR8Uu
 V3764KlFz/1s8hVGvCGR5o/wkXn0Xpt7mM9aBQSiMmH7nxBZHfxkWuQX/ZGgLI4l3uCi8d/vBiW
 rk6p2nBaFtTQ9w4urfZuOgS6bKErRig=
X-Authority-Info-Out: v=2.4 cv=B6ssQ+tM c=1 sm=1 tr=0 ts=6b22c0a7
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22 a=fpMW3eChgMEhEGMGJwAh:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=j4gMaJ9JiMWm38j4UcoA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: erSRfBlmlTeb8CaYtJlf4TOttRTtPszs
X-JNJ: AAAAAAABWi+lCvW/s+6d1aRoUZypPgFxkUTwhy/MK5Kt42ZfVP3o/t1dc/a90F5RxOshRl
 zyCDI0MIYfNd4Kea0OyZSFUlHTuuzrEv9lRU/G8dv435Oa62/qgquRJNEpgy+VYoBy3miI
 DGNR4Xlzu/DwhYGXwQEPec9KsPUO4F8DLC85a1JnUUB95x/sOi+TRwRUz/QDB0IVe0yLlq
 ZaVGWGmopcoBn46It/qTV3CioQyh/iSeZuh8HW6WP3FmRZCRMrbHNGFjgl6n++uu/Aj/ZM
 wjKn1rgjBHbNP4qU0EEqUZdUhsU+AzBjNVLlLWjzIYk916NvLR0q0eaInutgNEbixO3gGe
 WLz1u15Tv3qVh3+Jht/ltVeG64+6nGCo7QdJdkCZvXZXLJqhpnWA9DHx3Qct0hkUqJQme7
 MeHbuNQPsY7o1VrCbVb86K9XN2NRQQzpdnKo7DdKkbtr4kEKqQnjIi1hcqJBCZ1UlEc5LT
 2bC/EmB4+KCGmdmkvKSjdxFXNpOZAGSR293LaU0mBVdfnhPQVymjsK1Eghh/Gf1UtEMarC
 EUlpfQ7aNgdE9u0RovM5O8Gh2ifGlrIYrG2A806aavVbrBctbNjainrJbUHUm14d2OxbZM
 xQTZs5H2eR7wYiaOVRG37jpH2XKFczqyMMQoR6bLbHVTy1q8E5lC8O1zUGuxpxHI0bHkOQ
 Tiy/Lsqh2GEjYnPEDg0zIQA26f0ksyp1je4vhL+gNg74+D2yCh76OokCZrcQwiKF28iVGU
 3OE9G0zqjhowuaCpf25NxplRbJ1BivRTqrSrRx7Grm7/vyg/+vbk/lMTu5YYbHglF+wVOw
 P2jO+3wJR/l+ftrlAr6ehfRu21ny3Y2npA98OXSjTxdjB9ZlYHe2vMuEsoUTAZlCXROKaz
 TNbc7tZHobFmPAJPtiEnT29l6uLsfQWSNNUqfJ5S0RtV64
Received-SPF: pass client-ip=2a01:b747:3003:200::2e;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.pv.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:29, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Implement the priority partitioning control: MPAMF_PRI_IDR reports the
> implemented INTPRI width, and MPAMCFG_PRI is stored per internal
> PARTID.  The memory-side MSC advertises the same PRI view, so both MSC
> types expose priority controls.
>=20
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> v2:
> - Set the author to Jonathan Cameron, as the patch is split and
>  reworked from his RFC.
> ---
> hw/arm/mpam.c | 71 +++++++++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 71 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index ef7cc0be70..3ed8e8ccd1 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -313,6 +313,19 @@ static uint32_t mpam_fracwd_mask(uint32_t wd)
>     return (uint32_t)MAKE_64BIT_MASK(16 - wd, wd);
> }
>=20
> +/*
> + * IHI 0099 9.6: INTPRI and DSPRI use their least-significant 'wd'
> + * bits, unlike the fraction fields.  Returns the mask of bits =
software
> + * is allowed to set.
> + */
> +static uint32_t mpam_priwd_mask(uint32_t wd)
> +{
> +    if (wd >=3D 16) {
> +        return 0xffff;
> +    }
> +    return (uint32_t)MAKE_64BIT_MASK(0, wd);
> +}
> +
> static bool mpam_has_csu_mon(Mpamf *mf)
> {
>     return FIELD_EX32(mf->idr, MPAMF_IDR, HAS_MSMON) &&
> @@ -359,6 +372,13 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>         return mpamf->cpor_idr;
>     case A_MPAMF_MBW_IDR:
>         return mpamf->mbw_idr;
> +    case A_MPAMF_PRI_IDR:
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PRI_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of PRI_IDR with no PRI PART =
support\n");
> +            return 0;
> +        }
> +        return mpamf->pri_idr;
>     case A_MPAMF_PARTID_NRW_IDR: {
>         return mpamf->partid_nrw_idr;
>     }
> @@ -402,6 +422,13 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>             return 0;
>         }
>         return mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_max;
> +    case A_MPAMCFG_PRI:
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PRI_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of CFG_PRI with no PRI PART =
support\n");
> +            return 0;
> +        }
> +        return mpamf->per_nrw_id[nrw_part_sel].cfg_pri;
>     case A_MPAMCFG_MBW_PROP:
>         if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MBW_PART) ||
>             !FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, HAS_PROP)) {
> @@ -536,6 +563,31 @@ static void mpam_msc_write_reg(void *opaque, =
hwaddr offset, uint64_t value,
>         mpamf->per_nrw_id[nrw_part_sel].cfg_mbw_max =3D value & valid;
>         return;
>     }
> +    case A_MPAMCFG_PRI:
> +    {
> +        uint32_t valid =3D 0, wd;
> +
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PRI_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected write to CFG_PRI when =
!HAS_PRI_PART\n");
> +            return;
> +        }
> +        if (FIELD_EX32(mpamf->pri_idr, MPAMF_PRI_IDR, HAS_INTPRI)) {
> +            wd =3D FIELD_EX32(mpamf->pri_idr, MPAMF_PRI_IDR, =
INTPRI_WD);
> +            valid |=3D mpam_priwd_mask(wd);
> +        }
> +        if (FIELD_EX32(mpamf->pri_idr, MPAMF_PRI_IDR, HAS_DSPRI)) {
> +            wd =3D FIELD_EX32(mpamf->pri_idr, MPAMF_PRI_IDR, =
DSPRI_WD);
> +            valid |=3D mpam_priwd_mask(wd) << 16;
> +        }
> +        if (value & ~valid) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected write to CFG_PRI Mask=3D%x =
Value=3D%lx\n",
> +                          valid, value);
> +        }
> +        mpamf->per_nrw_id[nrw_part_sel].cfg_pri =3D value & valid;
> +        return;
> +    }
>     case A_MPAMCFG_MBW_PROP:
>     {
>         uint32_t wd =3D FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, =
BWA_WD);
> @@ -751,6 +803,17 @@ static void mpam_msc_mem_realize(DeviceState =
*dev, Error **errp)
>         Mpamf *mpamf =3D &s->mpamf[i];
>=20
>         mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_MBW_PART, =
1);
> +        /*
> +         * Priority partitioning on the memory side too: advertise
> +         * HAS_PRI_PART and the same PRI_IDR view as the cache =
subtype.
> +         */
> +        mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, =
HAS_PRI_PART, 1);
> +        mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
> +                                    HAS_INTPRI, 1);
> +        mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
> +                                    INTPRI_0_IS_LOW, 1);
> +        mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
> +                                    INTPRI_WD, 2);
>=20
>         mpamf->mbw_idr =3D FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, =
BWA_WD, 16);
>         mpamf->mbw_idr =3D FIELD_DP32(mpamf->mbw_idr, MPAMF_MBW_IDR, =
HAS_MIN, 1);
> @@ -780,9 +843,17 @@ static void mpam_msc_cache_realize(DeviceState =
*dev, Error **errp)
>         Mpamf *mpamf =3D &s->mpamf[i];
>=20
>         mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, =
HAS_CPOR_PART, 1);
> +        mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, =
HAS_PRI_PART, 1);
>=20
>         mpamf->cpor_idr =3D FIELD_DP32(mpamf->cpor_idr, =
MPAMF_CPOR_IDR, CPBM_WD,
>                                      MPAM_CACHE_PART);
> +
> +        mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
> +                                    HAS_INTPRI, 1);
> +        mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
> +                                    INTPRI_0_IS_LOW, 1);
> +        mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
> +                                    INTPRI_WD, 2);
>     }
>     mpam_msc_state_init(s);
> }
> --=20
> 2.34.1
>=20
>=20


