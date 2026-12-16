Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CC1606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=fLJDiA/l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrxL-0004JM-O9; Wed, 16 Dec 2026 11:34:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrxC-0004Ek-SV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:34:11 -0500
Received: from mr-2005d-snip6-11.eps.apple.com ([2a01:b747:3000:206::29]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrxB-0007OG-81
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:34:10 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-4 (Postfix) with ESMTPS id
 0B9B21800170; Wed, 16 Dec 2026 16:34:03 +0000 (UTC)
X-ICL-RepId: 01a27fb4-2c48-7271-ab7b-24cec98f639a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438845; x=1828974845;
 bh=QukishQqB/uIphqD1aux5cR3mqi4KObw3beEl1KZPrI=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=fLJDiA/lcPUQoTrrFqTFkxMHqfWuzj9ocNo2HJfSTfgiop6AJvsSXl8PG6ocw71KuSQkJ94Y+LfhkN3MJi+kYISbQcaUUaTt6q2py2iyf8Rg8vonc9aNIzV1YUeloSnUtI7VD77mRVxjSZSVQhgadITOz89Hhhs1wETsXG+CheSyvQDlb70ZATD8vFj/msysrPCUPDbSbE205tBWO5HT2vBnzp7V8L9aCJtNgSi0iIsg/qy3b7dpJh1Eq2tfRLeeym4vQoZteKp6UgkXl/vIYr7liapcp1E6wA2OKrzrramY9VITEAUCXsuVCC9nAg5Im+iuzGOyy3+KrepTBqCSkQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-4 (Postfix) with ESMTPSA id
 0328C18009A5; Wed, 16 Dec 2026 16:34:00 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 23/31] tests/data/acpi: Add MPAM expected tables
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-24-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:33:50 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5F33BBC6-FFCD-480B-A4F2-998464A16DA8@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-24-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX74kyFIuCygJu
 Vpvm8z+/RCrRkcKeOFuHwlxUX7E64hP1PjEzG5yRCWvwE4PfEv9ru3ugXPGIk2jlMHC83gSra/0
 +ya/L/VqJ36CMFivY7owru8ePOtrlMlGuUfLnWt1Q2vL1DHbDz/RBWBjcngIZQCo0O/y46mu2D2
 s+4ONFThIm9tozvNfPBADC9hIc9xWaaq4oLbzmPMJyffDVHstjKtZw24F2g5MIoL41nXqiXxB5X
 nrZCkEouhFDqch/Q7uFZ60MQNL1BY7JDl+le9C/hQRQZ7sSIfkAWSP3fqOL5URmZBwlZkM9vsrm
 NMlYq7mKv1OFTs8F6MKXNbBGF9RayDdwVCJP6a6ugB3xF/uGd/PZ4sdFZRqvWs=
X-Proofpoint-GUID: QTwSi_NnH3oYmoXyL6hTSyncU0X1ozSm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX6t7CuSBHCJYO
 fsxQWW87YxfTOvHD1KWkfLTFJThse47ivd5zU4RJU3nwfrmMq25f++lsm/4mOSgStQSdqMBveTc
 FpJozpAfNpb/cMfiwAGLz2Bx7fr/hWE=
