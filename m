Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BA9606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=E4ra/S6e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrjt-0002c9-1F; Wed, 16 Dec 2026 11:20:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrjp-0002Zg-Rm
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:20:22 -0500
Received: from pv-2005l-snip6-2.eps.apple.com ([2a01:b747:3003:202::70]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrjm-0003ct-Ks
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:20:21 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPS id
 15550180014C; Wed, 16 Dec 2026 16:20:11 +0000 (UTC)
X-ICL-RepId: 01a27fa7-79c2-7229-ae7b-971b153b414b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438015; x=1828974015;
 bh=7EyReUtFkBA2/a2kyQQlIG4tfRicErVKdGsSUSSuA40=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=E4ra/S6e/kGRFnO0F8Lk5VMKf5e5mdz0l58f0h/I19GWmIfmt6RNQ2OZSD289Y+VM+zmyZ6vT9EEC124cncIwqWQ1/vl/7+27pz7d7zouZGpZVV73KbaICEpmw3KHQfl+pQG5XZD+QWrQXZ+JJw3uNrngu9B/fSrhdKV+R3Xl9z+qrnvXM8NTTnCj1uxJwK0wHYYgWytKV81jR+nQ+cvp3FlBDZmA10WVZmUcCdQHbVn20XmIKV5PlFGsmCpst5CkMXrEdd28+RoQH91ONXxiAzc/ny781x3mQaTMrf+JNDOJF+dTaMLFJ70Hxiauxw01ShYbMzTLzI/5XPKtzZWSw==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPSA id
 62FF418014FE; Wed, 16 Dec 2026 16:20:08 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 08/31] hw/arm/mpam: Add MPAM MSC base device
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-9-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:19:56 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <511F12A3-7C15-4BA8-A346-BA2519E3560B@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-9-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX9KajJDa7IqM7
 q6I7xNExI/tbrJliRpVTOx5/W+eKLcTnXN3t6VvdSwzhDNCpbU5vF2JjARrjhCBJHfOvZWuZWYt
 f9cZjWqis68CfjVqsR59t6ZNTz73ygiET4Ynq9ix3yRJw6LVvZQpIa6wI9P3o4mPwET6uAgVnmU
 vR4x5hCth1wnAfcl2u6Lg65It8jV/p6RI+vT8keENfJckgC8EQHipnjQruSkMY851grJzZsqpT1
 iTmEtEjm3uBXwaKxmo+H6S9qC8KUKkN6BLTMH4itswZbj46X8t8a9j1sOOzrGVc0wBf385pEUh3
 dhws+Q/+sWGos60mbh91yrQleStxPeHS9NMb2RxeXF96D3eVyme+9JUe0zvaQI=
X-Proofpoint-GUID: kdatMOLIQ0LTJIhxY_6agnlZQsXpP-kw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXw8Vt056zrmni
 B/fbxy+TY5UVcDizYjBF/xEidCzr3+JwTsbChLObGicp3ORtQa26Ylkvq6tYEeUx+pxfg4uDXFz
 HNPSNJ+Ij0EWkkv97dC6HB1fAVhPuVA=
