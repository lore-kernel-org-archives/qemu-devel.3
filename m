Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C8B606A33A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ccAnwn7+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JUebSx5F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY2Xp-0006fX-SN; Mon, 30 Nov 2026 09:39:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY2Xo-0006fJ-No
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:39:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <clg@redhat.com>) id 1xY2Xm-00058X-Sm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 09:39:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796049589;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=HCtZDuEN/Fh6X3jteU8KSAKuG1IujoGhFk5rKp2x4a8=;
 b=ccAnwn7+m6O6MElCUo2zfSzpeVXSGr3AF+JsJWQDYXZIw+pd8GyQVKHJb2H1tXEFYnRR+3
 cQFk/kL/XOd1jQqL1lejy1fnqCSA9ZihX2VoMT2gBWprhFgYn5b7pLfw9Brjmiao7BA9j0
 xrUu53oDYTjd/CY4LbPdT9V4FzQ/Q/c=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-ni1wKS3FNgqoTaJzDkxvTQ-1; Mon, 30 Nov 2026 14:39:47 +0000
X-MC-Unique: ni1wKS3FNgqoTaJzDkxvTQ-1
X-Mimecast-MFC-AGG-ID: ni1wKS3FNgqoTaJzDkxvTQ_1796049586
Received: by mail-ej1-f71.google.com with SMTP id
 a640c23a62f3a-c50715e8328so752371366b.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 06:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796049586; x=1796654386; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=HCtZDuEN/Fh6X3jteU8KSAKuG1IujoGhFk5rKp2x4a8=;
 b=JUebSx5FLEZtv/C0Vc+KIhYJwWr0QqHx0NutxS2aOam+5xfyVBSAho298Wz7kAz9Nb
 etqnC8mLeUqNfz6ItFQ/7/kYCqq53szeJLg9Y/47R+xd6wAQ8sJNflUQTE1JK0PlzOyo
 m/clASYVllJ6gyC6TglZGHgPxKrf9phnJyqJGa0tQmM43R/cUoBUR44XrpGMO5vwBS4o
 7C2HuJHlcCp2GyHnDiI1ABuRmcJAqshSKr8p+1HZsv5Uuj9XAmIUCurcAiez+prtwm7Q
 JSd8Kzq2mTRj614ywnkQ4qerrb8h5o7Dc9lQVQAY5UhqtrvU8HIeTohX9hUCMlr57jFS
 Mxdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796049586; x=1796654386;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt
 :content-language:from:references:cc:to:subject:user-agent
 :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HCtZDuEN/Fh6X3jteU8KSAKuG1IujoGhFk5rKp2x4a8=;
 b=0jceEOF/lcaQkckmZfAreHDVs27IhVYC6CC+VkBqoL7eTyWUIbMC66EfECa8DWMw08
 gUSXQIU+3MKoNqVtN9jZO3OwdNcSktRBEv92vlbaimrZkVeUMH7Glr7F3R3JD37zlLhY
 f823QvA4xzIyHFIrVIhg+d/tcTP13gTScdMu706AYtNHnX8iWJC6AjB5U3DmjrYuWDUl
 kMnaYMFkXZ9Wt5V6pjkWiReD9BhyRMFo6ZsldZg8TbvPGm0xEB5OKGshhfl3aMfhkRtz
 sIABX/kr4c4n/Slr16YZovY/SkIfFbIFknmQT190EqOtPffMS0Oq2UlCXVk7VLSfNcan
 PF3g==
X-Gm-Message-State: APuU4Z9yDH1mhzxuOJSgKoYnDm5qbjG/IIXXXtb+EhLXt1BT54whs2if
 pq3c5EwEqu2SQmEcx+mYCBoRb/6edCMaso/Dn1UqaYGfXFscinL1JMcZDUNuKvnZ6NC+gp+h0QE
 tyjCPSRzzUiRLYQrweTpU+l15fUcAtldeKsehTwkeDOGxvLDkSM3jJV8Wis1XtswEN0oWhlwRAD
 Zw8j2E7eCrhQHJRyYItrcn7evoyGcrg5auTQ==
