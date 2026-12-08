Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B83606A32F
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ClE2M/vR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xau1R-0007rt-QM; Tue, 08 Dec 2026 07:10:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xau1Q-0007rk-N6
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 07:10:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xau1N-0003Ex-Fh
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 07:10:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796731813;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=K9joM42FSMxFuxzSRx4hbEwTUUk/CztMJJU9p6lU+eo=;
 b=ClE2M/vRDRSkH7jX8ajuq+kl6PTW7OhsHtKpAjIClDYGhhGFsum6gxjrO6JW/fURip/Noh
 ojQV7gIMiDgWjGz9TtrmilZlbAcUGoj7Jr5hed7iHUQsGXCZSNSu2njBVlr3W7ASlM79cQ
 JRmLdpM0PDxmWhe9t+nz/zsZ/Gnglwc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-173-ug-6Hlp5PHOADWJ-FLiaGA-1; Tue,
 8 Dec 2026 12:10:08 +0000
X-MC-Unique: ug-6Hlp5PHOADWJ-FLiaGA-1
X-Mimecast-MFC-AGG-ID: ug-6Hlp5PHOADWJ-FLiaGA_1796731807
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 12AA01920C42; Tue,  8 Dec 2026 12:10:07 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AF7A91801419; Tue,  8 Dec 2026 12:10:05 +0000 (UTC)
Date: Tue, 8 Dec 2026 12:10:02 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>, Yonggang Luo <luoyonggang@gmail.com>
Subject: Re: [PATCH 46/48] hw/pci: unconditionally expose the 'loadparm'
 property
Message-ID: <axfzmoTOGTvn7dwp@redhat.com>
References: <20261112133054.1977618-1-berrange@redhat.com>
 <20261112133054.1977618-47-berrange@redhat.com>
 <88177cf4-c8b0-41b2-b9f3-59561cb873e9@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <88177cf4-c8b0-41b2-b9f3-59561cb873e9@oss.qualcomm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:07:39PM +0100, Philippe Mathieu-Daudé wrote:
> On 12/11/26 14:30, Daniel P. BerrangÃ© wrote:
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
> > Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
> > Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> > ---
> >   hw/pci/pci.c | 18 ++++++++++--------
> >   1 file changed, 10 insertions(+), 8 deletions(-)
> > 
> > diff --git a/hw/pci/pci.c b/hw/pci/pci.c
> > index d8b117799f3..32049394691 100644
> > --- a/hw/pci/pci.c
> > +++ b/hw/pci/pci.c
> > @@ -2889,6 +2889,11 @@ static void pci_qdev_property_set_loadparm(Object *obj, const char *value,
> >   {
> >       void *lp_str;
> > +    if (!target_s390x()) {
> 
> It happens s390-ccw-virtio is the only s390x machine, but what we
> really want to check here is the machine being used (s390-ccw-virtio),
> not the target (s390x).
> 
> Same comment for following patch (scsi).

I'm not entirely convinced we should put individual machine type
checks into the device code in that way, especially for something
that is merely error reporting on invalid usage.

> 
> > +        error_setg(errp, "'loadparm' is only supported on s390x");
> > +        return;
> > +    }
> > +
> >       if (object_property_get_int(obj, "bootindex", NULL) < 0) {
> >           error_setg(errp, "'loadparm' is only valid for boot devices");
> >           return;
> > @@ -2906,14 +2911,11 @@ void pci_qdev_property_add_specifics(DeviceClass *dc)
> >   {
> >       ObjectClass *oc = OBJECT_CLASS(dc);
> > -    /* The loadparm property is only supported on s390x */
> > -    if (target_s390x()) {
> > -        object_class_property_add_str(oc, "loadparm",
> > -                                      pci_qdev_property_get_loadparm,
> > -                                      pci_qdev_property_set_loadparm);
> > -        object_class_property_set_description(oc, "loadparm",
> > -                                              "load parameter (s390x only)");
> > -    }
> > +    object_class_property_add_str(oc, "loadparm",
> > +                                  pci_qdev_property_get_loadparm,
> > +                                  pci_qdev_property_set_loadparm);
> > +    object_class_property_set_description(oc, "loadparm",
> > +                                          "load parameter (s390x only)");
> >   }
> >   MemoryRegion *pci_address_space(PCIDevice *dev)
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


