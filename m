Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39826606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=yDIx06xc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrsu-0000I1-Eh; Wed, 16 Dec 2026 11:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrsq-0000HY-KR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:29:40 -0500
Received: from mr-2005i-snip6-2.eps.apple.com ([2a01:b747:3000:206::5c]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrsn-0005F2-Kt
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:29:39 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPS id
 537BF18034D6; Wed, 16 Dec 2026 16:29:33 +0000 (UTC)
X-ICL-RepId: 01a27fb0-0ad0-7840-b639-b2b2338efc06
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438576; x=1828974576;
 bh=pBAzvqmKvnOAplSf7CVD2MfBYjf4WUYQCOiDWPZY0ck=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=yDIx06xcPiS9uEP0cqQ3VaxjkB3W6pq43RVKIpUhfIuXhlCz+8pEsDBKqjiFHfKJJx0Cs4ZvGQ4ongVJNPDUog+6hRWoyRFXum5yj9Bgt9NNdvEwtjKFqXT/cA5f97Am5BN6H1hoaBWaN8dvhpGGYQlmKV6jz77dwfqWm+9vTYR3OJC9K36j+nWO2XYut+0vlF0ewQmUoV8CfLofE3bWoHP/nUAbV3sDdFTK6I6YOy/EBbtnd7wKu9Zgpdxt19AnnmIwuDjrUyzHhfFNq2YJ2/mxF+tBqIuP4kePw5dhQ1DhcfSSx1evhkrYRTbhtWpU9XmiGmZW2JrlwZCI3Wdihg==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-11 (Postfix) with ESMTPSA id
 4EE1C1802BC6; Wed, 16 Dec 2026 16:29:30 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 11/31] hw/arm/mpam: Handle MPAMCFG_PART_SEL selection
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-12-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:29:20 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <C7D14C14-C408-4F71-93D5-EBB0FDAAF29C@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-12-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX1Z85zWDsouAB
 3Ff+/sELtcyacQiP3KN34tIlKx3TSsVzyF9MCEJpb/cmSf8vLpdPV7PxTr6SSYjvOuGMvHfkiNM
 dW5t+1dVUOimCDtDCEpia8IwgJ6H5OHhnnMQTqeL7/0R0FIBStF7TLnxQPPOBAWdg6w8IpTOSMs
 o5flg65XjHdwR97vPEtp9uINiB4YYFltFu3ww+fUmCdysPCCHFAQRdAcX9MnWsQcNyHCwZDA/qe
 UnI/N8Qdj4WcuSmqqjsHIwhSv7RMaIt1IK6lck6U4SZHVBerADwFS0RKEB/pCFI5hycxL6kBswB
 uFT6yqL8rYFELNhsy0RvS+EEF2suuDukoYQGvY4ojQawcVFISj/bTJsCk26DRc=
X-Proofpoint-GUID: _MIpav6dT8w4ReaMUAr_70Ub2KyyqO2R
X-Proofpoint-ORIG-GUID: _MIpav6dT8w4ReaMUAr_70Ub2KyyqO2R
X-Authority-Info-Out: v=2.4 cv=EpFHPicA c=1 sm=1 tr=0 ts=6b22bc6e
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=EYaFdmsEC1CjpenOt5ir:22 a=5dLkQmbtQYkJk1E8iZFh:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FTNsC72UyitmdYMtgigA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX1INblz3DrjZg
 nmOon9QadCvLLQqeIrWu+1ggenGffQPJ/7cIVHyGExpTLKHncwRyXXxr25/8uv+rg0RBsvZ0g3O
 sk11fwo12K0KpCQSUJcClVO3/NieImw=
