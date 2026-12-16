Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37614606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=nM8Axh1c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdrqV-0006ZB-5t; Wed, 16 Dec 2026 11:27:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrpy-0006OY-Mk
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:26:49 -0500
Received: from pv-2001j-snip6-11.eps.apple.com ([2a01:b747:3003:200::65]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xdrpx-0004vy-1d
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:26:42 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPS id
 3654B1800146; Wed, 16 Dec 2026 16:26:33 +0000 (UTC)
X-ICL-RepId: 01a27fad-4e5e-7763-8fed-5adf5f24d90f
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797438399; x=1828974399;
 bh=igekrP58397XylEP0wXx+C9I9ErZSI2aeMllwXRrNLE=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=nM8Axh1cYOf4PbpmCmlloww01VjY8cf1uEcZIESqSsa1WbbM1qvuTw8aaR7uRVxAYwKdaN7nkoPbN04qkk08pvqL1Cytw5v+oRw2FP5HC/VqrQmvBxTim0KLhIMVwD2hpiICD2B3q4FrMJCSUeomc54IPaN0oASVfpri9dOHe3TdHGGsrBiCf4JnPZXtrr5xypnQrjZfyHm7CoWFbjouwTYH/cKPbrRyRJBfxR/lq6PVhHTiixcAKjJNGVHsoPmJTN01qym2tTDbXddS2f6b/cbhqX4ZsxdnIrZsLCI5pHj9Mph4LA4y+6FPfM6btubx39Kan/C6+kqlnOwrIvzmEg==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPSA id
 F060C1800350; Wed, 16 Dec 2026 16:26:28 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 24/31] tests/qtest: Add MPAM ACPI table test
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-25-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:26:18 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <797E0E0D-B99D-47BA-8C4F-C56239305133@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-25-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-ORIG-GUID: QxjzBTdR7Dx1pMy_qseRXP5mmS6VpT9-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX0Jsgayt2n324
 7EyC6yBWP+ImJPSUd/MLB6JLv5N34mYA2Mq+9+mKU1egO8xvrVJUD2jJRRNoKQ7HgVNpbDsaPTk
 QGnpA2Up8j7WlO4f0QFSxUHSqxRJo1M=
X-Proofpoint-GUID: QxjzBTdR7Dx1pMy_qseRXP5mmS6VpT9-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXzgFmNii0AYGc
 cN/VB3C9Py+JuT9PP8mQdMwNAMrinsiSp6PWDSK83UlQ4sp2426AHVtM+UZZlJAqV6qIK2E2cBO
 Mr+XmV1+aEH+hTT1NYh4aA172OYhTemWcMNsRwP2aQNk9XLxQ0e8jJhvG4pBi2dTmQuoAXg5kEE
 zrHVWCvX1YAhDLb5wa3WbbC0XyQUbze+c//4b8ei3BFlmSTcKc/ZksvbK1KOxo9VOYYOhZwyRk7
 +ZIYMP4CYsduoUY0cPiUeX0nzayS/YmM36FxlQ6MRmcYgxewiK28R/xUwgIxJitkjA53eKlTwpa
 D/qaOt63fWaETzPh4W8dZKlr/mwYb7dWykDnFbjbW2yXir89vlvm0e88uK6ccM=
X-Authority-Info-Out: v=2.4 cv=BtcIUoX5 c=1 sm=1 tr=0 ts=6b22bbbd
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22 a=LARLWQ_3gZdgqLtsqUzo:22
 a=i0EeH86SAAAA:8 a=KKAkSRfTAAAA:8 a=nFH4WHGNIj1oG9AEPUoA:9 a=CjuIK1q_8ugA:10
 a=cvBusfyB2V15izCimMoJ:22
