Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1B0606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=lM7UTIV3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xds9j-00078o-PM; Wed, 16 Dec 2026 11:47:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xds9h-00078Z-UU
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:47:05 -0500
Received: from pv-2002k-snip6-2.eps.apple.com ([2a01:b747:3003:201::70]
 helo=outbound.pv.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xds9d-0007yO-R3
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 11:47:05 -0500
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPS id
 E325D180009F; Wed, 16 Dec 2026 16:46:57 +0000 (UTC)
X-ICL-RepId: 01a27fbf-fb51-7bc6-916d-a480dcf8e6f6
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1797439619; x=1828975619;
 bh=YK7Egsoqgoe9gcpa4+7T2Hr4C8tg+RDT91RYRnw57/Y=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=lM7UTIV3iC9/S1QJe+fgzOnGGhGq5lsvm1ItbudO5OGqblVEp4LfEY4p2J6jMCv5Z/qSSXsyNBCr2MjrTJYSy8oMJars+II3ysecuyqQ4WGTbtvcYFGhwzw16B1oN5Uibir0UNmrBL9Ut67mQyD7P35c89suVtM+gdEdOh+N7HuKuOIELt7X/lbh2IeDvhU+gkxD7i1hPKNa0VBkuNd5bSCs3ah1s+k2vVc2gyF0XN3ILJdwSmZYd79ePy4qMxVZx1Dvlgyg7uM8Hpfl5TQDFDOFPl43X5IQRUfGyoKYUddNE5tha7p93uKYx1xujHebIc3zzwkVkH5j/7aWDzrRnw==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.192.29])
 by p00-icloudmta-asmtp-us-west-1a-20-percent-1 (Postfix) with ESMTPSA id
 D27EB18002D4; Wed, 16 Dec 2026 16:46:54 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v3 22/31] hw/acpi: Add the MPAM ACPI table
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <20261216072917.1129052-23-ruanjinjie@huawei.com>
Date: Wed, 16 Dec 2026 17:46:42 +0100
Cc: peter.maydell@linaro.org, pierrick.bouvier@oss.qualcomm.com,
 mst@redhat.com, imammedo@redhat.com, anisinha@redhat.com,
 pbonzini@redhat.com, jonathan.cameron@oss.qualcomm.com, armbru@redhat.com,
 michael.roth@amd.com, eblake@redhat.com, farosas@suse.de,
 lvivier@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 fustini@kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <AA67B0A1-5E4E-4A13-B516-F685B31EE9FA@unpredictable.fr>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-23-ruanjinjie@huawei.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Proofpoint-GUID: naCjCQUmdW_OZSP4jytrLrEju1pshiqR
X-Authority-Info-Out: v=2.4 cv=d6JgWhjE c=1 sm=1 tr=0 ts=6b22c083
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=_mclknXjrhVi08tC7Eh6:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=aYHY8pSbZ3UjhpZPHiAA:9
 a=CjuIK1q_8ugA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: naCjCQUmdW_OZSP4jytrLrEju1pshiqR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX6LHPvYivrm2C
 ttirhy4CoOwRM70MOMHpL9FTBGUsd4+pMEjS/D46tjWQxbvbBKtE8o0XMK0mmmis2xHQuIu11z1
 n+C7xTsvilkKyOKjPkt/7FJzY/stB/o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX8fFJzE3sdcdy
 ltTfAkvGfPj7QZ7FQHeJZjkxQhSLDOQYkNj37IhXM1D8gTK3XFhvI3TeBXD5Dh4Avl/iVqt92se
 VlIcANW9cyof/t8u3Pq7hiqra5kv0xdALH1N68rRnHP/p2p7bFwUYjRkNpqEVvQUDh/yxcQRFdq
 W12tCrDNyX+cyWXI9myPrUzRnFdtGK4OQoReHkZ6Zm18Khkc7+6nqDPCElLEmbj+fOuRbubonIx
 HV0dw8bAaZBVJPP5k3hIhtWNJi1/xAu+q5Q6DIIpyh+bJkU/aQEtkGxngvI28/b/B+ITF/Q0W/F
 6UFip9NgubMIu2lP8Uwx7TrfRduorU+5cB/JtD/LD3hYq6mRR6KgKF9koCPOc8=
