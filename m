Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6D3606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=Yi5fispw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdruB-0001Wa-Tz; Wed, 16 Dec 2026 11:31:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrtU-0001K3-PK
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:30:22 -0500
Received: from mr-2006j-snip6-11.eps.apple.com ([2a01:b747:3000:204::65]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrtR-0008SC-JF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:30:19 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPS id
 A00DC180018A; Wed, 16 Dec 2026 16:30:14 +0000 (UTC)
X-ICL-RepId: 01a27fb0-ac3a-77f8-8d51-f4bcec1baf15
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438616; x=1828974616;
 bh=/b6jt92tOlfBs5zXARnsY/OclSXSxMKt/hH6eKbOELE=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=Yi5fispwWp9vM5x8FCoj8jaMM1RucIR84WDgAPGKSC5Q0n9HWe1G9ZJCZOvpTsu/a/kepmYCPybFIF5EKMdLne4o47pgBL0E7uzk2eettVXPLOmjUb7/7Uh1C5ijJtb8eTG7vVZsoVmS/gdItQ+fDaEKYJWpW1T0rfTyzHownbnMhhcSY9P3cuRY9myjtdxSG0ZqNX6muAKk6V3AU3UTb4Yje3fDok4OlTuEhinZtBiq6oSF2+9LMuwUT1TSQMhzrr2CsUaDzfTstMuI95JbSTiUJReezWPb9FNUCCQRdUdiBjN4Acvqb9583P8AtfdcHG7Sz1F7nL9gQmVI+EIt6Q==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPSA id
 AB2931802BFD; Wed, 16 Dec 2026 16:30:11 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 13/31] hw/arm/mpam: Implement CPOR cache portion
 partitioning
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-14-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:30:01 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <951D788D-925F-4F2F-B8E2-534EA8A4E606@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-14-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX5uWOjfLFfblB
 HyyF1Qa4zhIo6i23GGco5do9EMJOhuAyAalY6ojY2AxvW9z1GKrroZzkWhrRFjz7GKittuheByV
 nqEENuJKuiqq1kDUS+9/i+rh7R/K2sA=
X-Proofpoint-ORIG-GUID: CqTvb-znJWQW-JfXQu7isGoDb6nB32Iy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX8aKjwyKnvroC
 NVAKQJWRitseYfquSUjn7Ty+yvieBRurQ/CnUBp4DaszGYiZWSHKbs+jxme2SRXrVTK1TLdxBVl
 gDXrb7UTmc1Gi7lv359wZbe+yyPmPmycXzr4UhLDRvV/DRONVXfKW/NtGkV0MGiBjAcRoFxr0VR
 UEX6szw/487zja0UaRHKyzV+L9/MmzE6FQ1S/leVIOm7UgdnvnrrUQFYKn9ktPoe7E7e/huTuxG
 GuOwujqtg2KueESpZZVq//DtJmGtqA3jraUXLavQzxB7k9ALmoDhX3eI3vrkM9ZTKaltXt2+lfq
 Gsk8+PmzvnpvIjQ7Rh3K09ZP8ZfN6qShClH3gy88LyPQujtqMU4B4F/6rjrKjw=
