Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDE3606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ESWbrOqH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7kJ-0003gr-SV; Thu, 17 Dec 2026 04:25:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xe7kI-0003gf-SE
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:25:54 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xe7kH-000764-41
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 04:25:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797499552;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=B17Xcqi3Xq1f1KMLief+b3nImwxyf54dt3OA9eskDUs=;
 b=ESWbrOqHW4CNdMRaiKH866tGG4z2vNKDPMzPEsCa00aHOHVY1UiDsYQC3urv6D2ONv/Jc/
 DqcpvZIPPXAWusHOPNH2Y8jBtQ/1FbiJRU0MyWf9auIYFPLZyHTWJmfRLzOubxolXQRItM
 89lQ0ZbOsPo3KyrmObM8LGlxM6NXSwc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-63-qHa4Y6RoNq6Fb_wC1cJGLQ-1; Thu,
 17 Dec 2026 09:25:48 +0000
X-MC-Unique: qHa4Y6RoNq6Fb_wC1cJGLQ-1
X-Mimecast-MFC-AGG-ID: qHa4Y6RoNq6Fb_wC1cJGLQ_1797499547
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D96D71954B12; Thu, 17 Dec 2026 09:25:46 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6C76E18001FD; Thu, 17 Dec 2026 09:25:45 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:25:42 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v3 35/49] include: remove QEMU_ARCH_nnn constants
Message-ID: <ayOqlsWv5I8301Q0@redhat.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-36-berrange@redhat.com>
 <f385b3bc-3f52-4cf1-bf3a-1862970c5b57@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f385b3bc-3f52-4cf1-bf3a-1862970c5b57@oss.qualcomm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:19:22AM -0800, Pierrick Bouvier wrote:
> On 12/16/2026 7:42 AM, Daniel P. Berrangé wrote:
> > The QEMU_ARCH_nnn constants define bits that match one, or more,
> > of the SYS_EMU_TARGET_nnn enum constants.
> > 
> > The combining of multiple targets into one arch is confusing due
> > to overlapping naming. eg SYS_EMU_TARGET_ARM covers only 32-bit
> > ARM, but QEMU_ARCH_ARM covers both 32-bit and 64-bit ARM.
> > 
> > Eliminate all the constants are just provide a "QEMU_ARCH(name)"
> > macro that converts a single SYS_EMU_TARGET_nnn name into a bit.
> > 
> > For brevity in usage, QEMU_ARCH just takes the bare arch name
> > ie
> > 
> >      QEMU_ARCH(AARCH64)
> > 
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  hmp-commands-info.hx            | 16 +++++++-------
> >  hmp-commands.hx                 |  6 +++---
> >  include/qemu/base-arch-defs.h   | 37 +++------------------------------
> >  include/qemu/target-info.h      |  2 +-
> >  include/qom/object_interfaces.h |  2 +-
> >  monitor/monitor-hmp-internal.h  |  2 +-
> >  qemu-options.hx                 | 34 +++++++++++++++---------------
> >  system/qdev-monitor.c           | 29 +++++++++++++-------------
> >  8 files changed, 49 insertions(+), 79 deletions(-)
> > 
> 
> I understand the approach here, but there is one important detail IMHO.
> 
> When people will add .targets, because of this macro, they can't benefit
> from autocompletion. One advantage is typing:
> QEMU_ARCH_<tab> and seeing the list.
> It also breaks the jump to definition.
> In general, I try to avoid macros taking partial identifiers, as they
> break the human workflow and tools.

Hmm, ok, I hadn't considered that

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


