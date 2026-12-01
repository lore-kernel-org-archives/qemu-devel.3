Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF8D606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QDbNAOvI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYReg-0003it-Qr; Tue, 01 Dec 2026 12:28:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYRef-0003iB-Q4
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:28:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYRee-0006gE-82
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 12:28:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796146115;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=wkqEcWU/CRTLUEEq4YMnZ9d8n/egsvzvsn5FfhcBXp4=;
 b=QDbNAOvI9mbWzk57ZbEaZSbDUmOnVlbKT71gBUZWzJcKnw/48uiP0JBsmX8r7eVuDtwCRs
 etbg+asPKWeF4MrXj0Arz2h5+TCKk0Ui9/9G99Xqui6wPurDTzkSz90iyf9dAKXvqoKOYX
 0416bGGo9apsE4cmdXzhreAmaBkM38U=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-665-WKRUlC69MCClr9UmHID1-g-1; Tue,
 1 Dec 2026 17:28:33 +0000
X-MC-Unique: WKRUlC69MCClr9UmHID1-g-1
X-Mimecast-MFC-AGG-ID: WKRUlC69MCClr9UmHID1-g_1796146112
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7810D196CDD2; Tue,  1 Dec 2026 17:28:31 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 918251955D4F; Tue,  1 Dec 2026 17:28:29 +0000 (UTC)
Date: Tue, 1 Dec 2026 11:28:27 -0600
From: Eric Blake <eblake@redhat.com>
To: guillaume vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>
Subject: Re: [PATCH v3 2/2] iotests: Add coverage for
 x-debug-query-nbd-client QMP command
Message-ID: <aw8DYXKyh8WnRgIV@redhat.com>
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
 <20261130111327.178850-3-guillaume.vincke@ovhcloud.com>
 <aw7ic1JFB_UcOj2u@redhat.com>
 <4a4c66db-9863-4aec-a77e-475bceb74c0d@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4a4c66db-9863-4aec-a77e-475bceb74c0d@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:57:15PM +0100, guillaume vincke wrote:
> On 12/1/26 16:39, Eric Blake wrote:
> > On Mon, Nov 30, 2026 at 12:13:27PM +0100, Guillaume Vincke wrote:
> > > Check that running it on a nonexistent or non-nbd node fails. Also
> > > check each state reached when the server restarts.
> > > 
> > > Running x-qemu-io on a bare node would drain its temporary
> > > BlockBackend, which blocks until the request completes and hides
> > > connecting-wait. We force the I/O to go through a device to avoid this
> > > issue.
> > > 
> > > Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> > > ---
> > 
> > I tried to think of a reliable way to show a client in the "quit"
> > state, but am not coming up with anything easy. If I understand, that
> > state exists in the small window between when the client has stopped
> > transmission (such as if we just did a yank on the client) but the
> > socket still hasn't been cleaned up.  So the set of states that you
> > did manage to test is reasonable.
> 
> Once we reach the quit state, it does not go away. Even once the socket
> is cleaned up.
> Using QMP yank will move the client to the quit state. I can add that
> step in v4 if you want.

If it reliably works for exposing the quit state in the test, I'm game
to see that change.

> Can I keep your Reviewed-by with that extra step?

In this instance, go ahead. I'll still end up reviewing v4 either way
:)

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


