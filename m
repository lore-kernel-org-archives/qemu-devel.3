Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51294606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5juBS94h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmiP-0004sF-82; Wed, 16 Dec 2026 05:58:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xdmiN-0004s6-E4
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:58:31 -0500
Received: from mail-eastusazon11011020.outbound.protection.outlook.com
 ([52.101.52.20] helo=BL2PR02CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xdmiH-00070y-KU
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 05:58:30 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VaSIN18EWRtvcVHMIR6ZeOqQuoYNkqirY4Qnoc9AcArOapfI5YoU/Tahrgq59WR8D32gXzqpqgfDi5rLbvVDnWdhLcSJU/nK3FYJUXlu8M2aJ847u4FK26QDshwNZ0BiGokZdNrotmZdefuSYACHPRne6NwOyl3jYwlvPboA1SM0ISh4tXP3XpaUzK4z9hfY6eHu2h+cwNITvs7iKigOgzAhq+7QX310xaufnfP6AAvnPDhA2HLBfEg9T8iv51GAoNQ4W5hxnX1bZJG5nkDHodRGOpJ37xijvoU1NOLRXHPi3g2r/2/ry4ZvzlXoHcNVkeUlaKJUugG+3srdwxCM0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S89lu2CPvdOT+J1GaC2WIrp4u/t+OH3TTLvHHcfYvGg=;
 b=CFBQCAGbESSg1GW/U9MABnmBgh4xn+3UjiDm49TCOpXPA49t/96xon97tVS35stp0zPZUOa18KWqohgJOrdvDjiX1Crx2tPd6g5KHbOAhkV0KPBWpyJ//5p8A3+pnGxdFUE/DAl5sNVmzdBRBWDd3yBhTmo9AjOjhdLhUY9zbiGa35zdwMoptlQbZDpA8/RyVBmHqINVS2f28FyAl+wFBv7fBAaRjl+lfhdAycxtVrPdb41YdWM+k74UBG++Y8vJ8gdzawQ7ts65M4K1zyPhltZL7AiDd16dP1RhMv3H6L4A/1x76wTyXCFrL9ubhMXBGdLM4UhPkaXPKQd9X+3GSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S89lu2CPvdOT+J1GaC2WIrp4u/t+OH3TTLvHHcfYvGg=;
 b=5juBS94hoHAvg6ni69fmUylLcnX/IE6u6EYHyMpePLwHpS7r6GPkKM5klwpIYV1+JljKD88wKpkM7LgZNkZzKcEYuCiVq/vTbQTOjP9+G//L44es8gX9onTa2djix4njy8d6l6ptfj7ysBH5tge3YH3WF6RCUC5vhqOYbqefep8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB6837.namprd12.prod.outlook.com (2603:10b6:806:267::10)
 by LV0PR12MB135619.namprd12.prod.outlook.com (2603:10b6:408:3e0::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 10:53:20 +0000
Received: from SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0]) by SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 10:53:20 +0000
Date: Wed, 16 Dec 2026 10:53:10 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Sairaj Kodilkar <sarunkod@amd.com>
Cc: qemu-devel@nongnu.org, Alejandro Jimenez <alejandro.j.jimenez@oracle.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>
Subject: Re: [PATCH v2 2/4] hw/i386: amd-iommu: add FCH stub at 00:14.0
Message-ID: <fvmihn6qbx4aormwto5yfp4ltpowisbfag4oyxhvrpcjuivmam@eagmd52lhnd5>
References: <cover.1796205050.git.Ankit.Soni@amd.com>
 <b11009278018bdd885f35b9e5b8b6d0852fd5446.1796205050.git.Ankit.Soni@amd.com>
 <48424963-af2e-4194-84dd-aaec61486a02@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48424963-af2e-4194-84dd-aaec61486a02@amd.com>
