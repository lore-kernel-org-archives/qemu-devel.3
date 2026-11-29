Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01975606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 22:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dsPftsXX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXna7-00066m-SX; Sun, 29 Nov 2026 17:41:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXnZZ-0005yy-K0
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 17:40:43 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xXnZM-0000G7-FK
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 17:40:29 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so3794876b3a.3
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 14:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1795992027; x=1796596827; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5yjb6aVqIpixNHo/gyC/rvOjLxsxH4OZvP9NRSFdEXY=;
 b=dsPftsXXM1JKuF2fRL2lKeOk3K79MqHuftScKqJ2mH8GMF2li4iXDlNW6p+jdaMvJT
 sfdYwF3H5vhweqTor4YEPTZOuFfwdaiIEkbmbsWNlL1sRNVmOk0TX+GKOjnjZpbszuFh
 VHl4x7rOGaSX9Lo+auR6VZ+usel4PcOHDwZxPoro4WNM9rbSfY9GCkzLmbgp4jDsNXgd
 2V8dAdFnHY2irDDfqnYP0TnUCtaty8aDiIBxvn1BgJI0/wKWzt3pvNDGU/SBwPxc2uc+
 iD5LrS/JB/qXQEj2osxhY2OD6rHr8uHI5eoWLrThDNSlb7EET55oio5vJtV8+g+iWWIk
 d0og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795992027; x=1796596827;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5yjb6aVqIpixNHo/gyC/rvOjLxsxH4OZvP9NRSFdEXY=;
 b=p40C1PdiVyak3QJIBtoWvX20HcJWNR89LN7+VyETgFDxAyGUxqyF8fOHBGxC12HnT6
 wPzvi5bVYIvjOgQn7LlGSNqHB1giry15V+p4TVh8aF3JpeG711ahd6Vg6+Oswpj/Bial
 CUcrZM/O0tMfCvXYm8kQ1fSXLCgmppmckE29QVcWfzN9jYynVmoqrMKASJ3UqVnr0HNN
 VQ1TnpLWbfSQ+0G7yj3kkCT9KweGjGtGdyqr0XTWBRNM7AL74YWtSMY5u22M/RUYburQ
 3O7+UKfaGBwNvhQHR4s6CUd3ZEu+/DeU+j+70KRBbh87MybwcwapUlvQTzuKYlShoYZM
 HIDw==
X-Forwarded-Encrypted: i=1;
 AL+hErHcAF5MHnH8fVC6hgEnq7r54Hl+i0qHKz24peLJo4m1jlCbnDDedLIieufRbOUkWAR13Qkw3wNGx/1k@nongnu.org
X-Gm-Message-State: APuU4Z/luGiA709ZD59T29MuKlECiG5aihf/KukV0thWLB5UMnA6z9B6
 pzBSqP0c6KGd90oOyzXHa0yE8m4wmoGwFG3Sh76Ypab0T/HuFOxSkOfU8aG02WLIeas=
X-Gm-Gg: AZFdTZfdwHddoh3Aq1zzV0QnIVtSSfYaEDqSjdYplD/d+b0HyTKBC8xejRLpEVu9IOh
 PVbzyJ3ThpYIenZGEZGtBt68sKAOmPuW+38oy4o3UkGaz/QC6QC8chUa+tNQ8DeeuoW7/u+HTIm
 MD0tycz0D5E5dx3cae1uYBYfbHqgUGQPiaWW/lTZotruCAoxZi0qehDVf1wmZBeLYMSgjmMu/67
 iHoUAU+DPWz/iNtarqUl/qZDiOmsQIFs0fQDHBd1uoYXmsRcJV0a2jqLD3g3Racz+/pmbwuu5Tw
 DEeiPpXrGlCZDsv5Dg+9u4/6a1t/S/GI8YpB/iJQqMBAQfSQX1dWFkU5LrTdpMpDcvrlzxoXuWY
 JjCOy+AVh6ytUMUHo8TV4McgUz1CIkxQCNwPoMPX9YrOBqBSk42W4/Meb5FLp4/2WdLTamB7JRc
 lQYxWJbOvE52DeirTWWpA/kbAYUyJiPFI3oo1WlHeYCxTN/gaea8p1aNAvdNO69rWkf1vhUhI+7
 xRehMNFphjNc86tBxxAH5ZWnLLHvvolmfJTfmmdxhKt5qD6/7hA73FJ1GH2BAGIH+VrpAfOYzUH
 b342wkwA8UoGTsDigkW3uKLK2FlPxDfotHd32Euf67Qb4w==
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id
 d2e1a72fcca58-8c87c672510mr28685786b3a.30.1795992026781; 
 Sun, 29 Nov 2026 14:40:26 -0800 (PST)
Received: from [192.168.75.23] ([50.200.230.211])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm16802410b3a.0.2026.11.29.14.40.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 29 Nov 2026 14:40:25 -0800 (PST)
Message-ID: <73946ec6-cb6d-4aa4-b6c4-a7fe63dfee88@linaro.org>
Date: Sun, 29 Nov 2026 14:40:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] M68k for 11.2.0 patches
To: Laurent Vivier <laurent@vivier.eu>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
References: <20261127103507.382826-1-laurent@vivier.eu>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261127103507.382826-1-laurent@vivier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x436.google.com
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

On 11/27/26 02:35, Laurent Vivier wrote:
> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:
> 
>    Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/laurent_vivier/qemu.git tags/m68k-for-11.2.0-pull-request
> 
> for you to fetch changes up to 20a2f956153e82b84fcb1be5b3a6ed2906f75e55:
> 
>    hw/char/goldfish_tty: Fix signed data length (2026-11-27 11:33:21 +0100)
> 
> ----------------------------------------------------------------
> One goldfish fix

Applied, thanks.

r~