X-JNJ: AAAAAAABk58Uh+5gm7yamu+2+fK6LuUka10+O7NH6FojSRDJnkDNZBg1d+g8E7ltSxfA4T
 WZBlY/W/X4OcXmb8eF0+xtgZQO13enxdedsXueOXM93Y5w6uKnYlbwgZwBJ52+WhHkjz9o
 fkA9ZipoxzM9pQwfoujHO+q1TP0GsZIhatHQX2HxIQXBmSgfmUo24vlOlDhgqS/CAQg7iK
 nagzlJn2eA2PnP/nBtj8JVAyTKai8f53O+xme+e0cj+NdJHn9wH2uNbTcOZMw1rGjKRjkK
 Hk6XbpU5+yC6Eqw2hPhzDO6C6DDKZwlWmbXm4S0WRdrvwHnNRcfs8Rxxw95yozVMaCjLa9
 Ay9C4V2oApIOlkLaD/V9UmiHBU7AQFD+6hOwhIJLZF8PChGtdsdVc3dYzndBJkTvw+iLCi
 ycHRf+/90n9s4hIU4e7mieYFKQinB9ZFmj62fo4DiYkpNqWmMwbieKGk4Oxokt2gBOFO8t
 XGzjGOtCXXRH+7kX+uYF0tVJVvNHFrJf0kFZZ7yHSJSnWQNt+8rJRW/SFvqPlpr2gsRlU8
 MxJzpNn6Ev/SqyCCn/bM+sDiohmh8OBPAGAJm0nfyVOausoiZjC3eJSSzggWlw1Rr9JHKI
 2GVORiZekKM7gzoWPK2kl6Hmm4HC5ZkM+jhx1EuCUjH5Snn83IPoScVCP0bni9TbYhYaaJ
 2wZMOXiMF3Np31ffdW0rpdllOlVnT0YdHlZHF2d3D9l81/eMic4VUt6w0cgzp3SZxHZeH1
 dxwRkfBEFYdsyxMfxPOMZKi9KYDR3ie0w3cLTAWxNY2UtvP/rngX9ZjtU0k4ZMSvWCHTAF
 TkYQZu323GH1nMWRgUPKBn/JeGnJt1Iem8OV4g+t5RpFiQrbNrCFmP5Izf41ljUzYbn2N/
 xmfOKyG2LjUKVbfB7riRhPUK3RPIT9KqC5GbzwcHJTzrc+iRudM7xwP4CofMUYdpExBy4Z
 homioHyjXgtPoBeimDlGCFuDrXBVusqJGU83m0Yy75d8VELLMnUhfygCj9Dl5xuYnro3HT
 BKy1x0KYFYcY2H7n8BSRZ6HnmGsCsdbC9VcBrQRoXxYdjJ6UtUxMnS1Rk1HrXmbm7ArpfD
 GzjbU8DAbYlhlVcSd2Lc/veTLS6quf19qCLJmr6FrvRc7vk0ttkeg7i4MShM7LPKPeLWD5
 d4W9bjoDJInNq70WZXRcunMpP2SdQr/KCzT48OCcszcq3vhmSJ/xHBTYiPjZtS0Y1sRfGx
 hkzhFZ7BApJvjcmUZGRrQM4jZYFgPdLH7ZUDghz1eghpxoVqrYmwplupvXdEZgP1sQunLr
 UOERlAlZtoiWPsprNJihA/TgUFpbylQgMZb54Vb/1ShIo+rRWPceq5FC7pineBRImhSqeh
 ic+DXshVJiLNDREOZuWAYBqwp1KcBhArSpfzEO0eqS4/jRsP3W5NH7/HU6LoAR3kIu8Kch
 kQ+41Ae9pvU1mu/NsT0DMOixW86fnH24+wympcDd9SL/WrV9nfuEMiYEGSdBzCufbazfE/
 n15AOWGe/AfqZ3kWrOEv6GVxtLMevZagAdsjbp8rKW+hVkQeh1pyIg7TCqw=
