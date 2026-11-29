Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7668C606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s2xjruLc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXnZF-0005xV-7j; Sun, 29 Nov 2026 17:40:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXnZC-0005xL-W8
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 17:40:19 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXnZB-0000Fe-Ed
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 17:40:18 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cde1479f76fso5133424a12.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 14:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1795992015; x=1796596815; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PSmTsayWUJt/R/mVe/WzskTe7qK4Nfm8JkaTJcAH4vA=;
 b=s2xjruLc7CZcXuXvFzHuRRY7JGYKwTyyeKp2WHMFh+5ry/3JRRqdqOzLth6KG9nN0C
 Stlh1HDDaXzzQxyeHdv/UJEC/x+uSowbTTbOOK5hVgKPtj2X4kim481jrjpOeeX7FHwT
 cxzESSrEb1b3QwSvWkBo2fHUPZpfGlSDltTQrWvNJs5sZpGzCIxkHIHlboNRTAA4kR5W
 djIlfBwiujZ9oJ+16Ze2+YiQaZZx759jKnk92sSP5z6pUjjzj6g83bY/cdJ7LsAZY89P
 aJVji6HxEpkY786Dbxii49UhD1B7sLHAycsrb83fckFtTLyWlgNf0uIucjXU0VGehDA1
 dYuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795992015; x=1796596815;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PSmTsayWUJt/R/mVe/WzskTe7qK4Nfm8JkaTJcAH4vA=;
 b=grOYU++FWrGAkcYAVDUr7BPzuoJgZZwudaLqHc7WW3XvmrvRfABlq07ZOsCzIxe/46
 vUXC79RyW2GsJU6EOBeL0tqB86ZX35IsyDK7Zi5Be2V56oc3iP+hFlhC9RdKkXvw07aE
 k0dzu/lwLq7vyslBuUzZj3oUPbh5hLBq3SPpI8OVgARZrHzPDFsgcKLBEcTOYWExyRns
 dRMf5JGVA0sY5fM4s3I0Gm0w1+wZTq94j9zRvQvU7GCTY4CdY8EMWLo9L01qpum7l1wA
 pbugqUhGZBDbt+IvTm/dh7USetoMAvdBpqfy8pYgWYRSW0rQ6DwAQ10WtHFRC25bh6O/
 yPFw==
X-Forwarded-Encrypted: i=1;
 AL+hErGbri+FTNwO5+0Gmn/uPZISY51IoQusJiUFMJbw8uaIY2AnfDCfgGq8kfxKLheqqN0fJeRcYUdv3zUt@nongnu.org
X-Gm-Message-State: APuU4Z8kdX9DjrYIoryjuNOAyA1AheE+TKzIgekWZrl2INswudAGVP9t
 bTQ3jLarvbSRfBO75jCxgwQhbb4fdm/d4VBYpQP5DisigPmm3JMT4Mb9s2NtdYt0gp4=
X-Gm-Gg: AZFdTZctvSPBuQzQ2yWwcCiljNaESKFAO8d2NObfh8pTSCJ/Mu951iSRdmuybGVUuqN
 mMWXYLFl7yMkLgw3UPx/6fdgmpuBZ7EF/uXctv2/LkcADzrl9coOyz0qmCpPO+4a6ch0lu8QBVt
 G5Va8+TXIOsOqYdIXt7snV2m+f6hmf99OAcSL21zno0Qg6lOioiNcJBIeuNJeMVzBQMNpovR3w8
 0d2LGzwmvKdSaMuUMHxFwPcg3WD/kxHgRumSkFnML60FCrowU2QwfgC42FN1iPbljGJR0gtZopE
 mGf9IvJ4inudF6QesR9hhrUCvEgx2xBwlzw211E3/Sn17klPNxMDNCRLwjcbaHs+/IcGzbjePQI
 wqXZ2nKenk08GEsL8GEgicW5NIjxReN09/j/GcX0P4JLkiyRfEPX4YE906YP2LWmqe0AqvQvuCH
 EUBofgVqT2HBBEzWIUdC5qJV1XliCXaAlc/BxmnKwkjK8QyJMYEXZR6uZC894IDGKTb0enQO5DP
 QBnnQfY5AqFxWKMfGrw6db5w7+bdmJ4JffByU506eWlAPym6GuV3n4xn4BW6dLfRfuwv92M2T9+
 i7Z4iFycZosedVELtDHiz6viZHbrJa15i3hASLt1QLuBgQ==
X-Received: by 2002:a17:90b:4ac5:b0:3ad:b7d1:8631 with SMTP id
 98e67ed59e1d1-3b41c8d95cfmr32653074a91.17.1795992015188; 
 Sun, 29 Nov 2026 14:40:15 -0800 (PST)
Received: from [192.168.75.23] ([50.200.230.211])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm17793819a91.11.2026.11.29.14.40.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 14:40:14 -0800 (PST)
Message-ID: <6fae6398-9a95-4204-bb73-f2e71211f469@linaro.org>
Date: Sun, 29 Nov 2026 14:40:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] Uefi 20261127 patches
To: Gerd Hoffmann <kraxel@redhat.com>, qemu-devel@nongnu.org
References: <20261127093741.736618-1-kraxel@redhat.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261127093741.736618-1-kraxel@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x529.google.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 01:37, Gerd Hoffmann wrote:
> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:
> 
>    Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/kraxel/qemu.git tags/uefi-20261127-pull-request
> 
> for you to fetch changes up to 363d7b2828155f8ae6a9be441452ef17c047cba0:
> 
>    hw/uefi: accept a PK enrolled in setup mode (2026-11-27 09:54:23 +0100)
> 
> ----------------------------------------------------------------
> hw/uefi: pk enroll bugfix

Applied, thanks.

r~

