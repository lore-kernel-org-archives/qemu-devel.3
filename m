Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966E8606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=DAifvby6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrpY-00065g-Sv; Wed, 16 Dec 2026 11:26:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrpR-00062g-Iq
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:26:10 -0500
Received: from pv-2004h-snip6-11.eps.apple.com ([2a01:b747:3003:206::47]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrpN-0007ZV-9I
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:26:09 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPS id
 841ED1800147; Wed, 16 Dec 2026 16:25:57 +0000 (UTC)
X-ICL-RepId: 01a27fac-bf10-71cd-b47d-42d0a6c10162
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438362; x=1828974362;
 bh=DJZ9a7ZH1n5ed6tBWst+n9MEoKb/8kia+z21QX8znQQ=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=DAifvby6+Vf3aqgRcTXZz3aupR0lKyk0FVfbew9KWmjIb8eZJlOiVmfS3KrrnYfrKq/lWgrgNlPnb0lmalOayzh8ofHmVVJC2PM/vJr0yr56tIPm/diua+vddN9C0/9Wzb1PoKyffMXytlVlKXQGuRjFHcYQ7p/3Hn405P58SchqiA3fRfrH4D5wBfROBpgBEyxGwoyA6xmoRCTlPwEz9BENto7UN1sakjifFyZKEE8TYxiHUsm7NaeGd9wTxEduth+/T30M02USXjy7M162OVp/IKSJwXiD+QQgp/igQjXQSvjULYau14C3LJn3ygtB2EA7jVEWHycS5SFxdQePSw==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPSA id
 D17321800111; Wed, 16 Dec 2026 16:25:53 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 31/31] qapi: Add MPAM cache introspection schema and
 stub
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-32-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:25:41 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <FA39D5BB-ACE9-46DB-8EF6-92AFD91F6AAC@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-32-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXyl00ZzCVSElI
 EfQvHlX4xEzGhPke0S0D7nHfNuOApU2cUvRLHxAcuwl3TyIaSsniFYDr4fns1zhN6fSBL8bgrvA
 krRif7LFUafUS0LpWOYoTabiLKeoCgQ=
X-Proofpoint-ORIG-GUID: 6-7P-oaigpW_Yq9_2hhLh3Y2yo8nafcz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX8Wtiqon7TaN1
 DUah7P9hocTGCSqcNN4kjWygh87enfupmg11l6foVqdem5hFJF5aN9OE5V4i+d85M7H5U7u1Bws
 B4HVBU8G0BT3PEQJdHnOjkXNrtx0tuao+yCnTLNsruQMHQNpwwzzlZsaI9WWLbcLDd/LL/M54au
 hQ4FzvqteYG2Tdh0jSy4XeLxCLDcHJ5KC5LDl0f2/7XXIuAchDheLUnlirDQO2QT9cRvhYZ8cdu
 HlFnT1Ece5+OEcDaxkHSfDDx4vCjthTckbHEekZnHL8OnWS9AWkQgqVUZzHsBHVZL129lC7aFJA
 9aiQj5Htjm992YbtJ69wdAhb6L2X4TWFPH98wawUPOwPBJxHw1Vcajm+JFUgrM=