X-Gm-Gg: AZFdTZdGi0YX0lmL+SvvUMm35f6dPiaJjsiwFIxof0VvtjhBvriElgI8RYDrpqr9VMS
 UJaJtkk7eG443OXSP2cmZZuoQwK4yeFHfUntm5JSGC7D3+Sjdu5eRZsKGSKHwJMpfHjHX4XDm0u
 AT41zRRJAOFwxU0Ra9n3ZQdOsqzHi5cS3jCoOgx+ywduZGvX72i7m4qHov1IW4VI5cKbVG3GdUI
 6JE/zMEM+821JAXh5LmAZMKjKadumBMsQ6is6m7vCFMs+I764nZJ46GakkAAE6QxaiDRS8Ljhkv
 uMRixkUcWXeIt2icflQtl+L9Ro/PaHJI93ightkrA5mljtr1LDf/ROBEnNo5t7uifgDQAZvvhrG
 UToF8cceTAGq8sW+WJ1bH15uO11DM8QLhElmUyUiI1ZwjCzIZsf28dhT5mgK07iu2bmDCQB3uTc
 RQmkUqNKr8/Hv4oQ==
X-Received: by 2002:a17:907:94cd:b0:c51:ef:f0cf with SMTP id
 a640c23a62f3a-c513a88a6ccmr2526410066b.16.1796049585931; 
 Mon, 30 Nov 2026 06:39:45 -0800 (PST)
X-Received: by 2002:a17:907:94cd:b0:c51:ef:f0cf with SMTP id
 a640c23a62f3a-c513a88a6ccmr2526404366b.16.1796049585334; 
 Mon, 30 Nov 2026 06:39:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:1292:d530:adab:2c08:97de:c619?
 ([2a01:e0a:1292:d530:adab:2c08:97de:c619])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm50889615f8f.19.2026.11.30.06.39.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 06:39:44 -0800 (PST)
Message-ID: <1407d0e4-8cab-4df2-bc47-c9e94adfe990@redhat.com>
Date: Mon, 30 Nov 2026 15:39:43 +0100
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
Received-SPF: pass client-ip=170.10.133.124; envelope-from=clg@redhat.com;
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

Drat. I thought I was done :/

../disas/mips.c:3984:12: error: variable 'mips_processor' set but not used [-Werror,-Wunused-but-set-global]
  3984 | static int mips_processor;
       |            ^
../disas/mips.c:3985:12: error: variable 'mips_isa' set but not used [-Werror,-Wunused-but-set-global]
  3985 | static int mips_isa;
       |            ^
../linux-user/arm/signal.c:98:16: error: variable 'sigreturn_fdpic_tramp' set but not used [-Werror,-Wunused-but-set-global]
    98 | static abi_ptr sigreturn_fdpic_tramp;
       |                ^
../linux-user/arm/signal.c:98:16: error: variable 'sigreturn_fdpic_tramp' set but not used [-Werror,-Wunused-but-set-global]
    98 | static abi_ptr sigreturn_fdpic_tramp;
       |                ^
../target/or1k/translate.c:80:17: error: variable 'cpu_sr' set but not used [-Werror,-Wunused-but-set-global]
    80 | static TCGv_i32 cpu_sr;
       |                 ^
../target/or1k/translate.c:90:17: error: variable 'fpcsr' set but not used [-Werror,-Wunused-but-set-global]
    90 | static TCGv_i32 fpcsr;
       |                 ^
../target/or1k/translate.c:80:17: error: variable 'cpu_sr' set but not used [-Werror,-Wunused-but-set-global]
    80 | static TCGv_i32 cpu_sr;
       |                 ^
../target/or1k/translate.c:90:17: error: variable 'fpcsr' set but not used [-Werror,-Wunused-but-set-global]
    90 | static TCGv_i32 fpcsr;
       |                 ^
../target/rx/translate.c:68:28: error: variable 'cpu_psw_pm' set but not used [-Werror,-Wunused-but-set-global]
    68 | static TCGv_i32 cpu_psw_i, cpu_psw_pm, cpu_psw_u, cpu_psw_ipl;
       |                            ^
../target/i386/kvm/kvm.c:149:12: error: variable 'lm_capable_kernel' set but not used [-Werror,-Wunused-but-set-global]
   149 | static int lm_capable_kernel;
       |            ^
../target/hppa/translate.c:261:17: error: variable 'cpu_srH' set but not used [-Werror,-Wunused-but-set-global]
   261 | static TCGv_i64 cpu_srH;
       |                 ^
../target/tricore/translate.c:48:17: error: variable 'cpu_PCXI' set but not used [-Werror,-Wunused-but-set-global]
    48 | static TCGv_i32 cpu_PCXI;
       |                 ^
../target/tricore/translate.c:49:17: error: variable 'cpu_PSW' set but not used [-Werror,-Wunused-but-set-global]
    49 | static TCGv_i32 cpu_PSW;

This needs to be fully addressed, so not for QEMU 11.2.

C.

