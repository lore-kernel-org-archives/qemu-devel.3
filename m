Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8445D606A6BE
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KNdccExh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7nb-0007O2-I9; Thu, 17 Dec 2026 04:29:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xe7nY-0007Kx-MW
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:29:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xe7nW-0002UV-5L
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:29:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797499753;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=IyV1SrgQljZoFvgIJGcciCwGUSKusoKJERmQTQKeLRI=;
 b=KNdccExh1fneB7wLpww8cmq6p1G3Vqx3xdZqLGSuYozZFO3a/On17ynJ45orTkwn2rIoZN
 l1y/Wrj5wRlFWzhZdpZkct5qEXGxxAKwKDI92sODpAS0bZc37hMEsWVMncxYRIJX041WfI
 J+m2pQKQLANHYBmF09MKnkXk2VjpSIk=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-308--sNeECtDNOKBMu3-G9Qaqw-1; Thu,
 17 Dec 2026 09:29:09 +0000
X-MC-Unique: -sNeECtDNOKBMu3-G9Qaqw-1
X-Mimecast-MFC-AGG-ID: -sNeECtDNOKBMu3-G9Qaqw_1797499747
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AA4F3180047F; Thu, 17 Dec 2026 09:29:07 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5FA5618004F5; Thu, 17 Dec 2026 09:29:06 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:29:03 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Yonggang Luo <luoyonggang@gmail.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v3 47/49] hw/pci: unconditionally expose the 'loadparm'
 property
Message-ID: <ayOrX8ctfzWSHktW@redhat.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-48-berrange@redhat.com>
 <CAE2XoE-y-CHkbDsdOs_SKpma8iT8MFcnh80T8OX6CT5mEUyHwg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE2XoE-y-CHkbDsdOs_SKpma8iT8MFcnh80T8OX6CT5mEUyHwg@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:00:54AM +0800, Yonggang Luo wrote:
> On Wed, Dec 16, 2026 at 11:44 PM Daniel P. Berrangé <berrange@redhat.com> wrote:
> >
> > From: Yonggang Luo <luoyonggang@gmail.com>
> >
> > With the multi-target work, the goal is to move to a single
> > unified QOM tree that applies universally across all targets.
> > This complements the migration away from instance level
> > properties to class level properties, which again aims to
> > ensure a statically defined stable QOM object model for each
> > class.
> >
> > This requires that properties are either unconditionally
> > registered in the class, with invalid options rejected
> > at runtime (for example, during realize()), or that distinct
> > subclasses are used for specialized use cases that need a
> > distinct impl for some targets.
> >
> > It is harmless to have the 'loadparm' property registered
> > unconditionally so take the simple option.
> >
> > Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> > [DB: check load param support on the machine instead
> >      of using 'target_s390x()']
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  hw/pci/pci.c | 19 +++++++++++--------
> >  1 file changed, 11 insertions(+), 8 deletions(-)
> >
> > diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> > index 57072590b11..800c40ba2b9 100644
> > --- a/hw/pci/pci.c
> > +++ b/hw/pci/pci.c
> > @@ -54,6 +54,7 @@
> >  #include "qemu/cutils.h"
> >  #include "pci-internal.h"
> >  #include "qapi/qapi-builtin-type-infos.h"
> > +#include "hw/s390x/load-parm.h"
> >
> >  #include "hw/xen/xen.h"
> >  #include "hw/i386/kvm/xen_evtchn.h"
> > @@ -2893,6 +2894,11 @@ static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
> >  {
> >      void *lp_str;
> >
> > +    if (!machine_supports_load_parm()) {
> > +        error_setg(errp, "'loadparm' is not supported on this machine type");
> > +        return;
> > +    }
> 
> this seems I am try to avoid before？ avoid acesses machine as it will
> not present here, as we are trying to defer the target selection with
> machine selection, if machine is selected, then the target is decided,
> so we circle back. My way(patch) is tested along with the defer select
> target with selection of machine.

How about we put the check in pci_qdev_realize() 


With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


