Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139CD606A331
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=O9gjUgbD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrt6-0000SV-22; Wed, 16 Dec 2026 11:29:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrt4-0000RX-C5
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:29:54 -0500
Received: from mr-2005h-snip6-4.eps.apple.com ([2a01:b747:3000:206::4b]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrt2-0006Wd-I3
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:29:54 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPS id
 18CD21800259; Wed, 16 Dec 2026 16:29:50 +0000 (UTC)
X-ICL-RepId: 01a27fb0-4c7d-7642-9828-1e8bc83625b2
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438591; x=1828974591;
 bh=MqChAOG2PKx/JXK+tsoBoRy5qEiQGnnal/IOKL4P7dk=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=O9gjUgbDPnS+PpvI7V7YjY/Q+kWVdYENIrDmCI2iKluRyI7hL0gbtFgC/D41UDKxb34cF97OCc+4hthLyyhk/hfXBQAOxX3kQZ6SDQUVmtsswMcEMlTHpFg2nqhRYza85Deu2n5OWqacnLwtnRdr5n8k0QH44mrFJDHuV2d3hnq4UCoGx2IvallETAR1ddakT9uDlQf7jzcWv7BjIRB8ZQ85z5yf3SxkYF1i5utcjNTA/vHAf+DhlohJZfOkFQ44JphB1HAeTSieOqnrkEQNOArNI1Hz0+XqsAdBdVsdDn7co16cvuBLfDYsIbb9GDU1fhmK/P+0RE+Tjf1Ij5qcyQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPSA id
 61A801802BC6; Wed, 16 Dec 2026 16:29:47 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 16/31] hw/arm/mpam: Implement CCAP capacity partitioning
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-17-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:29:37 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B4C6A85D-E5DA-40BA-AE9D-706E66310B8D@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-17-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-ORIG-GUID: JVq5K9gIkvzUYuEtR-DOvnMljk8hzxp0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXzZ5Qn28zEYzc
 9FkZVYtF1yOlw3rbRFcE38jfHYTpMpsxSNx3mVovB7svEFS5H/b/++ZX366UnUgMDhqSFdfbxxI
 nRwjq9nChMHtuqh6+xqnW7NS6nZ5dWiTkNpfZCe30o/gGHreogbZVf+K2GmwdB0jtc4kDcpEh3d
 bqYxAfqOJWRrYiCsV/Ae0zKXgi1Gmne0uciXApY60ucvtbJE3GhAsOiWs4KJ2VkXUDRw1dVwuNz
 HbtvNrQoz8y2FlSnGUDHK3EtqMVmNotXyrrXIV0FMj+6vBsJvIGS7mQvaDH7lTmDPHGMj3J7j+T
 krPJ2h3rmq66FPnzwcou7kZKSw7yRKdlZ/OXQKY1kxWY5T1wADvKWwoQCGehN8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX8KQfsA150P1s
 mvJHGkVwUVsbtaNYVt43T09PZPKc8fXW8c44GZ+UG36y1xHebW0kSCszvtn8QArUglk/ISdqHjD
 Y01K0SOwPeth594a8Ay7nOWGEpO0jj4=
X-Proofpoint-GUID: JVq5K9gIkvzUYuEtR-DOvnMljk8hzxp0
X-Authority-Info-Out: v=2.4 cv=ZqB4uN7G c=1 sm=1 tr=0 ts=6b22bc7e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=UEsLJONF-oFf6QCCyjuw:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=aZSIOK_ApARC46c0OdgA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABFypS/xHC59UUBMfZRAO8glv+jyXzbbUgviXkHoVWhzYHwTCWbPG12T1xGffPAA
 GKIpSTlMD36B6/5v2JwSmFRubtC5E/sPqRRtI6gWtohFJA0v1oPOISO4zv4SxSrDq3Rtwu
 R/G3bvMNrv32RoYiJlzAMffXgrfyuSn951b4ycQwz8cMdVyU3y6AyZOiCnYUSFZ0k+zcI7
 zej4RPc062uMghKZ643DdSq3xJMpJ5Be7HAsc21Q1iUIxvqVknOHd/0rOI7jLOtLr4y1BC
 efYvfRZkCUYi1H2T/wdlfqTzt1ATCCmfF4wDLMEkwyZBWC1CwniPjTBXxsmA+KMwZLhgnM
 /zMS1y7ym1xCzojXLm5lbRk0fXCz6xdl/1t7ggA6jUZu/DShVchCZehWICoWhvEmf04hv1
 E+P8p3KC+xsdqolQxu7tPlRxhupDNIYJeyp8YLHQtEpgaCxmpwunP3/vFjQeqhHk7HOzHe
 sPpPl7L3yxL7OY6wEeP6xtt/dg/D5UGtXeySxRyRbJ9TxzQkuIkN09e5LPwEWr9KGwN9yE
 pULQjdfvNN5dTUpM0Zd32Go5BcJIdczgM9vrCSQSUTZkN8w2xiMsG9uHuS+mTc0tI2/SMC
 Rls87j2IDkF0afKrQzly2RMn3nJ9taHkPaSMeveVkCrw/yQJCodoikBAqHPcU12y+rMMkL
 nqTZOZVvQviab9xolvRFavq1W7xpCLUialsu/9c9odKHnVYkOss5u3I6bZdvLVG1a0LFJS
 aEX7HcmzsQ6VomYn3lUjyTr8yMjsA/CFsPZGub/ZsrO/jz2BMgzEPq+3urwoIyYXgnLVDt
 Hmh9KuQXqQXgnsTiO+wT1vS4+1Wuso9JL/Y1Wr8s9gh5S3it9JMPO6UoyKLJ78FSCIxOWm
 8ClJ3Vnl4vLrQ8qvWocAushfku3tiBh74=
