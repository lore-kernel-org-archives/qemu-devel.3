Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96197606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 13:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CjEAg8VO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcjLD-0007UG-4q; Sun, 13 Dec 2026 08:10:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjL4-0007OS-UO; Sun, 13 Dec 2026 08:10:07 -0500
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjKz-0002KT-B0; Sun, 13 Dec 2026 08:10:05 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mPbk4TeA42N04mbTnZKwxo7pmYtwNMNFUrJNUFYlmmrXa3rBiavuAY7dPg9UTWg1n/3qpkMfvvigp8npeOJi5QI9WINbrKfsN3aTikpcMVyzNkOuOGb12AVBA2Ol9+g46cBLLrHVm7Q86ZP1pR+bcpISPUtQ9rKMDMzEV6j7YOOAFvTIn7gwsAdby9XBd8z6/YOlAbSGzUf79WdRga0yOuhDk8xo6kM04QqolaHiJVcv9qAczMzoayla3u0hhd9CJ5PkGVp43AVtIHXsx76+wmQIqPhW/hzArzMRo2KICf1Uc8zbHAcuc6rpSJrMjbrLKknXenakkqktCZbmCtPKGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u9nU7KRuI8ICfLYqBZmNhTWgiuDDN7kPCxWnnLc5neI=;
 b=FL6KVOj3Uge27Syok9OJTNPmhsNeHGUcrYmcyCeloMBVLymlQTU8ewtO7hlfFQM1Op9Ka6uEwXqu44nOOAZt1ik37pK2ld+x71RYFRJK5swGHDrzevrNZykeFvnIT2gIBSnWx4XPc9wWO5AK8FeR6UxWbP2e6m2YthFHmYJaF5JlutCfhf6PuIO4EwmSWlb7UkgBmmhvATzq9GC0BqMkf8Oo/Pc+eJHS7iw0smQpjZ90oLBqdsBMo+Tdq4O5Avu6AYucJe2FNmuehuepucvj1/MrVxAkGTNw476PF3LyFCj/ZY0qlcqAodW3L3FtGHIyX2BLKnCVS6zzKxu0qO6ybg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=redhat.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u9nU7KRuI8ICfLYqBZmNhTWgiuDDN7kPCxWnnLc5neI=;
 b=CjEAg8VOoFtm0Ec974t9Uoo24iJ3oRMBjA+YkbNLOLTuWdncM/MBedXi15sgLDGvvlFZEWbOQ/N0sMU908cO3Wu4pN0aHsITniaR5xlPEACxitINadD9stS+wZQehHxwLBqnWCEg7aGT+eDgLFQiTmLYQB0mvbilYFaPuGUCFLs=
