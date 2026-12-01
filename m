Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F6C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hEM086Kf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYKF2-0007rr-0b; Tue, 01 Dec 2026 04:33:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYKEy-0007r7-5h
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:33:36 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYKEw-0002fb-3c
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 04:33:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796117612;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:in-reply-to:in-reply-to:  references:references;
 bh=IC1Z7bzZyzfX/zp3k+jnvbMBNIQNCqw0gG+sGcFHV3Q=;
 b=hEM086KfjMtJYO10VP5cXeCSKhqZ8yPlNFF9/19htqcuPg4HByor05UmamL6X+Qokb2S/w
 zPXm8VPFEZMUPyXmseiaWNhkHOOASL1EIhIeNf8WG/q/2TlWVDvD56gqwvH/M+qo3YaFZw
 kWLzWfzAI46m6c2v0q2sBM1ke1cCiSo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-665-NuUOJq99OM-M80517W47Xw-1; Tue,
 1 Dec 2026 09:33:29 +0000
X-MC-Unique: NuUOJq99OM-M80517W47Xw-1
X-Mimecast-MFC-AGG-ID: NuUOJq99OM-M80517W47Xw_1796117608
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 75394180ABE5; Tue,  1 Dec 2026 09:33:28 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id DD1A91955F71; Tue,  1 Dec 2026 09:33:26 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:33:23 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Thomas Huth <thuth@redhat.com>, QEMU Developers <qemu-devel@nongnu.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Anthony PERARD <anthony@xenproject.org>, xen-devel@lists.xenproject.org
Subject: Re: Can xenfv-4.2 be removed nowadays?
Message-ID: <aw6UY3GpayzOM8CQ@redhat.com>
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
 <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:28:12PM -0800, Stefano Stabellini wrote:
> +xen-devel
> 
> On Fri, 27 Nov 2026, Thomas Huth wrote:
> >  Hi!
> > 
> > As you might know, since a couple of releases, QEMU has the policy to treat
> > all versioned machine types older than 6 years as obsolete and disables them
> > automatically. The code then can be removed.
> > 
> > This week, I started looking into removing the code of the old pc-q35-4.2 and
> > pc-i440fx-4.2 machine types - but I got stuck with the "xenfv-4.2" machine
> > since this is still calling the pc_i440fx_machine_4_2_options() function.
> > 
> > Being a Xen ignorant, this was quite confusing for me: Why is there this old
> > "xenfv-4.2" machine, but not a newer one? Is it still used, or could it be
> > removed nowadays, too? Or if it could not get removed completely, could it get
> > replaced by a newer variant or non-versioned machine type instead?
> 
> Upstream Xen (libxl) does not use versioned machine types: it always
> passes "-machine xenfv". From that point of view, xenfv-4.2 as such
> could be removed.
> 
> However, since the removal of xenfv-3.1, "xenfv" is an alias of
> xenfv-4.2 (see 6ccf1e73fc). If we remove xenfv-4.2, "xenfv" goes away
> with it and HVM guests started by libxl fail with:
> 
>   qemu-system-i386: unsupported machine type: "xenfv"
> 
> So xenfv-4.2 cannot simply be dropped, but we could turn it into a
> non-versioned machine type. It would need to keep the current 4.2
> properties so that live migration and save/restore of existing guests
> keep working.

If it needs to keep ABI compat with 4.2, then that is defacto
a versioned machine type, whether it is used via the alias or
not. Effectively Xen has been relying on the fact that no one
would add a 'xenfv-11.2' and change 'xenfv' alias to point
to that.


What was the criteria for deciding to switch from xenfv-3.1 to
xenfv-4.2, and can be it repeated to get onto something less
ancient ?

Outside this xenfv machine, every versioned machine gets a new
version added in every release.

Each version, gets a 6 year lifetime before it is automatically
deleted. We decided 6 years was sufficiently long for live
migration compatibility between platform upgrades, without an
intervening cold reboot of a VM.


QEMU only wants to promise ABI compatibility for versioned
machines that are following this scheme, but we've unfortunately
overlooked xenfv-4.2 which wasn't using any of our macros for
defining versions, as it was just hardcoded at a fixed version.

Being able to purge old versions is important for QEMU's ability
to drop historical technical debt, so we really don't want to get
fixated on an ancient version that can never be changed forever.
For every other versioned machine our current oldest version is
already raised to 6.0.


More generally though, I'm wondering if the 'xenfv' machine type
really needs to exist though ?

Compared to the regular i440fx machine type the only differences
appear to be

    m->max_cpus = HVM_MAX_VCPUS;
    m->default_machine_opts = "accel=xen,suppress-vmdesc=on";

The default_machine_opts are just syntax sugar, iow, from an machine
ABI point of view

   -M xenfv-4.2

would be functionally identical to

   -M pc-i440fx-4.2,suppress-vmdesc=on  -accel xen

The 'max_cpus' field is used to provide error checking on the -smp
value, and I would have thought the Xen mgmt tools would already
sanity check the CPU count before launching QEMU.

Unless I'm missing something else that's significant about 'xenfv',
it feels like it is redundant and the Xen tools could be updated
to use the standard pc-i440fx machine types, allowing us to phase
out 'xenfv', after a suitable time has passed to allow updated
Xen tools to deploy across the ecosystem.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