X-Proofpoint-GUID: 6-7P-oaigpW_Yq9_2hhLh3Y2yo8nafcz
X-Authority-Info-Out: v=2.4 cv=W/KtxhWk c=1 sm=1 tr=0 ts=6b22bb97
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=xjfidZ8fO6b9a0a6N_f6:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=NWiQh7LsDp89ElKg6CsA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABKV0oUD9oUFaQhA744JZvxQTt9V5jP927FSoULGAELjfawbTej23bLY8lEpKu4u
 WoYEdbAqLINCLFxKYfvoo4iMSjdQuJGvmcJl5gOt6+tKcthwa53As0GPVNHWdR5y+OM2l9
 YsEepL3FHBkd/lvWNNOqL0231MPatckhjH5oZyVLi9J7z2WyZtv9zPRk7MsB4aYftwuyEl
 Sp2g+NmBKfy3y7WURtDQ87p2Fj8Gtr/t8Hpdl63I0YgJB7Lm8+E+Ftu8nWCjBbIID1uRdF
 39mciRrhqtiTCO377mjf3d7mKemGTc5xQ6WsS5VdYpATbQBBDAhPVnl6IFePwSWGoSaf73
 0psxxF3YIHyKNSdFbBztefr4uJ4yjsoDDwPWly2z+DXqzHn4OzOulBJPepYPreQYS4v7s9
 pPSBlQosWbBI+zKtJY1UNdJeFeLLHzUkjZ0k8ANH4w0T+5xD3V55M4nrUCLPlKB9cfBxty
 fZhdBbQH2ZhXdoOKp4hjU2p+0rQ65FkMck+n0Sjs7gI/mGJMP92BC/KMMYHVtMn2aqSE+w
 OowgnnujEeKZOxpVqZBiuySvGji1FNruz8AA9+k8m2OQzf4pH3554AaZLNOiu/FOdYfSGM
 3DxS8/pKMrDFy/wMIq/zzXLBTXKsjREcFpyBF85oYoFPf3XXuogQ04qko+Onqc0RGC9yCQ
 k66yarUPfDSNFquwUOB+q3qKaAW3g0S36AaLpZ0pM3H2y15c9mCXGwUH+m2MMMjILxYRIA
 7pimjAokSImtOofRIP9Exn/fQSXvN3MqSZ9zQjaU7dCT6x3jwOjE59cP/NkyiY9akRxPM8
 B4sp0XxWNEOqsTQQzY+FDC9RNtkDb89ja3ExV4OqeSb0x+PByMirVzxNQ3fnmmcpmaC+H1
 OrMzbHzzw5J2dgHKJK7pu+iDuTaijS8u6al0261dEYickgNd6/mGjQ2zTtmFL7llOKKzoS
 V1T/hzM8oVzb2SG5dTD5T24sbTB4ZZvGhUcTp7iLkMsL+xO8IyGbGgZ8QayUWoXc0Lunin
 BcF+4x40UFSIcpu/pdmgU8YsdaZ2pkvgZAmircnpknXqyKv1OwyLQzo42S6Vz07MUCaFAk
 0edf8WxxHo6rl0aeWU31QNv7m0n/dPDxICnNXV6IgFc23EjrheD8ACT4LVGzS7ZtGbMU98
 vBEQ/DWGMcQgzegvEhzLFL8ZP4m5qCHvKjcooW7EcbzRropkjKTSNZXajRMEt5HBMz+j5w
 IQ4nwwnbexx1PvxnlDh0en9i0FPsgGpXarpHg/xDYpLg40FUwSsjJKs//2DKYkGmwSoLZk
 7raf76bwqzrOJfycHwAi6+k5nL8VjXNy/LNHnOqGtHUIIY9cNLy1NSAeuLg+NzPEFYmfBU
 fpYh5BFE3PyxOWVrcOkJADwN2DjOina06BdNmqvOY8YcpX/xuZ0QLfMgD45vjXu6+I082C
 F+BW6iaoa7SmYwZNy8xfXG3UsA+b3S+DLEThmrJxg6I7iqvJsyvf9YOGerrkgp6q+GliqZ
 p8FTBl44AX0d/6ghq0PajQViS9fkhENAN25zOQ/gLVmeleyZs2edDCeWgAZBPzSChclnW8
 CmojiH66zh5dPYUwRTUXCbBOqOqw==
