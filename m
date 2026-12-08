Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90230606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iB7aqvSg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MhnBpeJq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb0pE-0004Be-Vn; Tue, 08 Dec 2026 14:26:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb0p9-0004BG-IO
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:26:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb0p7-0006MU-Lp
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 14:26:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796757959;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xgva8T0X7DOq+IUDPxaKqCmry3FIYcm2QKJWdHJe2t8=;
 b=iB7aqvSg7dEyz7b0JeF4SyZDPZmi5WfsaDJR0CpYBXnUzUCp4m/QRoUgSP1JvhJZdG1azJ
 g8DjbtsQCuLeT0E4rlHgw1dOq3RWVcklpKGkLyAP5lYiqMOvC+ZbXAM520a9xCPKzZ63mC
 0OfLfcYmCR71wAhgWXeuBcP50h7KnUM=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-56-4g6NwlMgMimO1uFIlEMBqg-1; Tue, 8 Dec 2026 19:25:57 +0000
X-MC-Unique: 4g6NwlMgMimO1uFIlEMBqg-1
X-Mimecast-MFC-AGG-ID: 4g6NwlMgMimO1uFIlEMBqg_1796757957
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921286add9fso3842836d6.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 11:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796757957; x=1797362757; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xgva8T0X7DOq+IUDPxaKqCmry3FIYcm2QKJWdHJe2t8=;
 b=MhnBpeJqzjSdrNcITBHXre6PBPyHMfKmI2gNtIMFYZdjBJk2B/BhYbiVlWWIr0v66e
 bOKDrKsnyI7yEpzOq+e0uL3VEEMhxLT3BxGUoyP+MyEgSoquIV1df47VwJ++buDE09kK
 xAKumO1AirUYJLTclAndNSGmi7QkOkkJTgCWUFLiYfuKKEwJHuJa7U2wOfr4yl6f+M8U
 rBROm+hXgNFowu72+p47KdOLsmselREkgHrGDY0NC5hx1Gt6kTe5mdeTgMokPesje1Dj
 Ql7IcLS9J4Xau7dzz9E7lV1jSxHRXssEubcqc3IGU4ipTYk3hiYu25qsrcAlZY27uhQe
 oHYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796757957; x=1797362757;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xgva8T0X7DOq+IUDPxaKqCmry3FIYcm2QKJWdHJe2t8=;
 b=qqEWyyPuAFJh2qkoyHnXBpIlAy/qp8vPKU1Oj2yenbiNOmaezEngWfdHTYWTHgXS5t
 saYUh9eoRTHcSksyYzs2Gi/yWtyjHQ36WvDRwBfwRCbV5rr7S47cKOUu+7OqrtvPXEeG
 7QWzIVRdLo2u6iniNl+pvk0tnnGFqyFiXOfD6gaZDti8yV+0FQwa4tsgjQ/vqEFKpT/C
 fF+WXLrJx+/sct+/YY6HwqThZps3SdNUgxUKRUsefmUdJvz7xtg6evlVkNim4QHU/4qy
 rB5uM2w8ygAPRxQFzx+1AfKvX2pGjjBQoDAVfsifoKTcGO1wDKGx6YuBuFLG03fhynRc
 x/nQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFD7PNfOcBG5pjCaSDZoNBY+vkkYyPoWDDfQwOyWw/W+NLOLcp16O/5aq+VhKjsb/tBKNenvy31LyTP@nongnu.org
X-Gm-Message-State: AB4q+uHbdZWoS9WfWMuXLmH05Rm1frHDuL0VPNOuKUubIrb1LWROry7b
 Gp/tyxlDbenpALXpF3GFVfS3V3kB3GWmE2yC8MD0ZOPHO86orHU0PgmDgdT3+4XrXzcIHOsEvoV
 2mrKfyTgoEPK4fQPLMBdo0ncMbVhb0Gxtg9yYD8DG1TWduUbatE0CgTPu
X-Gm-Gg: AZFdTZceaGMK4qZ/kw7K1+XNPsRNKpU3taFXoXVPaekcsBLrK/s4xYAGruI1ioyhyAA
 dcC66W4GoE0xWEYnQMcNFvkqOF1s2x5+pPKLCGAPSkEtu9a8YtB2kFoUYngS/vQexCAtfhddjHX
 D712s55YnlNSmC0cmlxLlhxCkopK7e771IKNz5VFnJ6N8gqPWUEVMoQHfNKOyQ7yMM1n8YbHgV+
 AyVatcS6qmEXw2pYMel3k2MAinrKBU1P1eeQkSCCvBdTO8Zt8IlQSwshap3iMd5XRfBYza+OApa
 ZQ0noAfDt2eSmPAYfc1jSHMRQmCf8tB5enxBUr/RCfrU4CYJSxYMjAUMFFDEMz15BGhulAdtlmI
 hp93IeiIsF7F/6+JI9/9bPrj+fkXr7p+nnmdlD92Swrs=