X-JNJ: AAAAAAAB99BQx9SOKPBzQ1+1VTVGFxrPFqPReOLVHeZYuLHAjn9jaeoaB4+RE5ylfXlliX
 g9cCmLQAv7Di2/951732Lo1S73kNyMo5XSDHm+MUsyDnDgTMfGCuKmz89Ti/5ImXWtMPmq
 Dx5IGud8nWUXnN0Ev5yTlAsBU5tWspIGIUizZNCEQorg1IvCLcsXSozS6/hUtk+IZAD0o0
 elPbxn1Gn89jz6HoA5sxnMqx0A7/HNZVIMBdYYwVcCM2FuENNIN3T7yYM49n+VXlrPCHqg
 qV8Ggf/sxol99dQEgV0gyL7QEedSnvKXfFxb2wkm5jra//D/itXDgQTY78EfkSxigg6yQ1
 Yk5zVZ82Z2sbQnNf43Hx+EtP6I0PP3fdpHnvAuZy9LLJwdJSGYVYXjw1AcKdXXV6l60gQS
 0uJePQcwbwEQ/7T4ynEIcrYft1MgPCRABffyXRK2BKnjwNN0WxWhCq+S/Vln7ZLYSvStMl
 mnCFR+Uhcvf/C0PU5Re7vzpXfS249MCDL+SGlUswa1+UT5reIx6YojWBgjp6phAVxW+BdP
 O8wXAc5VlYV67to9hQV7AD+bHu25V32VyJ4zQ0p0yoDLeFhft0Upw4Zl+7QLtECyGRtyTd
 rt0G9q2fhVw1Sz8i57hudo23ueRZohhLoI3gA3qD6o7AzNGIehuAdZC5S04/gLvDCKcAPr
 E7CDIofnkxUSC6jpsVRYPbKKeMfnA4oxLBp6SLD5sLJwMDMWuTlsygk2lzosqg8P9hMZqj
 rKWnmqFvT+f6kLXfymZ+aQitQXBj9DIIBDxNNIU89x6HjSJ8JIEfCChdmockqeCkYLB3bk
 l3iI14MR4yjaZcISKHgy6jQYaJJzmtZWJbUGaPbNCnKX5dQLp/VJ+Lb0+npsx3FwDC/pP4
 wnu+KPQEVfkYcTVRDHTKaHEEPMaoFNC7e+K2HjqHWLRcwLgWX5
Received-SPF: pass client-ip=2a01:b747:3000:206::5c;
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Handle MPAMCFG_PART_SEL.  The selector chooses the PARTID and the RIS
> that every configuration register acts on, and it is per-RIS: each RIS
> keeps its own selector value and reads it back.
>=20
> A RIS the MSC does not implement is reported as
> Undefined_RIS_PART_SEL (IHI 0099 Table 7-1), which also covers a
> nonzero RIS on an MSC without RIS support.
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
> hw/arm/mpam.c | 35 +++++++++++++++++++++++++++++++++++
> 1 file changed, 35 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index b3344862f7..81a454f5d3 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -318,6 +318,8 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>             return 0;
>         }
>         return mpamf->mbwumon_idr;
> +    case A_MPAMCFG_PART_SEL:
> +        return mpamf->cfg_part_sel;
>     default:
>         qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", =
offset);
>         return 0x0;
> @@ -327,7 +329,40 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
> static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t =
value,
>                                unsigned size)
> {
> +    MPAMMSCState *s =3D MPAM_MSC_DEVICE(opaque);
> +    Mpamf *mpamf =3D &s->mpamf[s->ris];
> +
>     switch (offset) {
> +    case A_MPAMCFG_PART_SEL: {
> +        uint32_t ris;
> +
> +        if (value & ~MPAMCFG_PART_SEL_WRITE_MASK) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected write to CFG_PART_SEL =
Mask=3D%x Value=3D%lx\n",
> +                          MPAMCFG_PART_SEL_WRITE_MASK, value);
> +        }
> +        /*
> +         * RIS is RES0 unless both the extended IDR and resource
> +         * instance selection are implemented.
> +         */
> +        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, EXT) ||
> +            !FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_RIS)) {
> +            value &=3D ~R_MPAMCFG_PART_SEL_RIS_MASK;
> +        }
> +        ris =3D FIELD_EX32(value, MPAMCFG_PART_SEL, RIS);
> +        if (ris >=3D s->num_ris) {
> +            qemu_log_mask(LOG_GUEST_ERROR,
> +                          "MPAM: RIS %d out of range (num-ris %d)\n",
> +                          ris, s->num_ris);
> +            return;
> +        }
> +        s->ris =3D ris;
> +        s->part_sel =3D FIELD_EX32(value, MPAMCFG_PART_SEL, =
PARTID_SEL);
> +        s->internal_part_sel =3D FIELD_EX32(value, MPAMCFG_PART_SEL, =
INTERNAL);
> +        mpamf =3D &s->mpamf[s->ris];
> +        mpamf->cfg_part_sel =3D value & MPAMCFG_PART_SEL_WRITE_MASK;
> +        return;
> +    }
>     default:
>         qemu_log_mask(LOG_UNIMP,
>                       "MPAM: Write to unexpected register Addr %lx =
Value=3D%lx\n",
> --=20
> 2.34.1
>=20
>=20


