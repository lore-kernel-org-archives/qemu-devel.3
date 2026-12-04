Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27260606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HrZ22i5d;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LqLJTCgH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZOPS-0005cy-5Y; Fri, 04 Dec 2026 03:12:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZOPG-0005bq-J7
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:12:39 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xZOPA-00069c-GE
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:12:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796371946;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=GJjmuPDF8Mwt66X+GvTmM97TX5DvD4K0vNnlTbqKWUw=;
 b=HrZ22i5dSkytpi9efTE2l3eW8mua0DrUJwVlwgOTWP6JOYesP0hm/dQhWvtuFHCCWCENXx
 vYEsNG8wJmOR05O7bRVaQeIbu5fsrNENWd9T+hWSDCmBof4TcoevGfPbNSAHrUpKn3kpYU
 pyShmy9gB96CeKU/1sBoNprADeYE5oA=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-608-fTlYy6avMh-KoGEWZCBgpQ-1; Fri, 4 Dec 2026 08:12:24 +0000
X-MC-Unique: fTlYy6avMh-KoGEWZCBgpQ-1
X-Mimecast-MFC-AGG-ID: fTlYy6avMh-KoGEWZCBgpQ_1796371943
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4903fc8537aso416442f8f.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 00:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796371943; x=1796976743; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GJjmuPDF8Mwt66X+GvTmM97TX5DvD4K0vNnlTbqKWUw=;
 b=LqLJTCgHBRj9Mqnff+oZymfgAipUpJ+3IVjJvt78NHgy3nRwxVcy5xxtDd+XZMFX8l
 zlKnu6Rn/bc2d+p6tr9bVIG2/7vqM/7WCsx2bK0u7bLJvLbKTl/27xrqieA36L0CxhC0
 QLAP9Z/y4zdb4MSofWQQvf7jcx8qSGQ6p6DiDZWrGbIkgxXCJUBVXMGeMpimxDP1QFQI
 3l+ht4TdW1h+n+YbO913fGtrZF4KIXVMrsp8GRzDfzCiXoHmp5mu31Cy6Uz7UWYnpIEc
 yBox1FwyeV5bABRqKK6SWXr1OecS1OYWDYVq8AcrNU6WBsyVcnS84ofJM7Tc8jD9JHfp
 HoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371943; x=1796976743;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GJjmuPDF8Mwt66X+GvTmM97TX5DvD4K0vNnlTbqKWUw=;
 b=m4RMKsQr8MhJZ3hUCMFaa2va5WbtPH+Ldq57jErgsk/UC1NWR8cbs065vOU4tcOetx
 A+hEmO4Zll9+JFuBga/UAdY3FPzvfhLcEYwYbQ8TLwYFtdG5LBpJBPBsw3/KVzGmChop
 rqHfi4yPCMOilbmJRLTdLlg6fCJ6Q1sfcHQHvjRoLvSq3AM+ZM7vLxvzB9UXi+wyoltG
 mA1lYGl3H0YXF1xF00oYG1wm/lewCMjc0CKdNYfkXFyOH9zj3ieP/W6jmBPp+k5bkfbL
 f+4oeTiN3dKILfrLuWGz1wW1AX6JPZJaK+knILVWaAM8D8H6D4WgNkEgdUkrdBWJYPF3
 3dnw==
X-Forwarded-Encrypted: i=1;
 AL+hErEzBDcIrvnZJhO9QQegeRYBq7wUzp/EVt0/tEViFDsa58X0EKNf76zPZQ/524Ov7FmdHLYqMpqO0dY0@nongnu.org
X-Gm-Message-State: APuU4Z9eEM6EBYwQZbUtoBJYTfXvGRYkesg++bfI2skfSTDLRDc1MADN
 WAhoAcqXMJXw5wmct20lp7kbJo7ASxmjEk0gPi0dySA7+HPv1Fj0Jl+J/mzitw40kbBee/o9Y6y
 lxZGFr4qoO9lMdoPP4733UOIZI4TwcaCHPLqghv76UEfHGS6KWOiBswf1
X-Gm-Gg: AZFdTZeiQNKlNlrivnn1gaMhICbqBbOMpti0hWxD6x6yaAnnhqmfWYwVhAPUxiGLxNE
 Z7rF+I3FKeLtsJbPQAShHgddbTaTBwXwCnjrTbyYym8EvfpXVe1S+/nnRvG/IYJ0tuG02ah+u+l
 d56ZEzHTGQ/R0pD1L1wCRS4ToEzDiIATntfTjI42X3hXExqwFWgraXF9c2ii5FBvNNiA3G+AN7v
 VQT4k7qVdCYUXqRf9q9/aagX1KQYUFGqqC2rRYA2uC2ad+WcnHpZ0gE/RCY/Cai90IYxn0Sole3
 Ph4RKvTDufQFHDqcp1C8vDZURCQnOwv23CtP+OoBS1ivKheu/1EQBg3HXrSLGCLw5YHZEIVRUIC
 aH1efH663VtbvVaH1k4sPeCDgY5txcX5vUqNm3TGV5ejuvAoNNDX21/wbAnR3jfz8WlyJs0yQ8f
 VajDDTn+Zqpdmn
X-Received: by 2002:a05:600c:3488:b0:4bb:68f1:5bc0 with SMTP id
 5b1f17b1804b1-4bbeb8f843amr17946155e9.33.1796371943332; 
 Fri, 04 Dec 2026 00:12:23 -0800 (PST)
X-Received: by 2002:a05:600c:3488:b0:4bb:68f1:5bc0 with SMTP id
 5b1f17b1804b1-4bbeb8f843amr17945625e9.33.1796371942877; 
 Fri, 04 Dec 2026 00:12:22 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cd84sm35775345e9.3.2026.12.04.00.12.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:12:22 -0800 (PST)
Message-ID: <1b4341c4-42f3-4401-b3be-c68aaa220421@redhat.com>
Date: Fri, 4 Dec 2026 09:12:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] vfio-user.rst: clarify handling of VFIO_USER_VERSION
 capabilities
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>, john.levon@nutanix.com,
 thanos.makatos@nutanix.com, qemu-devel@nongnu.org
References: <20261116114947.3365480-1-mark.caveayland@nutanix.com>
From: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>
Content-Language: en-US, fr
Autocrypt: addr=clg@redhat.com; keydata=
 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
 uVKe8BVz4atMOoktmt0GWTOC8P4=
In-Reply-To: <20261116114947.3365480-1-mark.caveayland@nutanix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Mark,

On 11/16/26 12:48, Mark Cave-Ayland wrote:
> The vfio-user protocol specification currently lists each individual capability
> as being optional and provides an indication of the default value within the
> description text.
> 
> Clarify that all VFIO_USER_VERSION capabilities are optional (including if no
> capabilities are provided in "version data") and move the default values to
> their own separate column within the capabilities table to make them more
> visible.
> 
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> ---
>   docs/interop/vfio-user.rst | 61 +++++++++++++++++++-------------------
>   1 file changed, 30 insertions(+), 31 deletions(-)
> 
Is this version fine ? or is a v2 expected ?

Thanks,

C.

