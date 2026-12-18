Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDE2606AAC9
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UxIlSY9T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeX8k-0004LM-JV; Fri, 18 Dec 2026 07:32:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeX8Y-0004BV-MY
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:32:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xeX8R-0006Ne-K1
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 07:32:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797597149;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=O6cUjt6haCtGb7eAAar3S3QwyVeqCYXpyzA1863oUCk=;
 b=UxIlSY9TFqVYD0P06rLDfVVaLkF5+NgrwowsHne0xK+uZ6A1OX6PfsPPPABiWD1jlo7XEC
 BFf39q63zvYCh5ZOFjP7ulhVoiCX4ZTh7L843/49PUs9VUJucQj6RecIqLThon02yyr81E
 4cmAJ3QtYzubY36frMddtLRcAPjv0hs=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-440-JdxMiuboMnO8ilFLK8rtEQ-1; Fri,
 18 Dec 2026 12:32:27 +0000
X-MC-Unique: JdxMiuboMnO8ilFLK8rtEQ-1
X-Mimecast-MFC-AGG-ID: JdxMiuboMnO8ilFLK8rtEQ_1797597146
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id ED014180044D; Fri, 18 Dec 2026 12:32:25 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 35ECB58E; Fri, 18 Dec 2026 12:32:25 +0000 (UTC)
Date: Fri, 18 Dec 2026 12:32:22 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH 19/27] accel/qtest: declare qtest accelerator as secure
Message-ID: <ayUn1jss1fUCG6mY@redhat.com>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-20-berrange@redhat.com>
 <CAFEAcA-GDqeiPTVQtO6bmkYYKiGPV7z1Lr2EjybLcf0gWfxAqQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFEAcA-GDqeiPTVQtO6bmkYYKiGPV7z1Lr2EjybLcf0gWfxAqQ@mail.gmail.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.931,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:45:09AM +0000, Peter Maydell wrote:
> On Fri, 18 Dec 2026 at 11:19, Daniel P. Berrangé <berrange@redhat.com> wrote:
> >
> > The qtest accelerator cannot run any real guest workload, and is
> > thus secure inherantly against malicious guest workloads.
> 
> "inherently"
> 
> >
> > Marking it secure will allow us to validate security flagging of
> > machine type built-in devices in qom-test, and won't create any
> > CVE load since there is no exploitable guest path.
> >
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  accel/qtest/qtest.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/accel/qtest/qtest.c b/accel/qtest/qtest.c
> > index bb1491d93b4..6198901843d 100644
> > --- a/accel/qtest/qtest.c
> > +++ b/accel/qtest/qtest.c
> > @@ -58,6 +58,7 @@ static const TypeInfo qtest_accel_type = {
> >      .name = TYPE_QTEST_ACCEL,
> >      .parent = TYPE_ACCEL,
> >      .class_init = qtest_accel_class_init,
> 
> Maybe also a comment:
> 
> /*
>  * The qtest accelerator is not on the security boundary, but we
>  * mark it so as a special case, so that qtest test-case command
>  * lines for security issues can use insecure-input=reject without
>  * being rejected purely because of -accel qtest.
>  */
> 
> ?

Yep, good idea.

> > +    .secure = true,
> >  };
> 
> Anyway
> Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
> 
> thanks
> -- PMM
> 

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