X-ClientProxiedBy: MA5P287CA0048.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:175::14) To SN7PR12MB6837.namprd12.prod.outlook.com
 (2603:10b6:806:267::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB6837:EE_|LV0PR12MB135619:EE_
X-MS-Office365-Filtering-Correlation-Id: a71ff997-8672-4452-7114-08df5b62cc15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|18002099003|22082099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: PDgm20lMpCOdeYnW6crfM6QS2A9mKlrgwlefnzf1jhVgujcPmBGFuijvQcW4vcrcCShxej9WV/63vWfVsw5FZ4OqLrLcnieFtbkm6LzviEvPsvrCKDZGbWZivaDThrOlWeCc2DMKT9pawcm+y1lyQ0GjcWgXGGQaG2vFG7mOrjkSJsPVXqOUrZZ/Hi8PGBhKs6nkm2ZAk1tqfmMOZd6AlsaQt/xDIhmuNLIENO+NoaZ5pscjlxYy+ysriiAtgWGbdp0/pNoafbP91Evut9ZMWNOQ7XfRmIMt8GuBg5+fc444Bqsy1A0s13X09TYb+kUI+xhNMwoHc4ggZ5XKMVt205576iYCGiO/4TGWCCzRkC/M3YkgQj/qGPtDQ4Y1i/vCPVaHz/Lgmlg80b7K1boG8I1WFxZNVTMSnn4nEKG6S93LYNWlMmeYNxuNByMalNEKELvf72o/PERs+RNjU+qkKjjyarzP4Hhv3k02I8AFjwiInqYj5a+QS8Xc8fi/hw9cHp5t5T6wiTib4SwW80anG/FReA1B5gksKVkViGQ84JhrOXw9Mi4YmabTty8l+9AshPZoNWcYKdykkzgqB8Rxf5Fh5pr/a9nSdq0D+aBHIXbihQIwVaccuNjMSZk/Jl/+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB6837.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UebCuOcyt+YZXjvodMVz6ihAcpbF/fcOfcyG8kN4PpI8Who6MHKZ7StPuWis?=
 =?us-ascii?Q?0Vq5HONnn4l/0flQgYTbPDVnidkWIoDk8JXmOTAHcOLAtAnEkAxzwC17J5s3?=
 =?us-ascii?Q?qyvb549fa7hawkRE4JeSThn0FkNc2VzM3ZFPK6pv2uAYE1+Gt995Abvie/wg?=
 =?us-ascii?Q?mZ3ywyyGDcnWMK/VjjZjAnKTNeHj6dxJm8M4F6ils9FDDLyG2my5ZuXBmO94?=
 =?us-ascii?Q?8sQ7KI0v6ltOSJk8t/Tm3o6mskkHsN0vGy7v2RitKXFmXTF5yE5oAzrxS5nf?=
 =?us-ascii?Q?jcKPIm8cHRkaHsXSyigTuzFgxa+FYIrjl9Z0BFRM54VNMZR+9M8+g8wtigyG?=
 =?us-ascii?Q?HnykppLtltnQrGNAjgcy9mYNWwRnkmGmtmpZlvbTrDDsaUazlzhr1/O6rlAz?=
 =?us-ascii?Q?Pspg3sK0GOUcbVc1WlthN0+zzLdBO/B6k3vqUu2SywaDMuWgZAfp9trGQ5wt?=
 =?us-ascii?Q?6hSW2G0A/W6SCVtnNHO/J34s3T52ZV5uO0LG0+AyKeNbutV1koEg5CVFnr08?=
 =?us-ascii?Q?A1Vn62q1vzqVwuAi5v6Q68lp3jNdnDWulwGBR9WyCtG4+13rGNg9VMVl2vKb?=
 =?us-ascii?Q?X6l7m4kuKUTlmiGgDa4Idruhz6sfa5xXDhja5SN9euGgaWw+mDJ5pmRnedBL?=
 =?us-ascii?Q?rjc7Lr4cB/iuxdOYzx0ZQsWrqmgaQmWeNixSSq/2HhTpCEDWCsOcR/+NlfYA?=
 =?us-ascii?Q?gPHGmI2jeRUs0tXq3pXKGJs8QYseDAEpBsM7O0Ouf5KPOT3r6Cv/bmaQoZ0w?=
 =?us-ascii?Q?YGUGVP0mL8fdxfc2HUKmhmxz5UG/iEpyNteP04nxJI9wD3auKytVWhYPCgmq?=
 =?us-ascii?Q?CYMr4RAqmYq2bb7oKin0RCelYRCmi9qEkPpZK4NjtOKWCzWr+FNhlrbONEz9?=
 =?us-ascii?Q?C78TXD3bYlzKPU7vHtlWRiLB3wNw3x89zGD5RQxPnTs5Hrk/hwE+G4uLK4zl?=
 =?us-ascii?Q?jbDMxKM0yK9z+lj1vMNQPCEo2DgIvK3B3SfjbWrDeC+ub5TAv1326HJ3mNDi?=
 =?us-ascii?Q?YC/5eC7rPnGD2Q4ctYBZKkWrMy6Gs8M1tABbFt04bU9NhrjAGTFGMhu79Ukv?=
 =?us-ascii?Q?5iK6V9wFHQFK2WHdheSMofvn/ykBT44aGmpTjYYkWC8dRk0VYd3o/kXY7wzn?=
 =?us-ascii?Q?7VV13IY0je0yIzSGgPuBKu4T4huDVdgBa9F0JMoOY6zEgzsTQg5cwU6z5Qun?=
 =?us-ascii?Q?u9LjPuujSuiqjQs0uo1ye/+PHPzvQ1AE2YkEQfIrJRd7sghOMN1QMPV3emQJ?=
 =?us-ascii?Q?IglqmM1F5bcGsdThjSBcG4ckD+YwDn/gairtT3p20VAUdcYUmDJPnyDCxUCI?=
 =?us-ascii?Q?1T08IjBI6dwYaddRW0YZUfA+oVXKMS2tZaGrI6dip8HLydTE4tjo3vmIFm7W?=
 =?us-ascii?Q?+G4Jnm/1RqNmtdA4N+q2AHcf3JjdLdzq3duRd/y2NlG1Lj9g91P+b3HinFsI?=
 =?us-ascii?Q?suglGurxumetj+CifaDfZ7MJHeECoqudvEhBGb/5/LgvgH7NXFRbuUztOc/D?=
 =?us-ascii?Q?C2LMGN/JFhQLCpecWjCuYu2pSn+DlFmS2HtwZsu7aaM/UHp7dUCJp0tYAqE0?=
 =?us-ascii?Q?Ga6FI9o1khrf9mLzWgrxSLfYa8DbY01/2z0LQXwCquG/U8I8SmZ40Dzqw7WB?=
 =?us-ascii?Q?yc+uYPthJL/I/S+Rl2FuPuq/9oSpnvzj2cFJAyxMvFUcpBrr3hATwjFZJ3H1?=
 =?us-ascii?Q?LvP4xkOlcdYbmu1ozspXIWaTGLu1Dx2E2bZuQ/oe8qx13OtYWjGmKpgZLTOA?=
 =?us-ascii?Q?cFm8DPx0qg=3D=3D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a71ff997-8672-4452-7114-08df5b62cc15
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6837.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:53:20.0218 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mhtk4p6bHEIqwarZCcjl5VuqFOt+nkKiP98l/+PMSlj/LbcfgbgCI9fRiE7LZRkECrpHvsd4vSBP+bTGxaUuNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB135619
Received-SPF: pass client-ip=52.101.52.20; envelope-from=Ankit.Soni@amd.com;
 helo=BL2PR02CU003.outbound.protection.outlook.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:46:55AM +0530, Sairaj Kodilkar wrote:
> 
> 
> On 12/2/2026 8:16 PM, Ankit Soni wrote:
> > QEMU IVRS type 0x48 names 00:14.0 as the southbridge IOAPIC SID.
> > q35 puts the ICH9 southbridge at 00:1f.x, and the PCI class at
> > 00:14.0 is empty.
> > 
> > The Linux driver takes the SID from IVRS and reads PCI class at
> > that address [1]. SMBus or ISA bridge there means a valid FCH.
> > Any other class, including an empty slot (0xffff), fails.
> > QEMU leaves that SID empty, so the guest fails the check and
> > interrupt remapping stays off. Linux does that because a wrong
> > SID with remapping left on panics the timer at boot [2].
> > 
> > When amd-iommu is realized, create an SMBus-class PCI stub at
> > 00:14.0 with no BARs. Use vendor/device 1022:790b, the FCH SMBus
> > at 00:14.0 on AMD hardware. Do that before AMDVI-PCI auto-assign.
> > 
> > Only one stub can exist at 00:14.0. If the stub is already there,
> > for example made for an earlier amd-iommu instance, reuse it.
> > 
> > If another device is already at 00:14.0, adding the FCH stub fails.
> > That makes amd-iommu realize fail with a "not available" error from
> > PCI. Move the other device or remove it to start the machine.
> > 
> > Leave ICH9 at 00:1f.x. q35 still needs it for ISA, ACPI, and
> > GSI. Replacing it with an FCH would be a new machine type.
> > 
> > [1] https://git.kernel.org/linus/16f52863b2ec
> >     ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI
> >     config space")
> > [2] https://git.kernel.org/linus/c2ff5cf5294b
> >     ("iommu/amd: Work around wrong IOAPIC device-id in IVRS
> >     table")
> > 
> > Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
> > Reviewed-by: Sairaj Kodilkar <sarunkod@amd.com>
> > ---
> >  hw/i386/amd_iommu.c | 65 +++++++++++++++++++++++++++++++++++++++++++++
> >  hw/i386/amd_iommu.h |  2 ++
> >  2 files changed, 67 insertions(+)
> > 
> > diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> > index be4b9b28ef60..f1b446db0870 100644
> > --- a/hw/i386/amd_iommu.c
> > +++ b/hw/i386/amd_iommu.c
> > @@ -2725,6 +2725,35 @@ out:
> >      return bus;
> >  }
> >  
> > +/*
> > + * IVRS names 00:14.0 as the southbridge IOAPIC SID. That is an FCH
> > + * function on AMD. q35 still has ICH9 LPC/SMBus at 00:1f.x for ISA
> > + * and ACPI.
> > + *
> > + * Guest software treats this SID as the southbridge IOAPIC only when
> > + * PCI class is SMBus or ISA bridge. Put an SMBus-class stub here with
> > + * AMD FCH SMBus ids and no BARs.
> > + *
> > + * Only one stub can exist at 00:14.0. If an earlier IOMMU instance
> > + * already created it, reuse it. Any other device at 00:14.0 still
> > + * fails realize.
> > + */
> > +static bool amdvi_realize_fch_stub(PCIBus *bus, Error **errp)
> > +{
> > +    PCIDevice *existing = pci_find_device(bus, pci_bus_num(bus),
> > +                                          PCI_DEVFN(0x14, 0));
> > +    PCIDevice *stub;
> > +
> > +    if (existing &&
> > +        object_dynamic_cast(OBJECT(existing), TYPE_AMDVI_FCH_STUB)) {
> > +        return true;
> > +    }
> > +
> > +    stub = pci_new(PCI_DEVFN(0x14, 0), TYPE_AMDVI_FCH_STUB);
> > +
> > +    return pci_realize_and_unref(stub, bus, errp);
> > +}
> > +
> >  static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
> >  {
> >      DeviceClass *dc = (DeviceClass *) object_get_class(OBJECT(dev));
> > @@ -2734,6 +2763,14 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
> >      X86MachineState *x86ms = X86_MACHINE(ms);
> >      PCIBus *iommu_bus;
> >  
> > +    /*
> > +     * Claim 00:14.0 before AMDVI-PCI is realized. That PCI function
> > +     * is auto-assigned; fixed DEVFN devices, then auto-assign.
> > +     */
> > +    if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
> > +        return;
> > +    }
> > +
> >      if (s->pci_id) {
> >          PCIDevice *pdev = NULL;
> >          int ret = pci_qdev_find_device(s->pci_id, &pdev);
> > @@ -2878,6 +2915,33 @@ static const TypeInfo amdvi_pci = {
> >      },
> >  };
> >  
> > +static void amdvi_fch_stub_class_init(ObjectClass *klass, const void *data)
> > +{
> > +    DeviceClass *dc = DEVICE_CLASS(klass);
> > +    PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
> > +
> > +    k->vendor_id = PCI_VENDOR_ID_AMD;
> > +    k->device_id = 0x790b; /* FCH SMBus at 00:14.0 */
> > +    k->class_id = PCI_CLASS_SERIAL_SMBUS;
> > +    k->revision = 0;
> > +
> > +    set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> > +    dc->desc = "AMD FCH identity stub at 00:14.0";
> > +    dc->user_creatable = false;
> > +    dc->vmsd = &vmstate_pci_device;
> > +}
> > +
> > +static const TypeInfo amdvi_fch_stub = {
> > +    .name = TYPE_AMDVI_FCH_STUB,
> > +    .parent = TYPE_PCI_DEVICE,
> > +    .instance_size = sizeof(PCIDevice),
> > +    .class_init = amdvi_fch_stub_class_init,
> > +    .interfaces = (const InterfaceInfo[]) {
> > +        { INTERFACE_CONVENTIONAL_PCI_DEVICE },
> > +        { },
> > +    },
> > +};
> > +
> >  static void amdvi_iommu_memory_region_class_init(ObjectClass *klass,
> >                                                   const void *data)
> >  {
> > @@ -2897,6 +2961,7 @@ static const TypeInfo amdvi_iommu_memory_region_info = {
> >  static void amdvi_register_types(void)
> >  {
> >      type_register_static(&amdvi_pci);
> > +    type_register_static(&amdvi_fch_stub);
> >      type_register_static(&amdvi_sysbus);
> >      type_register_static(&amdvi_iommu_memory_region_info);
> >  }
> > diff --git a/hw/i386/amd_iommu.h b/hw/i386/amd_iommu.h
> > index 008e882724c1..f91cb9734e49 100644
> > --- a/hw/i386/amd_iommu.h
> > +++ b/hw/i386/amd_iommu.h
> > @@ -313,6 +313,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(AMDVIState, AMD_IOMMU_DEVICE)
> >  #define TYPE_AMD_IOMMU_PCI "AMDVI-PCI"
> >  OBJECT_DECLARE_SIMPLE_TYPE(AMDVIPCIState, AMD_IOMMU_PCI)
> >  
> > +#define TYPE_AMDVI_FCH_STUB "amdvi-fch-stub"
> > +
> >  #define TYPE_AMD_IOMMU_MEMORY_REGION "amd-iommu-iommu-memory-region"
> >  
> >  typedef struct AMDVIAddressSpace AMDVIAddressSpace;
> 
> Hi ankit,
> 
> While rebasing my patches on top of this, I realised that its better to
> have amdvi_realize_fch_stub() after sysbus_realize has handled all PCI
> and topology related errors...
> 
> s->root_bus = get_root_bus(iommu_bus, errp);
> if (!s->root_bus) {
>      return;
> }
> 
> if (!amdvi_realize_fch_stub(pcms->pcibus, errp)) {
>      return;
> }

PCI auto-assign can give 00:14.0 to any device that is realized before the
stub. If the stub is created after AMDVI-PCI, AMDVI-PCI can take 00:14.0.
Then the FCH stub cannot be created, and amd-iommu realize fails.

Could you tell me the specific case you have in mind for moving the call?


> 
> Thanks
> Sairaj

