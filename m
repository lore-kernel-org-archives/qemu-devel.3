Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CC5606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 13:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2phWN6Zh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcjLg-0007fa-JI; Sun, 13 Dec 2026 08:10:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjLE-0007XZ-4A; Sun, 13 Dec 2026 08:10:17 -0500
Received: from mail-northcentralusazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c105::5] helo=CH5PR02CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Michael.Roth@amd.com>)
 id 1xcjLB-0002XX-CT; Sun, 13 Dec 2026 08:10:15 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HZB8cW6SFshLXSUFSehE5ku5FdasioOBe5TKHZvZRt9wl0FTeI/U04B6if8iq1ZUWlDQ50SnmaiGZQN11kUACsoV40noCM3oKOf2jXGHDDnntnhSKMR9BxhwxpE2XbwL83HgYvRlecP9hZNWPdrgtIc96DYQfPgeB/qfaHK6lwSDcaI6Le4YE7IMYJzzLfFE/PyjwHKgncN5Axx+DNWN/u+U6u3szGze8JUPOaqM+8VSwpXQd7txmb06saY0X4knAFwjRrapVvaCUmgMmiK8yOkZFnz0c0cQvB3qE/T85d42kAvI8gbCIW2UJN/6VQLO1tPqzAMlAk49KLkzhdywsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YR2KS0LI8j/Wz55hhZKTjzpD4uprIwHax8Gc0uEVe4w=;
 b=OBPCOFW9C4VQqKi6v4V9hqch++Aaf6BS5cd41kICqVTfRnm8dPTagdt0T/0E01QulOW3G07jy1zFtIbryFCTrIEtwuvY1wTUE9OYq6FLeRiUiwTqvY4yHVSb8VWuMsWuAZwvpMehdbuBWKGLWiuygsIevcudCTNufh0nCUKahC31JoyrSdOPC/56IUmghekJMCGn7EYO7vUATWqZv3um2jbMtAAyW3YUx/ZqgX6YwWD1OVzvhYZ04TiQWZ7QDOunWZw9d7HgjpXlklz8wAj0WKa/jNZ57M1zoomOMakQZVbp7tHcP93GhZjUcUf/Sh7jPfmGryhdqI/hJgkeyKu5Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=redhat.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YR2KS0LI8j/Wz55hhZKTjzpD4uprIwHax8Gc0uEVe4w=;
 b=2phWN6Zhnm2XGvg2tjwuB3s4Cvqu+c/8QkaiIXtbfXJd6cY9q++j5Du1T72Mn6P0YPT1TVYD1hKsqOdFBOo57mkth0mNbI021cdGzthalnmKVeYCfc3vxEh4PKRxNZHT8IeTl7H20lqiLUhwYmlsTYtLsiSjOq8woyBa1BBfPtk=