Received-SPF: pass client-ip=2a01:b747:3003:206::47;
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:29, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Add the query-mpam-cache QMP command: the MpamBm bitmap type, the
> per-RIS MpamRegs register state and the MpamCacheInfo summary of a
> cache MSC.  The stub keeps non-system targets linking; the
> implementation walks the QOM tree for the board-created cache MSCs.
>=20
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
> v3:
> - Bump Since to 12.0.
> - Include the schema directly after misc-arm.json, before
>  misc-i386.json.
> - Make the query-mpam-cache description start with "Return", like the
>  other query commands.
> v2:
> - Drop the dedicated section heading and include the schema after
>  misc-arm.json and misc-i386.json, so the definitions stay in the
>  Miscellanea section.
> - Drop the blank line between @Name: and the introduction, and move =
the
>  MpamBm member detail from the introduction to @words.
> - Use uint32 for the bitmap words and register fields, uint64 for
>  MPAMF_IDR and MPAMF_ESR.
> - Bump Since: to 11.2.
> - Drop the stray "#lazy" comment and the redundant Returns: text, and
>  remove the optional @level filter.
> - Put the QMP stub in stubs/ so non-ARM targets link.
> - Restore Jonathan Cameron as the author, as in v1: the QMP
>  schema and implementation are derived from his RFC.
> ---
> hw/arm/meson.build         |   2 +-
> hw/arm/mpam-qapi.c         |  49 +++++++++++++++++
> hw/arm/mpam.c              |  65 ++++++++++++++++++++++
> include/hw/arm/mpam.h      |   3 ++
> qapi/meson.build           |   1 +
> qapi/mpam.json             | 107 +++++++++++++++++++++++++++++++++++++
> qapi/qapi-schema.json      |   1 +
> stubs/meson.build          |   1 +
> stubs/qmp-arm-mpam.c       |  12 +++++
> tests/qtest/qmp-cmd-test.c |   1 +
> 10 files changed, 241 insertions(+), 1 deletion(-)
> create mode 100644 hw/arm/mpam-qapi.c
> create mode 100644 qapi/mpam.json
> create mode 100644 stubs/qmp-arm-mpam.c
>=20
> diff --git a/hw/arm/meson.build b/hw/arm/meson.build
> index 816786b916..4540603599 100644
> --- a/hw/arm/meson.build
> +++ b/hw/arm/meson.build
> @@ -108,7 +108,7 @@ arm_common_ss.add(when: 'CONFIG_RASPI', if_true: =
files(
>     'bcm2838_peripherals.c',
>     'bcm2838_pcie.c'))
> arm_common_ss.add(when: 'CONFIG_STRONGARM', if_true: =
files('strongarm.c'))
> -arm_common_ss.add(when: 'CONFIG_MPAM', if_true: files('mpam.c'))
> +arm_common_ss.add(when: 'CONFIG_MPAM', if_true: files('mpam.c', =
'mpam-qapi.c'))
> arm_common_ss.add(when: 'CONFIG_SX1', if_true: files('omap_sx1.c'))
> arm_common_ss.add(when: 'CONFIG_VERSATILE', if_true: =
files('versatilepb.c'))
> arm_common_ss.add(when: 'CONFIG_VEXPRESS', if_true: =
files('vexpress.c'))
> diff --git a/hw/arm/mpam-qapi.c b/hw/arm/mpam-qapi.c
> new file mode 100644
> index 0000000000..c3e5fee3d7
> --- /dev/null
> +++ b/hw/arm/mpam-qapi.c
> @@ -0,0 +1,49 @@
> +/*
> + * QEMU MPAM QMP commands
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "hw/arm/mpam.h"
> +#include "qom/object.h"
> +#include "qapi/qapi-commands-mpam.h"
> +
> +typedef struct MPAMQueryState {
> +    MpamCacheInfoList **head;
> +} MPAMQueryState;
> +
> +static int mpam_query_cache(Object *obj, void *opaque)
> +{
> +    MPAMQueryState *state =3D opaque;
> +    MpamCacheInfoList *infolist;
> +    MpamCacheInfo *info;
> +
> +    if (!object_dynamic_cast(obj, TYPE_MPAM_MSC_CACHE)) {
> +        return 0;
> +    }
> +
> +    infolist =3D g_malloc0(sizeof(*infolist));
> +    info =3D g_malloc0(sizeof(*info));
> +
> +    mpam_cache_fill_info(obj, info);
> +
> +    infolist->value =3D info;
> +
> +    *state->head =3D infolist;
> +    state->head =3D &infolist->next;
> +
> +    return 0;
> +}
> +
> +MpamCacheInfoList *qmp_query_mpam_cache(Error **errp)
> +{
> +    MpamCacheInfoList *head =3D NULL;
> +    MPAMQueryState state =3D {
> +        .head =3D &head,
> +    };
> +
> +    object_child_foreach_recursive(object_get_root(), =
mpam_query_cache, &state);
> +
> +    return head;
> +}
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 77459f63cb..bbf8198941 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -809,6 +809,71 @@ DECLARE_INSTANCE_CHECKER(MPAMMSCMemState, =
MPAM_MSC_MEM_DEVICE,
> DECLARE_INSTANCE_CHECKER(MPAMMSCCacheState, MPAM_MSC_CACHE_DEVICE,
>                          TYPE_MPAM_MSC_CACHE);
>=20
> +void mpam_cache_fill_info(Object *obj, MpamCacheInfo *info)
> +{
> +    MPAMMSCCacheState *cs =3D MPAM_MSC_CACHE_DEVICE(obj);
> +    MPAMMSCState *s =3D MPAM_MSC_DEVICE(obj);
> +    MpamRegsList *reg_list =3D NULL, **r_next =3D &reg_list;
> +    int b;
> +
> +    info->cpu =3D cs->cpu;
> +    info->level =3D cs->cache_level;
> +    info->type =3D cs->cache_type;
> +    for (int i =3D 0; i < s->num_ris; i++) {
> +        MpamRegsList *regs;
> +        MpamRegs *r;
> +        MpamBmList *bm_list =3D NULL, **bm_next =3D &bm_list;
> +
> +        Mpamf *mpamf =3D &s->mpamf[i];
> +
> +        r =3D g_malloc0(sizeof(*r));
> +        regs =3D g_malloc0(sizeof(*regs));
> +        regs->value =3D r;
> +
> +        *r =3D (MpamRegs) {
> +            .idr =3D mpamf->idr,
> +            .iidr =3D mpamf->iidr,
> +            .aidr =3D mpamf->aidr,
> +            .cpor_idr =3D mpamf->cpor_idr,
> +            .ccap_idr =3D mpamf->ccap_idr,
> +            .mbw_idr =3D mpamf->mbw_idr,
> +            .pri_idr =3D mpamf->pri_idr,
> +            .partid_nrw_idr =3D mpamf->partid_nrw_idr,
> +            .msmon_idr =3D mpamf->msmon_idr,
> +            .csumon_idr =3D mpamf->csumon_idr,
> +            .mbwumon_idr =3D mpamf->mbwumon_idr,
> +            .ecr =3D s->ecr,
> +            .esr =3D s->esr,
> +            .cfg_part_sel =3D mpamf->cfg_part_sel,
> +        };
> +
> +        for (int p =3D 0; p < s->num_int_partid; p++) {
> +            uint32List *w_list =3D NULL, **w_next =3D &w_list;
> +            MpamBm *bm =3D g_malloc0(sizeof(*bm));
> +            MpamBmList *bml =3D g_malloc0(sizeof(*bml));
> +
> +            bml->value =3D bm;
> +
> +            for (b =3D 0; b < MPAM_CPBM_WORDS; b++) {
> +                uint32List *il =3D g_malloc0(sizeof(*il));
> +
> +                il->value =3D mpamf->per_nrw_id[p].cfg_cpbm[b];
> +                *w_next =3D il;
> +                w_next =3D &il->next;
> +
> +            }
> +            *bm_next =3D bml;
> +            bm_next =3D &bml->next;
> +            bm->words =3D w_list;
> +        }
> +        r->cfg_cpbm =3D bm_list;
> +        *r_next =3D regs;
> +        r_next =3D &regs->next;
> +    }
> +    info->regs =3D reg_list;
> +
> +}
> +
> static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, =
unsigned size)
> {
>     MPAMMSCState *s =3D MPAM_MSC_DEVICE(opaque);
> diff --git a/include/hw/arm/mpam.h b/include/hw/arm/mpam.h
> index 815c038674..fbea6e5b34 100644
> --- a/include/hw/arm/mpam.h
> +++ b/include/hw/arm/mpam.h
> @@ -7,6 +7,7 @@
> #define _MPAM_H_
>=20
> #include "qom/object.h"
> +#include "qapi/qapi-commands-mpam.h"
>=20
> #define TYPE_MPAM_MSC_MEM "mpam-msc-mem"
> #define TYPE_MPAM_MSC_CACHE "mpam-msc-cache"
> @@ -20,4 +21,6 @@
> /* IHI 0099: MPAMCFG_PART_SEL.RIS is 4 bits. */
> #define MPAM_MSC_MAX_NUM_RIS 16
>=20
> +void mpam_cache_fill_info(Object *obj, MpamCacheInfo *info);
> +
> #endif /* _MPAM_H_ */
> diff --git a/qapi/meson.build b/qapi/meson.build
> index 7477953492..57508217ff 100644
> --- a/qapi/meson.build
> +++ b/qapi/meson.build
> @@ -42,6 +42,7 @@ qapi_all_modules =3D [
>   'machine-s390x',
>   'migration',
>   'misc',
> +  'mpam',
>   'net',
>   'pragma',
>   'qom',
> diff --git a/qapi/mpam.json b/qapi/mpam.json
> new file mode 100644
> index 0000000000..75e0be3f9a
> --- /dev/null
> +++ b/qapi/mpam.json
> @@ -0,0 +1,107 @@
> +# -*- Mode: Python -*-
> +# vim: filetype=3Dpython
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +##
> +# @MpamBm:
> +#     A bitmap control value, as used by MPAM cache-portion (CPBM) =
and
> +#     memory-bandwidth-portion (MBW_PBM) controls.
> +#
> +# @words: The bitmap, one 32-bit word per element, least significant
> +#     first.
> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'MpamBm',
> +  'data' : { 'words' : [ 'uint32' ]
> +           }
> +}
> +
> +##
> +# @MpamRegs:
> +#     Per RIS register state of an emulated MPAM Memory System
> +#     Component.
> +#
> +# @idr: MPAMF_IDR, the MPAM features identification register
> +#
> +# @iidr: MPAMF_IIDR, the MPAM implementer identification register
> +#
> +# @aidr: MPAMF_AIDR, the MPAM architecture identification register
> +#
> +# @cpor-idr: MPAMF_CPOR_IDR, cache-portion feature register
> +#
> +# @ccap-idr: MPAMF_CCAP_IDR, cache-capacity feature register
> +#
> +# @mbw-idr: MPAMF_MBW_IDR, memory-bandwidth feature register
> +#
> +# @pri-idr: MPAMF_PRI_IDR, priority feature register
> +#
> +# @partid-nrw-idr: MPAMF_PARTID_NRW_IDR, PARTID narrowing register
> +#
> +# @msmon-idr: MPAMF_MSMON_IDR, monitor feature register
> +#
> +# @csumon-idr: MPAMF_CSUMON_IDR, cache-usage monitor register
> +#
> +# @mbwumon-idr: MPAMF_MBWUMON_IDR, memory-bandwidth monitor register
> +#
> +# @ecr: MPAMF_ECR, the error control register
> +#
> +# @esr: MPAMF_ESR, the error status register
> +#
> +# @cfg-part-sel: MPAMCFG_PART_SEL, the partition-selection register
> +#
> +# @cfg-cpbm: The configured cache-portion bitmaps, one per
> +#     internal PARTID
> +#
> +# Since: 12.0
> +##
> +{ 'struct' : 'MpamRegs',
> +  'data' : { 'idr' : 'uint64',
> +             'iidr' : 'uint32',
> +             'aidr' : 'uint32',
> +             'cpor-idr': 'uint32',
> +             'ccap-idr': 'uint32',
> +             'mbw-idr': 'uint32',
> +             'pri-idr': 'uint32',
> +             'partid-nrw-idr': 'uint32',
> +             'msmon-idr': 'uint32',
> +             'csumon-idr': 'uint32',
> +             'mbwumon-idr': 'uint32',
> +             'ecr': 'uint32',
> +             'esr': 'uint64',
> +             'cfg-part-sel': 'uint32',
> +             'cfg-cpbm': ['MpamBm']
> +          }
> +}
> +
> +##
> +# @MpamCacheInfo:
> +#     Information about an MPAM cache Memory System Component.
> +#
> +# @cpu: First CPU of the set associated with the cache
> +#
> +# @level: Level of cache
> +#
> +# @type: Type of cache
> +#
> +# @regs: The per RIS register state
> +#
> +# Since: 12.0
> +##
> +{ 'struct': 'MpamCacheInfo',
> +  'data' : { 'cpu' : 'uint16',
> +             'level' : 'uint8',
> +             'type' : 'uint8',
> +             'regs' : ['MpamRegs']
> +           }
> +}
> +
> +##
> +# @query-mpam-cache:
> +#     Return MpamCacheInfo for all cache-related MSCs
> +#
> +# Since: 12.0
> +##
> +{ 'command': 'query-mpam-cache',
> +  'returns' : ['MpamCacheInfo'],
> +  'allow-preconfig': true }
> diff --git a/qapi/qapi-schema.json b/qapi/qapi-schema.json
> index b93dd68d94..8481e49859 100644
> --- a/qapi/qapi-schema.json
> +++ b/qapi/qapi-schema.json
> @@ -65,6 +65,7 @@
> { 'include': 'yank.json' }
> { 'include': 'misc.json' }
> { 'include': 'misc-arm.json' }
> +{ 'include': 'mpam.json' }
> { 'include': 'misc-i386.json' }
> { 'include': 'audio.json' }
> { 'include': 'acpi.json' }
> diff --git a/stubs/meson.build b/stubs/meson.build
> index 744fb759a2..59dd7bfa2f 100644
> --- a/stubs/meson.build
> +++ b/stubs/meson.build
> @@ -80,6 +80,7 @@ if have_system
>   stub_ss.add(files('win32-kbd-hook.c'))
>   stub_ss.add(files('xen-hw-stub.c'))
>   stub_ss.add(files('qmp-arm-gic.c'))
> +  stub_ss.add(files('qmp-arm-mpam.c'))
>   stub_ss.add(files('qmp-i386-rtc.c'))
>   stub_ss.add(files('qmp-i386-sev.c'))
>   stub_ss.add(files('qmp-i386-sgx.c'))
> diff --git a/stubs/qmp-arm-mpam.c b/stubs/qmp-arm-mpam.c
> new file mode 100644
> index 0000000000..12ebd54256
> --- /dev/null
> +++ b/stubs/qmp-arm-mpam.c
> @@ -0,0 +1,12 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qapi/qapi-commands-mpam.h"
> +
> +
> +MpamCacheInfoList *qmp_query_mpam_cache(Error **errp)
> +{
> +    error_setg(errp, "MPAM is not available on this target");
> +    return NULL;
> +}
> diff --git a/tests/qtest/qmp-cmd-test.c b/tests/qtest/qmp-cmd-test.c
> index 5138582bb3..7a9de982b9 100644
> --- a/tests/qtest/qmp-cmd-test.c
> +++ b/tests/qtest/qmp-cmd-test.c
> @@ -106,6 +106,7 @@ static bool query_is_ignored(const char *cmd)
>         /* Success depends on target-specific build configuration: */
>         "query-pci",              /* CONFIG_PCI */
>         "x-query-virtio",         /* CONFIG_VIRTIO */
> +        "query-mpam-cache",       /* CONFIG_MPAM (arm only) */
>         /* Success depends on launching SEV guest */
>         "query-sev-launch-measure",
>         /* Success depends on Host or Hypervisor SEV support */
> --=20
> 2.34.1
>=20
>=20


