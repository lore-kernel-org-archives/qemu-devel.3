Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCD5606A336
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 10:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NhpjOcLB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZQpJ-0002dV-91; Fri, 04 Dec 2026 05:47:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZQoo-0002Zy-OI
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:47:16 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xZQom-0003hs-Mc
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 05:47:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796381228;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=DBNrZ4vMtkVwISrGXnhZstZ8J823D6ziSeLK9whwlEM=;
 b=NhpjOcLBa/UL4FFLpivlbz6ZB//H94j94FF5WrCmTJdQ/ACMrBCt36dj/Ztr9WiO7CVLtn
 Q+2aHk0DLCgBBx8NI5LG5EcMWegdAi/xjSfkDFEqNMItU8J44+lHTuMiJP06KdqWmN1f3E
 ryTecEMezbdcnfA4uBeIJ4HivG2j/dQ=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-411-Am3clgscMpuf0Hs6nWqvBg-1; Fri,
 4 Dec 2026 10:47:05 +0000
X-MC-Unique: Am3clgscMpuf0Hs6nWqvBg-1
X-Mimecast-MFC-AGG-ID: Am3clgscMpuf0Hs6nWqvBg_1796381224
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id AA68D187A3CC
 for <qemu-devel@nongnu.org>; Fri,  4 Dec 2026 10:47:04 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C2164195422F; Fri,  4 Dec 2026 10:47:03 +0000 (UTC)
Date: Fri, 4 Dec 2026 10:47:00 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Thomas Huth <thuth@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
Message-ID: <axKaJDwKMY7dEHGr@redhat.com>
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
 <axKAeQ9nMQEWtAmQ@redhat.com>
 <bdb89ce5-d93d-420d-a66c-cf13fd9c737b@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bdb89ce5-d93d-420d-a66c-cf13fd9c737b@redhat.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:45:14AM +0100, Thomas Huth wrote:
> Am 04.12.26 um 09:57 schrieb Daniel P. Berrangé:
> > On Thu, Dec 03, 2026 at 04:08:58PM -0500, Badie Triki wrote:
> > > Hello QEMU maintainers,
> > > 
> > > We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
> > > isolated, offline Linux guest.
> > > 
> > > Could you please clarify:
> > > 
> > > - Is WHPX covered by the QEMU virtualization security support policy
> > > in version 11.1.4?
> > 
> > No, only  KVM, Xen and Nitro accelerators are declared to provide
> > a security boundary.
> I just realized that the wording on
> https://www.qemu.org/docs/master/system/security.html#virtualization-use-case
> is rather unfortunate since it only mentions KVM and HVF ... we should maybe
> update that sentence there to explicitly list the accelerators that we
> consider as secure?

I'd just point to the '-accel help' output as the authoritative
source, rather than duplicating a listing manually, which we
will inevitably forget to update again.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


