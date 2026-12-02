Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D11606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PitgbZtv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYgxk-0001ws-RS; Wed, 02 Dec 2026 04:49:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYgxg-0001ks-Qg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:49:17 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xYgxe-0001Jk-QR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 04:49:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796204954;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/rcjIjFB9+fWrgFMahVcK2azjsgVGhtua7YoIWW5r/Q=;
 b=PitgbZtvHWfLAdq5b8ZeByAUUOeanW1U6rf+0Y78SJxXe2qI+8AmGKP+7yLO3RhsNPI8lA
 /x1wP+MhTMuJm6wPwJOQ/EfM02iaVnZZKnAofz7Rn339ymK6StiG3KFUxKmrQJqT46zwj+
 d9jqtryJki6EkUrajTOhYZnWalSuffA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-388-CD4U0rijO2mJpygW0VRK-A-1; Wed,
 2 Dec 2026 09:49:10 +0000
X-MC-Unique: CD4U0rijO2mJpygW0VRK-A-1
X-Mimecast-MFC-AGG-ID: CD4U0rijO2mJpygW0VRK-A_1796204949
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 442361925259
 for <qemu-devel@nongnu.org>; Wed,  2 Dec 2026 09:49:09 +0000 (UTC)
Received: from redhat.com (headnet04.pony-001.prod.iad2.dc.redhat.com
 [10.2.32.116])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6053E195422B; Wed,  2 Dec 2026 09:49:08 +0000 (UTC)
Date: Wed, 2 Dec 2026 09:49:05 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: marcandre.lureau@redhat.com
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH for 11.2] io: fix busy-wait when uncorking
Message-ID: <aw_pkU8K3ZcoHKlT@redhat.com>
References: <20261201181559.3015655-1-berrange@redhat.com>
 <179619420184.42427.14326774902107625091.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179619420184.42427.14326774902107625091.b4-review@b4>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: 5
X-Spam_score: 0.5
X-Spam_bar: /
X-Spam_report: (0.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
Reply-To: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:50:01AM +0400, marcandre.lureau@redhat.com wrote:
> > If we have corked data pending on the TLS channel, when uncorking
> > if we don't make progress sending any data, the code currently
> > busy-waits as it mistakenly expects QCRYPTO_TLS_SESSIONERR_BLOCK.
> > 
> > This return value is never set by the uncork method, as that will
> > always return the amount of outstanding data. IOW, to detect this
> > situation we need to look for the amount of corked data being
> > unchanged.
> > 
> > The busy-waiting would allow a lesser privileged, but none the less
> > authenticated & authorized, network client to create a denial of
> > service attack on the whole VM which can be owned by a user with
> > high privileges.
> > 
> > Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5027
> > Fixes: CVE-2026-141376
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > Message-ID: <20261201181559.3015655-1-berrange@redhat.com>
> > ---
> >  io/channel-tls.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/io/channel-tls.c b/io/channel-tls.c
> > index 5b0524e68dde..1da9cd08ef04 100644
> > --- a/io/channel-tls.c
> > +++ b/io/channel-tls.c
> > @@ -462,7 +462,7 @@ static ssize_t qio_channel_tls_writev(QIOChannel *ioc,
> >       */
> >      while (tioc->corked) {
> >          ssize_t ret = qcrypto_tls_session_write_uncork(tioc->session, errp);
> > -        if (ret == QCRYPTO_TLS_SESSION_ERR_BLOCK) {
> > +        if (ret == tioc->corked) {
> 
> Given ret will be promoted to size_t, we should check ret < 0 before
> this comparison. Otherwise:

It is safe because 'tioc->corked' will never be negative, so if
ret is -1, it will always fall through to the ret < 0 check.
None the less I'll reverse the checks to make this more obvious.

> 
> Reviewed-by: Marc-André Lureau <marcandre.lureau@redhat.com>
> 
> -- 
> Marc-André Lureau <marcandre.lureau@redhat.com>
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