X-Authority-Info-Out: v=2.4 cv=F6nC5ahN c=1 sm=1 tr=0 ts=6b22bd7d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22 a=EmTZQha9bAnfYDchpHGQ:22
 a=i0EeH86SAAAA:8 a=KKAkSRfTAAAA:8 a=Jf_2-opYrB793qJhk0oA:9 a=CjuIK1q_8ugA:10
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: QTwSi_NnH3oYmoXyL6hTSyncU0X1ozSm
X-JNJ: AAAAAAABUhkjmn+sEIboTZnzUslghxbJ/4HTAz8QVlrh6k2BrCWidyzu5MFoExl62+gqCL
 vxCck3YtNmUNcwBhEKKHLK5iyZ+G3BTYQKECD5iwt5vDMTXMIzn+/7JqSRsTa2Xk5mCuuP
 7yYEOE4xtgUZLyTj4hyWtp9rZ62/R5PwCeMEcpGIBUUmtXLxD+HEIEXDSZHxB5HTNavBU3
 J2PGgMXXlUXXVDoi6d3icDmadyaoqmJXrC9Nb3VdMTeqNBxCUM8Lz12TzLkyaG62uUeUH4
 FP6IGHMZGC4We2hsiUi+uyIyFXeGSKIxFEEC0TfxFMMswWWsdpXxTkhm5qmezeb6PiC/i2
 YSH7y0q/RwbwnYtiY7K9K34segGwnSpGqJwnH7ch5MENp0S323y4E59MzXJ1dg6nhHITkd
 9+Cccy1n0pLwFjMIiw9uArRMZIngHpbRyCvGdZBPHnzQtzGgNgcdrPK+ApE0pq5n/eNe6z
 yWV8OnzT6EBe7eCzeWd2xYXItsNTGuvqmS6++mqAb13k/0gbuPV5Eqg5LXXr2atT72rtj5
 pTH1cIfIvk4x6h8c3lAKuWzxy3JHhdmIaz6rjdK8Gyn5YEo1QC4siNuvLGtKvhYIrcD4Fg
 lil1+djs2dJAWSMsm8WQl/e0WYcnXyq6qe4e61NZ02I1hzY2C3LTV+rCk6y8IuybEdp9Zj
 aEAYJNfjnZHkQeRoIpvfrxK/XuZY/3x97zCMunx5uMu8/7+4nVb4ZqZRkhJLZER42U8It0
 XQoDC13QSm3Dy29KLJ3IHg2vgnpu4dISz6gO1ABauyWuo1XGPZULcCAj4izL0/BkO3Q+QQ
 HgxkeHEe6czaVU0/CiIRDTXX9cCNaZSubtv7mW8fhAsIRtb0cMlYwXwBmBiKSGTm5eFcAG
 a3baLmyfZHYPlhKFfZrS6uzE72JU9yn2bAu1WRNoFGq5Gj/RTE
Received-SPF: pass client-ip=2a01:b747:3000:206::29;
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

=20

> On 16. Dec 2026, at 08:29, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> Add the expected MPAM and PPTT tables for the aarch64 virt machine
> with MPAM enabled.  The MPAM table covers the memory-side MSC and the
> L2/L3 cache MSCs using the default MPAM cache topology.
>=20
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> v3:
> - Regenerate with the new Cache ID encoding: the first CPU of the
>  topology container in the high bits, cache level and an
>  instruction-cache flag in the low bits.
> ---
> tests/data/acpi/aarch64/virt/MPAM.mpam | Bin 0 -> 324 bytes
> tests/data/acpi/aarch64/virt/PPTT.mpam | Bin 0 -> 220 bytes
> 2 files changed, 0 insertions(+), 0 deletions(-)
> create mode 100644 tests/data/acpi/aarch64/virt/MPAM.mpam
> create mode 100644 tests/data/acpi/aarch64/virt/PPTT.mpam
>=20
> diff --git a/tests/data/acpi/aarch64/virt/MPAM.mpam =
b/tests/data/acpi/aarch64/virt/MPAM.mpam
> new file mode 100644
> index =
0000000000000000000000000000000000000000..476b4db3d3b36cd3b28c78674a330d93=
4e647b4e
> GIT binary patch
> literal 324
> zcmeYbaP)OyWME(vaq@Te2v%^42yj*a0-z8Bhz+6>fEWxOFmQuu2L^_#5D_?e1<ryn
> zQqcGyb6|i4#(>fZKpHH+0Ac=3DRG&Psd_}I*c*};aUHUY?I0*NIc%)bcYBY_J@Y!DNh
> M`Cv1kPDNG@003bS0RR91
>=20
> literal 0
> HcmV?d00001
>=20
> diff --git a/tests/data/acpi/aarch64/virt/PPTT.mpam =
b/tests/data/acpi/aarch64/virt/PPTT.mpam
> new file mode 100644
> index =
0000000000000000000000000000000000000000..47f754956a09020edf198a467cc92fed=
25a5b03e
> GIT binary patch
> literal 220
> zcmWFt2no5vz`($4;pFe^5v<@85#X!<1dKp25F11@h%hh+f@mbbD8s<;AI?``U=3DUzn
> z;NW*)U;~LsK-8;1<w0gx05Pf_kOqhz79_bGupXceAYx&5U|_-}$L_$u3{nep2N#eE
> P0kMGqq<#qycK|T}ZjBHD
>=20
> literal 0
> HcmV?d00001
>=20
> --=20
> 2.34.1
>=20
>=20


