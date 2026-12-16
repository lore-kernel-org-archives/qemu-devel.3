Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA5D606A33B
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=Kib0xX8x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrk7-0002rC-UI; Wed, 16 Dec 2026 11:20:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrk4-0002qd-Ec
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:20:36 -0500
Received: from pv-2005a-snip6-11.eps.apple.com ([2a01:b747:3003:202::b]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrk2-0007C2-Hv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:20:36 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPS id
 516B61800235; Wed, 16 Dec 2026 16:20:25 +0000 (UTC)
X-ICL-RepId: 01a27fa7-b0a7-7e0d-8c38-0e691f998d02
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438033; x=1828974033;
 bh=ihUzuasgne/mg8GuwYH6QcZdff1AzExHnJDcjuAjTqI=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=Kib0xX8xYYisfucSYpJLd2uA2y1YyZd4L7EwJxH9/TtEM1nKjrOU+UAgUK1TVBr9R8uNcr010J/HW5VoHH3xPbU61S0b4kH0vX1vwhA3uzRhKIoMF9WM2jr3jYtuIyo6ctMsFVQvBuuxJitsPy/IW8NfUB5Ul8IqkhSyluksIO+yRQ5Ih0deqDOZhpy82cYHemhNjg/awdoXLSKWnMWHndJZYW9rPxf3tm/VXCfVo61PBqsKl8EPS7sPjUal5OADI4Be6a1OnVZJ87iIqh8hJElFArbdJZ6m5+eP6wFF9HquREP8LfKCduuAVWAoDsYmDJ3bWRa09TGyCIrUDor1YA==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-60-percent-2 (Postfix) with ESMTPSA id
 794A81801BBF; Wed, 16 Dec 2026 16:20:21 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 10/31] hw/arm/mpam: Add mpam-msc-cache MSC subtype
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-11-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:20:11 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <938DEA79-9E94-458A-909F-514DAF0EA43C@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-11-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+AmFXPunj2j0
 b4zqcqh/hZWdXmclIf7CY0Al86nr/vu52bOGs8Dz1AkDWcpYq9VTrtpHIaUH7w1o/MCDevNOjuV
 TZ0WfnFC8HzVUzd8EqLPzG7GCWHbGSf1A2vRel6gF3YFwT+Qc+1AupAeA/oTANuCO1b79so4rHk
 /Xu3OVDyaF2h+NR7gUkurDeguKeqQhhW46SbZ+6MMSUXe+jO7LuRIsqF0flWwIoAcepq2pg25yf
 MTy/rxCxxIVcdyBH3OfI4Vw748aD3T1g5SW3OYOF8tF7Xq+O9kMqz0g79DSPq6x6El89c2ywjZ/
 /1tab/dFf7FGJrULW+My78XzHTi4puVpqbnoZ06a+2jax1ERQfwXEquLH5bLps=
X-Proofpoint-GUID: Dy4rwu9Lry-jUDVz-6S7AdMMLvgIpmEI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXy3NiTsI+PpW5
 B9KzwGtKALvxQnxv7uEC6ay8BKCDDSzkubFc/+VmcqaNlaJ415RJVvzRhWPn3EXlecyPYYd1EHo
 HwUp0gY/zqlO4zz7+XX3Oxyze7z120M=
X-Proofpoint-ORIG-GUID: Dy4rwu9Lry-jUDVz-6S7AdMMLvgIpmEI
X-Authority-Info-Out: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b22ba50
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=yT6sIdzOf0r-iBnXWO0s:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=FTNsC72UyitmdYMtgigA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABmdIuuenzMfLJc/2A5E8bn1x5g0zTwzRNXF+DmoEPjT5K+nQpbcwbEpRYwJcrKA
 0moJ8GPs2jqIDxxzjRodfK57nUJzemKE1cbaOWsjveetIm/ybdF+e6oCW31J6r1qkn/X3B
 BGUy7VBjf3R7NXeVx7IGh48JXMOYc+yAWc/JSr6H4xriDaWuMzW8yqZhkaWzheMNkCoMbe
 gS/hkFcDDfFTMFm75XL/mNquUgeJlN3G5ZBxPiE/Bav+yvEElEne1zQfrVnDtta/wsyfPs
 qlHvmqeV8pRy3qefQyZKGE7z4cQUB9Og8ywrIN6RRhB1GkgaOsnZB0cxr/A9V3ItQdayWK
 gMOm0L8kCogSsjs11q1jFKrbVLGqTrif1xI+e7NPsXUainQcdw2HOiGYMDgdpULbw1G9SJ
 bsJxtbNA+vkM39xZedUm2EoTUCzFfduRFMRv8SKXeZsxUE8JQn/QZoJsK0lH2ZU2EPV4YI
 6lLvotbWllnSKzZ/OAzyoCaZck++l7181fkmeIRzgWb41CmDflJIfJ0COZl3LaoYc91KZb
 O1B2EniH9X1S8DJVMoNIcfkoYppyu6rXSbiuk4/GOXdg0gLcbnrdpbJqbukk1xSZ74Jqgs
 2R4NUYBzfU4XdN2IyC/1prwm19Z4xzuMJaQdJ0mPwYIxMJKydGQElX5F6sdTNFiAXFaurE
 9TT6qW1y6N/40pPV6d15Fp1cA2EylL6FIrVIM/vvIxrPx4O8IKVamend8/yAD6vc3X7GD8
 pMp8cYvFs9V9czD6ICS+r0WoL6zfSjZqkxJLVvmmiif2cYzCxZMUmFhSuIvfoQ+HXDyMBT
 phm////aZDzxdJWCP1mVVZnrloaohlvXHIRo/zm9lu5llthpyrFnWKAyItwGXh9ywnkwq8
 +EpHFVyfU99eZ1Y3XUXEpQXf8wIBZs365189Z2v1ZT43BXTfpWzK7mUcXDSw==
