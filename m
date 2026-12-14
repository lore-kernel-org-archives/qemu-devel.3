Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FCC606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EiDopXFB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HVTQnu0i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xczrQ-00047q-36; Mon, 14 Dec 2026 01:48:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xczrO-00047G-2q
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:48:34 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xczrL-0000iW-AK
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 01:48:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797230911;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
 b=EiDopXFBfRnT13J1XQVvavR5kiaED5OlUHCoaFa3a0W0LYF+LtKClrogBY/Kj+A5LVZ0Yx
 Ho9bJC4PaIKK+bkeGEds49m4aSTQ6/tox7s70E7+49s7+OmHFgl74u/qt1TLkQSWyaTNr/
 kFhAJOZRE35KYaYZGXyNtx5BiXklk2Q=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-463-YiQd9Y1oNqaKAT5ghJCGvQ-1; Mon, 14 Dec 2026 06:48:26 +0000
X-MC-Unique: YiQd9Y1oNqaKAT5ghJCGvQ-1
X-Mimecast-MFC-AGG-ID: YiQd9Y1oNqaKAT5ghJCGvQ_1797230905
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f052777c7cso42034465ad.0
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797230905; x=1797835705; darn=nongnu.org;
 h=content-type:mime-version:references:message-id:in-reply-to:subject
 :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
 b=HVTQnu0ih2lgNLgGavoS392aprmA7rMR8+h1IXqBnPcASgnaz8hq2vtJsdRyB0wXvy
 JS+E8KxA3PLJqI4BuulV64iflk0M3ijQ/ppgUHz7DPCN7DqFIUdw3YuSqswgVUjM1FfR
 RrR5v/AK4M8xeBQCf8ZVEwhLkdsSL4INtiSlBCgahkewyOHw743pQXrwKzFKcSdqNVFD
 qQzfUCV7Qo2tqA5Xclfem3pDKYElSQHL5rt5ZOTg6fJh2xML8OeOeBl21rfzDHXOTMqG
 2L9teIhSH3yr8YNpJMG/7pmVodE/jntj5Tw3xfsLfeezBC09mA/+T4lX508QDlwBycMq
 E09A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797230905; x=1797835705;
 h=content-type:mime-version:references:message-id:in-reply-to:subject
 :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=djvflAOkmjkFBhD/EGCHPfI8QBz//zYqMt2bLHKb5eU=;
 b=Jc0KLkxN/7/TwcmweTZQ1ewSTZnrKmob4VqHW6XWSTBoJCcUYxL+/KJnQwWW+6J7TY
 uKEhsGJHf+bPUqfKA4mg0LDfMPD5anvk1jpKc3DCHAwgbqH5HkZadBkrbovlzLExvfsb
 ZH7o3RuaQLTPUjtPHz+pLhhIvkijIjqDjBakldddoJV+7Se9o2Kmx4/V/R2PWfnym4nY
 i/wXgWBT0D6kiifgqIOApklBOi0DcLf3124ahwYL2jJWsgWYDycpyqJRhdR+0Um5V9HQ
 tTWuCvtlGw03O5C45cVLItPg1vTK+TlCZS0UYh23jpuFNILlD/LpuOdOme1c8gTKHYgl
 aKPw==
X-Gm-Message-State: AB4q+uFTCc7jw0utwjPfBlLOcz6Y9OyvosQaCk6eKDszzzy8Pbnpu0Pn
 PdkAqbkVc2sIvotWxPoe+XkCWuy9FxLcQtzQ7HpWf2pwJzpLsWZGNoU8GTrbjtPqc7kKNaywEFE
 rJbE+VyE5fdDP7e90kmLDVizeR1Zb4tD5nBaAbK35aMgk/4amVzn+60ma
X-Gm-Gg: AZFdTZfSq6NJdI2AYImeWVcVJDjUTVJn+i2KR/F8HLRcTcneHFkMWTOzJ6KkzCpElHi
 LdlQHZzK+18iyojqDLqMa3cI2aZzNS0QW9VeEtuoj7us1m2bVe5XtOAGDt0slbSXmwrsf1Tp/Pp
 8oblUvOQ4aFJOze3KOTWLzSAivEjIyizfxn2tLlD+zTwiDp1fjbHUdS/0zax2k1GL8OlBwk4QUX
 pGbNhl0ek/VLHGBpUOfINpqcii8tL+/sleNt784PY7G8bsdPNiHcmgaPfabyvhitS/Ztg9hrNrv
 rDWHHhxNNBFpYgcJOQ9XNJUE31PgrpNJgL1UzC+EPN+GM+3LRWLd2AQuTbemD39KgjUgEGA6MEl
 Cms2NaviDek3JczQ7ZQejvzbnTayh9iqzlZ8BPL6ijRKM+EsFgtX8G5MjCFuEH4F4SZRqnAIF32
 Qzw/EGS9xyHjTRK+IwFA==
