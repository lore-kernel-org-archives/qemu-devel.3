Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94425606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jCjsuxNv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXr6-0001b8-Hf; Fri, 18 Dec 2026 08:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeXr5-0001ab-At
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:18:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeXr3-0006RN-LD
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:18:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797599916;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=6qFzdv7aUdgfun8nntdEsgBs3OlCR4IHaVXdd8/49T0=;
 b=jCjsuxNvHR3D4Rk/nMbVxIuNt7EAH6H1lBxVd/g1+ASoGUokQRa7SX3NRW2tNeOxDCFyrf
 MGn+Rhli61nYMFrgyJep+nQVPYCPL43146XZAGRY8QgQFBSbRdaGSHq3Mz3JmZXqzhVbax
 6nlSi6DOTBogS832Z1xjIB+/1iH8YWw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-227-QhPyjVvaNRCE-jQp9IEtNA-1; Fri,
 18 Dec 2026 13:18:32 +0000
X-MC-Unique: QhPyjVvaNRCE-jQp9IEtNA-1
X-Mimecast-MFC-AGG-ID: QhPyjVvaNRCE-jQp9IEtNA_1797599911
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AFB951800476; Fri, 18 Dec 2026 13:18:30 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id A69C53001449; Fri, 18 Dec 2026 13:18:29 +0000 (UTC)
Date: Fri, 18 Dec 2026 13:18:26 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Alex =?utf-8?Q?Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Subject: Re: [PATCH 21/27] hw: mark buses as secure if used from secure
 machines
Message-ID: <ayUyogEHupfDyXBj@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-22-berrange@redhat.com>
 <CAFEAcA_GUNU9B7GJ2fAqNnrzxP+tHpOxFzpeqikY+S7WcZRdJg@mail.gmail.com>
 <CAFEAcA8sidwNpXxMh=CEXinSeZn1RaHonDYpTRBOrxkxPOB5LQ@mail.gmail.com>
 <ayUnCSJvgiWHlIjo@redhat.com> <87tskaag77.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87tskaag77.fsf@draig.linaro.org>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:09:16PM +0000, Alex Bennée wrote:
> Daniel P. Berrangé <berrange@redhat.com> writes:
> 
> > On Fri, Dec 18, 2026 at 11:53:50AM +0000, Peter Maydell wrote:
> >> On Fri, 18 Dec 2026 at 11:52, Peter Maydell <peter.maydell@linaro.org> wrote:
> >> >
> >> > On Fri, 18 Dec 2026 at 11:18, Daniel P. Berrangé <berrange@redhat.com> wrote:
> >> > >
> >> > > A number of buses are used by default as built-ins from machine
> >> > > types that are marked as secure. By extension these buses must
> >> > > be considered secure, so mark them explicitly.
> >> > >
> >> > > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> >> > > ---
> >> > >  hw/block/fdc.c              | 1 +
> >> > >  hw/i2c/core.c               | 1 +
> >> > >  hw/ide/ide-bus.c            | 1 +
> >> > >  hw/isa/isa-bus.c            | 1 +
> >> > >  hw/nvram/fw_cfg-interface.c | 1 +
> >> > >  hw/ppc/spapr_vio.c          | 1 +
> >> > >  hw/s390x/css-bridge.c       | 1 +
> >> > >  hw/s390x/event-facility.c   | 1 +
> >> > >  hw/s390x/virtio-ccw.c       | 1 +
> >> > >  hw/scsi/scsi-bus.c          | 1 +
> >> > >  hw/usb/bus.c                | 1 +
> >> > >  11 files changed, 11 insertions(+)
> >> > >
> >> > > diff --git a/hw/block/fdc.c b/hw/block/fdc.c
> >> > > index 3809f1a754b..6b5c038a4eb 100644
> >> > > --- a/hw/block/fdc.c
> >> > > +++ b/hw/block/fdc.c
> >> > > @@ -80,6 +80,7 @@ static const TypeInfo floppy_bus_info = {
> >> > >      .name = TYPE_FLOPPY_BUS,
> >> > >      .parent = TYPE_BUS,
> >> > >      .instance_size = sizeof(FloppyBus),
> >> > > +    .secure = true,
> >> > >  };
> >> >
> >> >
> >> > TYPE_FLOPPY_DRIVE isn't marked secure -- does the
> >> > bus type really need to be marked secure ?
> >> 
> >> 
> >> Oh, wait, that happens in patch 9. It's unfortunate that
> >> the floppy code needs to be on the security boundary but I
> >> guess that's necessary for x86 for historical reasons.
> >
> > Yeah, it is enabled by default in the x86 machine types.
> 
> Both of them? It's a bit hard to follow because I don't see
> TYPE_FLOPPY_* referenced when grepping.

Ok, now you made me check :-)  It is actually only in i440fx,
not in q35.

Flow is

  pc_basic_device_init -> pc_superio_init -> isa_new(TYPE_ISA_FDC);

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