Received: from CH2PR11CA0011.namprd11.prod.outlook.com (2603:10b6:610:54::21)
 by PH7PR12MB6809.namprd12.prod.outlook.com (2603:10b6:510:1af::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 13:09:49 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::a) by CH2PR11CA0011.outlook.office365.com
 (2603:10b6:610:54::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:49 +0000
Received: from localhost (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 16:50:17 -0600
Date: Fri, 11 Dec 2026 16:49:35 -0600
From: Michael Roth <michael.roth@amd.com>
To: Ani Sinha <anisinha@redhat.com>
CC: qemu-devel <qemu-devel@nongnu.org>, <qemu-stable@nongnu.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, "Zhao
 Liu" <zhao1.liu@intel.com>, <kvm@vger.kernel.org>
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
Message-ID: <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|PH7PR12MB6809:EE_
X-MS-Office365-Filtering-Correlation-Id: 90919d5c-9124-4e60-47cc-08df591a5dfc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|30052699003|82310400026|36860700016|23010399003|1800799024|376014|56012099006|5023799004|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: o3abrjF35bXdbbdCnlDzJ1gAzLzZR9alqsimWAEKvoglQ7yuhz4kYI8un/GRrDKuyoT2Rni8veeXSmE1o90jQtNuU7QHtfI/8SoFxzyzBDdr9FzU50VWEBkffVAZsx1YSYXux8Hs+lAhyN4gUBeZ8c27PAlsMglYBH/Ia/OraQsNzTluhYUI8znbo7EWMHDhTJYM5ldL4cd/XSQ2Wx9D+nDm23ugHUUCz73HOSMZKWYOjDWfVwAQz9a4Trupf/uUwn7fZZ293TJr8Z3xVzpOrKcf7q8qZwgDgvAhKGhrD1aCPNQd6OP6V6hksLEiCzi/KFLT4FgKUQsBlt2m5vnFcS1nQ2z+4ixF0JAf9qLepWi8JGPZZFcEd/DMa6j+lESGLRBFTORrcNV7IcqS4mWIKfiYYTpeq5+ass81apLBzQk93XqzsEPpYFDz6/n+c3cK8M/bpWmYE8rq7WY0yop8rbI6Jr/a4kel+U4MQRfcs22qJ7FnrzPrhBBpwXENtLUEZmp8WNMHqln9jpfgT/ZQ37UTZl1TrSD1ZjpVsANg9XHk+YoNj9GQ7KrJnFhgPHq601n0gB32+57QmS2+0ppNi+uoxEOyBIXTEKRh0xVwSadcYI8jXw2YlBxbWSqnQqLCNjI89htYzW2k0bzPVL08UdSj7CZdoFHDS3J5cXEJVzg=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(30052699003)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: VGPrUjEYcg4kv80fs0aueoqcBUF+vNX9L1dGf81H4AzPc+phvX07mir/BfVGl+uKDy6M7V0Z/67eDxrCHF8SfBuBv/OJAHzY9JbHQmd0zlTl/X12LQQ1+7iHWhS9Nzm48LNpDTP7+bnJw28VfikI8atS96715RdHTmmaR93TS0see61A0E4d4c/ziyPoLPvXpK5nzbK25cVOr+VuLWcI7GxA3wZaOz+kkIJSTrjvKTZLAjxr4+o1njWfJSy5oruQBdwq1FaiMYeRRre3FrjM4Du1c3qJVlF605cdDgO9TSV9hvVN/81/LIPDvGMRBsAcKmi99wBmLVxwsVJb55Oy6g2olkU8heCQJgv6lMPqV48V2i4cHVQ1wGUrKSagZkgALqzvAJ3QKkhJHp86WRKqzJ3sW9LXM82jpICqXq6X2LFqCYfqziyr0tP12iglpLtq
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:49.0179 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 90919d5c-9124-4e60-47cc-08df591a5dfc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6809
Received-SPF: pass client-ip=2a01:111:f403:c10d::3;
 envelope-from=Michael.Roth@amd.com;
 helo=SN4PR0501CU005.outbound.protection.outlook.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 01:05:34PM +0530, Ani Sinha wrote:
> 
> 
> > On 10 Dec 2026, at 11:29 AM, Michael Roth <michael.roth@amd.com> wrote:
> > 
> > On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
> >> Hi Michael,
> > 
> > Hi Ani,
> > 
> >> 
> >>> On 9 Dec 2026, at 12:11 AM, Michael Roth <michael.roth@amd.com> wrote:
> >>> 
> >>> Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
> >>> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves the
> >>> result in the AP's VMSA structure, along with the vCPU's reset-time
> >>> register state. sev_es_set_reset_vector() will then later sync that
> >>> VMSA state to the actual vCPU state prior to launching the guest. So the
> >>> guest launches with the vCPUs in the expected reset state, and the
> >>> measurement of that register state as recorded by the host will match
> >>> the expected measurement based on the VMSA values.
> >>> 
> >>> However, on confidential reset, the firmware will be reloaded and
> >>> re-scanned for the reset vector via sev_es_save_reset_vector(), which
> >>> will then be sync'd into the VMSA for the vCPU along with all the rest
> >>> of the vCPU registers. However, the vCPU will not be in a reset state at
> >>> this point, so stale register values from before the reset will be
> >>> stored into the VMSA. Then when sev_es_set_reset_vector() is called
> >>> later, these stale VMSA values will be synced back to the vCPU register
> >>> state prior to re-launching the guest. This causes the measurement to
> >>> potentially change after each reset, which is generally a fatal
> >>> situation for the guest owner.
> >>> 
> >>> Fix this by 1) no longer relying on the VMSA to store the reset vector
> >>> and instead storing it in the sev-es-guest/sev-snp-guest object common
> >>> state, and 2) always doing an explicit reset of the vCPU before
> >>> initializing a fresh VMSA structure so that the VMSA will contain the
> >>> reset-time vCPU state just like it did for the boot-time launch of the
> >>> guest.
> >>> 
> >> 
> >> I can see what you are trying to do. I am wondering how this works with IGVM with respect to the reset.
> >> Recently I sent a patch there to fix cpu state not getting pushed into KVM
> >> 
> >> https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
> >> 
> >> Do we need to do anything else here?
> > 
> > It sounds like in your case you needed to defer all the way till the end
> > of igvm_reset_hold() in order to load in the final VMSA state to the
> > vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).
> > 
> > I saw that IGVM was still calling the sev_apply_cpu_context() via
> > sev_es_set_reset_vector(),
> 
> With or without IGVM, I see this code path being called on SEV-SNP reset:
> 
> pc_machine_reset() -> cpu_reset() -> device_cold_reset() -> x86_cpu_reset_hold() -> kvm_arch_reset_vcpu(). 
> 
> With IGVM, this is called after igvm_reset_hold(). Given this ...
> 
> 
> > but from the looks of it that is too soon for
> > IGVM (in the reset case at least, not sure if it has any relevance at
> > initial boot), and it'll just get re-written later.
> > 
> > So your patch seems sufficient for IGVM, and as far as this patch...
> > 
> >> 
> >>> 
> >>> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> >>> index 411f28dde2..2ccda083eb 100644
> >>> --- a/accel/kvm/kvm-all.c
> >>> +++ b/accel/kvm/kvm-all.c
> >>> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
> >>>     * for confidential guest, this is the last possible place where we
> >>>     * can call synchronize_all_post_init() to sync all vcpu states to
> >>>     * kvm.
> >>> +     *
> >>> +     * That also means this is the last chance to reset vCPUs prior to
> >>> +     * relaunching the guest, so go ahead and do that here too since the
> >>> +     * normal reset that happens later will be too late for confidential VMs.
> >>>     */
> >>>    if (ms->cgs) {
> >>> +        CPUState *cpu;
> >>> +
> >>> +        CPU_FOREACH(cpu) {
> >>> +            cpu_reset(cpu);
> >>> +        }
> >>> +
> >>>        cpu_synchronize_all_post_init();
> >> 
> >> 
> >> I think when IGVM is used, we do not need to do either cpu_reset() or cpu_synchronize_all_post_init() here.
> > 
> > Yes, I think they can be gated behind !IGVM, with your patch to igvm_reset_hold
> > callback being the actual fix for the IGVM case.
> 
> Is explicitly calling cpu_reset() here still needed? 

The pc_machine_reset()-triggered reset happens, which leads to
sev_es_set_reset_vector() being called, which calls
sev_apply_cpu_context() to sync VMSA state back to the now-reset CPU
prior to launch_finish/mark_guest_state_protected().

However, nothing does cpu_synchronize_all_post_init() until after
mark_guest_state_protected(), so the measurement change still occurs.

The existing cpu_synchronize_all_post_init() is documented to be "the
last possible place where we can call synchronize_all_post_init()", so
if we assume that's accurate then the reset would need to happen some
time before that, which is why I added the explicit reset there.

However, the other option is to add a later synchronization point that
happens after the pc_machine_reset()-triggered reset, like your patch
does for IGVM case (which makes the comment in kvm_reset_vmfd() seem a
bit misleading).

'reset_hold' phase doesn't seem to be the right spot to move it to in
the SEV/non-IGVM case though, since there doesn't seem to be any
guarantee of ordering vs. the actual CPU reset...

> 
> > 
> > Though I wonder if it makes sense to implement an analogous
> > sev_reset_hold to cover the scenario in this patch in a similar manner
> > as you did.
> 
> There is already sev_handle_reset() to handle the reset case. This callback is called on reset.exit() plaze so all state is locked in at this point.

Yes, and that might be the better spot since we know it will happen
after pc_machine_reset()-triggered CPU reset, and we know that's where
mark_guest_state_protected() happens.

This would even cover the IGVM case, but only for SEV...

>  
> > 
> > I'm not sure who would still be relying on the
> > cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. TDX
> > maybe? I guess it would just become the defacto sync point for anyone
> > that doesn't implement a reset_hold callback.
> 
> Since we are regenerating the state of the vm, from KVM perspective it’s a new VM. So that is why reset_vmfd() needs to call cpu_sync just like it does when a new VM is started.

The IGVM sync, and the proposed movement of SEV/non-IGVM sync to 'exit'
phase would make it a noop for those cases though. Not a big deal, but
if we had something like a generic 'exit' phase callback for all CGS
implementations it seems like that would cover all cases including for
IGVM, with the existing sync at the end of qemu_system_reset() handling
all the non-Coco/CGS cases (including for IGVM)...

But there's no guarantee of that exit phase callback happening before
e.g. sev_handle_reset() where the VMSA sync happens, so maybe cleaning
up the code should be left as a separate follow-up...

ATM I'm leaning towards just doing this for v3 as a minimal fix for now:

  diff --git a/target/i386/sev.c b/target/i386/sev.c
  index 80c4263cff..738e7607b5 100644
  --- a/target/i386/sev.c
  +++ b/target/i386/sev.c
  @@ -2137,6 +2137,7 @@ static void sev_handle_reset(Object *obj, ResetType type)
           return;
       }
  
  +    cpu_synchronize_all_post_init();
       sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);