X-Received: by 2002:a17:903:3885:b0:2ed:130f:869d with SMTP id
 d9443c01a7336-2f4a973bd4emr44164755ad.43.1797230905295; 
 Sun, 13 Dec 2026 22:48:25 -0800 (PST)
X-Received: by 2002:a17:903:3885:b0:2ed:130f:869d with SMTP id
 d9443c01a7336-2f4a973bd4emr44164605ad.43.1797230904689; 
 Sun, 13 Dec 2026 22:48:24 -0800 (PST)
Received: from fc40 ([106.219.132.68]) by smtp.googlemail.com with ESMTPSA id
 d9443c01a7336-2f4b2d6137esm33525435ad.1.2026.12.13.22.48.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:48:24 -0800 (PST)
Date: Mon, 14 Dec 2026 12:18:18 +0530 (IST)
From: Ani Sinha <anisinha@redhat.com>
To: Michael Roth <michael.roth@amd.com>
cc: qemu-devel <qemu-devel@nongnu.org>, qemu-stable@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Zhao Liu <zhao1.liu@intel.com>, kvm@vger.kernel.org
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across confidential
 reset
In-Reply-To: <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
Message-ID: <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="279738495-1539021022-1797230904=:650578"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--279738495-1539021022-1797230904=:650578
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT



On Fri, 11 Dec 2026, Michael Roth wrote:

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

Ah I see.

> The existing cpu_synchronize_all_post_init() is documented to be "the
> last possible place where we can call synchronize_all_post_init()", so
> if we assume that's accurate then the reset would need to happen some
> time before that, which is why I added the explicit reset there.
>
> However, the other option is to add a later synchronization point that
> happens after the pc_machine_reset()-triggered reset, like your patch
> does for IGVM case (which makes the comment in kvm_reset_vmfd() seem a
> bit misleading).

Correct. That comment should have been updated by my other patch that you
tested to something like
“The last possible place where we can call synchronize_all_post_init()
EXCEPT if booted using igvm"

>
> 'reset_hold' phase doesn't seem to be the right spot to move it to in
> the SEV/non-IGVM case though, since there doesn't seem to be any
> guarantee of ordering vs. the actual CPU reset...
>

Agreed.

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
> > > maybe?

No not TDX. I looked at this closely. That call
cpu_synchronize_all_post_init() at the end of kvm_reset_vmfd() call is
only for SEV-SNP. For TDX, it’s a NOOP because for TDX, kvm_init() does
kvm_mark_guest_state_protected(). Therefore, by the time this call is
made, the guest state is already protected. Thus
kvm_cpu_synchronize_post_init() just bails out without doing anything.

I guess it would just become the defacto sync point for anyone
> > > that doesn't implement a reset_hold callback.

I think any platform that needs it should implement a reset hold callback
going forward. There should not be a call to
cpu_synchronize_all_post_init() in platorm agnostic code.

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
> up the code should be left as a separate follow-up...

Therefore, the clean solution is to do this that will most likely solve
your problem and mine

diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
index 411f28dde2..2afdb2207d 100644
--- a/accel/kvm/kvm-all.c
+++ b/accel/kvm/kvm-all.c
@@ -2896,14 +2896,6 @@ static int kvm_reset_vmfd(MachineState *ms)
      * kvm fd has changed. Commit the irq routes to KVM once more.
      */
     kvm_irqchip_commit_routes(s);
-    /*
-     * for confidential guest, this is the last possible place where we
-     * can call synchronize_all_post_init() to sync all vcpu states to
-     * kvm.
-     */
-    if (ms->cgs) {
-        cpu_synchronize_all_post_init();
-    }
     trace_kvm_reset_vmfd();
     return ret;
 }
diff --git a/target/i386/sev.c b/target/i386/sev.c
index aee771f692..77d63fed03 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2083,6 +2083,15 @@ static void sev_handle_reset(Object *obj, ResetType type)
         return;
     }

+    /*
+     * when this function returns, the state of the vm including
+     * that of the vcpus are locked. Therefore, later when qemu_system_reset()
+     * is called, a call to cpu_synchronize_all_post_init() is skipped. Hence,
+     * this is the last opportunity to call cpu_synchronize_all_post_init() to
+     * sync vcpu state back into kvm. This call here covers both igvm and
+     * non-igvm vm initialization and reset cases.
+     */
+    cpu_synchronize_all_post_init();
     sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
     if (sev_es_enabled() && !sev_snp_enabled()) {
         sev_launch_get_measure(NULL, NULL);

I have tested the above for TDX. It does not break guest init or reset.
I have also asked Gerd to test this for his test case with IGVM and check
if it still fixed the issue he reported to me. I think we will.

We should test that for TDX both with IGVM and without, the above patch
would fix everything and we can drop the patch I sent earlier. If it does,
it should simplify everything.

--279738495-1539021022-1797230904=:650578--

