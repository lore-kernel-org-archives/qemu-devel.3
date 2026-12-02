Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A563F606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y+APOREz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hRPgqEsp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYm8j-00047v-EJ; Wed, 02 Dec 2026 10:21:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYm87-0003zF-4D
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:20:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xYm83-0002WQ-Ca
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 10:20:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796224819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=F67NZgMwDssm7kE6plXILXF5Vm0v8fV8L7BwRGB1Co4=;
 b=Y+APOREz0Z6GbHUaVToLqQhPmQZYHY7xGXL6QTJ75BdIx0we1xeEwZR76xlJsqN8GTqM4J
 0X6wNeXnroSbBGwhPqxURB6Tl4T4Jcabq8WuiNn51SXWylEGZmIghAJ7AyyUFBQMzBEYff
 9H6cRWVfyR1qJ46Rcci2fy0HC8KduBQ=
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com
 [209.85.208.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-370-eL3LpTwZOGOZLVOZ8APl-g-1; Wed, 2 Dec 2026 15:20:15 +0000
X-MC-Unique: eL3LpTwZOGOZLVOZ8APl-g-1
X-Mimecast-MFC-AGG-ID: eL3LpTwZOGOZLVOZ8APl-g_1796224814
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6b897016acbso1074199a12.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 07:20:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796224814; x=1796829614; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F67NZgMwDssm7kE6plXILXF5Vm0v8fV8L7BwRGB1Co4=;
 b=hRPgqEspfM9dpXk2xBFJ1XSbZgNOyLC8Ns2Q4N0y0n0N0msErK9Is8Uz0seX1kEw9R
 Y6PsMx7hlOP4XooFvQNxhz5bSOFstddCW4XYPaYw8YrlG5+/hL44+WKV0I7PjKql4yU4
 ApYcFZo9S5CKeRxfQ+2qTKsuAYhQASDDmqDYH/y62k6bEv8qGXd57bDTzs4mMEMLQY/z
 jwBTq5TuaYr3pN8a2IG2LN3aHEbsFFtVbF3tmjqOzfybogm6DlM/5LgQ9OkJhapJwG9n
 If9lDfP/1HHFupNPlfzO3lpTsVUfuhLHfdDo3dM731SX64/rwGCSEmKZNYQ6v/IRxT3/
 3nqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796224814; x=1796829614;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F67NZgMwDssm7kE6plXILXF5Vm0v8fV8L7BwRGB1Co4=;
 b=dYagYx22Pzu9WzOLuRwM26Kw23sTLPZLjdkJFddMwvhIM9XDLnjzFf9D2PZbWe5fSa
 +jzzMLwU5yciADplKD+tiTmBf/xP89dDTFte8g7UXFXVRotql2gGiigJQCTQgsoCfgZ0
 FYGJxUoRN9UMWyaP9vs2cGeb18fn2o3OCTZHv2FORDKgTvS/kXwV1AZaEalTiVkAZEpZ
 TK8x6BK+5mC7L2wikgdO/9jD3KQnVmYifKX2DY/yCbLTLcbpNbxO5OR96GKP7ujH/M5M
 xbF+B3mxsW9orxBAwWD8Vbx7lz6uOC8BOXeHng+HYCOOnu4l+pHSs2cNdN7TmRZm0Vp6
 zD4A==
X-Gm-Message-State: APuU4Z+vMTAFacEPxNfPGT+9AtWKp58AtGFN2Zheh5ygPp7+zMVM3OHP
 7nj+pyhmxC6XS7/eeptVJrQiIEtaFaY0y6++1DTKSKEIkFB7khvb9tqLtz3PaKlRfwl6ldcatl6
 Nz7qgGMZOShSRB/abIwP7+kiAN1YVUB/0kcXdMhAO8JH1B3bm8RsBqwWiyJhUtRs9nmQRWGL8wB
 DxU/o8qDcR0NEOgEWO+FhIkztEBdS6HPSVNcZRvFw=
X-Gm-Gg: AZFdTZdiYv9HS5ryKscKH0As1N8isTf8VS3KYmfPDkHYNieIRQQxIaG1pyvyp/i1j4i
 vf5MCLOoA0gRNSwCc0sGn/Xa9ihsV7WUwl+10OLRqvKNu0ulYkbjwwJ6fTWeUfdLdOxveAzLSOs
 v4gLHeIubNJs4cAIGbBwpNCkTC83HtAMtHVCKJqpppPFlLX1zO3ZktUwc5M1GicqEei5pTTeh1h
 4Ami0ADGnbMQDNcwM0lldv3WVJab7SUFEu7Q0pzmSV9AZ7Kv5424shMmGChe6NqTcnSV4h5LZHi
 0Zi16GAizEeDTjdpQTyw9tBflU6c6qfRbLXJt4UyeoFWt8OtNNSiW7C212Xt5cRzkohGbvNjp/N
 Kvu5E6WbNrbSPcoEkWsu1/IueZEWzp42LBgJEpuKSHmzaDlCwET0mYt+/5PJqsk+LTW1pN3hTst
 gJY5NLfm4k+Dii
X-Received: by 2002:a05:6402:5cd:b0:6b8:7ede:72c4 with SMTP id
 4fb4d7f45d1cf-6bbc9cf2656mr9606926a12.33.1796224813755; 
 Wed, 02 Dec 2026 07:20:13 -0800 (PST)
X-Received: by 2002:a05:6402:5cd:b0:6b8:7ede:72c4 with SMTP id
 4fb4d7f45d1cf-6bbc9cf2656mr9606899a12.33.1796224813261; 
 Wed, 02 Dec 2026 07:20:13 -0800 (PST)
Received: from ?IPV6:2a01:599:11e:5427:2e1f:a7c2:40b2:f25f?
 ([2a01:599:11e:5427:2e1f:a7c2:40b2:f25f])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bb07844211sm10360014a12.6.2026.12.02.07.20.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 07:20:12 -0800 (PST)
Message-ID: <4b9642f4-df88-4675-be1f-9d55ae5f480d@redhat.com>
Date: Wed, 2 Dec 2026 16:20:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/12] hw/s390x/ccw: Remove deprecated s390-ccw-virtio-5.2
 machine
