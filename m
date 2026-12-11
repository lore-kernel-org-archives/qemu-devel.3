Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C90606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 03:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x1d0FXj2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbrmk-0001IN-0Q; Thu, 10 Dec 2026 22:59:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbrmh-0001Hr-AB
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 22:59:03 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbrmf-0000Mc-Lk
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 22:59:03 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso306871a12.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 19:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796961540; x=1797566340; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2pcbFOkUTbPuTXKy8TuvandZ5mUZ04HRKFKmMikNZGg=;
 b=x1d0FXj2JCSMXJKB6P9i87Y3EMpSbST0JUHENTyJs4rg42In3zRF4S5xnl5yGkVunZ
 b2ssJ2nEf59vqqIzk9YKp31PLHL3cl2dqsPDeBXAJ5oYAadnMjcK3G+zJWzgnJBcvY27
 YVWhgn7dsKb4bs7GcQG+OfzOHe25ArhgQNyxzIlthsQk6tT9fLvV3/4iSePhPq4EToeV
 nhpJw8nRLMWeexPmvH7L3rZoc4agBxPSvtX85MMThnd54eB2Cn/0foC1SfQd/CBIxIS2
 6qhBVVNe1I5N2uOwRkQWeK+vGPPGx8+AjAZoX/3QAUJDMyX9yUFO2IsArDlZW3Q6povG
 AXkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796961540; x=1797566340;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2pcbFOkUTbPuTXKy8TuvandZ5mUZ04HRKFKmMikNZGg=;
 b=PVlKFFcTyrk5SynEEZtSVyP/jr7nxfclic3QjGfXi9yKIQR/j4/EUzkBvetZwHg/Fd
 7stvRmGVeumjHs+xvvRKoXfM208H+61L8Y917a3+KVNmF7E0vkNrEHLGv5FBQZK03qpA
 hCGyMmQj/zMPU+VlI+F6H7eHgc2PjVHS5oXbCbEQPX5m1h5n6umn+0MpPOuxLWIQptWF
 WElCQPS3kPe0Q3P0oiVpKwggpO36VU8UynMOhL1JHtiI/s5g6/QbeoCbyTP6+WRWCAAm
 EcRxvAMaIWXcvMRY5G4SYZdN445gOH5Cgk7KLhxoGSH30o2cvZqytVyvCNsCty2KLq1v
 83Dg==
X-Forwarded-Encrypted: i=1;
 AL+hErH1gZ0+9F2cAzXKUg5fpESJoBZSe8bq6pw/Mf2QwS0vL1uNSTpUTDrBjQCqsBxIeNHREgV4k96ltBBi@nongnu.org
X-Gm-Message-State: APuU4Z8C7v127cZtwtk7/GSsprvdW3Zc1/2Sup54YZbtTuwcuGM7LIoL
 J0ztLZJK4D7uD1F4CUV/Nxjm5cfzKCBDDuOrCz/wAOt60EvKF7mOPRP8jQwp9VLeLT4=
X-Gm-Gg: AZFdTZeD5J/q7vk+tbdy8Z+KtVxd5a9IDMZtGooeoeRfLi3UauUryPwvJ3d8RFX5vci
 GYD+9TQUsWWqCWwV4oKQUS07wjakkuuswsE7N32vYCpM8Oc0EbyTB5E9AdHG0KTViJxP4fY+Hiy
 xMcR9XVu7M+3/lE1I2ikcrr5QGBtNNIJyP+vSrz+2I+bGJgMcC/HKCzwtTWgbIquPAIZxZyR5A+
 ZrpToAqHMlmjPQldzs5+OPjXcb61H9z2E+vP9dIgzwDtw86lLmuTL65tXaFjjTSiB3D1VRFhs9E
 YWBYxjLNK0jDeFgXXFJL28q4I55xU71mdnuwHv/y5Ljr9bPfdGev699rBMGNkK2NpTzB7fQuQUY
 PNxo4dYv1iLYOKo3Q9tw2/0SsREcMARLCVxiGR0hfb2Aa7sto/PX3zXAKta9vz51/OLYQY/ZP9b
 8tsExBJhFbNvcHwH5FxFT46bnBLCDNM3nBSm6yNiFrdgtGSgq+IQDwcQRG0HZncEQ7ghAzsApVe
 DlcCajHSBfGnDXsbL5MPtLodXjmi3syDZPJppH+gTbI2OZwXnpmiLAvWBqiRdrcsSzYV0lENVOf
 uGMT3eGTJTe95MZ1Ly0+iRrq6hdk8gEI/9YkllGCFWInFN0WDLDKkMyAYU/fJ9Y35F4XSVXp7rT
 ya40fTh5O
X-Received: by 2002:a05:6a20:430f:b0:41c:133a:9125 with SMTP id
 adf61e73a8af0-41f3108008dmr1292816637.17.1796961539527; 
 Thu, 10 Dec 2026 19:58:59 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce195be39e9sm543130a12.1.2026.12.10.19.58.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 19:58:59 -0800 (PST)
Message-ID: <27499b9c-543b-4dce-9916-2c9e1ea8ec07@linaro.org>
Date: Fri, 11 Dec 2026 14:58:51 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/2] linux-user/mmap: fix MAP_SHARED_VALIDATE for guest
 page size != host page size
To: =?UTF-8?Q?Alex_R=C3=B8nne_Petersen?= <alex@alexrp.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261208162237.307061-1-alex@alexrp.com>
 <20261208162237.307061-3-alex@alexrp.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261208162237.307061-3-alex@alexrp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52e.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 03:22, Alex Rønne Petersen wrote:
> MAP_SHARED_VALIDATE | MAP_ANONYMOUS is a nonsensical combination and would
> result in the guest seeing EINVAL for a valid MAP_SHARED_VALIDATE mapping
> when the guest page size differs from the host page size.
> 
> Signed-off-by: Alex Rønne Petersen <alex@alexrp.com>
> ---
>   linux-user/mmap.c | 34 ++++++++++++++++++++++++++++++----
>   1 file changed, 30 insertions(+), 4 deletions(-)
> 
> diff --git a/linux-user/mmap.c b/linux-user/mmap.c
> index 4e3e360ede..a8b5d420e2 100644
> --- a/linux-user/mmap.c
> +++ b/linux-user/mmap.c
> @@ -293,6 +293,32 @@ static int do_munmap(void *addr, size_t len)
>       return munmap(addr, len);
>   }
>   
> +/*
> + * Modify @flags to be correct for an anonymous host mapping that
> + * stands in for part of a guest file mapping when host and guest
> + * page sizes differ.
> + */
> +static int file_anon_flags(int flags)
> +{
> +    /* Nothing to do for guest anonymous mappings */
> +    if (flags & MAP_ANONYMOUS) {
> +        return flags;
> +    }
> +
> +    /*
> +     * For a file mapping with MAP_SHARED_VALIDATE, we need to
> +     * change the type to MAP_SHARED; otherwise, the guest will
> +     * get an unexpected EINVAL for a valid mapping because the
> +     * kernel (quite sensibly) rejects MAP_SHARED_VALIDATE
> +     * combined with MAP_ANONYMOUS.
> +     */
> +    if ((flags & MAP_TYPE) == MAP_SHARED_VALIDATE) {
> +        flags = (flags & ~MAP_TYPE) | MAP_SHARED;
> +    }
> +
> +    return flags | MAP_ANONYMOUS;
> +}

It also doesn't make sense to use MAP_SHARED with MAP_ANON.
We're using anonymous memory, not sharing with a file descriptor.


r~