X-Proofpoint-ORIG-GUID: kdatMOLIQ0LTJIhxY_6agnlZQsXpP-kw
X-Authority-Info-Out: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b22ba3e
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=yT6sIdzOf0r-iBnXWO0s:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=wi40P3BOLQQxBRhOA7QA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAAB6p8WzeEOe7hTb3MFgz8ZPL5oHLKmvquQzQzrcPPeZb+m9gZl/Xln9Fl/4Z41M7
 bHMewsiDk02kRdWTq6ef/iR2ccv/GYZLHZmY1ysi/OQsL7yd8m0ZjAeAA4UiypyQ5VZXjP
 6x0GZ0S23GbOJlqEGLH66U60kOlMN8u6EZ84nc30q+jtsilALtN9T09iFutYOrvLdEmnN+
 EQE3+W2ZV/J0ZP033vhOaxWgMH1ZOhTem57V980jDxRIOprF3iSoGsIYpm3v+0jteCLTOG
 z+eL+fl6pjfTD7DAIPq8QPHYSVf7n0RTHf8DxjMqv7dlxyNP7MsddFmzoxU4NdVjGYQUvA
 TGeVgea8GHwrDaHaiVUOJIhG/1xRz0d/EU49q+binyJuj12RLbc6GZWfnJ3ytiMQIR4dD8
 iT05heC4/87PdfvfGDreidAXyL6NKoCdCgD0E0j7aD1vfGvIs1Tnx4+2hODyITxrDh/TxJ
 Wc3yB4P44pEUBoHoXOjmr0eDEAG9NQggirBrrE0IBgGUyMPDP2Qj2BQa5MWL38XblGfUoL
 fZ0FRYy4NR5Wdb2V0pegdyQdhsx46DaewKgDzl1mnRyoGw7/Ue4jxw/R9kTNWxMzgzLBOH
 1Xt1b6T4aRvBoAJ0N1LKKgULzbEDnW60iN+o441QCnuex0YgYIAoJ4mlEvxujh/wgG1itU
 5MtgSHdF2ir5khB72ak8XJFcJkR59zJtn0GpZx7IBkXpzFs0+Hc7xe67ULFmm3nUTh6TM9
 o0GRa9P5GliHROcxW2z4XgUmAguLYNhhjtf0EKGubnaF0jL1NDk/vQQ8+7VkBKalqNQjG4
 ad3McXo4JP4TIJT/Aa7SJdBGm98Ib7rXRj2g4vXKMf7eVM3RG+wIpVYChHZ+oo3lYSQBKW
 /Sa/9DSfMvxe3Zwfz/dsQ3IfBWs6axlQW7v8lNJOO8PNtJZmBewSnIwCV6tyxoc0/8UEag
 tktqilde0kfIczhaqOTizxSPChqybc2JP+CluS6h7erKiIAyXrpP4al6z/k8r1sjpWmxHO
 6hXwvQDaoWFCv94gCuQq8nk7viPH85/+AtISxiPuKJ1Ex6o7qVqmfYXAVtnEmtZYpinGaq
 JuhiBkFwz8nwj1Z+MlkBBPe0gPqTQ4aexqb7U6oqDtzgDpvnjwqtYZ9APrDvNthPFGPHIQ
 49MJLZgw/wrr8Zt5FsMHsOe+kDZHtnaTI/urQczu/eMjbudEIVtBH3MRUBiLz5SDabT9ip
 2FgjfyBkqbwLgoIVRIDB9fx69EO1helrKNta4OcS3uTlH4elxPWgdOmRQnzmunbugW53na
 WfWYE0JJ/OPtiBj4ZDHiDticKO8nsPSjk1sqrDVfKsTm/XrKHGj8nV88rGLMfbQ9eACfEZ
 nXRJHScZJ3mm/Yv+4z8Omac5ccLKa1Ho7uIDm0URWrDG3gfj8c29OBxXbbO345alRj2tPo
 u/1w/XstWF8XIUWi0BAc5z4EBbVrsEhvfYhGe6GkUhUyf1oWSJDsI03cMZnPHNTEHqH4NB
 eBchXoX5fI06Ua5lxLXmyVsPl9S5w6DONN5pfo4o2EQ/O+uZZ0OG6miviKzPXbrS4KLoMM
 lw3l8=
Received-SPF: pass client-ip=2a01:b747:3003:202::70;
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



