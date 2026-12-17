Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21609606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UR+amK2w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7eS-0007XY-FA; Thu, 17 Dec 2026 04:19:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xe7eP-0007Wt-9x
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:19:49 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xe7eM-0003iM-4m
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:19:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797499184;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=7fmrDbfmd7U0vWQ7xo5kf/B+YEpKAvkA4B3+YjTT1vU=;
 b=UR+amK2w5k1UglCGeWn9b+JUbayt7ydcYlHwkiMf+0UXyKlpWHfPCsR69c4mvbernMOywS
 ByEjQPuUX0jHQ8wCF66JPGiNfUIqdCddTHxx9X5mCphlrmTc7vI724i/SiYJRPwpz4Ozm8
 4ntRm8bjXiiWByH2i+jrPMmmSPRvN00=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-168-eGUfzNXlPsSahrdXGHDq_w-1; Thu,
 17 Dec 2026 09:19:41 +0000
X-MC-Unique: eGUfzNXlPsSahrdXGHDq_w-1
X-Mimecast-MFC-AGG-ID: eGUfzNXlPsSahrdXGHDq_w_1797499179
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 685641956044; Thu, 17 Dec 2026 09:19:38 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C974D1800447; Thu, 17 Dec 2026 09:19:34 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:19:31 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>
Subject: Re: [RFC PATCH 06/20] target/ppc/cpu: Register "host" CPU core type
 dynamically at runtime
Message-ID: <ayOpIwMkc4XmPPBQ@redhat.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
 <20261216220106.1475167-7-uverma@linux.ibm.com>
 <44eeab5b-11d1-4ef2-8672-acdb60580351@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <44eeab5b-11d1-4ef2-8672-acdb60580351@oss.qualcomm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 03:51:35PM -0800, Pierrick Bouvier wrote:
> On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> > The "host" core type was statically registered under CONFIG_KVM.
> > To remove the CONFIG_KVM ifdef, register it dynamically via new
> > kvmppc_host_cpu_type_available() callback function in is_available field
> > in CPU core TypeInfo.
> > 
> > AI-used-for: code
> > Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> > ---
> >  hw/ppc/spapr_cpu_core.c | 10 +++++++---
> >  target/ppc/cpu_init.c   |  8 +++++---
> >  target/ppc/kvm-stub.c   |  5 +++++
> >  target/ppc/kvm.c        |  5 +++++
> >  target/ppc/kvm_ppc.h    |  2 ++
> >  5 files changed, 24 insertions(+), 6 deletions(-)
> > 
> > diff --git a/hw/ppc/spapr_cpu_core.c b/hw/ppc/spapr_cpu_core.c
> > index 9a9351991c..31fa962528 100644
> > --- a/hw/ppc/spapr_cpu_core.c
> > +++ b/hw/ppc/spapr_cpu_core.c
> > @@ -412,9 +412,13 @@ static const TypeInfo spapr_cpu_core_type_infos[] = {
> >      DEFINE_SPAPR_CPU_CORE_TYPE("power9_v2.2"),
> >      DEFINE_SPAPR_CPU_CORE_TYPE("power10_v2.0"),
> >      DEFINE_SPAPR_CPU_CORE_TYPE("power11_v2.0"),
> > -#ifdef CONFIG_KVM
> > -    DEFINE_SPAPR_CPU_CORE_TYPE("host"),
> > -#endif
> > +    {
> > +        .parent = TYPE_SPAPR_CPU_CORE,
> > +        .class_data = POWERPC_CPU_TYPE_NAME("host"),
> > +        .class_init = spapr_cpu_core_class_init,
> > +        .name = SPAPR_CPU_CORE_TYPE_NAME("host"),
> > +        .is_available = kvmppc_host_cpu_type_available,
> 
> Fine for now, but is_available is about to be removed:
> https://lore.kernel.org/qemu-devel/20261216154249.1633998-1-berrange@redhat.com/
> Rationale is to declare targets statically instead of a dynamic callback.
> 
> In this case, it doesn't fit, since CONFIG_KVM is a combination of host
> + target + configure (we might use --disable-kvm).

This is still primarily a build time check - KVM + build arch.

> I pinged Daniel on patch deleting is_available.
> 
> The solution I see for now is extracting the QOM host type definition in
> a separate file ("cpu-host.c") that is only added in build if CONFIG_KVM
> is set. By doing this, we move things from C file to build system, where
> we can consume KConfig values.

The problem is that CONFIG_KVM merely indicates that KVM is enabled
for the current build target, but '#ifdef CONFIG_KVM' doesn't tell
you if the current build target is PPC.

IOW, we need to use

  #if defined(CONFIG_KVM) && defined(__powerpc64__)

if we want something less verbose, we could have meson.build
define a new  CONFIG_KVM_<arch> for each arch with KVM and
set that as appropriate.

Then, the CPU models need to implement the TargetSpecific
interface to have the final runtime check component.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


