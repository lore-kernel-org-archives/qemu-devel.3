Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AC2606A6A3
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fzmpi4l6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=awvSLH/0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdD2Z-0003FE-Hq; Mon, 14 Dec 2026 15:52:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdD2W-0003Dj-5e
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 15:52:56 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdD2T-0003ks-2A
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 15:52:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797281572;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=7Kk4wrlo1s4jeUF1SQdjS8E4gjb8s5h2fchzY/ugR3Q=;
 b=fzmpi4l653CO/5hYYV5uIWqmVeb43tnu5ed+w3rR7AYzriXTOS3HcmoKRxVI8cAZZTbsHy
 IThlxB5eQY0NuFck1aBW4lvIc7uWK8rX/GZpmBZzVjJzGzPc8vnntxJDF0wKLU0LAUGfnD
 7bCaSKAy8B7GeV4rzCype5V2KSyHfdU=
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-209-bN-eOnsuOBeVaBou0I4zmw-1; Mon, 14 Dec 2026 20:52:49 +0000
X-MC-Unique: bN-eOnsuOBeVaBou0I4zmw-1
X-Mimecast-MFC-AGG-ID: bN-eOnsuOBeVaBou0I4zmw_1797281568
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-382af5cfc58so7304542eec.0
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 12:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797281568; x=1797886368; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7Kk4wrlo1s4jeUF1SQdjS8E4gjb8s5h2fchzY/ugR3Q=;
 b=awvSLH/09CJZRyafDXMqdU+la6N6UbnlDcrg1xm0VsjPLIP7YmAkVW7RymdEyQD0Mb
 6IcBhkoh77VeZWKAfDW+8BVFDOpC3Po+V1YC/5MPogdWykal/hAhuCPLBw27/60qInnI
 +vdtgMewfX0WR//yYF39lTmfAk1JIQLlrR4Lx9QSDUTS5DTX4Hqfg4eCvLvbgU1sSvtk
 RiRl4enIdWjgSNKtE4BSIavA32Xe0DAG3MPcfYwF/K/sagDhukKKpVexDinwvFscUlXT
 bvCmVzGjmT1UEquG8WxqaI1fvyB9Kz2Evg9zTEfpOWISgIBL/IgQddBwZcHvVCh5TSc5
 6Fbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797281568; x=1797886368;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Kk4wrlo1s4jeUF1SQdjS8E4gjb8s5h2fchzY/ugR3Q=;
 b=QYdPuNlsZ15nj0QZQ8pkN3tw/D3TPTZ9xLsSra57E4vPSwrqgSPLuj6AzgpIpujmvs
 1ewR9p4bO5QT9uCmB6WKYgo0u2ltaMkRT+mpknN2MCXEdnkHPIAPbDu6jHbTzU76TTn2
 nF/ZbVZa3ckYpKlZPcBCl8EhXs/vFD+/iqyPuW3FQu+u/Kv1W2M9VFFjooqLTx+XX2dv
 jMB41P5B63YvZzyHNBQyQgUxxS48pJJu6go09O3eleTLW1GYGr8fPRJjnE/EfbaE14/0
 qwnszXc7yXZFsTNmTpxz3qmO6XuFeLpVMAwNov4uSNpRzCwp00MgigfWOtjHTRn/YiGL
 f+nA==
X-Gm-Message-State: AB4q+uHFXSlksysFwBbnqOADv3VrvispZm4hs+1yj6yy51DyWEIomxwf
 Gfp270LkpjilOsnV7begRZMPTFatKym1UTRlMRbXAak4/W2yisvSU4Fv7XlJUbsscHpw/WB8w6f
 U1GFV4yVVRtk3pviUQSBswHdx0zIEJwVf2WegLezpoHQl39da+R8EJeM8
X-Gm-Gg: AZFdTZfdW/lWTY2/mXSutI62JjFXhn9peBAjidp4Fb5EZfLyos3XDIMQL5hVJ4p4fwk
 6vIQwGQ4cbi3+Yutu4kcrm0Pi60M6bKfC5FwThdraXgS0oTxaWQly48C2O5CMfSCm+g6oXRj6/9
 ZnpjZEP+Jcav6ZcR+m0Gl4TWx99s0HIiFZlTwA9bYvAQQq9BMcjLqzm2o04zMhy9INi6HI5j0MM
 jacMCjJHIJXuKjhwXwAw4oblPE69PyeIfFl1hNrZs5uRriAxwWHn3IWVlmrUy0N8xK5qwVh2adp
 7ppsbzJKSRtxzBiDGFLIY+unEgHF7aIXU7Aoq0LnbmK4T2wB81OwDaeytnjE/cfnlMWsjSsbrrG
 x7yNdbV/aKAHPOWC9csjrBHar+1KE8ezPoFHJ5XVpejd9
X-Received: by 2002:a05:7300:1486:b0:387:1be3:2c1b with SMTP id
 5a478bee46e88-389f6340974mr10139025eec.15.1797281568019; 
 Mon, 14 Dec 2026 12:52:48 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:387:1be3:2c1b with SMTP id
 5a478bee46e88-389f6340974mr10138995eec.15.1797281567391; 
 Mon, 14 Dec 2026 12:52:47 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7702c4asm27421089eec.22.2026.12.14.12.52.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:52:46 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:45 -0500
From: Peter Xu <peterx@redhat.com>
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: qemu-devel@nongnu.org, alex.bennee@linaro.org,
 =?utf-8?B?U3TDqXBoYW5l?= Graber <stgraber@stgraber.org>,
 Jesper Devantier <foss@defmacro.it>, qemu-block@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>, Fabiano Rosas <farosas@suse.de>,
 Keith Busch <kbusch@kernel.org>, Klaus Jensen <its@irrelevant.dk>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v2] tests/functional/x86_64: fix race in NVMe live
 migration test
Message-ID: <ayBXHaRu0SRBa5sB@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261203095327.31399-1-alex@amutable.com>
 <1f796aedadf5937494cafc227201be5073848f67.camel@amutable.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1f796aedadf5937494cafc227201be5073848f67.camel@amutable.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:51:41AM +0100, Alexander Mikhalitsyn wrote:
> Dear friends,
> 
> gentle ping ;-)

Fabiano is in charge of this release, not sure if he has already queued it
perhaps for the 1st pull for 12.0..  Anyway, I'll pick it up if he didn't,
so no worries.

-- 
Peter Xu

