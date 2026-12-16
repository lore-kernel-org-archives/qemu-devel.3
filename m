Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF38606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=CJXV1Xn9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdsAd-0007Fu-Tk; Wed, 16 Dec 2026 11:48:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdsAU-0007EX-RO
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:48:01 -0500
Received: from pv-2003h-snip6-11.eps.apple.com ([2a01:b747:3003:205::51]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdsAQ-000814-D4
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:47:53 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPS id
 773C5180036D; Wed, 16 Dec 2026 16:47:44 +0000 (UTC)
X-ICL-RepId: 01a27fc0-b0da-744d-8b7d-a3337908f999
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797439669; x=1828975669;
 bh=jXn80mJmNg5lJzXGznZZwWRIE4HYeDGl2LuZlYEAqFo=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=CJXV1Xn9UY3azhliEjVth2S2sq1Nzag2wpVFAopRwc1hH9n4O3awvdkHLbnypuzPT6tQeSg5fNX960Y3+7mnfT8J2UxYZ83OksMKo3v/O2PdiQju50tPMVqRacMqSa6TQacBbpk0LDaR0m/hJSodjYIxkCmp23R9e9Z67nfa8qR28T+eGK1a+JcIrxmS1Osuhm4BO0lwPuW9xsXKm/KJeuVGqvZCyL19NEhJb6vuCGmCRxq/m0nQagCe3KWuJDuCVScjYjOoMjOHmtPFpd82M/r9+vz/3TJIGhHD9CJnTMcQiXNPJf//bQfhLxY5HOytZq35YWZvmEEb283+qCu/UQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPSA id
 D82631800153; Wed, 16 Dec 2026 16:47:40 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 12/31] hw/arm/mpam: Add per-RIS partition config storage
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-13-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:47:30 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <FEC206F4-E628-4072-A6F0-BE9955D2D436@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-13-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-GUID: ZErfyKF6kv-749hhdhAX439U1GhRqyFt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfXyTh9YIMG/33M
 7MGWFf7QD7PehkEEVVIf9YYyfmdhr7Yvda2Pore9htcW+estA/hZetW3dnzmVIVRoNzmxRfqt/F
 Al4Xnfk2ctFNX9tD/dvr9uJi0lb2A+c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX0CISESldh4NQ
 +ygLVe2ErgInPZpGpLxFw3Hnlt0AttcLheBAiKOl52v48EtKFQIVNIzTSxs3NdBcfQ+MVGXCNLC
 oj3tWET9MBWk+wDnsRxGPvZAA9d+ToE+IwpmYtkORjseKMIiVgBgkp5J+dO8MhCp7FpR86tuVNE
 +qdQ/DxRF3iR/7v4MdrTpX3+nAN3IVC+SV4qBLiRZ91xMBrQ2grq/KUB2B17HonWkKqvUufauMJ
 Qa1cCgR6PMSau4hv4+miG9w5PxS0qCtSlqrUn6VDFIYihZPXrfGIDICsgLoFlhtoG1a4PWW27M9
 XZg+sZ+uPEfafK5yrT3Hby3HkonFEWIqFVanDBm97ogQsplI6zBZuJKYbBJcio=
X-Authority-Info-Out: v=2.4 cv=QO791QLL c=1 sm=1 tr=0 ts=6b22c0b2
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=jnNK2xaYSuW3SY_hJ5Sr:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=rbY9tKqSS4ZManuoOHYA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: ZErfyKF6kv-749hhdhAX439U1GhRqyFt
X-JNJ: AAAAAAABuURAG4NQnPLTtVKZyB9I3/OLWl1SQSgwuWt2bORMkCXA4XhBRmadYmwCmfYnui
 Lp5WIRcwL61atZKv3VbhYcGM0FV8BLguIdWsDwAHPEfTBuTP0KrFUnEKDCdtwFI3CKU3uj
 tTvu6VOrW4P8jmor6y0PAb74P1W28GZNSxDpbOo40cY/q9v19CAPDKzGxeQdQ6iFjRUAo1
 gF7wQCU1QzgjwNEOfzmZRX0ZbN+t4HWC9IcS985Y4froFU9f72FJqfymI7cl0hV/GitufS
 yKx5L17ykBwcFN88OSloa2imTpjKcWutozR3omuKDluSfROZl+UMpVApkUfMVQyEg2Nyz7
 z4crwoEJNm4OSLxj7wRbL6G7yyNkTNHD/9CQFpDg5yo4eX8PDHGTljq/eUnkdsdI5W3r7r
 BCW/Oxm8IKEsmKGVbASlDvZT6kPDyAjG9OJcCncl+vQuf62Jri/ZNq1ZlZadl1+/RdY788
 NcpwiEOfYp8HMMoUBUgYVgPmQyOVFHQBdRptBnHjr/PMLxk9fXao5a5AAw975ceCIxB6ub
 v9SL30s6ZtU6TPxbzd+xkxz1nckvaAhXuNIHLeWavId1wHFl2+Q48GFCBJNOpXJJkrchcA
 4hdos9xDHoJbO2a6+VGVj9O0c7ge/EyxftPqR2NT4k26h9WFdLuCyje7bM5/L/TDzY3/r3
 EFyq6DtxsAIgdEAOYFvsW2qYQGlx8vbfG5aulF2aFlPY316d11NdhFgqlVYf8XKUzgRQu9
 rznBt0L1VuybcmQRrFPQu1+spUpCSyBvdy4kCf1G3558JaPWzcwYmw8WBv44XZk+tIxRJu
 xxaYXoh8/TZuh5zBfjkOGlwGuOQxcPiOgNthH8MsyK59KBLoh5aJPCr0VN/p++bVyS8PXy
 BOOAj6d5PH5sL7SbPZQcahflgvMmmmpOqg2dyt
