Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B75D606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 03:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BXqxvdzl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf7hD-0005vt-Gu; Sat, 19 Dec 2026 22:34:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf7hB-0005vW-9d
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:34:49 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf7h9-00024G-MP
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 22:34:49 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso7416929c88.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 19:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797737686; x=1798342486; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nn917o+hZ/3OU+djIW45gGKYOcjrvcdF6fJyPGdKMdc=;
 b=BXqxvdzlCEy/+n8I90Y4roiT4PGz18naV4mzXMDt+vCBKTImoaJsmfOZ3hFbAVeD6R
 qDIxoVtJzq2xovZMtf6zkpYFZ6q8k8NthNfcDjCFOMsrYRWapoq+Zf3fna0XKsPZJgdQ
 R13yLOYYyEv0WNShaf6rZHpkX3/JL5SY1bjO+OQ0INeByotJuqrZkY2nxxTyAG6xDWA0
 ry8HyG4KOcANuwO5+in4oj69VgoL+rL9nNNq56h3ieWdbxnaf82pOvDkRPPohPBKI4Ty
 CYN3iVLKY42bJ1fmzpIfYRUA/0hdbnEyz0yhU33f8g2iXTa1j69uSP7inEBIauUPX6lj
 iAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797737686; x=1798342486;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nn917o+hZ/3OU+djIW45gGKYOcjrvcdF6fJyPGdKMdc=;
 b=Rj6Un+xIhyobcD9Z5EHaMx9HK/3zYCG3gC+kP7bP0hPa1bBPRCOYT61Al7SLcdrk9L
 jOlRdNnAvk1v9hW2NDIoKy5I1Bs+IhP16JBrsfhMdwMS9l4UEVL8FeXPWWZMnkLdEOAM
 yHaIh7kLs0pzECMea1izcGZESGG++T1GqnsgsOHRUAoXocQSs5peXo6iFKoGKhUMLOg3
 rVhAjqDPxSCk5SR3jUJ7rUCbaI6RXf7I0Cj/Lyk2q0bXmBJwxbd+mPFG+RHDuklbtcXO
 AF1K0SG274mvcl7GipgQcKz0aiDVNgPLKT0hlQtehEOfpUl1SNj3WAYxJfZtZZURdpBa
 7KQg==
X-Forwarded-Encrypted: i=1;
 AL+hErHxemGqciJ0cKRG8UzepuvmL+FbSbVx6gwJR+WUZeatNRZSLVIXiB7j+IjF1ABrbw2WPU5Inu9JhTlo@nongnu.org
X-Gm-Message-State: AB4q+uFZU1LLfXt0fT9oLwLKDCe/bpN2eJF+ZTg09i5GFor+0TJ98hXn
 oOm9Qt08Yf/gdWqP9zQLnMCFwlxtNhFNk26gBEqXADJCUg7Z3irS9FneXJlS+Z+pxyo=
X-Gm-Gg: AZFdTZdvpnXD4wQ+FffjCCPx0YRLz+JABO+NL8GNWTTSEGbZjjQw31UIV6URdETPoBp
 pcrAXHdYqSN0ch9CcgxzTaN6pR8ByfxTC5usI7g5Hz7/yVvunvFaDqmhbL4FfhSrr+pR50mCdNU
 AebjRIjOm3nJf7ACH5MmDq0KtmuZT1oRKetQ1EK7xPXkVHcql0gvhqS4+uGLM32NVvkM8qfMgqJ
 66Fnfi6ppjrE3g1OiBPPMX6n7vXvYtaWGbnP4KPXTPZBYOl4oDvVFAW/5YTHRgcYxwS9eIjPr6D
 y75CZVPZvHAgrSiBLUeOwNnAOQO3bby/IIoKlCB3ayZREONVn6lrX/lWhwBOuA7Ly8/xGwDhkWq
 Yy4cLbFY+X+0/tI6/RqoLUzfKiX4Hh4iXcMsY45fjpv8JfnI9vGdjQwGEOQnX6CxbaGf32Pvctr
 yW91Fyx+UtHQTYXbkxpTfulQmii06KghoocyN9ahcdKha84SKfSJijHcQYibpNAaeYR4hN4a9iy
 zzggT5SWC+jeYhM2rmJCKvfcGDrsR8VDYX1qNqcjuOqoycU3s+A0sfRNDpEexmfB28i/4hyJXxN
 tON0pA1HISOYKlNVFMLWHi/3ta2yPsr0vBn2gidjfTR711BBRxRc8tMMbX2W0TTAJtKS74E=
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id
 a92af1059eb24-1c143d2edc0mr3549013c88.0.1797737685570; 
 Sat, 19 Dec 2026 19:34:45 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c452cdfcaesm1389247c88.2.2026.12.19.19.34.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 19:34:45 -0800 (PST)
Message-ID: <396a5e3a-e996-4b4e-b032-10c5ea5f487f@linaro.org>
Date: Sun, 20 Dec 2026 14:34:39 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/12] MSHV changes for 2026-12-18
To: Magnus Kulke <magnuskulke@linux.microsoft.com>, qemu-devel@nongnu.org
Cc: Wei Liu <wei.liu@kernel.org>,
 =?UTF-8?Q?Doru_Bl=C3=A2nzeanu?= <dblanzeanu@linux.microsoft.com>,
 Magnus Kulke <magnuskulke@microsoft.com>, Paolo Bonzini <pbonzini@redhat.com>
References: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218221617.266954-1-magnuskulke@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x1229.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 09:16, Magnus Kulke wrote:
> Various features and fixes for the x86 MSHV accelerator code.
> 
> The changes have been rebased and re-tested individually.
> 
> My public certificate is available at:
> https://mkulke.github.io/magnuskulke.asc
> 
> Primary key fingerprint:
> 5255 B617 7982 9168 7022 31CA 68D9 BB56 DD17 8417
> 
> The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:
> 
>    Merge tag 'misc-next-pull-request' ofhttps://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/mkulke/qemu.git tags/mkulke-pull-20261218
> 
> for you to fetch changes up to 77a955b1fcad102c8f4d0f614186cf0ed3c745db:
> 
>    target/i386/mshv: feature-gate tsc-deadline msr (2026-12-18 22:56:05 +0100)
> 
> ----------------------------------------------------------------
> mshv changes for 2026-12-18

Applied, thanks.

r~