> On 16. Dec 2026, at 08:28, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Add the mpam-msc sysbus device: the per-RIS register bank, the
> selector state and the device properties the board sets (num-ris,
> num-partid, num-int-partid), the MMIO region and the handlers for the
> identification registers.
>=20
> The MMIO interface is 32-bit only, as IHI 0099 9.1 only requires
> 32-bit MMR accesses to be single-copy atomic; the 64-bit MPAMF_IDR is
> read as two 32-bit halves, with its EXT high half at 0x4.
>=20
> The base type registers no features; the mpam-msc-mem and
> mpam-msc-cache subtypes assemble their feature IDR fields.  The
> power-on state is shared between realize and reset.
>=20
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
> hw/arm/mpam.c | 203 ++++++++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 203 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index fcf492cd8d..06c23de6b1 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -212,3 +212,206 @@ REG32(MPAMCFG_MBW_PBM0, 0x2000)
> #define MPAM_CACHE_PART 32
> /* Implementer 0 is reserved for software; product ID 'Q'. */
> #define MPAM_IIDR_IMPLEMENTER 0
> +
> +typedef struct Mpamf {
> +    uint64_t idr;
> +    uint32_t iidr;
> +    uint32_t aidr;
> +    uint32_t cpor_idr;
> +    uint32_t ccap_idr;
> +    uint32_t mbw_idr;
> +    uint32_t pri_idr;
> +    uint32_t partid_nrw_idr;
> +    uint32_t msmon_idr;
> +    uint32_t csumon_idr;
> +    uint32_t mbwumon_idr;
> +    uint32_t err_msi_mpam;
> +    uint32_t err_msi_addr_l;
> +    uint32_t err_msi_addr_h;
> +    uint32_t err_msi_data;
> +    uint32_t err_msi_attr;
> +    uint32_t cfg_part_sel;
> +} Mpamf;
> +
> +typedef struct MPAMMSCState {
> +    SysBusDevice parent_obj;
> +
> +    Mpamf *mpamf;
> +
> +    uint8_t ris;
> +    uint16_t part_sel; /* Technically per ris, but in same reg */
> +    bool internal_part_sel;
> +    struct MemoryRegion mr;
> +    uint32_t num_partid;
> +    uint32_t num_int_partid;
> +    uint8_t num_ris;
> +} MPAMMSCState;
> +
> +DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, =
TYPE_MPAM_MSC);
> +
> +static bool mpam_has_csu_mon(Mpamf *mf)
> +{
> +    return FIELD_EX32(mf->idr, MPAMF_IDR, HAS_MSMON) &&
> +           FIELD_EX32(mf->msmon_idr, MPAMF_MSMON_IDR, MSMON_CSU);
> +}
> +
> +static bool mpam_has_mbwu_mon(Mpamf *mf)
> +{
> +    return FIELD_EX32(mf->idr, MPAMF_IDR, HAS_MSMON) &&
> +           FIELD_EX32(mf->msmon_idr, MPAMF_MSMON_IDR, MSMON_MBWU);
> +}
> +
> +static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, =
unsigned size)
> +{
> +    MPAMMSCState *s =3D MPAM_MSC_DEVICE(opaque);
> +    Mpamf *mpamf =3D &s->mpamf[s->ris];
> +
> +    switch (offset) {
> +    case A_MPAMF_IDR:
> +        return mpamf->idr;
> +    case A_MPAMF_IDR + 0x04:
> +        /* 64-bit MPAMF_IDR (EXT =3D=3D 1 in this model): the high =
half. */
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, EXT)) {
> +            return 0;
> +        }
> +        return extract64(mpamf->idr, 32, 32);
> +    case A_MPAMF_IIDR:
> +        return mpamf->iidr;
> +    case A_MPAMF_AIDR:
> +        return mpamf->aidr;
> +    case A_MPAMF_PARTID_NRW_IDR: {
> +        return mpamf->partid_nrw_idr;
> +    }
> +    case A_MPAMF_MSMON_IDR:
> +        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MSMON)) {
> +            return 0;
> +        }
> +        return mpamf->msmon_idr;
> +    case A_MPAMF_CSUMON_IDR:
> +        if (!mpam_has_csu_mon(mpamf)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of CSUMON_IDR with no CSU =
monitor\n");
> +            return 0;
> +        }
> +        return mpamf->csumon_idr;
> +    case A_MPAMF_MBWUMON_IDR:
> +        if (!mpam_has_mbwu_mon(mpamf)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                "MPAM: Unexpected read of MBWUMON_IDR with no MBWU =
monitor\n");
> +            return 0;
> +        }
> +        return mpamf->mbwumon_idr;
> +    default:
> +        qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", =
offset);
> +        return 0x0;
> +    }
> +}
> +
> +static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t =
value,
> +                               unsigned size)
> +{
> +    switch (offset) {
> +    default:
> +        qemu_log_mask(LOG_UNIMP,
> +                      "MPAM: Write to unexpected register Addr %lx =
Value=3D%lx\n",
> +                      offset, value);
> +    }
> +}
> +
> +/*
> + * IHI 0099 B.d 9.1 only requires 32-bit MMR accesses to be =
single-copy
> + * atomic.  The interface is therefore 32-bit only: the 64-bit =
MPAMF_IDR
> + * is read as two halves, with the high half at offset 0x4 present =
when
> + * MPAMF_IDR.EXT is set.
> + */
> +static const MemoryRegionOps mpam_msc_ops =3D {
> +    .read =3D mpam_msc_read_reg,
> +    .write =3D mpam_msc_write_reg,
> +    .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .valid =3D {
> +        .min_access_size =3D 4,
> +        .max_access_size =3D 4,
> +        .unaligned =3D false,
> +    },
> +    .impl =3D {
> +        .min_access_size =3D 4,
> +        .max_access_size =3D 4,
> +    },
> +};
> +
> +/*
> + * Power-on state of the MSC, shared between realize and reset.
> + */
> +static void mpam_msc_state_init(MPAMMSCState *s)
> +{
> +    s->ris =3D 0;
> +    s->part_sel =3D 0;
> +    s->internal_part_sel =3D false;
> +}
> +
> +static void mpam_msc_reset(DeviceState *dev)
> +{
> +    MPAMMSCState *s =3D MPAM_MSC_DEVICE(dev);
> +
> +    mpam_msc_state_init(s);
> +}
> +
> +static void mpam_msc_realize(DeviceState *dev, Error **errp)
> +{
> +    MPAMMSCState *s =3D MPAM_MSC_DEVICE(dev);
> +
> +    /* IHI 0099: MPAMCFG_PART_SEL.RIS is 4 bits, so at most 16 RIS. =
*/
> +    if (s->num_ris < 1 || s->num_ris > MPAM_MSC_MAX_NUM_RIS) {
> +        error_setg(errp, "num-ris must be in the range 1..%d",
> +                   MPAM_MSC_MAX_NUM_RIS);
> +        return;
> +    }
> +    /* PARTID_MAX is a 16-bit field. */
> +    if (s->num_partid < 1 || s->num_partid > 65536) {
> +        error_setg(errp, "num-partid must be in the range 1..65536");
> +        return;
> +    }
> +    if (s->num_int_partid =3D=3D 0) {
> +        s->num_int_partid =3D s->num_partid;
> +    }
> +    if (s->num_int_partid > 65536) {
> +        error_setg(errp, "num-int-partid must be <=3D 65536");
> +        return;
> +    }
> +    s->mpamf =3D g_new0(Mpamf, s->num_ris);
> +    mpam_msc_state_init(s);
> +
> +    memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, =
"mpam_msc",
> +                          MPAM_SIZE);
> +    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mr);
> +}
> +
> +static const Property mpam_msc_props[] =3D {
> +    DEFINE_PROP_UINT8("num-ris", MPAMMSCState, num_ris, 1),
> +    DEFINE_PROP_UINT32("num-partid", MPAMMSCState, num_partid, 1),
> +    DEFINE_PROP_UINT32("num-int-partid", MPAMMSCState, =
num_int_partid, 0),
> +};
> +
> +static void mpam_msc_init(ObjectClass *klass, const void *data)
> +{
> +    DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +    device_class_set_props(dc, mpam_msc_props);
> +    dc->realize =3D mpam_msc_realize;
> +    /* Board-internal sysbus devices; not creatable from the command =
line. */
> +    dc->user_creatable =3D false;
> +    device_class_set_legacy_reset(dc, mpam_msc_reset);
> +}
> +
> +static const TypeInfo mpam_msc_info =3D {
> +    .name =3D TYPE_MPAM_MSC,
> +    .parent =3D TYPE_SYS_BUS_DEVICE,
> +    .instance_size =3D sizeof(MPAMMSCState),
> +    .class_init =3D mpam_msc_init
> +};
> +
> +static void mpam_register_types(void)
> +{
> +    type_register_static(&mpam_msc_info);
> +}
> +type_init(mpam_register_types);
> --=20
> 2.34.1
>=20
>=20


