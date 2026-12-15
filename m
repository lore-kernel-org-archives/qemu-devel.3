Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D294606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GBf1nUxG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdRCs-0001Cw-2G; Tue, 15 Dec 2026 07:00:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xdRCm-0001CQ-J5
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:00:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xdRCk-0001b0-Gn
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:00:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797336024;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JWN0JUOD8tEO5hBLC3LAl2G19kwit0eXPc4DssyizaQ=;
 b=GBf1nUxG5KUZYMgrwjjcdTqJaBclMFIPnnAYBErNS5VlIRqWAzU/r4X1qTljqnFXJ6tONF
 JL8TtH50WDaP1WeQIW8u0WAUYBY0SxY5sZNdytshlZehtQfG9Qig4lfkkkI1VTQZVlY6ZZ
 9/UQuvvcngqPgLaR6U1GuVI+1CMTH+E=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-636-P_6NGKjZMJOh4XbyKuQIFQ-1; Tue,
 15 Dec 2026 12:00:20 +0000
X-MC-Unique: P_6NGKjZMJOh4XbyKuQIFQ-1
X-Mimecast-MFC-AGG-ID: P_6NGKjZMJOh4XbyKuQIFQ_1797336019
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D8FE719560B9; Tue, 15 Dec 2026 12:00:18 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 721F03000F09; Tue, 15 Dec 2026 12:00:17 +0000 (UTC)
Date: Tue, 15 Dec 2026 12:00:14 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Yonggang Luo <luoyonggang@gmail.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v2 39/48] hw/or1k: declare or1k machine target
Message-ID: <ayErzr3rx2FrVqJf@redhat.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-40-berrange@redhat.com>
 <CAE2XoE_W5Nk-aJNuRpFawJNWLSMd4Rk+ww_qt9x1xeKpjhy9Zg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE2XoE_W5Nk-aJNuRpFawJNWLSMd4Rk+ww_qt9x1xeKpjhy9Zg@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:41:43PM +0800, Yonggang Luo wrote:
> On Fri, Dec 11, 2026 at 8:41 PM Daniel P. Berrangé <berrange@redhat.com> wrote:
> >
> > This prevents creation of or1k machines unless the current selected
> > target is or1k and enables removal of the 'is_available' callback.
> >
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  hw/or1k/virt.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/hw/or1k/virt.c b/hw/or1k/virt.c
> > index 579acdedfa6..1113aa26dbd 100644
> > --- a/hw/or1k/virt.c
> > +++ b/hw/or1k/virt.c
> > @@ -29,6 +29,7 @@
> >  #include "system/qtest.h"
> >  #include "system/reset.h"
> >  #include "qom/object_interfaces.h"
> > +#include "qemu/base-arch-defs.h"
> >
> >  #include <libfdt.h>
> >
> > @@ -548,11 +549,13 @@ static void openrisc_virt_machine_init(ObjectClass *oc, const void *data)
> >  {
> >      MachineClass *mc = MACHINE_CLASS(oc);
> >      AliasedClass *alc = ALIASED_CLASS(oc);
> > +    TargetSpecificClass *tsc = TARGET_SPECIFIC_CLASS(oc);
> >      static const char *const aliases[] = {
> >          MACHINE_TYPE_NAME("virt"), NULL,
> >      };
> >
> >      alc->aliases = aliases;
> > +    tsc->targets = QEMU_ARCH(OR1K);
> 
> 
> Maybe this is worth a helper function such as
> machine_set_targets(ObjectClass *oc, uint64_t targets);
> As we would have many uses of it. And with this function we can
> restrict TargetSpecificClass for machines only?

This wasn't intended to be restricted to machines only. The current
filtering only gets wired up for machines, but it would be in scope
for adding to devices too in future, if we identify a need for
filtering devices in a similar manner.

> 
> 
> >      mc->desc = "or1k virtual machine";
> >      mc->init = openrisc_virt_init;
> >      mc->max_cpus = VIRT_CPUS_MAX;
> > @@ -565,7 +568,6 @@ static const TypeInfo or1ksim_machine_typeinfo = {
> >      .parent     = TYPE_MACHINE,
> >      .class_init = openrisc_virt_machine_init,
> >      .instance_size = sizeof(OR1KVirtState),
> > -    .is_available = target_or1k,
> >  };
> >
> >  static void or1ksim_machine_init_register_types(void)
> > --
> > 2.56.1
> >
> 
> 
> -- 
>          此致
> 礼
> 罗勇刚
> Yours
>     sincerely,
> Yonggang Luo
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