though it's a bit ugly that the kvm_reset_vmfd() sync and the one you're
adding in igvm_reset_hold() become redundant, so let me know if you
think we should do something a bit cleaner.

Thanks,

Mike

> 
> > 
> > Thanks,
> > 
> > Mike
> > 
> >> 
> >>>    }
> >>>    trace_kvm_reset_vmfd();
> >>> diff --git a/target/i386/sev.c b/target/i386/sev.c
> >>> index 604c2255ac..852899367c 100644
> >>> --- a/target/i386/sev.c
> >>> +++ b/target/i386/sev.c
> >>> @@ -139,6 +139,8 @@ struct SevCommonState {
> >>>    int sev_fd;
> >>>    SevState state;
> >>>    ResettableState reset_state;
> >>> +    uint32_t reset_addr;
> >>> +    bool reset_addr_valid;
> >>> 
> >>>    QTAILQ_HEAD(, SevLaunchVmsa) launch_vmsa;
> >>> };
> >>> @@ -2333,41 +2335,52 @@ static void initialize_vmsa(const CPUState *cpu, struct sev_es_save_area *vmsa)
> >>>    vmsa->rflags = env->eflags;
> >>> }
> >>> 
> >>> -static void sev_es_set_ap_context(uint32_t reset_addr)
> >>> +static void sev_es_set_ap_context(CPUState *cpu, uint32_t reset_addr)
> >>> {
> >>> -    CPUState *cpu;
> >>>    struct sev_es_save_area vmsa;
> >>>    SegmentCache cs;
> >>> 
> >>> +    if (cpu->cpu_index == 0) {
> >>> +        /* Do not update the BSP reset state */
> >>> +        return;
> >>> +    }
> >>> +
> >>>    cs.selector = 0xf000;
> >>>    cs.base = reset_addr & 0xffff0000;
> >>>    cs.limit = 0xffff;
> >>>    cs.flags = DESC_P_MASK | DESC_S_MASK | DESC_CS_MASK | DESC_R_MASK |
> >>>               DESC_A_MASK;
> >>> 
> >>> -    CPU_FOREACH(cpu) {
> >>> -        if (cpu->cpu_index == 0) {
> >>> -            /* Do not update the BSP reset state */
> >>> -            continue;
> >>> -        }
> >>> -        initialize_vmsa(cpu, &vmsa);
> >>> -        seg_to_vmsa(&cs, &vmsa.cs);
> >>> -        vmsa.rip = reset_addr & 0x0000ffff;
> >>> -        sev_set_cpu_context(cpu->cpu_index, &vmsa,
> >>> -                            sizeof(struct sev_es_save_area),
> >>> -                            0, &error_fatal);
> >>> -    }
> >>> +    initialize_vmsa(cpu, &vmsa);
> >>> +    seg_to_vmsa(&cs, &vmsa.cs);
> >>> +    vmsa.rip = reset_addr & 0x0000ffff;
> >>> +    sev_set_cpu_context(cpu->cpu_index, &vmsa,
> >>> +                        sizeof(struct sev_es_save_area),
> >>> +                        0, &error_fatal);
> >>> }
> >>> 
> >>> void sev_es_set_reset_vector(CPUState *cpu)
> >>> {
> >>>    if (sev_enabled()) {
> >>> -        sev_apply_cpu_context(cpu);
> >>> +        SevCommonState *sev_common =
> >>> +            SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> >>> +
> >>> +        /*
> >>> +         * For non-IGVM APs, update the CPUState fields relating to initial
> >>> +         * reset vector. For others (IGVM/BSP), the value will come directly
> >>> +         * from the VMSA.
> >>> +         */
> >>> +        if (sev_common->reset_addr_valid && cpu->cpu_index != 0) {
> >>> +            sev_es_set_ap_context(cpu, sev_common->reset_addr);
> >>> +        } else {
> >>> +            sev_apply_cpu_context(cpu);
> >>> +        }
> >>>    }
> >>> }
> >>> 
> >>> int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> >>> {
> >>> +    SevCommonState *sev_common;
> >>>    uint32_t addr;
> >>>    int ret;
> >>> 
> >>> @@ -2375,6 +2388,11 @@ int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> >>>        return 0;
> >>>    }
> >>> 
> >>> +    sev_common = SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
> >>> +    if (sev_common->reset_addr_valid) {
> >>> +        return 0;
> >>> +    }
> >>> +
> >>>    addr = 0;
> >>>    ret = sev_es_find_reset_vector(flash_ptr, flash_size,
> >>>                                   &addr);
> >>> @@ -2382,12 +2400,9 @@ int sev_es_save_reset_vector(void *flash_ptr, uint64_t flash_size)
> >>>        return ret;
> >>>    }
> >>> 
> >>> -    /*
> >>> -     * The reset vector is saved into a CPU context for each AP but not for
> >>> -     * the BSP. This is applied during guest startup or when the CPU is reset.
> >>> -     */
> >>>    if (addr) {
> >>> -        sev_es_set_ap_context(addr);
> >>> +        sev_common->reset_addr_valid = true;
> >>> +        sev_common->reset_addr = addr;
> >>>    }
> >>> 
> >>>    return 0;
> >>> -- 
> >>> 2.43.0
> 
> 

