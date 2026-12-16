Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D58606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=c8UjhMnv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdsBd-00084A-2e; Wed, 16 Dec 2026 11:49:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdsBM-00080V-2l
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:48:49 -0500
Received: from pv-2002d-snip6-11.eps.apple.com ([2a01:b747:3003:201::29]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdsBK-0008N3-7u
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:48:47 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPS id
 DAF79180039C; Wed, 16 Dec 2026 16:48:39 +0000 (UTC)
X-ICL-RepId: 01a27fc1-8958-70df-b5b8-81e5810f526e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797439724; x=1828975724;
 bh=tkg4cSV9CY2yM/Q/fu57LjjDVhdcL7MpgTzr3czd0vE=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=c8UjhMnv/wSOBPEwtFKtJftHirWZdWAtaRBdK/Ob0YtMq76cN9fMN5y93KtxwP37NV6nMwqxWWCOw/6copCcEWDtR+y2Po1m9/+956EbEWPr77EIsCoaMlnvQAUMOV9PAYBydUDmoC5CJpW5cUkIrUWb6l8iHBmaa4n0E2sEA6dadk2Uplipuk1DYjwM/MnCgZ+4/9T/6RxENogFw63UTjDNZDdAvswImnGngjKztWd5qRqua9bme4nDkUxVS4PHEvVLE4GFU3/27yYl/8y+FbZaddJeJ9Jc2GI9UH4o5SoBvtLhoPVwS7hRyDnsQAb6n7A9/FcluBopniH0cWNAXQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPSA id
 5A62618003B8; Wed, 16 Dec 2026 16:48:36 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 17/31] hw/arm/mpam: Add error MSI register storage
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-18-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:48:25 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <798E4C13-8047-457B-B84B-A51AA6223606@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-18-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-ORIG-GUID: hZVJZ3LvOZvLAVX5qPjCJto-UlvYI8BP
X-Authority-Info-Out: v=2.4 cv=I7Hw19gg c=1 sm=1 tr=0 ts=6b22c0ea
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=fTT_BlTF5xfLCWSJyvcG:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=5ga_awh7JWANSvLbjOcA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX7yoXgwIfhrRK
 S0ylh7Issen0lhkp6NNgjFZ9qQwfAK/fRy14mVK5tVVeZqwOjX1345dMXWJ2MrF6fi+m9yiItd9
 jnKrG3zZE3EMkJ0RwZ6r+R41Io/3mcs=
X-Proofpoint-GUID: hZVJZ3LvOZvLAVX5qPjCJto-UlvYI8BP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX6njjwnl1KFCB
 OscUeBHVtBPnL11mFL//75a9teOhkqmk65f30++xY4tmd2LpwcqwQAH7FDu+FOuBJ0iecCmiF8L
 mwZ++0E59mdqPaIDLx8cG5JdAtAbrRZffipYYwsFGcHs4SITqdG6mAIHpG1tGxzzIYyjjJwynUu
 2ybL58wDYLM0Me6i5GfnrEZ9felnXf7k8UVr8WGuJ0/KyMm6wTj6RmaKjoSBAOk9L8BPNXzZFXr
 mKAcGsNSwP2cqENA6/cvBT9OtLqj6wdaRtKmPzN3hhlM1ZWYzzdHuq0HvBJs9DrrS7N+p4LjTJp
 eExwaA3W2X5T5FyLecPQLEZ0cKAuau+wJAi5habZeOU1VmCLvDL2Kk4bjylK60=
