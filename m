Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD69F606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ro/TKTHd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZAfH-0007SL-6S; Thu, 03 Dec 2026 12:32:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xZAf8-0007QB-QP
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:32:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xZAf6-00033s-9t
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 12:32:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796319121;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LDreGFfy65NTLmct9i2J3ZfIuYpePbs60nFNoat9noM=;
 b=Ro/TKTHdk9DPfcSKn8FlQj3mH5XMLyr8xGJbHBTSsG5wwNyDmE7bgYIeWH+oB7NY+idu5/
 m51yMcdCC1E9qa7rQKYWUIsJsz8mOUo5+5v5hcZK6C2MUqort05UyE2uR5w+Tj2KQfAiyk
 MlXdAfXWIA5mYKZ6qE3bnT7QrwMRHuE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-658-rE7EYAcYMn2h60AcLuZsWQ-1; Thu,
 3 Dec 2026 17:31:55 +0000
X-MC-Unique: rE7EYAcYMn2h60AcLuZsWQ-1
X-Mimecast-MFC-AGG-ID: rE7EYAcYMn2h60AcLuZsWQ_1796319114
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3A892190560C; Thu,  3 Dec 2026 17:31:54 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 01F1E18089BA; Thu,  3 Dec 2026 17:31:51 +0000 (UTC)
Date: Thu, 3 Dec 2026 11:31:49 -0600
From: Eric Blake <eblake@redhat.com>
To: guillaume vincke <guillaume.vincke@ovhcloud.com>
Cc: berrange@redhat.com, qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>
Subject: Re: [PATCH v4 1/3] nbd/client-connection: Fix client returning a
 closed channel
Message-ID: <axGmjkuqEjrceGVJ@redhat.com>
References: <20261130124444.256725-1-guillaume.vincke@ovhcloud.com>
 <20261130124444.256725-2-guillaume.vincke@ovhcloud.com>
 <aw8AZvHZeLu3DpCM@redhat.com>
 <f1d92d1b-aa61-4abf-8015-ccd703e9b987@ovhcloud.com>
 <axGSssP-neHaNj8Z@redhat.com>
 <44fba603-aeec-42ed-9ade-632dd52fc63f@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <44fba603-aeec-42ed-9ade-632dd52fc63f@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 3
X-Spam_score: 0.3
X-Spam_bar: /
X-Spam_report: (0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 06:17:26PM +0100, guillaume vincke wrote:
> > I'm still struggling to understand why we need to create all these
> > hacks for detecting EOF by peeking at incoming bytes at only one
> > specific place int he code, when the QIOChannel  code has a well
> > defined mechanism to detect it - create a I/O watch and look for
> > G_IO_HUP to be signalled.
> > 
> 
> I did not know this was the expected mechanism. Thanks for pointing
> that out.
> I understand that you consider the peeking to be a hack. The problem
> with TLS is that a read stops after each non-data record so a one-shot
> check cannot tell whether a close_notify is still queued without
> looking at the underlying socket. Your solution would avoid all that
> but it requires attaching the parked channel to the AioContext which
> looks like a bigger change. Would you prefer that solution ?

I also admit to not being aware enough of G_IO_HUP to have been able
to suggest it while reviewing earlier versions.  But I would much
rather centralize as much knowledge as we can in the io/ directory,
rather than having to special-case things in the nbd/ directory.
Associating the handshake with the right AioContext seems like the
right approach to pursue, even if it requires a bigger change to get
there.

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