To: qemu-devel@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>, Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>, Cornelia Huck <cohuck@redhat.com>
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Jason Herne <jjherne@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Halil Pasic <pasic@linux.ibm.com>, qemu-s390x@nongnu.org,
 Ilya Leoshkevich <iii@linux.ibm.com>
References: <20251017133002.61410-1-philmd@linaro.org>
 <20251017133002.61410-6-philmd@linaro.org>
Content-Language: en-US
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <20251017133002.61410-6-philmd@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 17.10.25 um 15:29 schrieb Philippe Mathieu-Daudé:
> This machine has been supported for a period of more than 6 years.
> According to our versioned machine support policy (see commit
> ce80c4fa6ff "docs: document special exception for machine type
> deprecation & removal") it can now be removed.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
> ---
>   hw/s390x/s390-virtio-ccw.c | 12 ------------
>   1 file changed, 12 deletions(-)
> 
> diff --git a/hw/s390x/s390-virtio-ccw.c b/hw/s390x/s390-virtio-ccw.c
> index 7be998168e8..103b0c4d73f 100644
> --- a/hw/s390x/s390-virtio-ccw.c
> +++ b/hw/s390x/s390-virtio-ccw.c
> @@ -1109,18 +1109,6 @@ static void ccw_machine_6_0_class_options(MachineClass *mc)
>   }
>   DEFINE_CCW_MACHINE(6, 0);
>   
> -static void ccw_machine_5_2_instance_options(MachineState *machine)
> -{
> -    ccw_machine_6_0_instance_options(machine);
> -}
> -
> -static void ccw_machine_5_2_class_options(MachineClass *mc)
> -{
> -    ccw_machine_6_0_class_options(mc);
> -    compat_props_add(mc->compat_props, hw_compat_5_2, hw_compat_5_2_len);
> -}
> -DEFINE_CCW_MACHINE(5, 2);
> -
>   static void ccw_machine_register_types(void)
>   {
>       type_register_static(&ccw_machine_info);


I think this could now be included (for QEMU 12.0), and patch looks fine to 
me, thus:

Reviewed-by: Thomas Huth <thuth@redhat.com>