Received-SPF: pass client-ip=2a01:b747:3003:201::70;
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
> Add the DEN0065 MSC node builders and assemble the table when
> vms->mpam is set.
>=20
> Each node has a fixed 72-byte header plus one 24-byte resource node
> per RIS, with MAX_NRDY_USEC 100.  Interrupt entries use flags 0
> (wired, level; GSIV 0 means not present).  Memory-controller nodes
> locate their MSC by proximity domain, cache-controller nodes by PPTT
> cache id.
>=20
> Walk the QOM tree for the board-created MSCs and emit each as a
> memory-controller or cache-controller node with its MMIO base, wired
> interrupt GSIVs and per-RIS locators.  Per-node instances scope their
> locator to their own NUMA node, single-MSC instances span every memory
> node, and cache nodes carry the PPTT-referencing cache id.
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
> hw/arm/virt-acpi-build.c | 194 +++++++++++++++++++++++++++++++++++++++
> 1 file changed, 194 insertions(+)
>=20
> diff --git a/hw/arm/virt-acpi-build.c b/hw/arm/virt-acpi-build.c
> index 5670d1eca7..89020f57f3 100644
> --- a/hw/arm/virt-acpi-build.c
> +++ b/hw/arm/virt-acpi-build.c
> @@ -52,6 +52,7 @@
> #include "hw/pci/pci_bus.h"
> #include "hw/pci-host/gpex.h"
> #include "hw/arm/virt.h"
> +#include "hw/arm/mpam.h"
> #include "hw/intc/arm_gicv3_its_common.h"
> #include "hw/mem/nvdimm.h"
> #include "hw/core/platform-bus.h"
> @@ -855,6 +856,194 @@ build_srat(GArray *table_data, BIOSLinker =
*linker, VirtMachineState *vms)
>     acpi_table_end(linker, &table);
> }
>=20
> +/*
> + * DEN0065 4.0: an MSC node is a 72-byte fixed header plus one =
24-byte
> + * resource node per RIS.  MAX_NRDY_USEC 100 is the default =
ready-time.
> + */
> +#define MPAM_MSC_NODE_HDR_LEN    72  /* bytes */
> +#define MPAM_MSC_RIS_ENTRY_LEN   24  /* bytes */
> +#define MPAM_MSC_MAX_NRDY_USEC  100  /* microseconds */
> +/* DEN0065 Table 12 locator types */
> +#define MPAM_LOCATOR_TYPE_CACHE     0
> +#define MPAM_LOCATOR_TYPE_MEMORY    1
> +
> +/*
> + * DEN0065 3.0 Table 5: interrupt flags bit0 =3D mode (0 level, 1 =
edge),
> + * bits[2:1] =3D type (00b wired), bit4 =3D affinity valid (must be 0 =
for an
> + * SPI).  The MSC model signals both interrupts level, so flags are =
0.
> + * GSIV 0 means the interrupt is not present.
> + */
> +static void build_msc_interrupt(GArray *table_data, uint32_t gsiv)
> +{
> +    build_append_int_noprefix(table_data, gsiv, 4);
> +    build_append_int_noprefix(table_data, 0 /* wired, level */, 4);
> +}
> +
> +/*
> + * DEN0065 MSC node: the fixed header plus one resource node per RIS.
> + * The locator type and its per-instance values are the only parts
> + * that differ between the memory-controller and cache-controller
> + * nodes.
> + */
> +static void build_msc_controller(GArray *table_data, int identifier,
> +                                 hwaddr base_addr, uint32_t mpam_id,
> +                                 int num_ris, const uint64_t *ids,
> +                                 uint8_t locator_type,
> +                                 uint32_t oflow_gsiv, uint32_t =
err_gsiv)
> +{
> +    int length =3D MPAM_MSC_NODE_HDR_LEN + MPAM_MSC_RIS_ENTRY_LEN * =
num_ris;
> +
> +    build_append_int_noprefix(table_data, length, 2);
> +    /* Interface Type */
> +    build_append_int_noprefix(table_data, 0 /* MMIO */, 1);
> +    /* Reserved */
> +    build_append_int_noprefix(table_data, 0, 1);
> +    build_append_int_noprefix(table_data, identifier, 4);
> +    build_append_int_noprefix(table_data, base_addr, 8);
> +    build_append_int_noprefix(table_data, MPAM_SIZE, 4);
> +    /* Overflow interrupt */
> +    build_msc_interrupt(table_data, oflow_gsiv);
> +    /* Reserved */
> +    build_append_int_noprefix(table_data, 0, 4);
> +    /* Overflow Int Affinity */
> +    build_append_int_noprefix(table_data, 0, 4);
> +    /* Error interrupt */
> +    build_msc_interrupt(table_data, err_gsiv);
> +    /* More reserved */
> +    build_append_int_noprefix(table_data, 0, 4);
> +    /* Error Int Affinity */
> +    build_append_int_noprefix(table_data, 0, 4);
> +    /* MAX_NRDY_USEC */
> +    build_append_int_noprefix(table_data, MPAM_MSC_MAX_NRDY_USEC, 4);
> +    /* Linked Device _HID: zero when no device is linked */
> +    build_append_int_noprefix(table_data, 0, 8);
> +    /* _UID of the linked device: zero when no device is linked */
> +    build_append_int_noprefix(table_data, 0, 4);
> +    build_append_int_noprefix(table_data, num_ris, 4);
> +    for (int i =3D 0; i < num_ris; i++) {
> +        /* Identifier */
> +        build_append_int_noprefix(table_data, mpam_id, 4);
> +        /* RIS index */
> +        build_append_int_noprefix(table_data, i, 1);
> +        /* Reserved1 */
> +        build_append_int_noprefix(table_data, 0, 2);
> +        /* Locator type */
> +        build_append_int_noprefix(table_data, locator_type, 1);
> +        /* Locator part 1: proximity domain or PPTT cache id */
> +        build_append_int_noprefix(table_data, ids[i], 8);
> +        /* Locator part 2 reserved */
> +        build_append_int_noprefix(table_data, 0, 4);
> +        /* Num functional dependencies */
> +        build_append_int_noprefix(table_data, 0, 4);
> +    }
> +}
> +
> +struct mpam_stat {
> +    MachineState *ms;
> +    GArray *table_data;
> +    int identifier;
> +    uint32_t mpam_id; /* Just needs to be unique */
> +};
> +
> +static uint64_t mpam_msc_get_prop(Object *obj, const char *name)
> +{
> +    return object_property_get_uint(obj, name, &error_fatal);
> +}
> +
> +static void mpam_add_msc_mem(Object *obj, struct mpam_stat *mpam_s)
> +{
> +    uint32_t oflow_gsiv =3D mpam_msc_get_prop(obj, "oflow-gsiv");
> +    uint32_t err_gsiv =3D mpam_msc_get_prop(obj, "err-gsiv");
> +    int num_ris =3D mpam_msc_get_prop(obj, "num-ris");
> +    uint32_t node =3D mpam_msc_get_prop(obj, "node");
> +    uint64_t *ids =3D g_new0(uint64_t, num_ris);
> +    SysBusDevice *s =3D SYS_BUS_DEVICE(obj);
> +    MachineState *ms =3D mpam_s->ms;
> +
> +    /*
> +     * A per-node MSC sets "node" to its NUMA node, which is its only
> +     * locator.  A single-MSC instance leaves "node" unset and gets =
one
> +     * locator per memory-bearing node, one RIS each.
> +     */
> +    if (node !=3D UINT16_MAX) {
> +        ids[0] =3D node;
> +    } else {
> +        int j =3D 0;
> +
> +        for (int i =3D 0; i < ms->numa_state->num_nodes && j < =
num_ris; i++) {
> +            if (ms->numa_state->nodes[i].node_mem) {
> +                ids[j++] =3D i;
> +            }
> +        }
> +    }
> +
> +    build_msc_controller(mpam_s->table_data, mpam_s->identifier,
> +                         s->mmio[0].addr, mpam_s->mpam_id++, num_ris, =
ids,
> +                         MPAM_LOCATOR_TYPE_MEMORY, oflow_gsiv, =
err_gsiv);
> +    mpam_s->identifier++;
> +    g_free(ids);
> +}
> +
> +static void mpam_add_msc_cache(Object *obj, struct mpam_stat *mpam_s)
> +{
> +    uint8_t cache_level =3D mpam_msc_get_prop(obj, "cache-level");
> +    int step =3D virt_cpus_per_cache(mpam_s->ms,
> +                                   (enum =
CacheLevelAndType)cache_level);
> +    uint8_t cache_type =3D mpam_msc_get_prop(obj, "cache-type");
> +    uint32_t oflow_gsiv =3D mpam_msc_get_prop(obj, "oflow-gsiv");
> +    uint32_t err_gsiv =3D mpam_msc_get_prop(obj, "err-gsiv");
> +    int num_ris =3D mpam_msc_get_prop(obj, "num-ris");
> +    uint16_t cpu =3D mpam_msc_get_prop(obj, "cpu");
> +    uint64_t *ids =3D g_new0(uint64_t, num_ris);
> +    SysBusDevice *s =3D SYS_BUS_DEVICE(obj);
> +
> +    /*
> +     * One resource node per RIS instance: cache instance i's
> +     * first CPU is cpu + i * step, and its locator points at
> +     * the matching PPTT cache node.
> +     */
> +    for (int i =3D 0; i < num_ris; i++) {
> +        ids[i] =3D PPTT_CACHE_ID(cache_type, cache_level, cpu + i * =
step);
> +    }
> +    build_msc_controller(mpam_s->table_data, mpam_s->identifier,
> +                         s->mmio[0].addr, mpam_s->mpam_id++, num_ris, =
ids,
> +                         MPAM_LOCATOR_TYPE_CACHE, oflow_gsiv, =
err_gsiv);
> +    mpam_s->identifier++;
> +    g_free(ids);
> +}
> +
> +static int mpam_add_msc(Object *obj, void *opaque)
> +{
> +    struct mpam_stat *mpam_s =3D opaque;
> +
> +    if (object_dynamic_cast(obj, TYPE_MPAM_MSC_MEM)) {
> +        mpam_add_msc_mem(obj, mpam_s);
> +    } else if (object_dynamic_cast(obj, TYPE_MPAM_MSC_CACHE)) {
> +        mpam_add_msc_cache(obj, mpam_s);
> +    }
> +
> +    return 0;
> +}
> +
> +static void
> +build_mpam(GArray *table_data, BIOSLinker *linker, VirtMachineState =
*vms)
> +{
> +    AcpiTable table =3D {
> +        .sig =3D "MPAM",
> +        .rev =3D 1,
> +        .oem_id =3D vms->oem_id,
> +        .oem_table_id =3D vms->oem_table_id,
> +    };
> +    struct mpam_stat mpam_s =3D {
> +        .ms =3D MACHINE(vms),
> +        .table_data =3D table_data,
> +    };
> +
> +    acpi_table_begin(&table, table_data);
> +    object_child_foreach_recursive(object_get_root(), mpam_add_msc, =
&mpam_s);
> +    acpi_table_end(linker, &table);
> +}
> +
> /*
>  * ACPI spec, Revision 6.5
>  * 5.2.25 Generic Timer Description Table (GTDT)
> @@ -1387,6 +1576,11 @@ void virt_acpi_build(VirtMachineState *vms, =
AcpiBuildTables *tables)
>     acpi_add_table(table_offsets, tables_blob);
>     build_gtdt(tables_blob, tables->linker, vms, wdt && !has_wdat);
>=20
> +    if (vms->mpam) {
> +        acpi_add_table(table_offsets, tables_blob);
> +        build_mpam(tables_blob, tables->linker, vms);
> +    }
> +
>     acpi_add_table(table_offsets, tables_blob);
>     {
>         AcpiMcfgInfo mcfg =3D {
> --=20
> 2.34.1
>=20
>=20


