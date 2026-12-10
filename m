Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A14606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 06:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EcoGP4jT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbXCH-0007zW-CV; Thu, 10 Dec 2026 01:00:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xbXCF-0007zF-Hd; Thu, 10 Dec 2026 01:00:03 -0500
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com
 ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xbXCC-00028W-IZ; Thu, 10 Dec 2026 01:00:03 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cW8OEHsn0PjCNK+ovC8phXp6po8R1Ez3jXA82MUkzmj4zBuHILH3HVmO/P2WaNpSVX613gJ1GZKqfGGyOz3PMBTy3ajDcJ6NgXmOgmQhKDpBuSy9Bvn7QCLMa6gWxDWMigNszRe1lsxLCXCS2yo1dwrKKiBy6CgkjMtEN+rZamSws6XWBF1yrWbfx9RXltMp7utzbhVvBRJ+9FMK3QasaoTgp+I5wS/KnMCgV2yW8ZjuU1mnku3482A5Q5Nxtf/LaRGlKbfcHYS96kH29MbKhr2Tw9Jlcr4I57+K3EVQmhUsnWfxn+8fAwZBgzl4UZ3e3LIkL69P1Rz+iG+qIZPCgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MPVFSfZtjGQv1V20RjUqw9j09V5+Z31/PzrLEFt2KdQ=;
 b=y5JMU2MmhCyvS+iCqH2+DURg5xdGihstTrbkmjTpi9EiInZBMHYdp9EtsE7HdRi73K6p0tbmgFN+OFWYYjhgcs+ZB3+f5PhpNSJwkoUFXb+gphYWk58sdOgWLPr+6r2TzAW3jY/oK1wkyYcYEn1PLi1dBdCGQuAf+K/ncgQEHXYs4homrkZk+YPh1OHRGygj/V1SVZNHmV7C6aLLaOE2PiZGMCFEauoSWuYF8cou7gAib22F+IpoX2vNpnyA+FGreOZEWtTMb9Lb98gb3ZH2PysOVXHUS48QCL9WeVJEMa5lb1llB0GbeZX3VQbLoNZ8uPz14II2yHx13UiybpUpxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=redhat.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MPVFSfZtjGQv1V20RjUqw9j09V5+Z31/PzrLEFt2KdQ=;
 b=EcoGP4jTCxIb6Umt1+bNgnfh+09tf0QEqFiYkuic5BVbEsDPjleyGwIv6A+wamczgb23thjcJzUPBdS+dCp7blE+cIKCD3l3oX6qtWp0nE2las0UOJ7zt05n/+Is29DTco8PVlFNbsJO7Mik0JA8mSlFeQ5TCEJvAYYVGWjlyNs=
