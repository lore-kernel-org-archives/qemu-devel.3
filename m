Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7914A606A334
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NSqyzmGN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYiWp-0001Ws-K6; Wed, 02 Dec 2026 06:29:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYiWn-0001Wb-Vs
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:29:38 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jim.macarthur@linaro.org>)
 id 1xYiWl-0006vk-IE
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:29:37 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so112102135e9.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 03:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796210973; x=1796815773; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=25hRW9hCqD40sGHDARHf0egDPoKkYEmfoVVCMYTBt9A=;
 b=NSqyzmGNXgQdM///arCUTELnzZC8wYY8t8GLYPOmn65yqOZ0rCYXE+pUV9ju1g/od9
 WzquhEWuNTzWcZGAJRIT6HTPq8cyx0huKdXYi//LV3lsGNSQ56W2BpVflZEALuYqu1/h
 N9snfZQdJtpQJ/FWyZ57+wsEvGBkZmErTyUerzFK7ZBLVGYR7M4BFepCgY75Nb8PG+3u
 WM9HMk8+Y7f6gpUlCT2Nq+DaX4RZluy4fsDU9oaMhKy0seHdKa0rQxrAWP4Xb96wd/hb
 cUe0Dwxv8H+ZuVkw5lr7ZBWxjeDtXR5vJ5NrNffkyfvLal6jPP6mK3l/8+pwiXh3Rb68
 eewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796210973; x=1796815773;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=25hRW9hCqD40sGHDARHf0egDPoKkYEmfoVVCMYTBt9A=;
 b=wOaUGMbu3Ftd3c12b8q1+CfkAhpXXfa+6BBx2Ki1N1DzdMftSoMZdDzUmQLiFoSCCK
 kV8zF8T3yOOZPVWIsOfbj8juJQ5zL944y4+yvpJVM7cNhgpq8V6ZnsOzFUpDwohDHSz6
 kmuv4/w+I/tHgJkCJtzHikGTvuKZ6HoBbop4j2whY6ordzxeKPmRTxbeaFXuxan2pDpw
 9E84erlyhixS4OcZxsdm6L2W42M1e7Mt12S8cphuMjbQpGEDByf+RIFhlPMXz6GUzbdm
 4iC6scF25LM2uPdEPVendfaQYri+w1Q7YPDb4vLWI7DifRFhjXCcxxfWxrG9/SwOwHpm
 00HA==
X-Gm-Message-State: APuU4Z/aeymuBBD9ro3iW4zSkx6kPMC9CxNC9trd04CgCG4HBPKQ788A
 M9alevyKrLQQkmi1TClSuQpxgnSwoFZck3br45HoFHxXIDg4pw03ymbvLc7l5YMtCGQ=
X-Gm-Gg: AZFdTZfYTDHLBYWiN0cgT/LYBieSqKLxp4IzAa2CuQtFyy2z+bA1n1hE0puhJCKc0z4
 BEwFhj4kxRX6RLij2r2Qz/mNqZ5j3tTJawBT9IvNIv67z0nGW2ic2ZQmKC21xMRIw2CC9cc7wDW
 i3B8HnPUeq1E68G4eHcDStd7NQHj2dnEUn3ABsGafOM8YkhTUjPq7s6wDuoMfVQzGusbQfKUO0Z
 Rw7owCchhW8WzQE5raRLQO/b6eu9Sq+8pGZF7jNfvApfYHK41ybcFIFT7QkpZEWi/u7Jh+/Ebzz
 Nyqf+gz9SWsr5+VmnR/GZeGH0PPIRIrip5ofsj2wG/LRqIA8AQi6DtBxRnKoCu8lOrXS9BctACy
 +XVXtaqVvOZ/9SSGKEVz8otjSKf1jR2P2O97+8wvmOKU8XoWl9jDybFYw3BvJAlAUA++7jgg0s3
 BdxfqStvRo1IVGjzrjzKjCYZ587C/vm/xB8MklbIxdw4ZG1nP0dwEI5wrm3wI2IZa/bLgn3HWSs
 fUvJ6mEMtfjKJ78E5CaEP/L9O5AnnGbEq//CY45PLI8HIY3Vtf/lRk3rD24R2aFFTnKd9BXJnjJ
 ALu/a7H6t1KgGPQ6WXsI3S+0TqTs8xs=
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id
 5b1f17b1804b1-4bbbe79013bmr185267885e9.29.1796210973499; 
 Wed, 02 Dec 2026 03:29:33 -0800 (PST)
Received: from linaro.org ([2a10:d582:31e:0:c9d9:d338:21ea:5f32])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm904060635e9.0.2026.12.02.03.29.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:29:33 -0800 (PST)
Date: Wed, 2 Dec 2026 11:29:31 +0000
From: Jim MacArthur <jim.macarthur@linaro.org>
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org
Subject: Re: [PATCH] virtio-snd: reject period_bytes == 0
Message-ID: <axABG4oR_GlHI1uf@linaro.org>
References: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=jim.macarthur@linaro.org; helo=mail-wm1-x32f.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:49:25AM +0200, Manos Pitsidianakis wrote:
> Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_bytes divides buffer_bytes")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
>  hw/audio/virtio-snd.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> index 750f9b961e..c39d0299b1 100644
> --- a/hw/audio/virtio-snd.c
> +++ b/hw/audio/virtio-snd.c
> @@ -380,8 +380,9 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
>          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
>      }
>  
> -    if (le32_to_cpu(params->buffer_bytes)
> -        % le32_to_cpu(params->period_bytes) != 0) {
> +    if (params->period_bytes == 0
> +        || le32_to_cpu(params->buffer_bytes)
> +            % le32_to_cpu(params->period_bytes) != 0) {
>          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider of "
>                       "buffer_bytes, i.e. buffer_bytes %% period_bytes == 0. "
>                       "Got buffer_bytes = %"PRIu32", period_bytes = %"PRIu32,
> 
> ---
> base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
> change-id: 20261202-fix-4998-2ab25ed6c9e7
> 
> Best regards,
> --  
> Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

Looks good!

Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
 

