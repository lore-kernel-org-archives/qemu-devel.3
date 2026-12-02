Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E92606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=brTeOid+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhyY-0001bH-MQ; Wed, 02 Dec 2026 05:54:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYhyW-0001b9-Ql
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:54:12 -0500
Received: from mail-centralusazon11010048.outbound.protection.outlook.com
 ([52.101.61.48] helo=DM1PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Ankit.Soni@amd.com>)
 id 1xYhyS-0004XW-Vb
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:54:12 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BFDdFaXG6OJcNVJXV/iAuTKEggRhEIvxcsM7qpzrebMOEiVPS36Xg2NjA5jJ+xcji8HNTTLdHaUo9AapPPU2r6uV8hXJc5vPqfm7fit3+pleGzdp43reEtq9rYZ9DB/v1X1+KNKwnQKIZ8ek6kZf+h8NxOZRWHYfRmpiKrw7AXu5V/9Zq6JTg5iyqrAr6zaVoYYkgcG8sEKmp2hhXWLVJ9HbEfMDWewkptP2Uwcea55WlIcX26+XrTi7MNwGaBLYAfCgHbdj8dR9gGqLg2dS6b4u/FUdtWQ3zK4EXj0LTnZj1W0RMjN3Yihjb3o36XlixB7t1uX3vQ6U1/WmvEXLWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VIeu1cEy3ohXekAPAUvQIcV9B5OlntD69B860diAiGo=;
 b=Z6ybhzJO5fKbFDC43+3mWxHKBBK6d5/AQLP9E37t2F8e5JY5VAhkuTJc1zwymEwNCzom5kFY1qPGIk9VtuMbiOfWwUXf6pP+Sqtlr6CNNSjdzXAC0mGEYml0fihi2j2UUvgy425LVDbxCNL2a/axti+LQRRJFZ8POKt8aTqkF/Y8vlwK6SULNkOfYVypI9xXw7HlpgaJPzz0P7HXCkeuOPHm+lqRza1B+yVX9yu3VCawiIYCsRkrZXeKiLcAclSm9ZCu7xd1pChuJlT0pvdLknmfXZ075YxVBez38MPRBLJMxKagHUjJ+n4QyraC9dvtbl3VsChaiLstPi6QdnLKfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VIeu1cEy3ohXekAPAUvQIcV9B5OlntD69B860diAiGo=;
 b=brTeOid+8wSmESsE6eb/BpUz/zA0Etb/a3g+A66my0klg8zG2j+bNh9XN2UyN1Y+m6qZJD81yDQz2SO7VyKtVA674FOa8mJjPL/DF20FEUa44xx7k5XYTzKQBmhH2qEeLgi/ZporBpCclDljMKk5JEjV6MnlY/Nxf1DjGlYXd9A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB6837.namprd12.prod.outlook.com (2603:10b6:806:267::10)
 by SA1PR12MB7294.namprd12.prod.outlook.com (2603:10b6:806:2b8::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 10:49:00 +0000
Received: from SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0]) by SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:49:00 +0000
Date: Wed, 2 Dec 2026 10:48:50 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>
Cc: pbonzini@redhat.com, sarunkod@amd.com, richard.henderson@linaro.org, 
 mst@redhat.com, farosas@suse.de, lvivier@redhat.com, imammedo@redhat.com, 
 anisinha@redhat.com, vasant.hegde@amd.com, qemu-devel@nongnu.org
Subject: Re: [PATCH 2/4] hw/i386: amd-iommu: add FCH stub at 00:14.0
Message-ID: <yai7sri43leit3krloc6v73xgjv5nz7zvmkxgbgmtcyyf2rboz@mtb7o2ysr56o>
References: <cover.1794484966.git.Ankit.Soni@amd.com>
 <e016b5eb6e1de48746fbd34efdbbfcf871517a39.1794484966.git.Ankit.Soni@amd.com>
 <d7248db7-09aa-4c82-b5f4-2e374241559d@oracle.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7248db7-09aa-4c82-b5f4-2e374241559d@oracle.com>