Received: from MN0P223CA0011.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:52b::32)
 by CH4PR12MB088503.namprd12.prod.outlook.com (2603:10b6:610:50a::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 05:59:53 +0000
Received: from IA0PEPF0000003B.namprd03.prod.outlook.com
 (2603:10b6:208:52b:cafe::1a) by MN0P223CA0011.outlook.office365.com
 (2603:10b6:208:52b::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 05:59:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 IA0PEPF0000003B.mail.protection.outlook.com (10.167.249.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 05:59:52 +0000
Received: from localhost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 23:59:52 -0600
Date: Wed, 9 Dec 2026 23:59:31 -0600
From: Michael Roth <michael.roth@amd.com>
To: Ani Sinha <anisinha@redhat.com>
CC: qemu-devel <qemu-devel@nongnu.org>, <qemu-stable@nongnu.org>, Paolo
 Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, Zhao
 Liu <zhao1.liu@intel.com>, <kvm@vger.kernel.org>
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
Message-ID: <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003B:EE_|CH4PR12MB088503:EE_
X-MS-Office365-Filtering-Correlation-Id: df7dd447-bd4d-43ba-a58e-08df5682cf1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|30052699003|36860700016|23010399003|1800799024|376014|82310400026|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|18002099003|4143699003|11063799006|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: yQr1PQmjjq8/iuGRUB7s5GneDn4hUAFsm80PNH7GrJwlz466agCTBbZPhI8WDcxhLHXttL1/M2M8n/qdcQczpeRtPydJbfAxS7lM/STnJ4bBjMGO3YjDvfiHatwog2VG0E18F6MuoMUEOPnX2UrbVq5ex71s4CsI9a9pHhDhtWSq1UEf94g+VZUqa+RGgodMtF/qcN66H54DIZv1xT7rNiHTALgtkUpx2Ynb/JROKgR8u8280V75+WsEPCFv8UWYPK3OmWpa5UKLk0YJxljJTw0d8nAUoqEDybAV0rgk3TCjm6+NxkKDDyH/5YOARixaBdyc/jPPTLLVM7zOAY1iSu94xb+maqNzRkAiH/Vk3hyP46ehDLuM89+r+Yy5Zn2Bs9ysUBGkBW3DTL1Hg7GKFkaQnF000sbdSMSIwZOrCHV7oQodNp3pXIb0suI0BlyJz5UMYKRhwX1vROxuALQhin/UvCo1l/w7gw3qwzVOPuVc2TSY3JiKbskoeGkCNMYmShmHaopdu5XBzpICiUc0HUIm970LYtt/M8m6We2tH7gNKQowt+RL38sAuceRR3B2JD0oR7p4bdthrWmEx4boEOdbLAlYrU9+9t7Ak/ebJJNQE9EdJ6bxAZ7RIyDuiKdui10AqUS/MjpfAFp0pd/2ekdzkeWyAa86p5Ajlg7nCNs=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(30052699003)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(4143699003)(11063799006)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JVCnyw4/F+jI3ua7fcK1crDQ/XidPjdRVl9rSovDWit+yMtqSXyZyldOsZ4Q2K+oHiSiIVQWkmXS4PDLkEZMTHK5snj7XXjxK5HnTVSFAdXkFVeb6//urIye8hu7iOM0vJXlW2d6tP79NqQqo79wdzfy01eg+kEO4CuF4cPWgPUwEFm2ENfYRiTbMMzGdQ3hrey51qXZXZKBvUVnDu5K1JzORek5Z0i2pFiM/JyEf75K9S/C0D0QT2D/xwQfQ+Ny3qtXhSbezajTi5jK9ASUq8Y8MYbmBgNk1+9/S37Ktp3JHTR5lYAVAcSv3Y3pRgbhpnE1Nic5WMRw+/1fLudl0kYu8HJScSbcTPh0c2Wid3/ayZvBJU/QIhUPPrT8kAGPXtOBHz+nbRjxlwQEqnVOC5T0VeBjVW+HJh+rrsMem2hqQ73MZZW/I+qPj13wLSs3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 05:59:52.9839 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: df7dd447-bd4d-43ba-a58e-08df5682cf1b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB088503
Received-SPF: pass client-ip=2a01:111:f403:c10c::1;
 envelope-from=Michael.Roth@amd.com;
 helo=SA9PR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
> Hi Michael,

Hi Ani,

> 
> > On 9 Dec 2026, at 12:11 AM, Michael Roth <michael.roth@amd.com> wrote:
> > 
> > Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
> > the OVMF firmware binary) in sev_es_save_reset_vector(), which saves the
> > result in the AP's VMSA structure, along with the vCPU's reset-time
> > register state. sev_es_set_reset_vector() will then later sync that
> > VMSA state to the actual vCPU state prior to launching the guest. So the
> > guest launches with the vCPUs in the expected reset state, and the
> > measurement of that register state as recorded by the host will match
> > the expected measurement based on the VMSA values.
> > 
> > However, on confidential reset, the firmware will be reloaded and
> > re-scanned for the reset vector via sev_es_save_reset_vector(), which
> > will then be sync'd into the VMSA for the vCPU along with all the rest
> > of the vCPU registers. However, the vCPU will not be in a reset state at
> > this point, so stale register values from before the reset will be
> > stored into the VMSA. Then when sev_es_set_reset_vector() is called
> > later, these stale VMSA values will be synced back to the vCPU register
> > state prior to re-launching the guest. This causes the measurement to
> > potentially change after each reset, which is generally a fatal
> > situation for the guest owner.
> > 
> > Fix this by 1) no longer relying on the VMSA to store the reset vector
> > and instead storing it in the sev-es-guest/sev-snp-guest object common
> > state, and 2) always doing an explicit reset of the vCPU before
> > initializing a fresh VMSA structure so that the VMSA will contain the
> > reset-time vCPU state just like it did for the boot-time launch of the
> > guest.
> > 
> 
> I can see what you are trying to do. I am wondering how this works with IGVM with respect to the reset.
> Recently I sent a patch there to fix cpu state not getting pushed into KVM
> 
> https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
> 
> Do we need to do anything else here?