Received-SPF: pass client-ip=2a01:b747:3003:202::b;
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
> Add the mpam-msc-cache subtype for cache components.  The
> cache-level/cache-type/cpu properties place the MSC in the cache
> topology; the partitioning feature bits arrive with the patches that
> implement the controls.
>=20
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
> v2:
> - Match the IHI 0099 register names, field names and addresses.
> ---
> hw/arm/mpam.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 45 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 6253d1eda5..b3344862f7 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -251,6 +251,13 @@ typedef struct MPAMMSCMemState {
>     MPAMMSCState parent;
> } MPAMMSCMemState;
>=20
> +typedef struct MPAMMSCCacheState {
> +    MPAMMSCState parent;
> +    uint8_t cache_level;
> +    uint8_t cache_type;
> +    uint16_t cpu;
> +} MPAMMSCCacheState;
> +
> DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, =
TYPE_MPAM_MSC);
>=20
> static bool mpam_has_csu_mon(Mpamf *mf)
> @@ -268,6 +275,9 @@ static bool mpam_has_mbwu_mon(Mpamf *mf)
> DECLARE_INSTANCE_CHECKER(MPAMMSCMemState, MPAM_MSC_MEM_DEVICE,
>                          TYPE_MPAM_MSC_MEM);
>=20
> +DECLARE_INSTANCE_CHECKER(MPAMMSCCacheState, MPAM_MSC_CACHE_DEVICE,
> +                         TYPE_MPAM_MSC_CACHE);
> +
> static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, =
unsigned size)
> {
>     MPAMMSCState *s =3D MPAM_MSC_DEVICE(opaque);
> @@ -450,12 +460,31 @@ static void mpam_msc_mem_realize(DeviceState =
*dev, Error **errp)
>     mpam_msc_state_init(s);
> }
>=20
> +static void mpam_msc_cache_realize(DeviceState *dev, Error **errp)
> +{
> +    MPAMMSCState *s =3D MPAM_MSC_DEVICE(dev);
> +
> +    mpam_msc_realize(dev, errp);
> +    if (*errp) {
> +        return;
> +    }
> +
> +    mpamf_init_common(s, s->num_ris > 1);
> +    mpam_msc_state_init(s);
> +}
> +
> static const Property mpam_msc_props[] =3D {
>     DEFINE_PROP_UINT8("num-ris", MPAMMSCState, num_ris, 1),
>     DEFINE_PROP_UINT32("num-partid", MPAMMSCState, num_partid, 1),
>     DEFINE_PROP_UINT32("num-int-partid", MPAMMSCState, num_int_partid, =
0),
> };
>=20
> +static const Property mpam_msc_cache_props[] =3D {
> +    DEFINE_PROP_UINT8("cache-level", MPAMMSCCacheState, cache_level, =
1),
> +    DEFINE_PROP_UINT8("cache-type", MPAMMSCCacheState, cache_type, =
1),
> +    DEFINE_PROP_UINT16("cpu", MPAMMSCCacheState, cpu, 2),
> +};
> +
> static void mpam_msc_init(ObjectClass *klass, const void *data)
> {
>     DeviceClass *dc =3D DEVICE_CLASS(klass);
> @@ -474,6 +503,14 @@ static void mpam_msc_mem_init(ObjectClass *klass, =
const void *data)
>     dc->realize =3D mpam_msc_mem_realize;
> }
>=20
> +static void mpam_msc_cache_init(ObjectClass *klass, const void *data)
> +{
> +   DeviceClass *dc =3D DEVICE_CLASS(klass);
> +
> +   dc->realize =3D mpam_msc_cache_realize;
> +   device_class_set_props(dc, mpam_msc_cache_props);
> +}
> +
> static const TypeInfo mpam_msc_info =3D {
>     .name =3D TYPE_MPAM_MSC,
>     .parent =3D TYPE_SYS_BUS_DEVICE,
> @@ -488,9 +525,17 @@ static const TypeInfo mpam_msc_mem_info =3D {
>     .class_init =3D mpam_msc_mem_init
> };
>=20
> +static const TypeInfo mpam_msc_cache_info =3D {
> +    .name =3D TYPE_MPAM_MSC_CACHE,
> +    .parent =3D TYPE_MPAM_MSC,
> +    .instance_size =3D sizeof(MPAMMSCCacheState),
> +    .class_init =3D mpam_msc_cache_init
> +};
> +
> static void mpam_register_types(void)
> {
>     type_register_static(&mpam_msc_info);
>     type_register_static(&mpam_msc_mem_info);
> +    type_register_static(&mpam_msc_cache_info);
> }
> type_init(mpam_register_types);
> --=20
> 2.34.1
>=20
>=20


