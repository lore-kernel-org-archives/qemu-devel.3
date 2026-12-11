Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BA7606A327
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Bn2J5Rtf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4fA-0003CR-2B; Fri, 11 Dec 2026 12:44:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc4eq-0002kP-Aa
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:43:48 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <berrange@redhat.com>)
 id 1xc4en-0005P0-Ja
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:43:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797011025;
 h=from:from:reply-to:reply-to:subject:subject:date:date:
 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
 content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=JHIRxdYC/B6ahCNkMNw9VO5TnsgrKAWjfPflaYrTUh4=;
 b=Bn2J5RtfihPocIWBlIBWDqv4pu4swAFP6dpqZVvlSSYXlD6k3k4+jIVy3vDPvZCo9IALVz
 yddVXp59sY0Q2DhAW0T/MsgQsJYX9sIW3cR17zPASYVVA+A6W9puWjct8laCz5bCA/9k3z
 THH15/zIKBVXQ+p/R7yWGxZETp3p6bA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-624-oVo4U82xNliDsPqLF6nixw-1; Fri,
 11 Dec 2026 17:43:40 +0000
X-MC-Unique: oVo4U82xNliDsPqLF6nixw-1
X-Mimecast-MFC-AGG-ID: oVo4U82xNliDsPqLF6nixw_1797011019
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 39027195608C; Fri, 11 Dec 2026 17:43:39 +0000 (UTC)
Received: from redhat.com (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 7F6F01956087; Fri, 11 Dec 2026 17:43:37 +0000 (UTC)
Date: Fri, 11 Dec 2026 17:43:33 +0000
From: Daniel =?utf-8?B?UC4gQmVycmFuZ8Op?= <berrange@redhat.com>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v2 35/48] include/qemu: add QEMU_ARCH(...) macro
Message-ID: <axw2RSGcdU1tJPrt@redhat.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-36-berrange@redhat.com>
 <76fb0d05-60e9-4f84-b42e-b7e8ad2f211c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <76fb0d05-60e9-4f84-b42e-b7e8ad2f211c@oss.qualcomm.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
Received-SPF: pass client-ip=170.10.133.124; envelope-from=berrange@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.842,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 09:40:24AM -0800, Pierrick Bouvier wrote:
> On 12/11/2026 4:40 AM, Daniel P. Berrangé wrote:
> > Add a QEMU_ARCH(...) macro that takes a list of arch names and turns
> > them into a QEMU arch bit mask. The arch names correspond to the
> > suffixes of the SYS_EMU_TARGET_xxx constants.
> > 
> > IOW,
> > 
> >     QEMU_ARCH(ARM, AARCH64)
> > 
> > is equivalent to
> > 
> >     QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
> >     QEMU_ARCH_BIT(SYS_EMU_TARGET_AARCH64)
> > 
> > The macro supports selecting upto 8 arches, on the basis that
> > the common usage will be either to create a bitmask of a small
> > number of arches, or to use QEMU_ARCH_ALL for everything.
> > 
> > Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> > ---
> >  include/qemu/base-arch-defs.h | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> > 
> > diff --git a/include/qemu/base-arch-defs.h b/include/qemu/base-arch-defs.h
> > index f2e3bc54203..0756230ba66 100644
> > --- a/include/qemu/base-arch-defs.h
> > +++ b/include/qemu/base-arch-defs.h
> > @@ -9,8 +9,28 @@
> >  
> >  #include "qapi/qapi-types-machine.h"
> >  
> > +/* Takes an integer value for SYS_EMU_TARGET_xxx constant */
> >  #define QEMU_ARCH_BIT(target) (1ULL << (target))
> >  
> > +#define _QEMU_ARCH_1(a) QEMU_ARCH_BIT(SYS_EMU_TARGET_##a)
> > +#define _QEMU_ARCH_2(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_1(__VA_ARGS__))
> > +#define _QEMU_ARCH_3(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_2(__VA_ARGS__))
> > +#define _QEMU_ARCH_4(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_3(__VA_ARGS__))
> > +#define _QEMU_ARCH_5(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_4(__VA_ARGS__))
> > +#define _QEMU_ARCH_6(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_5(__VA_ARGS__))
> > +#define _QEMU_ARCH_7(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_6(__VA_ARGS__))
> > +#define _QEMU_ARCH_8(a, ...) (_QEMU_ARCH_1(a) | _QEMU_ARCH_7(__VA_ARGS__))
> > +
> > +#define _QEMU_ARCH_SELECT(_1, _2, _3, _4, _5, _6, _7, _8, NAME, ...) NAME
> > +
> > +/* Takes a list of SYS_EMU_TARGET_ suffixes */
> > +#define QEMU_ARCH(...) \
> > +    (_QEMU_ARCH_SELECT(__VA_ARGS__, \
> > +                       _QEMU_ARCH_8, _QEMU_ARCH_7, \
> > +                       _QEMU_ARCH_6, _QEMU_ARCH_5, \
> > +                       _QEMU_ARCH_4, _QEMU_ARCH_3, \
> > +                       _QEMU_ARCH_2, _QEMU_ARCH_1)(__VA_ARGS__))
> > +
> >  enum {
> >      QEMU_ARCH_ALPHA =       QEMU_ARCH_BIT(SYS_EMU_TARGET_ALPHA),
> >      QEMU_ARCH_ARM =         QEMU_ARCH_BIT(SYS_EMU_TARGET_ARM) |
> 
> The name QEMU_ARCH for the macro is confusing, as QEMU_ARCH(ARM)
> represents only arm, while QEMU_ARCH_ARM represents arm+aarch64.
> 
> How about we solve two problems at once?
> 
> Let's change semantic of existing QEMU_ARCH_* in base-arch-defs.h to
> cover only exact target, and not base architecture. There are not so
> many places where this enum is used so the fix is pretty easy:
> - hmp-commands*
> - qemu-options.hx
> - system/qdev-monitor.c
> 
> Then, we can drop the macro here, and simply can use:
> .targets = QEMU_ARCH_ARM | QEMU_ARCH_AARCH64.
> 
> This way, we avoid one more complicated macro and make things clearer.
> What do you think?

Yes, having QEMU_ARCH be a 1:1 match of SYS_EMU_TARGET would
be less surprising for everyone.

With regards,
Daniel
-- 
|: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
|: https://libvirt.org          ~~          https://entangle-photo.org :|
|: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|


