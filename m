Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEF9606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T6cKpZkH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4a3-0006SJ-KX; Fri, 11 Dec 2026 12:38:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc4Zz-0006Pf-12
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:38:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc4Zw-00072l-Lm
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:38:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797010724;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+Ispe9pFI85uBVlKz7FyQWITJJk/qKaLnGxKiYAL/T0=;
 b=T6cKpZkH7YEFImJJc1fd4jZp//iDWrQdUwOUkTBXJGUYuRZOWrUZn9/JMjtqUaFP0P/TRi
 MhhbQusX5YbITQFW+myMKd/h9J2+pqYdvIoa5JsDfzwl+wBhhy3Jg5btdgfMQ66XZWy878
 w2yKOBk8BFBjP0oZeWHcGQ+mvUqemB0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-225-hIm0iBESM0mtMVMibpA88g-1; Fri,
 11 Dec 2026 17:38:38 +0000
X-MC-Unique: hIm0iBESM0mtMVMibpA88g-1
X-Mimecast-MFC-AGG-ID: hIm0iBESM0mtMVMibpA88g_1797010717
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id D7A2D195609D; Fri, 11 Dec 2026 17:38:36 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 2BB4E180047A; Fri, 11 Dec 2026 17:38:34 +0000 (UTC)
Date: Fri, 11 Dec 2026 17:38:32 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Alejandro Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Yonggang Luo <luoyonggang@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Markus Armbruster <armbru@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v2 24/48] hw/loongarch: rename the 'virt' machine to
 'loongarch-virt'
Message-ID: <axw1GKZmQYvLnHMm@redhat.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-25-berrange@redhat.com>
 <CAHDi9tr6NOB=q1F5b5u8n-MHj6mt_9nJ=4Q=MKkTCp59OQsDrQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHDi9tr6NOB=q1F5b5u8n-MHj6mt_9nJ=4Q=MKkTCp59OQsDrQ@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 10:43:24AM -0600, Alejandro Lucero wrote:
> On Fri, Dec 11, 2026 at 12:40:02PM +0000, Daniel P. Berrangé wrote:
> > @@ -1552,6 +1552,17 @@ static void virt_class_init(ObjectClass *oc, const void *data)
> >      static const char *const MACHINE_VER_SYM(aliases, virt, __VA_ARGS__)[] = \
> >      { \
> >          MACHINE_TYPE_NAME("virt"), \
> > +        MACHINE_VER_TYPE_NAME("virt", __VA_ARGS__), \
> > +        MACHINE_TYPE_NAME("m68k-virt"), \
> 
> Looks like a small copy-paste typo from the m68k patch here (or maybe it
> shouldn't be in the alias list at all since loongarch-virt is already
> the primary machine name).

Yes, it should be 'loongarch-virt'.

The primary machine names is 'loongarch-virt-11.2' and this
defines 'virt', 'virt-11.2' and 'loongarch-virt' as aliases
for it.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