X-JNJ: AAAAAAABD9PbMynck2A8A3EmWkSa5KlThhADowmUqkDN63oV46wVvMAwC0aYOYPBwi6Rdx
 UwBHQt+i4Sczv1NpUopkJZHOvwfnAQCGVhFR7079d0Wy56cMPhbXIOwsnByZu1xY8DLC+g
 Y/z+NzVDiE/oENrWwv0CLShgD6kxy3KCpMiDZsaFhgOVYypYjVCQnPz7o3/IZuw9J7HkvM
 qazKevrf7W4vFkfFrc99bHTba/j4SiqZpEk3SaYIYqltNLF7HcEfmNqmOlg+aZwnz+l+0f
 g3oaJyAKZ3NnabVHhW81tt35H19g0ZP6W/U8WU+4m0beGlZqZoiIz1IsqKTcZV9RDVSgp+
 Lf5Ymb+M56Ws44lpABIjR7i+SDm3bUkGu2vl+LkejruhelP0lUNBIC026N9SKM1qUzLthL
 RbkjloWtpPQQ/VnXYrgzsdIBtK4tLk0gJAKTTc5UWGTxIaguDYW9R52O7nkbrQVgtm/QQQ
 COyJIxae1CBPUfz6dN6QqurvXzORW1Mklpe9/IwTu7PBT+NjMYn2txB9N+YcKdgt9ClUdj
 dIM4AhpZOFt1e6Rwx+iCazSjzyFne5vOixocSRW2xHY8DHeHPAnKtSnaFptKYe/aRb35I+
 JKUAQtInoOj9fGMmv3W0q+ZzVGNLq/JPaFm77olStnOla5FZkVEThd7pX3drLLW02WOhaW
 Mjc2++uEUDZPMCLK9oBKNMBRV2Ns8kHdvHEXiv1foEIUbaLOgnphQNVBOBKjWgrMAiBNh/
 htJAjX/H4aQ7VHE9dhSrYqtKkEpl2nWqnQrDLQsrYjTsKPDR9L64TcwK8KRavxAjir6ThL
 fQgnCV3Zmx0LOeQZ15PVcFicPoQUo+la8zZyCOIFFWnT9Ab90+GbgxhUjl8mxGWJKN8VdN
 cRR2m+C3bJbwtMk6rQ5bML5kvfbQ==
Received-SPF: pass client-ip=2a01:b747:3003:200::65;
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



> On 16. Dec 2026, at 08:29, Jinjie Ruan <ruanjinjie@huawei.com> wrote:
>=20
> Add an aarch64 virt machine case with mpam=3Don to bios-tables-test.
> The MPAM table covers the memory-side MSC and the L2/L3 cache MSCs
> using the default MPAM cache topology.
>=20
> Use -cpu max, as the MPAM default cache topology requires an L3 at
> socket level, which the cortex-a57 CPU model does not provide.
>=20
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

> ---
> tests/qtest/bios-tables-test.c | 20 ++++++++++++++++++++
> 1 file changed, 20 insertions(+)
>=20
> diff --git a/tests/qtest/bios-tables-test.c =
b/tests/qtest/bios-tables-test.c
> index f6dfa4131b..c31ddbd918 100644
> --- a/tests/qtest/bios-tables-test.c
> +++ b/tests/qtest/bios-tables-test.c
> @@ -2234,6 +2234,25 @@ static void test_acpi_aarch64_virt_tcg(void)
>     free_test_data(&data);
> }
>=20
> +static void test_acpi_aarch64_virt_mpam(void)
> +{
> +    test_data data =3D {
> +        .machine =3D "virt",
> +        .machine_param =3D ",mpam=3Don",
> +        .arch =3D "aarch64",
> +        .variant =3D ".mpam",
> +        .tcg_only =3D true,
> +        .uefi_fl1 =3D "pc-bios/edk2-aarch64-code.fd",
> +        .uefi_fl2 =3D "pc-bios/edk2-aarch64-vars.fd",
> +        .cd =3D =
"tests/data/uefi-boot-images/bios-tables-test.aarch64.iso.qcow2",
> +        .ram_start =3D 0x40000000ULL,
> +        .scan_len =3D 128ULL * MiB,
> +    };
> +
> +    test_acpi_one("-cpu max", &data);
> +    free_test_data(&data);
> +}
> +
> static void test_acpi_aarch64_virt_tcg_topology(void)
> {
>     test_data data =3D {
> @@ -2930,6 +2949,7 @@ int main(int argc, char *argv[])
>     } else if (strcmp(arch, "aarch64") =3D=3D 0) {
>         if (has_tcg && qtest_has_device("virtio-blk-pci")) {
>             qtest_add_func("acpi/virt", test_acpi_aarch64_virt_tcg);
> +            qtest_add_func("acpi/virt/mpam", =
test_acpi_aarch64_virt_mpam);
>             qtest_add_func("acpi/virt/acpihmatvirt",
>                            test_acpi_aarch64_virt_tcg_acpi_hmat);
>             qtest_add_func("acpi/virt/topology",
> --=20
> 2.34.1
>=20
>=20