Received-SPF: pass client-ip=2a01:b747:3000:206::4b;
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:29, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Implement the cache-capacity control: MPAMF_CCAP_IDR reports the CMAX
> width and soft-limit support, and MPAMCFG_CMAX is stored per internal
> PARTID, masked to the implemented width.
>=20
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
> v2:
> - Set the author to Jonathan Cameron, as the patch is split and
>  reworked from his RFC; drop his Reviewed-by accordingly.
> ---
> hw/arm/mpam.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 45 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 3ed8e8ccd1..4e62aa3e02 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -370,6 +370,13 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>             return 0;
>         }
>         return mpamf->cpor_idr;
> +    case A_MPAMF_CCAP_IDR:
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of CCAP_IDR with no CCAP =
support\n");
> +            return 0;
> +        }
> +        return mpamf->ccap_idr;
>     case A_MPAMF_MBW_IDR:
>         return mpamf->mbw_idr;
>     case A_MPAMF_PRI_IDR:
> @@ -403,6 +410,14 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>         return mpamf->mbwumon_idr;
>     case A_MPAMCFG_PART_SEL:
>         return mpamf->cfg_part_sel;
> +    case A_MPAMCFG_CMAX:
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
> +            FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, NO_CMAX)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of CMAX with no CMAX =
support\n");
> +            return 0;
> +        }
> +        return mpamf->per_nrw_id[nrw_part_sel].cfg_cmax;
>     case A_MPAMCFG_MBW_WINWD:
>         /* No accounting window is modelled: reads as zero. */
>         return 0;
> @@ -523,6 +538,28 @@ static void mpam_msc_write_reg(void *opaque, =
hwaddr offset, uint64_t value,
>         mpamf->cfg_part_sel =3D value & MPAMCFG_PART_SEL_WRITE_MASK;
>         return;
>     }
> +    case A_MPAMCFG_CMAX:
> +    {
> +        uint32_t wd =3D FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, =
CMAX_WD);
> +        uint32_t valid =3D mpam_fracwd_mask(wd);
> +
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_CCAP_PART) ||
> +            FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, NO_CMAX)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected write to CMAX when not =
supported\n");
> +            return;
> +        }
> +        if (FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, =
HAS_CMAX_SOFTLIM)) {
> +            valid |=3D R_MPAMCFG_CMAX_SOFTLIM_MASK;
> +        }
> +        if (value & ~valid) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected write to CMAX Mask=3D%x =
Value=3D%lx\n",
> +                          valid, value);
> +        }
> +        mpamf->per_nrw_id[nrw_part_sel].cfg_cmax =3D value & valid;
> +        return;
> +    }
>     case A_MPAMCFG_MBW_MIN:
>     {
>         uint32_t wd =3D FIELD_EX32(mpamf->mbw_idr, MPAMF_MBW_IDR, =
BWA_WD);
> @@ -843,6 +880,7 @@ static void mpam_msc_cache_realize(DeviceState =
*dev, Error **errp)
>         Mpamf *mpamf =3D &s->mpamf[i];
>=20
>         mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, =
HAS_CPOR_PART, 1);
> +        mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, =
HAS_CCAP_PART, 1);
>         mpamf->idr =3D FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_PRI_PART, =
1);
>=20
>         mpamf->cpor_idr =3D FIELD_DP32(mpamf->cpor_idr, =
MPAMF_CPOR_IDR, CPBM_WD,
> @@ -854,6 +892,13 @@ static void mpam_msc_cache_realize(DeviceState =
*dev, Error **errp)
>                                     INTPRI_0_IS_LOW, 1);
>         mpamf->pri_idr =3D FIELD_DP32(mpamf->pri_idr, MPAMF_PRI_IDR,
>                                     INTPRI_WD, 2);
> +
> +        mpamf->ccap_idr =3D FIELD_DP32(mpamf->ccap_idr, =
MPAMF_CCAP_IDR,
> +                                     HAS_CMAX_SOFTLIM, 1);
> +        mpamf->ccap_idr =3D FIELD_DP32(mpamf->ccap_idr, =
MPAMF_CCAP_IDR,
> +                                     NO_CMAX, 0);
> +        mpamf->ccap_idr =3D FIELD_DP32(mpamf->ccap_idr, =
MPAMF_CCAP_IDR,
> +                                     CMAX_WD, 4);
>     }
>     mpam_msc_state_init(s);
> }
> --=20
> 2.34.1
>=20
>=20


