Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB459606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bJU2gyV4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdmnN-0007kb-U1; Wed, 16 Dec 2026 06:03:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ghoffman@redhat.com>)
 id 1xdmnH-0007jx-9n
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:03:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ghoffman@redhat.com>)
 id 1xdmnF-0002Tz-PY
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 06:03:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797419012;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=T91EK1Qq7h6XeyE14gDep4DIeWIaOJEBkUXgm8RR3q4=;
 b=bJU2gyV4ckFWWFqAeQoM7JX1/bqYjX0kkfaaoVsc1DKeqfCnAZ/euzDLm+riAuxfgbbaju
 Y3Or8p4NWeGxOLhpGE0xfwtOwECk0iFceueNbOj/q/96uRQwwWm5sIfbvhOji0Pclgtg3y
 aEaFJoAXd2/wDj5ovFtOy3naQMA6dU0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-227-_cbsZxJINJOn3SHAfBaugQ-1; Wed,
 16 Dec 2026 11:03:28 +0000
X-MC-Unique: _cbsZxJINJOn3SHAfBaugQ-1
X-Mimecast-MFC-AGG-ID: _cbsZxJINJOn3SHAfBaugQ_1797419008
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EDB6C19560AD; Wed, 16 Dec 2026 11:03:27 +0000 (UTC)
Received: from nucbdw.ghoffman.csb.home.kraxel.org
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8932818004F5; Wed, 16 Dec 2026 11:03:27 +0000 (UTC)
Received: by nucbdw.ghoffman.csb.home.kraxel.org (Postfix, from userid 11758)
 id 31BBC4078566; Wed, 16 Dec 2026 12:03:25 +0100 (CET)
Date: Wed, 16 Dec 2026 12:03:24 +0100
From: Gerd Hoffmann <kraxel@redhat.com>
To: Luigi Leonardi <leonardi@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org
Subject: Re: [PATCH 1/2] hw/uefi: reorganize variable attribute checks
Message-ID: <ayJvnPacFb-vUBIo@nucbdw.ghoffman.csb.home.kraxel.org>
References: <20261215152224.59131-1-kraxel@redhat.com>
 <20261215152224.59131-2-kraxel@redhat.com>
 <ayJm1ZiUkS2vSGQJ@leonardi-redhat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJm1ZiUkS2vSGQJ@leonardi-redhat>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.129.124; envelope-from=ghoffman@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:25:35AM +0100, Luigi Leonardi wrote:
> On Tue, Dec 15, 2026 at 04:22:23PM +0100, Gerd Hoffmann wrote:
> > Add a new function for attribute checks.  Move attribute checks to
> > happen earlier in the variable update process, specifically before
> > the code branches into "new/update" and "delete" code paths.
> > 
> > Cc: qemu-stable@nongnu.org
> > Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
> > ---
> > hw/uefi/var-service-vars.c | 46 +++++++++++++++++++++++++-------------
> > 1 file changed, 30 insertions(+), 16 deletions(-)
> > 
> > diff --git a/hw/uefi/var-service-vars.c b/hw/uefi/var-service-vars.c
> > index ef8849f81511..d3e3d164b853 100644
> > --- a/hw/uefi/var-service-vars.c
> > +++ b/hw/uefi/var-service-vars.c
> > @@ -241,6 +241,30 @@ static gboolean check_access(uefi_vars_state *uv, uefi_variable *var)
> >     return true;
> > }
> > 
> > +static efi_status check_attributes(uefi_vars_state *uv, uefi_variable *old_var,
> > +                                   uint32_t new_attributes)
> 
> I see that `uv` is not used, worth dropping or you think it can become
> useful in the future?

Partly out of habit to pass uv to all functions, but also because I had
more ideas to improve things in mind.  See v2 just sent.

take care,
  Gerd


