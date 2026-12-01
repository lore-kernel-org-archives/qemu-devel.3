Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A0C606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nm4hvtBa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPy0-0005WW-2L; Tue, 01 Dec 2026 10:40:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYPxy-0005VY-Sk
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:40:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYPxx-0005m6-F4
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:40:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796139624;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=BKnHh32jWtN1TVR1xqAr+rzNuoH7pssVlR+FCKBmi8s=;
 b=Nm4hvtBaI+kmnerziBWdwZADptDhemH4oZUs76eXFcR25C7+D60ijK9pSPl0O9Ef2rfPfi
 FaL3s5idGEJgGSfVZz8aRJ68GKYOafWtGE7vjgST2mhk2IwrV0GVhJMAlfhO3+L2YJGugP
 AvA0NaGmU+5iu1rc3Ix8Hm65fagMiSE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-471-CQa5dsAnOz275gPuKjkPgw-1; Tue,
 1 Dec 2026 15:40:18 +0000
X-MC-Unique: CQa5dsAnOz275gPuKjkPgw-1
X-Mimecast-MFC-AGG-ID: CQa5dsAnOz275gPuKjkPgw_1796139617
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id C47A8183B4FE; Tue,  1 Dec 2026 15:40:02 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5996B1955D4F; Tue,  1 Dec 2026 15:40:00 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:39:57 -0600
From: Eric Blake <eblake@redhat.com>
To: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, 
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>, 
 Markus Armbruster <armbru@redhat.com>
Subject: Re: [PATCH v3 2/2] iotests: Add coverage for
 x-debug-query-nbd-client QMP command
Message-ID: <aw7ic1JFB_UcOj2u@redhat.com>
References: <20261130111327.178850-1-guillaume.vincke@ovhcloud.com>
 <20261130111327.178850-3-guillaume.vincke@ovhcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130111327.178850-3-guillaume.vincke@ovhcloud.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:13:27PM +0100, Guillaume Vincke wrote:
> Check that running it on a nonexistent or non-nbd node fails. Also
> check each state reached when the server restarts.
> 
> Running x-qemu-io on a bare node would drain its temporary
> BlockBackend, which blocks until the request completes and hides
> connecting-wait. We force the I/O to go through a device to avoid this
> issue.
> 
> Signed-off-by: Guillaume Vincke <guillaume.vincke@ovhcloud.com>
> ---
>  tests/qemu-iotests/tests/nbd-client-query     | 73 +++++++++++++++++++
>  tests/qemu-iotests/tests/nbd-client-query.out | 13 ++++
>  2 files changed, 86 insertions(+)
>  create mode 100755 tests/qemu-iotests/tests/nbd-client-query
>  create mode 100644 tests/qemu-iotests/tests/nbd-client-query.out

> +++ b/tests/qemu-iotests/tests/nbd-client-query.out
> @@ -0,0 +1,13 @@
> +{"error": {"class": "GenericError", "desc": "Node 'nbd0' not found"}}
> +{"error": {"class": "GenericError", "desc": "Node 'null0' is not an NBD client"}}
> +Start NBD server
> +{"return": {"connector": {"state": "idle"}, "state": "connected"}}
> +Kill NBD server
> +{"return": {}}
> +{"return": {"connector": {"state": "running"}, "state": "connecting-wait"}}
> +{"return": {"connector": {"state": "running"}, "state": "connecting-nowait"}}
> +Start NBD server
> +{"return": {"connector": {"state": "parked"}, "state": "connecting-nowait"}}
> +{"return": {}}
> +{"return": {"connector": {"state": "idle"}, "state": "connected"}}
> +Kill NBD server
> --

I tried to think of a reliable way to show a client in the "quit"
state, but am not coming up with anything easy. If I understand, that
state exists in the small window between when the client has stopped
transmission (such as if we just did a yank on the client) but the
socket still hasn't been cleaned up.  So the set of states that you
did manage to test is reasonable.

Reviewed-by: Eric Blake <eblake@redhat.com>

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


