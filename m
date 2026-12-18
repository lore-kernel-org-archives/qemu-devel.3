Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E1B606A682
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CSHT8mNS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeZ9H-0003vb-83; Fri, 18 Dec 2026 09:41:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeZ9D-0003vP-JW
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:41:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeZ9B-0001FR-R7
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:41:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797604884;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=G+yxrcBpyq2P8rpGHsdACVt9+cl4RZCjIRIb9XHQUrY=;
 b=CSHT8mNSBlQWO0RO1EhWQD5FAmZi1ppUN8RboDqV477KZbaQlZlUb9l4CDUHaSuBN6JBfh
 NcweeU4LPFWDRt+vQUFHG9HU3lYB3POMHkELg4nHDzPZ5gRAdHO63MRxKCQykraK6KAeFC
 dSpTsu0TapbGeStuUFsV7hsGAllz61g=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-307-36pYMQbuMz6SK09Kn_AloQ-1; Fri,
 18 Dec 2026 14:41:20 +0000
X-MC-Unique: 36pYMQbuMz6SK09Kn_AloQ-1
X-Mimecast-MFC-AGG-ID: 36pYMQbuMz6SK09Kn_AloQ_1797604879
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id B490F195DE0E; Fri, 18 Dec 2026 14:41:05 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 53F80300144B; Fri, 18 Dec 2026 14:41:03 +0000 (UTC)
Date: Fri, 18 Dec 2026 14:41:00 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: qemu-devel@nongnu.org,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
Subject: Re: [PATCH v2 0/4] crypto: robustness fixes to handling of SM3 hash
Message-ID: <ayVF_Hia2OvA88Am@redhat.com>
References: <20261102122343.3348956-1-berrange@redhat.com>
 <441b1ab0-fe0e-4249-836f-1a6ed024f7dd@tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <441b1ab0-fe0e-4249-836f-1a6ed024f7dd@tls.msk.ru>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 05:27:13PM +0300, Michael Tokarev wrote:
> On 11/2/26 15:23, Daniel P. Berrangé wrote:
> > Note that patch 4 is best reviewed by applying to git and then using
> > 'git show -b' to hide the huge whitespace indentation change.
> > 
> > Changed in v2:
> > 
> >   * Use array range initializer for setting default value
> >   * Drop redundant countermeasures now we can gurantee a
> >     correct default initializer value
> >   * Drop SM3 conditions in tests
> >   * Refactor tests to register one test per algorithm
> > 
> > Daniel P. Berrangé (4):
> >    crypto: set default initializer hmac/hash arrays to -1
> >    crypto: unconditionally report SM3 hash length
> >    tests/unit: drop conditionals for SM3
> >    tests/unit: register one test per hash/hmac algorithm
> 
> SM3 hash were introduced in v9.1.0-1452-gd078da86d61 (v9.2.0) -
> should this patch set be picked up for the stable qemu series
> too?

I don't think this needs to go to stable. There were two bugs
here and one bug masked the other bug, cancelling them out.
So this is more about conceptual correctness and/or robustness
against future refactoring, than an actual flaw today.


With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