X-Proofpoint-GUID: CqTvb-znJWQW-JfXQu7isGoDb6nB32Iy
X-Authority-Info-Out: v=2.4 cv=W/KtxhWk c=1 sm=1 tr=0 ts=6b22bc97
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=xjfidZ8fO6b9a0a6N_f6:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=KJAJtPRB8eDXJ1PQeE4A:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABgn/696s+HjRQZZPojBdwf5o0NlsQbkxe/ySQ1H0sI3spUyLiYUeoLvArpx7sEY
 Vr1ZgAebxkPrQID7dQ64vH0W16SwMBUTpnKmO5eHqjeB5HPUPWfGSTVxQSYtIgmVi8EO4E
 LVsT6YpBHHWfBkP4vLqPk7JVcwAD35NrtT58KFFnrPYg0DYv2UKxqzx9E/0HZK2lk/XNWr
 FvT5yMrTx4nK4Ra947v/PLC6YaMaJDo8bAweq/76QiqYb6LcSuESPgF9Wqk2iwJMkokdfz
 qGzvC+OxNR6lkA0ynGEeEKB6tDV9wEEymxQcV7WZiqkc8xFgnzTQ9z7zW4LPcvqhoxYXr/
 2A3yALm+KETyP25wj8171x4u3onyybKW5zAiz7Kup5nBsihxCBHrQilcOix0mqfAhSuTip
 ipPyH58Mb/QlYVmh2uRnGqfAc5WYvjEJamM2Hd9B525aLxUeadF89Kn3XoW6TdycxApnUd
 Nxjcso1iHKQsGh1OUUbQ6sLJROUIqKD141oJCHAyBWj0FogXNiwVqV7mqi7t6V44E/ABEM
 L2Cc2DfgxpUV76Vb7Th3SFC/CMLGXZchRtc5UcBX0+j+YSApNsgupiI1lgY3m4CFxXZoSv
 khkeqSJ446ck8jQC4oaNER8kmG4AeUb4rVoXBKX0JogJdvBiE4q0Dcd1v0LrQCyFtvn9M6
 gqQBn5fx/xUcZpW8E1q98+v2knyqlc/O30KufRyTzObLoYe5BqrAlp9nEiIzdz3SHPb+wV
 dXo7KdkMYdM31K3yRrTWiB51fFAy9pgSy68TbviYItS/M0Ci5M/J2oz8vBGMMXLhOZLBfl
 G3PNCCc0RVErWcMXHECDjW+JLsEAU3Y2BoR7dxnXjw1HWbI7loZIitTCPwhMcTdit7NyZZ
 g0iq7s1qk7asGEvl4ADOAvibps4N8zEHDgx7Dpaa9INTI=
Received-SPF: pass client-ip=2a01:b747:3000:204::65;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.mr.icloud.com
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



> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Implement the cache-portion partitioning control: MPAMF_CPOR_IDR
> reports the CPBM width and the cache subtype advertises HAS_CPOR_PART,
> so software can program the portion bitmap per internal PARTID.  CPBM
> writes are masked to the implemented width, CPBM reads beyond that
> width are rejected, and an MSC without CPOR support ignores the
> accesses.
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
> hw/arm/mpam.c | 83 +++++++++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 83 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 2fa59a209a..b795f3ba79 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -266,6 +266,27 @@ typedef struct MPAMMSCState {
>     uint8_t num_ris;
> } MPAMMSCState;
>=20
> +/*
> + * ID narrowing may be in effect.  If it is there is an indirection
> + * table per RIS mapping from part_sel to the internal ID. To make =
things
> + * more complex, the Partition selection register can directly =
address
> + * internal IDs. That works for everything other than the ID map =
itself.
> + * This function pulls the right internal ID out of this complexity
> + * for use in accessing the per_nrw_id structures.
> + */
> +static uint32_t mpam_get_nrw_id(MPAMMSCState *s)
> +{
> +    Mpamf *mpamf =3D &s->mpamf[s->ris];
> +
> +    if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW)) {
> +        return s->part_sel;
> +    }
> +    if (s->internal_part_sel) {
> +        return s->part_sel;
> +    }
> +    return mpamf->cfg_intpartid[s->part_sel];
> +}
> +
> typedef struct MPAMMSCMemState {
>     MPAMMSCState parent;
> } MPAMMSCMemState;
> @@ -301,6 +322,7 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
> {
>     MPAMMSCState *s =3D MPAM_MSC_DEVICE(opaque);
>     Mpamf *mpamf =3D &s->mpamf[s->ris];
> +    uint32_t nrw_part_sel =3D mpam_get_nrw_id(s);
>=20
>     switch (offset) {
>     case A_MPAMF_IDR:
> @@ -315,6 +337,13 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>         return mpamf->iidr;
>     case A_MPAMF_AIDR:
>         return mpamf->aidr;
> +    case A_MPAMF_CPOR_IDR:
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of CPOR_IDR with no CPOR =
support\n");
> +            return 0;
> +        }
> +        return mpamf->cpor_idr;
>     case A_MPAMF_PARTID_NRW_IDR: {
>         return mpamf->partid_nrw_idr;
>     }
> @@ -339,6 +368,26 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>         return mpamf->mbwumon_idr;
>     case A_MPAMCFG_PART_SEL:
>         return mpamf->cfg_part_sel;
> +    case A_MPAMCFG_CPBM0...
> +        (A_MPAMCFG_CPBM0 + (MPAM_CPBM_WORDS - 1) * 4):
> +    {
> +        uint32_t cpbm_wd =3D FIELD_EX32(mpamf->cpor_idr, =
MPAMF_CPOR_IDR, CPBM_WD);
> +        uint32_t array_offset =3D (offset - A_MPAMCFG_CPBM0) / =
sizeof(uint32_t);
> +
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of CPBM with no CPOR =
support\n");
> +            return 0;
> +        }
> +
> +        if (array_offset * MPAM_PBM_WORD_BITS >=3D cpbm_wd) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "MPAM: CPBM%d out of range (CPBM_WD %u)\n",
> +                          array_offset, cpbm_wd);
> +            return 0;
> +        }
> +        return =
mpamf->per_nrw_id[nrw_part_sel].cfg_cpbm[array_offset];
> +    }
>     default:
>         qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", =
offset);
>         return 0x0;
> @@ -350,6 +399,7 @@ static void mpam_msc_write_reg(void *opaque, =
hwaddr offset, uint64_t value,
> {
>     MPAMMSCState *s =3D MPAM_MSC_DEVICE(opaque);
>     Mpamf *mpamf =3D &s->mpamf[s->ris];
> +    uint32_t nrw_part_sel =3D mpam_get_nrw_id(s);
>=20
>     switch (offset) {
>     case A_MPAMCFG_PART_SEL: {
> @@ -382,6 +432,30 @@ static void mpam_msc_write_reg(void *opaque, =
hwaddr offset, uint64_t value,
>         mpamf->cfg_part_sel =3D value & MPAMCFG_PART_SEL_WRITE_MASK;
>         return;
>     }
> +    case A_MPAMCFG_CPBM0...
> +        (A_MPAMCFG_CPBM0 + (MPAM_CPBM_WORDS - 1) * 4):
> +    {
> +        uint32_t cpbm_wd =3D FIELD_EX32(mpamf->cpor_idr, =
MPAMF_CPOR_IDR, CPBM_WD);
> +        uint32_t array_offset =3D (offset - A_MPAMCFG_CPBM0) / =
sizeof(uint32_t);
> +        uint32_t bit =3D array_offset * MPAM_PBM_WORD_BITS;
> +        uint32_t mask;
> +
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CPOR_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected write to CPBM when =
!HAS_CPOR_PART\n");
> +            return;
> +        }
> +
> +        if (bit >=3D cpbm_wd) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "MPAM: CPBM%d out of range (CPBM_WD %u)\n",
> +                          array_offset, cpbm_wd);
> +            return;
> +        }
> +        mask =3D (uint32_t)MAKE_64BIT_MASK(0, cpbm_wd - bit);
> +        mpamf->per_nrw_id[nrw_part_sel].cfg_cpbm[array_offset] =3D =
value & mask;
> +        return;
> +    }
>     default:
>         qemu_log_mask(LOG_UNIMP,
>                       "MPAM: Write to unexpected register Addr %lx =
Value=3D%lx\n",
> @@ -535,6 +609,15 @@ static void mpam_msc_cache_realize(DeviceState =
*dev, Error **errp)
>     }
>=20
>     mpamf_init_common(s, s->num_ris > 1);
> +
> +    for (int i =3D 0; i < s->num_ris; i++) {
> +        Mpamf *mpamf =3D &s->mpamf[i];
> +
> +        mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, =
HAS_CPOR_PART, 1);
> +
> +        mpamf->cpor_idr =3D FIELD_DP32(mpamf->cpor_idr, =
MPAMF_CPOR_IDR, CPBM_WD,
> +                                     MPAM_CACHE_PART);
> +    }
>     mpam_msc_state_init(s);
> }
>=20
> --=20
> 2.34.1
>=20
>=20