X-JNJ: AAAAAAABmJjhQKPIuKrrmsYMF+tTCCrD6J61k4hICMYvbqHmiqgOZMfqc4zYMTNtflf6Yq
 Ma4+joPofE6VwGHbyMM2gCxszhoep1N4cTIX5sLtHlT2rioOncQtyzlYs/1mPFh0NcR/GD
 uzj19TLQaJq6sh5t256JzLDkXfH7QBRI+KZYDSuj9JhO7zG5pEGOLsOkrQyh2cQ9kBBdyd
 hkkk59IVrhSgSvM3D2QvoY/uKqZV2s84oXDuJ6vV5lQ7TrChea6boaI8sO2i1HNkE9G8+p
 v9JlnMEvaV67vGBCUJyGMph/ZD9/PFx3ZWA4IKIlWQWyumTH6DubAVtlqQsfFPJzhGoAzw
 UL/ub61ssJviTEYJY3DrDqPA2vdR5Hc5GFOQBr4bxhULFJc1zRISuBgw3dxRexgh7ftyzV
 9B96EjfS1+8vPTP0Xeh380jFOQdESj6edJhaGQ33qlcLrFrz+dM1P3zoGH5BSo3Te3p5xW
 MakrOM4agF2todwbBx7SrbSIjDptIS/e9tA/SNBVXmTa8zL/lc7MW9zumhFlF/CPOc77mB
 bgPQFr5BSW7p0GF9oNXl8RNuBnUtmDX464AbOPansLfhEpX7u3GN/VZPOKNp1M3bGuTJWT
 q0y8OqL6586kmqmSCcKiGJEwCVo6ZSdRIS7VAGOUC4wmdw7Syb/hGfWA08qcdNIpz41jpk
 8Jjbi027WfBA3UcNWMxRBseqp6twTNZhuKhROQaG++5tdbZFSiCOSAIxEZwG0Z8IpW47Zf
 4X4oeioRS/Mf1eVN/BnG1y2JRVZNsOrg2g7ipfrATceJKPYdq6ygDRFTtRwav74i7oxgkm
 0ylp2KdoRc7Pee092DrTb3uVY3VOeuLF5G3s2ObhByNSR9uRJoIlVem/uRg/l4JgpFEtne
 eh+H8Td4TDUY7B2GVgWI72zrQcLvlUqgjV+q6VkNIU
Received-SPF: pass client-ip=2a01:b747:3003:201::29;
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 16. Dec 2026, at 08:29, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
>=20
> Add read handling for the error MSI configuration block as plain
> per-RIS storage.  Error recording semantics, the ECR/ESR registers
> and the interrupt outputs arrive with the error reporting patches.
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
> hw/arm/mpam.c | 28 ++++++++++++++++++++++++++++
> 1 file changed, 28 insertions(+)
>=20
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 4e62aa3e02..2b338e5f35 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> @@ -408,6 +408,34 @@ static uint64_t mpam_msc_read_reg(void *opaque, =
hwaddr offset, unsigned size)
>             return 0;
>         }
>         return mpamf->mbwumon_idr;
> +    case A_MPAMF_ERR_MSI_MPAM:
> +    case A_MPAMF_ERR_MSI_ADDR_L:
> +    case A_MPAMF_ERR_MSI_ADDR_H:
> +    case A_MPAMF_ERR_MSI_DATA:
> +    case A_MPAMF_ERR_MSI_ATTR:
> +        /*
> +         * HAS_ERR_MSI is never advertised in this model (the error
> +         * interrupt is a wired SPI): the MSI registers are reserved
> +         * locations and RAZ/WI.
> +         */
> +        if (!FIELD_EX64(mpamf->idr, MPAMF_IDR, HAS_ERR_MSI)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "MPAM: Unexpected read of error MSI =
registers\n");
> +            return 0;
> +        }
> +        switch (offset) {
> +        case A_MPAMF_ERR_MSI_MPAM:
> +            return mpamf->err_msi_mpam;
> +        case A_MPAMF_ERR_MSI_ADDR_L:
> +            return mpamf->err_msi_addr_l;
> +        case A_MPAMF_ERR_MSI_ADDR_H:
> +            return mpamf->err_msi_addr_h;
> +        case A_MPAMF_ERR_MSI_DATA:
> +            return mpamf->err_msi_data;
> +        case A_MPAMF_ERR_MSI_ATTR:
> +            return mpamf->err_msi_attr;
> +        }
> +        g_assert_not_reached();
>     case A_MPAMCFG_PART_SEL:
>         return mpamf->cfg_part_sel;
>     case A_MPAMCFG_CMAX:
> --=20
> 2.34.1
>=20
>=20


