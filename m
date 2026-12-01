Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02000606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PTCK033G;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=iJAWrsXa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYJWd-0002pz-EH; Tue, 01 Dec 2026 03:47:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYJWb-0002oD-Dm
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 03:47:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xYJWZ-0008W1-Vk
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 03:47:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796114863;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=qmvke1W8qIgRp30anFpq9v3jxzOXeABz424cRNXKTUg=;
 b=PTCK033GJOpnHfew52xRoQ5Iq0KYqoZLFi3lh7AUSOs0OYjYMo6Baq6zIXTG0VThOGJwno
 1XveuTHi0Q98kCh8UyhgCE5wVwFH8cEZoRJmoh7mgX55G1rgVjLzEqeYU/JWhjhslrBFnN
 Dct/g4RsL2pKnDYLy3f1XvbmLu8lKUk=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-411-x96a1-ajOBCN-jccCWRUmw-1; Tue, 1 Dec 2026 08:47:41 +0000
X-MC-Unique: x96a1-ajOBCN-jccCWRUmw-1
X-Mimecast-MFC-AGG-ID: x96a1-ajOBCN-jccCWRUmw_1796114860
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4a589b28bddso2670539f8f.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 00:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796114860; x=1796719660; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qmvke1W8qIgRp30anFpq9v3jxzOXeABz424cRNXKTUg=;
 b=iJAWrsXaDMeF6FrvTQcqtpo4zn7LA8dZaIbWHu5gMSypzPWKNAdTpoXUxA961sWZRe
 XeHFAv92LzaZUg0EMVw90QzluDrlzIlk+HBsEF/gG+AY0FpbH2ZFhr2SaaFnFVgHUEg+
 WZkC6DDzt3qV0mRiLmiUl4j8Cc3CmbFJmisgLJDPwK/gWNytW5mcOu5l0szjx631cWKK
 i9bijbxa8AJs5N/1zz4j4Y3DKOe85Dcnu8EeiHjiA+dEnCo+oYG49/0cqR9EP6DANAnz
 ptjfJkvE3IFzTCkgyjoWYI2hA7uB1bXHXwW1G/1pxtBr9mPRFaAEI6Y4AjyV7TZ/NrEw
 95WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796114860; x=1796719660;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qmvke1W8qIgRp30anFpq9v3jxzOXeABz424cRNXKTUg=;
 b=ZqrfJka/v5WlOYFMGf3s4RL7tm3AcJEmBhu+VcI/07AWyG3dyUEgPL7R2q2YBuxkjS
 LOuvrLTv2eQW6MP9mmgRX6+zQjij6kfUhEgedq97O94ZVH2bsXYiCsbJtBkJHmHteGs0
 Pzv/JSq2bj/zhvfM38kdVDmFs+Uh3HUU4dOObFpByosaebWkjV7o5tbBuLCq9IyKj6/O
 shPOQd/oX1IhnxZVAT+UibT9Oj+tMoBWoPxe7rDKwKoTfRZS1KPRSfDppaoHW2KVhJ5e
 TZaZ+NBYDWl61V6eUm0GuMwGpfKkeYbxSbr9x3IARVackFk/mwNHFwY6ZdAS53EfeGbP
 SGrQ==
X-Gm-Message-State: APuU4Z86IHMpQllc38zXdIM2yoLYOGQlkbBZdKwRGyTnw5ST1wN8KxE3
 CZ0koBd3V2HxUQL4nbf3/3gXpABZw27yG20S/D9z5iBDGOkGeqHrs1nRqpNg4Jv2lM+92TFNKvk
 JvkII0FWLOztam7KJMY133Un7KaMqwldKzVEO+wtkqhbKWqNQRXLlVpKsRLogJbKIldGYjh0ZI1
 ABEk5QiysBEjdwR+6oWOejsM1K6oCg1NTsBQ==
X-Gm-Gg: AZFdTZe9Ul65qW8Uhs1WtJHMC0IL1wQH30NyJHCnzqdx7zbidgAeMekd8DgOlwLedbe
 nx4IquyKb5vTEjYqwiCwUE1twt/M0wD45o1aVLdyZ06vRuNF85N0HDH5YKGJUczY91x65IB3qma
 aWP5PkxqPS8XTWIiC4ZpnQBkF8wcdZ4C2GA8aqQ1wtzS9HkEewV0ji7BsSdIpcuCfgM0za+wSQa
 j/GlsW/o+0VqtyLf0Hmij9uDTDf5n6k7P0EELzS/TxIFGP0Gm1XfArpQIz2F5dVlnQ1SYwZ6tWH
 RE62nkdg1oVQaZPQ9AEFPthPR0hnFC1dGXIFYzvK+dPyYDzgd873HHbFWbXiC4EfbrsLdK6b6nz
 R6e+ejSCMFHmehJv/lbC+fBPFvmmvilFquPwSV/x4sKv3Yl0bMB+0Se6Dn5G5VQKcPzf3nEGzsh
 /0kRnDPS9oZtxo
X-Received: by 2002:a05:6000:258a:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4aba53215femr72487301f8f.0.1796114860140; 
 Tue, 01 Dec 2026 00:47:40 -0800 (PST)
X-Received: by 2002:a05:6000:258a:b0:4a5:a777:b5df with SMTP id
 ffacd0b85a97d-4aba53215femr72487252f8f.0.1796114859710; 
 Tue, 01 Dec 2026 00:47:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm69852691f8f.44.2026.12.01.00.47.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 00:47:39 -0800 (PST)
Message-ID: <381ead68-3dbb-4c2f-afb5-096f96c85b81@redhat.com>
Date: Tue, 1 Dec 2026 09:47:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] Fix build with clang 23
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>
References: <20261130125615.728947-1-clg@redhat.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261130125615.728947-1-clg@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=clg@redhat.com;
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 13:56, Cédric Le Goater wrote:
> Hello,
> 
> clang 23 extended -Wunused-but-set-variable to file scope statics
> (-Wunused-but-set-global), failing the build on five set-but-never-
> read variables. Four are dead code; qemu-vmsr-helper is a real bug,
> the helper never dropped privileges.
> 
> These are long standing issues, so I would say not stable candidates,
> but it would be nice to have them in 11.2.
> 
> Cheers,
> 
> C.
> 
> Cédric Le Goater (5):
>    qemu-vmsr-helper: Actually drop privileges
>    qemu-keymap: Drop unused ctrl modifier
>    tests/qtest/migration: Drop orphaned tmpfs global
>    tests/unit/test-qtree: Drop unused destroy counters
>    tests/unit/test-rcu-list: Drop unused n_nodes/n_updates counters
> 
>   qemu-keymap.c                             |  2 --
>   tests/qtest/migration/compression-tests.c |  5 -----
>   tests/unit/test-qtree.c                   |  4 ----
>   tests/unit/test-rcu-list.c                | 11 -----------
>   tools/i386/qemu-vmsr-helper.c             | 10 ++++++++++
>   5 files changed, 10 insertions(+), 22 deletions(-)
> 

Applied to vfio-next.

Thanks,

C.