Received: from CH2PR20CA0014.namprd20.prod.outlook.com (2603:10b6:610:58::24)
 by IA4PR12MB932075.namprd12.prod.outlook.com (2603:10b6:207:12d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 13:10:03 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:58:cafe::2f) by CH2PR20CA0014.outlook.office365.com
 (2603:10b6:610:58::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:10:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:10:03 +0000
Received: from localhost (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 17:22:33 -0600
Date: Fri, 11 Dec 2026 17:21:51 -0600
From: Michael Roth <michael.roth@amd.com>
To: Ani Sinha <anisinha@redhat.com>
CC: qemu-devel <qemu-devel@nongnu.org>, <qemu-stable@nongnu.org>, "Paolo
 Bonzini" <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, "Zhao
 Liu" <zhao1.liu@intel.com>, <kvm@vger.kernel.org>
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
Message-ID: <mahe6c2ynbayzzqxystyf2mwwhxg3lpfgqlrjxhsz4pk6c2ci2@7svv4cythxqx>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|IA4PR12MB932075:EE_
X-MS-Office365-Filtering-Correlation-Id: c30aab4e-d599-47df-b60c-08df591a66cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|30052699003|376014|36860700016|23010399003|82310400026|56012099006|4143699003|11063799006|5023799004|6133799003|22082099003|18002099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Jf/QPFOA7TCmI+K2DD04FHrujpTUP/ncbHihXtPd8OM7DsFzyLLCuHtVFedijjrWsUiCwSm5InsTKAl6q9ZDgjqiOpnv/r+Q8b0pntcxyau2XzYje3jwjr79eKPWM+bxDU0KIvXIuVzXWQD+AsTmPV9hmbfja6hOGGuQlouoqvewofvaI1moPtSSwPIQUynteYbseiaCg4kzsoepik5dXcCvBYZ4tqKthT3OpdPhaBU9izP2YKBsoxhlhI7Uuoz1cEqdKNkIud0yjF033LJezREjwKtjbZ7dLClQQqHidPHUuM8tsO3nM/TehBOftaXmVHdAX027MbdVJMUwYK6cj+e2mOJFD2wNR0kT4CxluWCMuxNcaMgaLQtgcfdi7AQAPbYvABsY63SWVIhI0GY3WLcKp/73TNu+3LVoeJqx7ICm2sv3PAGZSpsTsPg5rGY+yviL2zU29gUgDQV51lPV+1DSj97hIIRxtV7lAkqyX93d6I420K/dv8N8qqCDRPD5tl5hYN7dJc2m8mv6li0YpQiL8hX2aSOGLeWEqcmng5+rD3pWpXkHOOgOsAIARHyhFMhomDPgXpDzLEARGSnSbdXoVnDi//O28vvP9edxv9WkOkWDbJrDj/cyZLc8gLh+d8hlmZTKqQay0XUgUiU1hnhJKxFbU65c8yZvT7XsQBg=
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb09.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(30052699003)(376014)(36860700016)(23010399003)(82310400026)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MxK92a1luWVlY6mBh9JP7q7vVSJmPt1+melT3iqknRLlwtrsGg4TG+NuOL2QbvzaUWbMT2g3zqNHeEuwsKQ2h/+7NDvy9TR/ryNCxazEX6Kjom4vaNHBOx3QyHpoyv+R2GKwv5kvrfLVk6kjdAK2sVq2aY8XHCeaVgTEHPaivzTgWMAqocoyfpIxt6xPDdZUYt5NYZU5DmLhjKkgiGgI969EJnHMjK7IKu34kCqn+JOiMg2BKNkeA9cn+hjE8AAgwOPaVYP4JBjVapdCy2EXCEQ2YpIzD9SRfp74p1dqLe3cVqX4pifzH67Jt00k/IgsJ8qi2Z3Jp20VlGq7qunIMXvHkLVu4PGu4nYRE2KDvvokVQT3X61tJSzCbTI3x9dYfXxa3MlbgfradJzD6JjG8hnHosUnwqF2dgy55v/4i5b8D7qaHrTmM3roo55M0AkD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:10:03.8123 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c30aab4e-d599-47df-b60c-08df591a66cd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB932075
Received-SPF: pass client-ip=2a01:111:f403:c105::5;
 envelope-from=Michael.Roth@amd.com;
 helo=CH5PR02CU005.outbound.protection.outlook.com
X-Spam_score_int: -33
X-Spam_score: -3.4
X-Spam_bar: ---
X-Spam_report: (-3.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:49:35PM -0600, Michael Roth wrote:
> On Fri, Dec 11, 2026 at 01:05:34PM +0530, Ani Sinha wrote:
> > 
> > 
> > > On 10 Dec 2026, at 11:29 AM, Michael Roth <michael.roth@amd.com> wrote:
> > > 
> > > On Wed, Dec 09, 2026 at 04:52:32PM +0530, Ani Sinha wrote:
> > >> Hi Michael,
> > > 
> > > Hi Ani,
> > > 
> > >> 
> > >>> On 9 Dec 2026, at 12:11 AM, Michael Roth <michael.roth@amd.com> wrote:
> > >>> 
> > >>> Currently the reset vector for APs (non-boot vCPUs) is scanned for (in
> > >>> the OVMF firmware binary) in sev_es_save_reset_vector(), which saves the
> > >>> result in the AP's VMSA structure, along with the vCPU's reset-time
> > >>> register state. sev_es_set_reset_vector() will then later sync that
> > >>> VMSA state to the actual vCPU state prior to launching the guest. So the
> > >>> guest launches with the vCPUs in the expected reset state, and the
> > >>> measurement of that register state as recorded by the host will match
> > >>> the expected measurement based on the VMSA values.
> > >>> 
> > >>> However, on confidential reset, the firmware will be reloaded and
> > >>> re-scanned for the reset vector via sev_es_save_reset_vector(), which
> > >>> will then be sync'd into the VMSA for the vCPU along with all the rest
> > >>> of the vCPU registers. However, the vCPU will not be in a reset state at
> > >>> this point, so stale register values from before the reset will be
> > >>> stored into the VMSA. Then when sev_es_set_reset_vector() is called
> > >>> later, these stale VMSA values will be synced back to the vCPU register
> > >>> state prior to re-launching the guest. This causes the measurement to
> > >>> potentially change after each reset, which is generally a fatal
> > >>> situation for the guest owner.
> > >>> 
> > >>> Fix this by 1) no longer relying on the VMSA to store the reset vector
> > >>> and instead storing it in the sev-es-guest/sev-snp-guest object common
> > >>> state, and 2) always doing an explicit reset of the vCPU before
> > >>> initializing a fresh VMSA structure so that the VMSA will contain the
> > >>> reset-time vCPU state just like it did for the boot-time launch of the
> > >>> guest.
> > >>> 
> > >> 
> > >> I can see what you are trying to do. I am wondering how this works with IGVM with respect to the reset.
> > >> Recently I sent a patch there to fix cpu state not getting pushed into KVM
> > >> 
> > >> https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01611.html
> > >> 
> > >> Do we need to do anything else here?
> > > 
> > > It sounds like in your case you needed to defer all the way till the end
> > > of igvm_reset_hold() in order to load in the final VMSA state to the
> > > vCPU before syncing to KVM (via sev_apply_cpu_context(cpu)).
> > > 
> > > I saw that IGVM was still calling the sev_apply_cpu_context() via
> > > sev_es_set_reset_vector(),
> > 
> > With or without IGVM, I see this code path being called on SEV-SNP reset:
> > 
> > pc_machine_reset() -> cpu_reset() -> device_cold_reset() -> x86_cpu_reset_hold() -> kvm_arch_reset_vcpu(). 
> > 
> > With IGVM, this is called after igvm_reset_hold(). Given this ...
> > 
> > 
> > > but from the looks of it that is too soon for
> > > IGVM (in the reset case at least, not sure if it has any relevance at
> > > initial boot), and it'll just get re-written later.
> > > 
> > > So your patch seems sufficient for IGVM, and as far as this patch...
> > > 
> > >> 
> > >>> 
> > >>> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> > >>> index 411f28dde2..2ccda083eb 100644
> > >>> --- a/accel/kvm/kvm-all.c
> > >>> +++ b/accel/kvm/kvm-all.c
> > >>> @@ -2900,8 +2900,18 @@ static int kvm_reset_vmfd(MachineState *ms)
> > >>>     * for confidential guest, this is the last possible place where we
> > >>>     * can call synchronize_all_post_init() to sync all vcpu states to
> > >>>     * kvm.
> > >>> +     *
> > >>> +     * That also means this is the last chance to reset vCPUs prior to
> > >>> +     * relaunching the guest, so go ahead and do that here too since the
> > >>> +     * normal reset that happens later will be too late for confidential VMs.
> > >>>     */
> > >>>    if (ms->cgs) {
> > >>> +        CPUState *cpu;
> > >>> +
> > >>> +        CPU_FOREACH(cpu) {
> > >>> +            cpu_reset(cpu);
> > >>> +        }
> > >>> +
> > >>>        cpu_synchronize_all_post_init();
> > >> 
> > >> 
> > >> I think when IGVM is used, we do not need to do either cpu_reset() or cpu_synchronize_all_post_init() here.
> > > 
> > > Yes, I think they can be gated behind !IGVM, with your patch to igvm_reset_hold
> > > callback being the actual fix for the IGVM case.
> > 
> > Is explicitly calling cpu_reset() here still needed? 
> 
> The pc_machine_reset()-triggered reset happens, which leads to
> sev_es_set_reset_vector() being called, which calls
> sev_apply_cpu_context() to sync VMSA state back to the now-reset CPU
> prior to launch_finish/mark_guest_state_protected().
> 
> However, nothing does cpu_synchronize_all_post_init() until after
> mark_guest_state_protected(), so the measurement change still occurs.
> 
> The existing cpu_synchronize_all_post_init() is documented to be "the
> last possible place where we can call synchronize_all_post_init()", so
> if we assume that's accurate then the reset would need to happen some
> time before that, which is why I added the explicit reset there.
> 
> However, the other option is to add a later synchronization point that
> happens after the pc_machine_reset()-triggered reset, like your patch
> does for IGVM case (which makes the comment in kvm_reset_vmfd() seem a
> bit misleading).
> 
> 'reset_hold' phase doesn't seem to be the right spot to move it to in
> the SEV/non-IGVM case though, since there doesn't seem to be any
> guarantee of ordering vs. the actual CPU reset...
> 
> > 
> > > 
> > > Though I wonder if it makes sense to implement an analogous
> > > sev_reset_hold to cover the scenario in this patch in a similar manner
> > > as you did.
> > 
> > There is already sev_handle_reset() to handle the reset case. This callback is called on reset.exit() plaze so all state is locked in at this point.
> 
> Yes, and that might be the better spot since we know it will happen
> after pc_machine_reset()-triggered CPU reset, and we know that's where
> mark_guest_state_protected() happens.
> 
> This would even cover the IGVM case, but only for SEV...
> 
> >  
> > > 
> > > I'm not sure who would still be relying on the
> > > cpu_synchronize_all_post_init() in kvm_reset_vmfd() at that point. TDX
> > > maybe? I guess it would just become the defacto sync point for anyone
> > > that doesn't implement a reset_hold callback.
> > 
> > Since we are regenerating the state of the vm, from KVM perspective it’s a new VM. So that is why reset_vmfd() needs to call cpu_sync just like it does when a new VM is started.
> 
> The IGVM sync, and the proposed movement of SEV/non-IGVM sync to 'exit'
> phase would make it a noop for those cases though. Not a big deal, but
> if we had something like a generic 'exit' phase callback for all CGS
> implementations it seems like that would cover all cases including for
> IGVM, with the existing sync at the end of qemu_system_reset() handling
> all the non-Coco/CGS cases (including for IGVM)...
> 
> But there's no guarantee of that exit phase callback happening before
> e.g. sev_handle_reset() where the VMSA sync happens, so maybe cleaning

Sorry, I meant "where the measurement and sync to KVM happens" (the reset
handles the VMSA sync for SEV/non-IGVM to initialize reset vector)

-Mike

