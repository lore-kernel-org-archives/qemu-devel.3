Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE06E606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 02:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e3npXus3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf6aW-00043H-7K; Sat, 19 Dec 2026 21:23:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf6aO-00042l-07
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 21:23:44 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf6aL-0003RU-Sj
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 21:23:43 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38a4e434818so1674415eec.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 18:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797733420; x=1798338220; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tevht4wTiNqSnrMCQH3qK85QNrZDD2A+JNfnZEsJuD8=;
 b=e3npXus3+zV+WsPWvQb8AV8txHManV+n/CZ0+hKl/E//3rSfmhJMME4ICYBtSdDfrJ
 kDKbhMRmhb7gN6dYaKOS6Lc2b3xZ9WP8VHZl8oue+vJYf7IGEQSdDEK0NhuqpO6Nkm2h
 6lWUeY4xfRRris8Wt+MAgazM0Kkw18dYEZEaaIynBXQPY0uoWh4rWTUHTIODvGDXpnIL
 Uvb6ART10jwR1p1SP9pcSYzfuawdH7VNAqNmYDNNsYeGadACbovhCagnWuMW9sAPnOIi
 DtZjeYc+7KFb0cVZh+JTr3tvevVlv0C4eDIOKmtrZmUXydKmLs8o3rUsrT9NE+gfz49o
 8/hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797733420; x=1798338220;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tevht4wTiNqSnrMCQH3qK85QNrZDD2A+JNfnZEsJuD8=;
 b=dNCwn1IFDf+YFY8v8ehAPji+KCM0avwbOdy4EHt6S2MHv+yNm07V2RQ7CNqDhIvZY/
 0XpivPUoDzyFgtmXuSh2XrHCLUU8UFIjUQrYAUSau3M4KtIYJVG5Ru2GPlDy5+iV4BDG
 NfQ41l7SnfJQmSus46UEn67PYop0pM2mMNGxyqWpM3hryTsD6/Vg1H1FiROq284nZnly
 Nf31KU+GMrguoCJWi3rW0XH62/99nLnp7v+EAQgMe0Jf/RmmDyHMkIrdkW3pXjj4w0yd
 ABh5ToXoEHm2jZRFedsGEEjRzRj4fuunsZQHRg9t6fY8K1YPY+b7UAVzEqTZWNt5o/6g
 l0PA==
X-Forwarded-Encrypted: i=1;
 AL+hErFKnCZVhZe9EL4kXY0A73caF0vxiZhNrqkW5aK1t/lPJN2TTkkGB2Sb8JkdlNGCXvKdqIhqQjppdG3X@nongnu.org
X-Gm-Message-State: AB4q+uGaYLhboNdKI/4ZXt0M2zOhsG7pp6KwStGjHNt9+Vsi2Bkbkone
 iW7RQp9fOMECannY4Db5wf8ixxIyo0tiK99F+/yOkqRnMK07bkHTOSevYsOZwFAONTY=
X-Gm-Gg: AZFdTZedrORaN64Gn0rW7X6P0nWzZhVnEL3KlKLHDcLGLs5+NrERdnsmpiZwhKoRFgK
 uCXNHv5DX4rJBX/86Co1MDN66nsM3ZC+CL4aTuBYcdyt+9tbe5xWAz18DxHydIdDQIUbcdhKL/R
 l7fs8bnUuDULeGIQoii7VTfJmiRIoINB2Xy6zQ0xRZhmFgoC7AiIfKToFdfgIoOZIE6rGSdf2fR
 uOVSpwA/de+clek+35TjcFV8DDmIqRFVYFgenhNl/0Ih7m7bktJNWC2Y5JItZ9PwYqs3/Y9wOLF
 AQV/7vB0H/wmfwGSlqfPJQHcxlqzAhhs866fE7fyxN+qRrpUte4T8O9UweiGuZLtAuZIze5UUEr
 GxRTTQ6XSQDxGgdmMc0RfGek4xBAzdp7MARMTWPDUyZODM00F1u/qDtmjNXulCQd1feUzTPu4C0
 D4nYXUhwW1o57YmfCWzqjGbzHDz2syv4+HSiMisui+uTK5ECPnR07m8XyjIwazNE8ZK8XA/1LLK
 LbZJuuvj1ZiorsCiaWPe+DBxawKp4K7Zj9/UhzAesT6MQF9aUvbqWRI5jNXK25cuetyilzQAYdl
 CidUJldCtEfbLglESKhY4s/4Cssk/N5A/Q1SI40KYc6zR/yFSjvtj5mTZW8IOwxWTi1dcg==
X-Received: by 2002:a05:693c:4502:10b0:38a:33af:4895 with SMTP id
 5a478bee46e88-38a9225c241mr4620128eec.13.1797733419804; 
 Sat, 19 Dec 2026 18:23:39 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a99fea2bcsm10814821eec.3.2026.12.19.18.23.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 18:23:39 -0800 (PST)
Message-ID: <af651a91-8a89-4fb4-a20a-b5129ea3bc58@linaro.org>
Date: Sun, 20 Dec 2026 13:23:32 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 05/19] linux-user: add QEMU_MMAP_TOP for a kernel-like
 top-down layout
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 Matt Turner <mattst88@gmail.com>
References: <20261218224833.3097-1-deller@kernel.org>
 <20261218224833.3097-6-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218224833.3097-6-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 09:48, Helge Deller wrote:
> --- a/docs/user/main.rst
> +++ b/docs/user/main.rst
> @@ -101,6 +101,17 @@ Command line options
>      bytes). \"G\", \"M\", and \"k\" suffixes may be used when specifying
>      the size.
>   
> +``-mmap-top address``
> +   Allocate an mmap without an address hint at the highest free range
> +   below the address, as Linux does, and map a stack that grows up (on
> +   hppa) at the address. The address must lie in the reserved guest
> +   address space (``-R``), which is reserved by default for 32-bit
> +   guests on 64-bit hosts. To reproduce an hppa process's layout under
> +   ``setarch -R``, use 0xfff00000 less the hard stack limit, or less 100
> +   MiB if that limit is unlimited: 0xf9b00000. With a finite limit, also
> +   pass ``-s`` no larger than 0xfff00000 less the address, because QEMU
> +   maps the whole stack up front.

I objected to this on list.
Please don't merge it now.


r~

