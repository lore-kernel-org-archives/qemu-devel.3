Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7B6606A681
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=e56qpd+n;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PiT59Ipk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZOyo-0004xX-Nn; Fri, 04 Dec 2026 03:49:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZOya-0004s2-PF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:49:10 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thuth@redhat.com>) id 1xZOyX-0007Ez-O8
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 03:49:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796374142;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=6G4UnF4x+Z62QDDpbo+wIE+rtcmmfZR9N00z9KUCzBU=;
 b=e56qpd+nwgFo8roohFNXKl5IHr822gq5ToiwsCXi+Igss3xnYqzoeSG2f3APQYDZUnoXn7
 Ei1k5w2P3mPRHfm6PuVwptZGlL5YK+pQPbXcKRhnXw7W4l38dJOic+0LPMPNq66oagPJmK
 dXjEhneDNBiQv1fG8qvjUhyBqTVE0j0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-417-Lp_lsaOIMpO1nmK7DI9a4A-1; Fri, 4 Dec 2026 08:49:00 +0000
X-MC-Unique: Lp_lsaOIMpO1nmK7DI9a4A-1
X-Mimecast-MFC-AGG-ID: Lp_lsaOIMpO1nmK7DI9a4A_1796374139
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a35db2d6b3so4231925e9.3
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 00:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796374139; x=1796978939; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :cc:content-language:references:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6G4UnF4x+Z62QDDpbo+wIE+rtcmmfZR9N00z9KUCzBU=;
 b=PiT59IpkHtbRKktj/gMXkx+oWC2nWJm5RQ7g5ybJWYgOjGxLOBOPmAJD8RWadFWIGo
 +QJe9cTe6QwEesoNcV4IK7dzpRk/JbFKKK82ykJtLaY7zrBFQH1YYvWIZki7G6jtdEaX
 aJKAfzAU5xRwY1Pjxd302esOtNuyZgdn1cJK/MShyHo2fLES48JAjP6/YojZIkA1tbK9
 0Tabir9Ro05gTQGtVld58KzQeGQaLnO9ZxaIeOIjtKPQ/Je4eqqJR9igeVvZMGjTbUq8
 YXtBqVmEZFZfIbjBnD7x6RkGUkSYRkiaypy9T3ZR98EZjt/qRYi9T5PYS9gjCdO03VFO
 cKcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796374139; x=1796978939;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :cc:content-language:references:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6G4UnF4x+Z62QDDpbo+wIE+rtcmmfZR9N00z9KUCzBU=;
 b=N3njfI8D1NLMyrIMDE7FMyBeL98g/6SI/QRCTE60X6xuZZpQ8t3EK2mGdpp2KLdiQp
 evN7RbLuRyzdysx6bZq8FrbRM6fGdBmgOXKzI5JZ9U/uOAlFtfbaJ6xkAOKKdc5YynKy
 mDrIFyRHGi+lgKhcR/m3griVkb7sk52oCu5ZkDtLxR6oPCvpqV3lgnDsaU6crFHB+M0/
 QvRv9XVTYtO7NmyfsnVWeY3DrQNJZptI+y6dNSvX2TRubwY62S6m3UIadUjMKuEIhWWV
 dQuZWtxugGhUw1+QDKaRIU5foe9vvYMjhA96mOf029UtNAAeN63MftkuomkycJoLWk5O
 h3iw==
X-Forwarded-Encrypted: i=1;
 AL+hErFm8agUX2gn2/wE99YqJcJx9T7pLTWDwmHFuSuh/QTUxEn77tKe3wJG1ZP9vBQFZnPL40kgirV2i5tY@nongnu.org
X-Gm-Message-State: APuU4Z9JejryeMWrBbOQnDXsiJz0p+P4dMkTkHHUleNTrjIL0DwxTnv+
 ZHpQugQ6X++eTMiHD6mG9rdB3eg7glynhrl+Fz72I0PUV/AduK1BK2ZhyqlR0rl6VhptmRSLdSp
 yyQ/qVvQ/YGlkZUfAuEkef1o35wD4GMpWN04ZMSEI4MGLF9Xfj8baGvvr
X-Gm-Gg: AZFdTZcS+Ay1Yjsb0WpbiwvFqgCBBc38YBCp905Ml0I7G36ANXXkCjFglCKa8ANvLhc
 6YKnHNqAcDA5uqIGiWoO9UQPIgIEpzf9y3Qc1xNymyiU7sd/aO/TyrUDM2HWimNCOyl2kArvb1G
 2aoP8EHxVr9MbUgL3NiAXIvwZ2sh/ry1D5ibyMFMHf2VSJ9ynvCwW8MH8Z/8pvIyMBuEFVQEFU3
 aa0ZuyHexAcJvOLVGxw/t86uKUeSF5yoSdz7nsXEN1x3b0fbvxkxwTrTZqmctJBdsEVEQKcNVKk
 LGManzC+Wcgn/oLcj+Uld/Vi+WgorUmK6AYJZp4BPYJyRWwYXjsdmhMZH8zOTMwoXs6e1WKSY2Q
 JSpshXdD+tJwBRSzXGK8t4aVCkPJXD1IkVPC8Qd23OR0=
X-Received: by 2002:a05:600c:8888:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bbeb8d5104mr15809695e9.23.1796374139389; 
 Fri, 04 Dec 2026 00:48:59 -0800 (PST)
X-Received: by 2002:a05:600c:8888:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bbeb8d5104mr15809425e9.23.1796374139071; 
 Fri, 04 Dec 2026 00:48:59 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08a6fsm4091917f8f.56.2026.12.04.00.48.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:48:58 -0800 (PST)
Message-ID: <0e396539-c4d6-40ff-9c05-c8a9eeecdc33@redhat.com>
Date: Fri, 4 Dec 2026 09:48:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Security support scope of WHPX in QEMU 11.1.4
To: Badie Triki <trikibadie@gmail.com>, qemu-devel@nongnu.org
References: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
Content-Language: en-US
Cc: "Daniel P. Berrange" <berrange@redhat.com>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <CAAy6j2jPxJxVSak9U0AzaDC075zzvnwz7W=voOaf9hTpGfWpSA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=thuth@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 03.12.26 um 22:08 schrieb Badie Triki:
> Hello QEMU maintainers,
> 
> We are evaluating QEMU 11.1.4 with WHPX on Windows 11 x64 for an
> isolated, offline Linux guest.
> 
> Could you please clarify:
> 
> - Is WHPX covered by the QEMU virtualization security support policy
> in version 11.1.4?
  Hi,

only KVM and HVF are covered by QEMU's security policy, see:

  https://www.qemu.org/docs/master/system/security.html#virtualization-use-case

WHPX is not covered.

  HTH,
   Thomas


