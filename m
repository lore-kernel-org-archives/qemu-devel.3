Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87858606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 22:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IjJa5alv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYWT6-00009h-TZ; Tue, 01 Dec 2026 17:37:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYWSs-000067-0u
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:36:46 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblake@redhat.com>) id 1xYWSq-0001ne-0N
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 17:36:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796164604;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lkuvumUzCq2Dqc0n37gtw8a9XVBfk7u9zebkMCDHOdY=;
 b=IjJa5alvObO/40/fQnJpyKJaJdds9c+Y8lteBr8oRRDsdqouWma8uX+YITHCQkhCmvTvWL
 08FGj2JSaARxwpExjxjDkwyqRAg3eJf1ixBYpOaWcFeC0RaUqrSxyxXzxBQq4K42cM3JoK
 eak+VTOlEeCxa05aqpPxPPMM8IkdpkQ=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-671-vbGeRRuKP9yVt7uMH_4ezA-1; Tue,
 1 Dec 2026 22:36:39 +0000
X-MC-Unique: vbGeRRuKP9yVt7uMH_4ezA-1
X-Mimecast-MFC-AGG-ID: vbGeRRuKP9yVt7uMH_4ezA_1796164599
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 171581829E3B
 for <qemu-devel@nongnu.org>; Tue,  1 Dec 2026 22:36:39 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 3B1AA300038F; Tue,  1 Dec 2026 22:36:36 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:36:31 -0600
From: Eric Blake <eblake@redhat.com>
To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH for 11.2] io: fix busy-wait when uncorking
Message-ID: <aw9JeRGU4enziJ8d@redhat.com>
References: <20261201181559.3015655-1-berrange@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201181559.3015655-1-berrange@redhat.com>
User-Agent: NeoMutt/20260616
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eblake@redhat.com;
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:15:59PM +0000, Daniel P. Berrangé wrote:
> If we have corked data pending on the TLS channel, when uncorking
> if we don't make progress sending any data, the code currently
> busy-waits as it mistakenly expects QCRYPTO_TLS_SESSIONERR_BLOCK.

s/SESSIONERR/SESSION_ERR/

> 
> This return value is never set by the uncork method, as that will
> always return the amount of outstanding data.

Concur - the function returns ssize_t, but collapses all errors into
-1 (SESSION_ERR_BLOCK is -2).

>   IOW, to detect this
> situation we need to look for the amount of corked data being
> unchanged.

> 
> The busy-waiting would allow a lesser privileged, but none the less
> authenticated & authorized, network client to create a denial of
> service attack on the whole VM which can be owned by a user with
> high privileges.
> 
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5027
> Fixes: CVE-2026-141376
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>

Although the regression only happened recently, it has already been
backported into the stable releases.  We should add:

Fixes: 99a8b5a0 ("io: cork TLW writes to avoid small TLS records", v11.2.0-rc0)
CC: qemu-stable@nongnu.org

> ---
>  io/channel-tls.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)



> 
> diff --git a/io/channel-tls.c b/io/channel-tls.c
> index 5b0524e68dd..1da9cd08ef0 100644
> --- a/io/channel-tls.c
> +++ b/io/channel-tls.c
> @@ -462,7 +462,7 @@ static ssize_t qio_channel_tls_writev(QIOChannel *ioc,
>       */
>      while (tioc->corked) {
>          ssize_t ret = qcrypto_tls_session_write_uncork(tioc->session, errp);
> -        if (ret == QCRYPTO_TLS_SESSION_ERR_BLOCK) {
> +        if (ret == tioc->corked) {

Reviewed-by: Eric Blake <eblake@redhat.com>

>              if (done) {
>                  return done;
>              } else {
> -- 
> 2.56.1
> 
> 
> 

-- 
Eric Blake, Principal Software Engineer
Red Hat, Inc.
Virtualization:  qemu.org | libguestfs.org