X-ClientProxiedBy: MA5P287CA0017.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::9) To SN7PR12MB6837.namprd12.prod.outlook.com
 (2603:10b6:806:267::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB6837:EE_|SA1PR12MB7294:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ebb2d51-6b25-4aa4-cba4-08df5061df7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021135927099003|261021121427099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: UVM3DSRC+q6ow6TcLeBaKofHPnqnAWffwl6lMFuuFX0Mjv86Lh5ECOvf27RuCtZTPyUlnQl5bc5Jz6QxfQoAn/JEEihPKwyKtWXvv+BouluE1isL6Cb7Hgg2crAZobGf7FmF/mokyUFA5J1R+NWG0IF63atHoGdMKzto62nMBgI7nyInhiLmz3aestpjLJCialWGzIw0/o4cet3m1Mn/0ilVKJWybxvQoHq/ZyLJhqfkXJ6qOiWrouAZbOKM2BDN728UJQvi6cIgB08K7nYQoVDp5vRhvVNndtcQ+1j6LNacxo5bEjzM91+me6662M2L0euBA86+UuHDrJi297NfBgz49dp1Wc8MyvKCA9oVSkA47xsn8KcH1CJnEwh6c6xwhw0BWadOVldhOJwp36MZTF5hJ7tti3wmt2MtDqNCn2+pePrpgE6BwruuE28DpoKkGwcrLTZ059WMa/+CiIFQCULpTkCKvbEqH8nnsk3fQmsUAxfGFHMoqIxyFfeZ5UtpqcJ0rLFpTbwkA71o02obms+o0idZdOAwe5G7+uv+YHPVIA2Ema2UalTP4kqhnj9nt82JKJutWBF/Fqpe4sQ7ksdy0MyRe0QT8cX6RYzpzJQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB6837.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021135927099003)(261021121427099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JmfGUt4xuj8rMsDpdrvitO7WZWPLpnmJ9fMnXuiMZjLb5L1rWo2aHl1uvjV2?=
 =?us-ascii?Q?za5qT5r22Rj9+EJtoPUc7nmvTaPlnOp9H/Ri+HCind3vpn6AaKDmvdHPpL74?=
 =?us-ascii?Q?I0u6dUCdzQ46rrULkuI88qjOk7IVtoUL0eXPpeCjgBXhAKy4Q5zQzO8WTVUr?=
 =?us-ascii?Q?COuGL0ge3Bcidtds5Q5f+ytbsax+XcvSzeC3ffopvWBjWJUb4kdPu62Fr790?=
 =?us-ascii?Q?u7oM9r7llCl4h+IUywbkQxJ0yReiUgziZHoEp997yCUlM5gYVoHDteFRChn3?=
 =?us-ascii?Q?8rjk+ggIOg62kLouVaeBlNMactPcqgRgQnvYTNb/E+ZbTFdoszWpcVz4hl0q?=
 =?us-ascii?Q?smeTWpK9JJ/jU0Z/HGR0YoMk8euXDvmyOLzOiBLkRMU6syyhUawUe7KmZdst?=
 =?us-ascii?Q?sCzcYcgk1aK0r8ZgmiAQmTz7wo/rlPSbRF0tNxbrcqLcdkON0pkMnBoFPi8S?=
 =?us-ascii?Q?RunV/UxgWPNF0cJTgb5tA4EVziJsPLJH3am3YmtwpIhtUOFFtrhVgoDtdJvN?=
 =?us-ascii?Q?BSQRFuHQVrqLoz7TwME7Xkq2D9FnAGGXQ+XCkEEhFQLyTcyFHxNehXyy6fap?=
 =?us-ascii?Q?6+MW8DE94U5mcvCVEGCQ+Db8llBuTfFQy4rbY2wk31TKzVYrqJK4tZdv3emk?=
 =?us-ascii?Q?Q7kXxb3qQALLDsOCgMu7xa9c4Vo9bVLTH9ILJU7djPbvdnWlpNGSTqmFcpzO?=
 =?us-ascii?Q?gFEPUvhJlKy8NvetO9wTjW0TFCzgV7BXJACSJ/AiKKXUdS5igV0cBuu3iD3A?=
 =?us-ascii?Q?tBTSNbUXfy3jmepQciri6mGx4v8HWQz4SCKUqirx7TGuhmD+9GOBRJOzoyno?=
 =?us-ascii?Q?FscP+8M1K3XxSQh75jO/91h3cdIq9tOzLfbKBcd7iiGeoioAANNRFqKYkIyR?=
 =?us-ascii?Q?m7N9cfSp9SP34WfwTSvelvISN886Qh9DyH5QgigJEaVQPBYJCJQnFR15E/SE?=
 =?us-ascii?Q?vIksvESX45s4+aiADZqynLrofTh6N3fLZmwffc2dgeIXND44pCxard3od6bm?=
 =?us-ascii?Q?KH85bC0A4hJqbBVXsgJLaZkto3eESQHmhnF5HyK4dtpPM9F0PQv/T7DIfrjc?=
 =?us-ascii?Q?zUDymGuGB29CUxOX6V2nJNzoCNUT6DmkGqwiB08WHvskSW/mjmtO6slhZVIy?=
 =?us-ascii?Q?0UOyCuZbtIKFmihJTIpsrkEwRINf25iuHNSvuzjcS8R4TPeVlSJ8bYt1C1+8?=
 =?us-ascii?Q?xwdVhAq+QiKBJwj8ROi5Ooubc7YSG15VcYTIcnbPDn+scAUmc4yfUFKUPk7h?=
 =?us-ascii?Q?Kck9mTjXWwyOQlUQ7Ya4DVSdMDDmDnKzXSF4nJ2xLtn1YypJzaqs4wfdByM0?=
 =?us-ascii?Q?fdHNKJeXqZKopZa6r9R2DBMxEfC7+CObjIQe9BjnL1YpLrC/Pby0jUJcl6GA?=
 =?us-ascii?Q?jAhjq4PAsA1b8ePordOla7QWtZc42MZ1PzcLiJXs4+1MipsHTzWguZ7zL2tD?=
 =?us-ascii?Q?ODMh7ljhGG2Acs15YBOZVl4L3IhprVsqMeIUp+NcxaiVAhXJZTEH7j1S2ZV4?=
 =?us-ascii?Q?rvJJcOei6gtbIGK6yF+MVS2eGTQdt0+/NkjMG+DzTO1uCzbWEbWGwzY5+WW2?=
 =?us-ascii?Q?sftJcNCGNEdooLCGZNhL5ZeJ17phtamz6rltvV5lwoY4pA/1qp3RQIbBp0jE?=
 =?us-ascii?Q?DD4t6Y/k8B37Qttv+c4vzUiFxhCF+nfxDOTTrRs+DGFoFaFi/AcAHBlg/9bC?=
 =?us-ascii?Q?Z2CY8ZrwRuWV3/XEcYqT0WL+raSzqMdS+dP6puHpUWVYe9KzeBuHWYZM1jIR?=
 =?us-ascii?Q?Lzf/mPJHHA=3D=3D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ebb2d51-6b25-4aa4-cba4-08df5061df7d
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6837.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:49:00.6053 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3pbwv4CjJhahpxWZpOHHNQn/1RAUBxVTPuoJZwFBvx+kgQqUvJZGvsPeueC1HlaL+0owfkU3yavblk1/xKhBhw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7294
Received-SPF: permerror client-ip=52.101.61.48;
 envelope-from=Ankit.Soni@amd.com;
 helo=DM1PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:34:17PM -0500, Alejandro Jimenez wrote:
> Hi Ankit,
> 
> On 11/18/26 12:08 AM, Ankit Soni wrote:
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
> > If 00:14.0 is already occupied, realize fails.
> > 
> 
> I think this will conflict with Sairaj's new series implementing multiple
> vIOMMUs:
> https://lore.kernel.org/qemu-devel/20261130101237.1416-1-sarunkod@amd.com/
> 
> since with both series applied, it would attempt to create a new stub on
> every call to amdvi_sysbus_realize() and fail after the initial one.
> 
> While the multiple vIOMMU support will need to deal with creating the FCH
> stub on the specific vIOMMU instance that carries the IOAPIC in its IVHD, I
> think in this patch we should enforce that only one stub will be created in
> amdvi_realize_fch_stub() below...
> 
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
> >  hw/i386/amd_iommu.c | 52 +++++++++++++++++++++++++++++++++++++++++++++
> >  hw/i386/amd_iommu.h |  2 ++
> >  2 files changed, 54 insertions(+)
> > 
> > diff --git a/hw/i386/amd_iommu.c b/hw/i386/amd_iommu.c
> > index 2d5c7b5cdf6b..d0787a13d335 100644
> > --- a/hw/i386/amd_iommu.c
> > +++ b/hw/i386/amd_iommu.c
> > @@ -2725,6 +2725,22 @@ out:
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
> > + */
> > +static bool amdvi_realize_fch_stub(PCIBus *bus, Error **errp)
> > +{
> 
> Before unconditionally creating the stub, we check if a device of type
> TYPE_AMDVI_FCH_STUB already exists (with pci_find_device()?), and only go
> on to call pci_new() if there is not one created already.
> 
> Once the multiple vIOMMU support patches are in place, the
> amdvi_sysbus_realize() code should be able to only call this function when
> needed (i.e. for the iommu instance with the IOAPIC), but the above check
> is still good to have for general safety.
> 
> Let me know what you think.

Hi Alejandro,

Thanks for the review. You are right that amdvi_realize_fch_stub()
creates the stub unconditionally. With Sairaj's multiple vIOMMU
series, a second amd-iommu would then fail realize on the stub.

I will fix this in v2. The function will look for an existing
amdvi-fch-stub at 00:14.0 and reuse it. Any other device at that
slot will still fail realize.

Thanks,
Ankit

> 
> Alejandro
> 
> > +    PCIDevice *stub = pci_new(PCI_DEVFN(0x14, 0), TYPE_AMDVI_FCH_STUB);
> > +
> > +    return pci_realize_and_unref(stub, bus, errp);
> > +}
> > +
> >  static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
> >  {
> >      DeviceClass *dc = (DeviceClass *) object_get_class(OBJECT(dev));
> > @@ -2734,6 +2750,14 @@ static void amdvi_sysbus_realize(DeviceState *dev, Error **errp)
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
> > @@ -2876,6 +2900,33 @@ static const TypeInfo amdvi_pci = {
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
> > @@ -2895,6 +2946,7 @@ static const TypeInfo amdvi_iommu_memory_region_info = {
> >  static void amdvi_register_types(void)
> >  {
> >      type_register_static(&amdvi_pci);
> > +    type_register_static(&amdvi_fch_stub);
> >      type_register_static(&amdvi_sysbus);
> >      type_register_static(&amdvi_iommu_memory_region_info);
> >  }
> > diff --git a/hw/i386/amd_iommu.h b/hw/i386/amd_iommu.h
> > index 948d8611b154..871a4c4aca6d 100644
> > --- a/hw/i386/amd_iommu.h
> > +++ b/hw/i386/amd_iommu.h
> > @@ -312,6 +312,8 @@ OBJECT_DECLARE_SIMPLE_TYPE(AMDVIState, AMD_IOMMU_DEVICE)
> >  #define TYPE_AMD_IOMMU_PCI "AMDVI-PCI"
> >  OBJECT_DECLARE_SIMPLE_TYPE(AMDVIPCIState, AMD_IOMMU_PCI)
> >  
> > +#define TYPE_AMDVI_FCH_STUB "amdvi-fch-stub"
> > +
> >  #define TYPE_AMD_IOMMU_MEMORY_REGION "amd-iommu-iommu-memory-region"
> >  
> >  typedef struct AMDVIAddressSpace AMDVIAddressSpace;
> > -- 
> > 2.43.0
> > 