It sounds like in your case you needed to defer all the way till the end
of igvm_reset_hold() in order to load in the final VMSA state to the
vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).

I saw that IGVM was still calling the sev_apply_cpu_context() via
sev_es_set_reset_vector(), but from the looks of it that is too soon for
IGVM (in the reset case at least, not sure if it has any relevance at
initial boot), and it'll just get re-written later.

So your patch seems sufficient for IGVM, and as far as this patch...

> 
> > Fixes: 98884e0cc109 ("accel/kvm: add changes required to support KVM VM file descriptor change")
> > Cc: qemu-stable@nongnu.org
> > Cc: Paolo Bonzini <pbonzini@redhat.com>
> > Cc: Marcelo Tosatti <mtosatti@redhat.com>
> > Cc: Zhao Liu <zhao1.liu@intel.com>
> > Cc: Ani Sinha <anisinha@redhat.com>
> > Cc: kvm@vger.kernel.org
> > Signed-off-by: Michael Roth <michael.roth@amd.com>
> > ---
> > v2:
> >  - Fix uninitialized use of 'sev_common' variable
> > 
> > accel/kvm/kvm-all.c | 10 +++++++++
> > target/i386/sev.c   | 55 ++++++++++++++++++++++++++++-----------------
> > 2 files changed, 45 insertions(+), 20 deletions(-)
> > 
> > diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> > index 411f28dde2..2ccda083eb 100644
> > --- a/accel/kvm/kvm-all.c
> > +++ b/accel/kvm/kvm-all.c
> > @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
> >      * for confidential guest, this is the last possible place where we
> >      * can call synchronize_all_post_init() to sync all vcpu states to
> >      * kvm.
> > +     *
> > +     * That also means this is the last chance to reset vCPUs prior to
> > +     * relaunching the guest, so go ahead and do that here too since the
> > +     * normal reset that happens later will be too late for confidential VMs.
> >      */
> >     if (ms->cgs) {
> > +        CPUState *cpu;
> > +
> > +        CPU_FOREACH(cpu) {
> > +            cpu_reset(cpu);
> > +        }
> > +
> >         cpu_synchronize_all_post_init();
> 
> 
> I think when IGVM is used, we do not need to do either cpu_reset() or cpu_synchronize_all_post_init() here.

Yes, I think they can be gated behind !IGVM, with your patch to igvm_reset_hold
callback being the actual fix for the IGVM case.

Though I wonder if it makes sense to implement an analogous
sev_reset_hold to cover the scenario in this patch in a similar manner
as you did.

I'm not sure who would still be relying on the
cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. TDX
maybe? I guess it would just become the defacto sync point for anyone
that doesn't implement a reset_hold callback.

Thanks,

Mike

> 
> >     }
> >     trace_kvm_reset_vmfd();
> > diff --git a/target/i386/sev.c b/target/i386/sev.c
> > index 604c2255ac..852899367c 100644
> > --- a/target/i386/sev.c
> > +++ b/target/i386/sev.c
> > @@ -139,6 +139,8 @@ struct SevCommonState {
> >     int sev_fd;
> >     SevState state;
> >     ResettableState reset_state;
> > +    uint32_t reset_addr;
> > +    bool reset_addr_valid;
> > 
> >     QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
> > };
> > @@ -2333,41 +2335,52 @@ static void initialize_vmsa(const CPUState *cpu, struct sev_es_save_area *vmsa)
> >     vmsa->rflags = env->eflags;
> > }
> > 
> > -static void sev_es_set_ap_context(uint32_t reset_addr)
> > +static void sev_es_set_ap_context(CPUState *cpu, uint32_t reset_addr)
> > {
> > -    CPUState *cpu;
> >     struct sev_es_save_area vmsa;
> >     SegmentCache cs;
> > 
> > +    if (cpu->cpu_index == 0) {
> > +        /* Do not update the BSP reset state */
> > +        return;
> > +    }
> > +
> >     cs.selector = 0xf000;
> >     cs.base = reset_addr & 0xffff0000;
> >     cs.limit = 0xffff;
> >     cs.flags = DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | DESC_R_MASK |
> >                DESC_A_MASK;
> > 
> > -    CPU_FOREACH(cpu) {
> > -        if (cpu->cpu_index == 0) {
> > -            /* Do not update the BSP reset state */
> > -            continue;
> > -        }
> > -        initialize_vmsa(cpu, &vmsa);
> > -        seg_to_vmsa(&cs, &vmsa.cs);
> > -        vmsa.rip = reset_addr & 0x0000ffff;
> > -        sev_set_cpu_context(cpu->cpu_index, &vmsa,
> > -                            sizeof(struct sev_es_save_area),
> > -                            0, &error_fatal);
> > -    }
> > +    initialize_vmsa(cpu, &vmsa);
> > +    seg_to_vmsa(&cs, &vmsa.cs);
> > +    vmsa.rip = reset_addr & 0x0000ffff;
> > +    sev_set_cpu_context(cpu->cpu_index, &vmsa,
> > +                        sizeof(struct sev_es_save_area),
> > +                        0, &error_fatal);
> > }
> > 
> > void sev_es_set_reset_vector(CPUState *cpu)
> > {
> >     if (sev_enabled()) {
> > -        sev_apply_cpu_context(cpu);
> > +        SevCommonState *sev_common =
> > +            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> > +
> > +        /*
> > +         * For non-IGVM APs, update the CPUState fields relating to initial
> > +         * reset vector. For others (IGVM/BSP), the value will come directly
> > +         * from the VMSA.
> > +         */
> > +        if (sev_common->reset_addr_valid && cpu->cpu_index != 0) {
> > +            sev_es_set_ap_context(cpu, sev_common->reset_addr);
> > +        } else {
> > +            sev_apply_cpu_context(cpu);
> > +        }
> >     }
> > }
> > 
> > int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> > {
> > +    SevCommonState *sev_common;
> >     uint32_t addr;
> >     int ret;
> > 
> > @@ -2375,6 +2388,11 @@ int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> >         return 0;
> >     }
> > 
> > +    sev_common = SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> > +    if (sev_common->reset_addr_valid) {
> > +        return 0;
> > +    }
> > +
> >     addr = 0;
> >     ret = sev_es_find_reset_vector(flash_ptr, flash_size,
> >                                    &addr);
> > @@ -2382,12 +2400,9 @@ int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> >         return ret;
> >     }
> > 
> > -    /*
> > -     * The reset vector is saved into a CPU context for each AP but not for
> > -     * the BSP. This is applied during guest startup or when the CPU is reset.
> > -     */
> >     if (addr) {
> > -        sev_es_set_ap_context(addr);
> > +        sev_common->reset_addr_valid = true;
> > +        sev_common->reset_addr = addr;
> >     }
> > 
> >     return 0;
> > -- 
> > 2.43.0
> > 
> > 
> 

