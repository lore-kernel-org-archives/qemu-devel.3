Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EB4606A327
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T5zWRY2F;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rq1Zdt04
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdqNl-0001wK-4V; Wed, 16 Dec 2026 09:53:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xdqNi-0001w0-Vk
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:53:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leonardi@redhat.com>)
 id 1xdqNh-00024g-8i
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:53:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797432802;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1QHDQGl7cKEQY3zatLPlYZfzpfpf1G4MaBBQ9DOVeGM=;
 b=T5zWRY2FmTL1dFGeuBmLIjkOxBy1mGHsNJMjkVboZbv+I4O7bQ4aI+d1oWfD1A+eikSFQ1
 jf5dym8eaoCS96jx/o35R7tmdbiOcdwx/uxbkWnCJe7bVT2i1krHgKdNByAy+ocWQPht7K
 ClZd5Kywlo7QfwhJeN1g9g76UdXUiL4=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-52-1kY4ZDb1P6uQ0KZ7gPfOhg-1; Wed, 16 Dec 2026 14:53:20 +0000
X-MC-Unique: 1kY4ZDb1P6uQ0KZ7gPfOhg-1
X-Mimecast-MFC-AGG-ID: 1kY4ZDb1P6uQ0KZ7gPfOhg_1797432799
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-48e011829easo1325735f8f.3
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797432799; x=1798037599; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1QHDQGl7cKEQY3zatLPlYZfzpfpf1G4MaBBQ9DOVeGM=;
 b=rq1Zdt040pkfenxy+LETIvSKgfgLGWj1aGQvnlAz4x1GjmIXQtDSnODvfm3WMrYOZF
 GOcKZLNrrJqYfdItrXhxXaU08JXecbzpSmrJiHV63X592wTzgtr/Yjz6MDEFKat8fHyn
 APVUh3ectd0gXr6YlpBJ5/Gq3DRgGphdQ3wyJwJbaDt29KoKrIb7X9AI2yeqtYz0+OBE
 8Z67Lwj5pgdNkC4kUvUpYncZ0k9wmj55x8/3VXIm/e95fxcrsk14WpaYW5+rYSGrhqyk
 EYsRygq+jEgzV70FqjBtJlXi3pPyBUJL/+i7gm9dEt8yu9SGxnP6LH0UHTUURA+JdyD0
 AUmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797432799; x=1798037599;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1QHDQGl7cKEQY3zatLPlYZfzpfpf1G4MaBBQ9DOVeGM=;
 b=Mbop1DdS+jPSpckDZR0CQ2zHKhVKwFBhtg886pOkWg42Q2ILMcRiEcKE0PX2Le5qp1
 QFFxdrrvSVi/GYJKaez8wNj0Q3/XefQWMO7BWtZAMswCCUXfm2qcwTJbMjW5kA8TLQrA
 kLYP9BrrbYxrAT6bzy13b6Zlbe4pRGy5oUQgiDbl1PsAJt2te3q+XJaHt2hQkquDmWrp
 a1J9Vy/IcDg66yPk+NwFdv0Sp6icTAAWHJBiFeQzSwZEoMqF59NnaqFZH9ieU2TxRPcd
 zgJRRf2VpiCz1TALgTca2ku1+oiqIvZrfx1VaDOGqeKg6IL5gh0U5v+udPUZ7y4JoAd7
 eTxQ==
X-Gm-Message-State: AB4q+uGP817Rf+2YW5qXyWS2MdnHtPqAlN/z3jrswOU5g9IPJUWiJXSZ
 hU2LBk7jk/z/u/xMwbvrUPuMKXalgWspKksCYCvPZ7wpLwueG2mkI0EasO38As4uyG6r0yCVrp9
 vGKXu5uvCV/Cvq0mJKaPiir6RWqtwAdgr2J6T68Lg4mfSimI3NWi6goQN
X-Gm-Gg: AZFdTZeDzBF5Ep+GZKXyivmQECmOXgo4Zt8bxJlADCAXvcmnzlDhm7QK+P6Xq/xlag5
 4KzS+KdPJufMKErZd6wccNqEplr133Frif6EWUObJWFFfrbnhdRwLtR3duPgLxkfzBPqqwMJ5Wr
 TLYJI+AwhHfjgiPBtu6pj50IJahYnmNfOYgWS4grLQfFp8MFjuHhtmX0NZ3tj8OTGwW4Q6sJAPB
 dKoPWTWfCpYmprxCdyVAdbudQCjwHSqDS96AZGn8Uu9nGIXBATbOMTr53TLHHTjVOmt+yCjRNuW
 ToNYLOc92E3k0cpU7izbgXIql0GOip7rV2RcwLoGxn3kbAxekx7JppESRgU/T1YrbhO/YL+e7Cf
 9IgfnK5n9ItipMXfS9KSP4NzqjolgEP3F5oP6IhcDf6lYIS7MUCW1SMQhht8XbQ170Mwqzyj8vm
 fNJDOIN6S2urjg9xpkCMA=
X-Received: by 2002:a05:6000:144d:b0:48d:ff0d:cfa5 with SMTP id
 ffacd0b85a97d-4ea7de5f72cmr4238038f8f.47.1797432799060; 
 Wed, 16 Dec 2026 06:53:19 -0800 (PST)
X-Received: by 2002:a05:6000:144d:b0:48d:ff0d:cfa5 with SMTP id
 ffacd0b85a97d-4ea7de5f72cmr4238003f8f.47.1797432798601; 
 Wed, 16 Dec 2026 06:53:18 -0800 (PST)
Received: from leonardi-redhat ([151.29.76.238])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb7a6b502fsm568792f8f.12.2026.12.16.06.53.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:53:18 -0800 (PST)
Date: Wed, 16 Dec 2026 15:53:16 +0100
From: Luigi Leonardi <leonardi@redhat.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: qemu-devel@nongnu.org
Subject: Re: [PATCH v2 3/4] hw/uefi: pass attributes to check_access()
Message-ID: <ayKls9Cf384XT0p0@leonardi-redhat>
References: <20261216110135.288311-1-kraxel@redhat.com>
 <20261216110135.288311-4-kraxel@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261216110135.288311-4-kraxel@redhat.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=leonardi@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:01:34PM +0100, Gerd Hoffmann wrote:
>check_access() needs the attributes only, not the complete variable.
>Update the function and all callers.  No functional change.
>
>Signed-off-by: Gerd Hoffmann <kraxel@redhat.com>
>

Reviewed-by: Luigi Leonardi <leonardi@redhat.com>

