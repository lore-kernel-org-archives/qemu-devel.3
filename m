Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB06606A330
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FPEPGRgm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=swjDD0TN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2kz-0003iq-4E; Tue, 08 Dec 2026 16:29:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb2kw-0003iG-DE
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:29:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb2ku-0004WZ-OC
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:29:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796765388;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=6JPdfOOUoeVTHu0ISprPLvWxP4OXUmY3HOAuSzeOCBY=;
 b=FPEPGRgmJa1IwR2MDZYhHte4Z5RxJiHiGWZ/Y2GpfZk+5DCpnHnOFaG+07ut3LUcIZCK5a
 e1SXywau8FalwNEEmAeUMuR/hplM5tJBkQKQOdrkUHhxOBIqV4LY0Ok6Wyok3FyKUxFgy6
 uUXPl4jhMOlPsdzCFuwj/E57lpB+ZKk=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-537-Tbn_N3GYNBmRCKdO3_DkhA-1; Tue, 8 Dec 2026 21:29:46 +0000
X-MC-Unique: Tbn_N3GYNBmRCKdO3_DkhA-1
X-Mimecast-MFC-AGG-ID: Tbn_N3GYNBmRCKdO3_DkhA_1796765385
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923c287b30eso2492976d6.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 13:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796765385; x=1797370185; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6JPdfOOUoeVTHu0ISprPLvWxP4OXUmY3HOAuSzeOCBY=;
 b=swjDD0TNpZ+855A4saPpMQ/h2TfZv3nHUe0XdY1vrn9PK5TaHzTwjp+6knHiNtkEdJ
 AqcyXfr1ZHulFSmXVjlflLo/3OhVONnexhVJQJFowsb7LGt9p2yCiriFn42YZ9Ix5iLQ
 fUnoovsajI4loFX4htxr2MN1T5MgnRUECr9OBlwn+3n1smOuh/Dx8oibiAFdTbWDCb79
 vgRK07qfIR/glzODjoMydXmevW9PJqMqwy5f6w4+7czuUt2GnknI9MFpe/cv3rsVA4mw
 rrBcQvK+YQg+b2Qm+gsZ1IRuEndLzHyORmQtUBUctoVvnpbCxkez/8zavzrJ+P2j/O6E
 UQzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765385; x=1797370185;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6JPdfOOUoeVTHu0ISprPLvWxP4OXUmY3HOAuSzeOCBY=;
 b=gdIqr1vRG+SPzh4smScZM//pxdro7DR7LK/Ztd4yxUrPu+NJmvFZ8LM+yxlXPGsHCX
 YIuyJhWXVOakZCkwI9P9Vq2ZHRtsmVjX7ey+tBvrHxkVZkbSuodRdf46PC05+GND9A4n
 9WnVU/QC5RnMcAr6NYp0wFfAnm3eMOj2ZP9KWXn5WmKX5u68Zu6x9KqPy1lDU+i+/UOD
 zbsX3Qv4r3VVTOhPGqRjnUHGUr/paWsW6RVVzTJrUv7o5v4+EPXfw1GLRnYbpKGKHs/T
 +quug7xN+GUbFxt/WgHzxgpSjxK3gv3LGfglWMcx0WImL4qtQyO/uc5N8Vp/I/BuxBCu
 bsWg==
X-Forwarded-Encrypted: i=1;
 AL+hErG7sq72LG3owb7GIlHrLyTP87M1ukYaofaOl20h+T+nTswvnYeWqKYW8hDW+VrxC6urhHuY9G6foSps@nongnu.org
X-Gm-Message-State: AB4q+uHVrHid+EpNxy31MgQq+xItJiP7vo+PU0JMHZSsF/q/ea69KG4H
 1LuEoZRNq17rMa5prAc0y1k6DdpzufuMaK/hb7bCOd6HBoO2e0qlAwqe6w6/dTRi+qw8i1Qw5qV
 4jySlxV6zBJQDSEUBEDEZLm9Z0g1gb9V+L2MtKv6pJLC7osyMXYS5rume
X-Gm-Gg: AZFdTZfM1tGFf5CcwE2fTmQdUwQTIIQDV4QK8QcBtAkBLyiFTvVboyTzrNX1Fq2yFC/
 eiyR9gvWVcNpjKNRTpUZ6B5z/61rcaE/iJw6ku8P8GzE6NXX14KJUX5SUcRY4yIiQAffNFolZN2
 pmkuXAut0ygRYX+dUiUi5R6ZsfAuaCgEl6K2fWGO6eAniFUFdStD+NU7NVpT7exN426J1VSA7Pk
 rj/buvuhVEi6DdOiyth8y198qaaoYDXnAU1aDiQKpKuNOerqETf2IfVH1dQXR+XL75LbiYSo7YH
 7tlBIoDWyNl5I2PGt0zYsgNL4xbAJX1ktO5Ef4VY0QeuEbg3GpurqHOu1Sc1lAKZwe751llIROY
 gRFzQGPZcbQZVXcFKcytTa053dJijpVbOGDul1EesrPE=
X-Received: by 2002:a05:6214:3189:b0:921:1d6d:6674 with SMTP id
 6a1803df08f44-923c35f6b14mr7359486d6.2.1796765385030; 
 Tue, 08 Dec 2026 13:29:45 -0800 (PST)
X-Received: by 2002:a05:6214:3189:b0:921:1d6d:6674 with SMTP id
 6a1803df08f44-923c35f6b14mr7359076d6.2.1796765384480; 
 Tue, 08 Dec 2026 13:29:44 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-923c3128c6esm4028056d6.14.2026.12.08.13.29.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:29:43 -0800 (PST)
Date: Tue, 8 Dec 2026 16:29:41 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 00/13] VFIO device migration parallel state transitions
Message-ID: <axh2xY9sUEB2OhZO@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <cover.1792758435.git.maciej.szmigiero@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 09:16:11PM +0200, Maciej S. Szmigiero wrote:
> From: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>
> 
> This is an updated v2 patch series of the v1 series located at:
> https://lore.kernel.org/qemu-devel/cover.1779217494.git.maciej.szmigiero@oracle.com/
> v1 also contains detailed description and benchmarks of downtime performance
> improvements brought by this parallelization.

Just a trivial comment on cover letter: I'd suggest still keep the
important things, e.g. numbers around in cover letter, it's still important
info to justify the work, and it may start to get lost or becomes unobvious
for reviewers start joining, if not put directly in the cover letter.

ps: PTO starting tomorrow, but I'm back next Monday.

Thanks,

-- 
Peter Xu