Received-SPF: pass client-ip=2a01:b747:3003:205::51;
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Add the per-internal-PARTID configuration storage: MpamfPerNrwId
> holds every partition's CPBM bitmap, bandwidth, priority and
> capacity settings, allocated per RIS at realize together with the
> request-to-internal PARTID indirection table.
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
> hw/arm/mpam.c | 30 ++++++++++++++++++++++++++++++
> 1 file changed, 30 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 81a454f5d3..2fa59a209a 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -213,6 +213,22 @@ REG32(MPAMCFG_MBW_PBM0, 0x2000)
> /* Implementer 0 is reserved for software; product ID 'Q'. */
> #define MPAM_IIDR_IMPLEMENTER 0
>=20
> +/* 32-bit words in a partition bitmap of 'bits' bits. */
> +#define MPAM_PBM_WORD_BITS 32
> +#define MPAM_PBM_WORDS(bits) DIV_ROUND_UP(bits, MPAM_PBM_WORD_BITS)
> +#define MPAM_CPBM_WORDS MPAM_PBM_WORDS(MPAM_CACHE_PART)
> +#define MPAM_MBW_PBM_WORDS MPAM_PBM_WORDS(MPAM_MBW_PART)
> +
> +typedef struct MpamfPerNrwId {
> +    uint32_t cfg_cpbm[MPAM_CPBM_WORDS];
> +    uint32_t cfg_mbw_pbm[MPAM_MBW_PBM_WORDS];
> +    uint32_t cfg_pri;
> +    uint32_t cfg_cmax;
> +    uint32_t cfg_mbw_min;
> +    uint32_t cfg_mbw_max;
> +    uint32_t cfg_mbw_prop;
> +} MpamfPerNrwId;
> +
> typedef struct Mpamf {
>     uint64_t idr;
>     uint32_t iidr;
> @@ -231,6 +247,9 @@ typedef struct Mpamf {
>     uint32_t err_msi_data;
>     uint32_t err_msi_attr;
>     uint32_t cfg_part_sel;
> +    uint32_t *cfg_intpartid;
> +
> +    MpamfPerNrwId *per_nrw_id;
> } Mpamf;
>=20
> typedef struct MPAMMSCState {
> @@ -399,6 +418,13 @@ static void mpam_msc_state_init(MPAMMSCState *s)
>     s->ris =3D 0;
>     s->part_sel =3D 0;
>     s->internal_part_sel =3D false;
> +
> +    for (int i =3D 0; i < s->num_ris; i++) {
> +        Mpamf *mpamf =3D &s->mpamf[i];
> +
> +        memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * =
s->num_int_partid);
> +        memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * =
s->num_partid);
> +    }
> }
>=20
> static void mpam_msc_reset(DeviceState *dev)
> @@ -431,6 +457,10 @@ static void mpam_msc_realize(DeviceState *dev, =
Error **errp)
>         return;
>     }
>     s->mpamf =3D g_new0(Mpamf, s->num_ris);
> +    for (int i =3D 0; i < s->num_ris; i++) {
> +        s->mpamf[i].per_nrw_id =3D g_new0(MpamfPerNrwId, =
s->num_int_partid);
> +        s->mpamf[i].cfg_intpartid =3D g_new0(uint32_t, =
s->num_partid);
> +    }
>=20
>     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, =
"mpam_msc",
>                           MPAM_SIZE);
> --=20
> 2.34.1
>=20
>=20