X-Received: by 2002:a05:6214:1bc7:b0:921:e0f6:f780 with SMTP id
 6a1803df08f44-923c370ceb5mr1759606d6.33.1796757956982; 
 Tue, 08 Dec 2026 11:25:56 -0800 (PST)
X-Received: by 2002:a05:6214:1bc7:b0:921:e0f6:f780 with SMTP id
 6a1803df08f44-923c370ceb5mr1759286d6.33.1796757956474; 
 Tue, 08 Dec 2026 11:25:56 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c315c381sm2044976d6.25.2026.12.08.11.25.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:25:55 -0800 (PST)
Date: Tue, 8 Dec 2026 14:25:53 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 05/13] vfio/migration: Parallelize device state
 transitions
Message-ID: <axhZwZ_sxFawlBUf@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <192e01ee9a2d89825c8455e48cdfa7ee893173cb.1792758435.git.maciej.szmigiero@oracle.com>
 <axcqtO_3AR4LrBYf@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <41104280-00ac-490d-a1a1-a40718c37951@maciej.szmigiero.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <41104280-00ac-490d-a1a1-a40718c37951@maciej.szmigiero.name>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:33:50PM +0100, Maciej S. Szmigiero wrote:
> > > +    unsigned int p2p_done_count;
> > > +    QemuEvent p2p_all_done;
> > 
> > Nit: you can optionally merge these two variables into one QemuSemaphore
> > that does both work: post it from each thread, and loop sem_wait() for
> > num-device / num-threads in vfio_vmstate_change_sync_handler().
> 
> Will do - the code used atomics + QemuEvent because that's what was
> suggested during the review of v1:
> https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/

Ah, OK!  This is optional, feel free to choose your preference.  I don't
think there's any major difference.

[...]

> > > diff --git a/hw/vfio/pci.c b/hw/vfio/pci.c
> > > index 31699422f238..e9794a5964aa 100644
> > > --- a/hw/vfio/pci.c
> > > +++ b/hw/vfio/pci.c
> > > @@ -3839,9 +3839,13 @@ static void vfio_pci_init(Object *obj)
> > >   static void vfio_pci_device_class_init(ObjectClass *klass, const void *data)
> > >   {
> > > +    VFIOPCIDeviceClass *vpc = VFIO_PCI_DEVICE_CLASS(klass);
> > >       DeviceClass *dc = DEVICE_CLASS(klass);
> > >       PCIDeviceClass *pdc = PCI_DEVICE_CLASS(klass);
> > > +    /* Derived classes inherit this field as a copy */
> > > +    vpc->vm_state_change_sync = g_new0(VFIOVMStateChangeSync *, 1);
> > 
> > Unless I overlooked something, this double-pointer seems useless to me.
> > 
> > Could we make it part of class object, then vfio_vmstate_change_sync_ptr()
> > fetch the real object pointer directly, rather than a double pointer?
> 
> The issue is that we instantiate TYPE_VFIO_PCI, TYPE_VFIO_USER_PCI,
> or (rarely) TYPE_VFIO_PCI_NOHOTPLUG while the pointer is part of
> TYPE_VFIO_PCI_DEVICE - their common base class, since it supposed to
> be a singleton common for all these sub-types.
> 
> Assume that we indeed converted it to a single pointer.
> 
> This pointer starts inside VFIOPCIDeviceClass as NULL, then when
> TYPE_VFIO_PCI, TYPE_VFIO_USER_PCI, TYPE_VFIO_PCI_NOHOTPLUG types
> are initialized this NULL is *copied* into their class structures
> (which happen to be of the same type as TYPE_VFIO_PCI_DEVICE but
> AFAIK this does not matter).
> 
> So we have essentially 4 separate pointers inside 4 copies of
> VFIOPCIDeviceClass: one for each of TYPE_VFIO_PCI, TYPE_VFIO_USER_PCI
> TYPE_VFIO_PCI_NOHOTPLUG and TYPE_VFIO_PCI_DEVICE.
> These pointers aren't synchronized with respect to each other in any way.
> This is problematic since VFIOVMStateChangeSync is supposed to be
> a common singleton.
> 
> To be clear, I know TYPE_VFIO_USER_PCI does not support live migration
> yet but once it does it will have the same problem.

OK, I see the point now.

One option (a) that might still avoid the double pointer: keep each
subclass copying the parent class object's VFIOVMStateChangeSync and make
SYNC notifier run for each. IOW, we can have maximum of three SYNC
notifiers, in the SYNC notifier instead of (1) wait all thread finish P2P,
then (2) kickoff all threads continue, instead we can do (1) only, but do
the step (2) kickoff to be in the final NORMAL handler before we join the
threads.

That should likely work similarly like what the double pointer do.

Or, maybe say option (b) we can still make this sync process to be a static
object inside the vfio source file, then whatever subclass will always
reference that (and then we drop the prior patch to add the custom class
object).

IMHO both (a)/(b) is better than the double pointer approach.  Maybe (a) is
slightly better?  What do you think?

Thanks,

-- 
Peter Xu

