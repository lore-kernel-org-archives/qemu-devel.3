Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEFB606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCovqoIZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ9DP-0005Gv-Tb; Thu, 03 Dec 2026 10:59:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9Cz-0005D1-AM
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:58:57 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9Cx-0002f7-OT
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:58:57 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a018493d57so76355e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313534; x=1796918334; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eJ9rOQZmdRTT/stWerFHZsFzLTsoBv/4BnFLCv0Ew4U=;
 b=fCovqoIZz3MY+Y85FygBuofihJXhQ5VmgMNTax7aq1A+JKJQ5J2JkZEhSd/4VBiUsu
 sinvPTyJDsa7jccEM0+vT/CM99QtjUI1v0YVKddYlIPVhfhZ3L1A3oX7O+ORgMDGZyly
 xWuIO4ul5SJvCuDOayMFRcgqCYTVmCsOo1xgyxaxkFVC6QQWXEij08ITBOwbnU5HKrSj
 rwc9OgUshzmg+HDWhQLatVHfwUDeWg6TcQy8pCSip0pTsJa+dnzUN8HK5zsIQiCb2zic
 FD2++kZZHqNnyrCddY2lrEcRB42mbs+phR8Yf0a/f+LY2SQ8xayKJhoxYPpkylUx94Jc
 b0Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313534; x=1796918334;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eJ9rOQZmdRTT/stWerFHZsFzLTsoBv/4BnFLCv0Ew4U=;
 b=BeU63E3IoERZUA+d8JSJpMiClJXcwwo6GWTx9lE4+fCtB8vio1Zyye5sX9BPz7wYtE
 XxJm5ucTJreHXjnp+Y2kxEo+Ql1YSwD+JiIEnT3fvJZHY5qsj7vX9pMdGX13/yWpq15G
 Oo9S5fbJwtOC90Z85MMWYFPR/jiRNmmG9hEK3ML/tWILFSZD8LlHMzyM2+AetKQeq7xe
 dKbgLHMyOdQIFb20hdcDhlWapmq65EDUEqDlnrBU71BxKrGYiYs/V49g5hg2v5uaQz70
 C8sseahlJpDQjGPoPggx8p2/T75M6X8yrVWfsmlbwsFgW3pwBF/QqlBUMSVzPiWRksFs
 ZeIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGS03M0cNG/ouC6u5n0JwUrHwMhwPC8Hh6+xAa4GTLgGND6TC4aos+Zi0mk1MCn8/X2fiOl2smb377m@nongnu.org
X-Gm-Message-State: APuU4Z81igC0bJ4rf1ube80t3VazgYUYezGRQeyTl1fO3D1Lt65vg08L
 KYn6N0/iSKiT94wyHCBfChJbhLR0BOd1EyC06BIAwtK7df2QGHBzgyM9FXVa8m5sYw==
X-Gm-Gg: AZFdTZdLAn1xWp0aPiGptxUyIJUjNJbUWhHiGt0IQt2u5YlMA0mUZEIeU+ijIBdMHwc
 +D7c4Cu1K7kJO8LIr7ZLRQnx/w6ph1quJyRQXGtEzA98fRfcHZ5dFhvo1Dv0y6/G3DFgU4AGmXD
 ToCCI5qEo7VydMg/rj7/Amln2MPi4nyjET4doURKxtUrJjOw95KtDBPqEJNysVHeHs1n+9a8m4v
 rBQlmMbQzk6cyTFu83PUSvAMmPyReulncebNzai82WVG7/a4EW5LOK5yNRP6Fu1VX+9JTSD+rg4
 LolLvpQLb+LcvNWg60qkiXfrbdlxEQapG3Eruly4UaafH9mlr0z8TnTr9HEA8HDcWjXTmHXLSIY
 jnXuuwnePjyZD/Xz6jeDOSeb0wPoN1AmNlqII/q/u90LUUfU5XUBcyKDhZyRGQfkQNs5pi2FfvV
 AwWcZ24+AiFjgTRsECWaqiNXhDv9vdlDQlPbMtmjbVe8bf4ERUhm2ClOsVbJgm583pFOAjA7SbJ
 hzqf0uQ4riYR6/Je6GIv6dXkkgmoQb4IvrtisESrrSfkhSnNd3ZDtn4FbdS5DCiqTujrfcAJawU
 g/5vA7mL+lX9LWmqzwDET0X/+1pxU2ZvS1/WL/NhCebu6TFOzSM+v+vx3w1p5skUBcNbPw==
X-Received: by 2002:a05:600c:483:b0:4a1:fb0d:382d with SMTP id
 5b1f17b1804b1-4bbe25141efmr556915e9.4.1796313533805; 
 Thu, 03 Dec 2026 07:58:53 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe005543esm94574345e9.5.2026.12.03.07.58.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:58:53 -0800 (PST)
Date: Thu, 3 Dec 2026 15:58:49 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 22/35] hw/arm/smmuv3: Ignore CR2 writes while the SMMU
 is enabled
Message-ID: <axGRuYNITe5eRupt@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161927.3647758-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161927.3647758-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=smostafa@google.com; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.099, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:19:27AM +0800, Tao Tang wrote:
> CR2 writes currently update the register even when the SMMU is enabled.
> Ignore these writes after SMMUEN has been updated to one.
> 
> The model acknowledges SMMUEN synchronously, so checking the selected
> bank's enable state is sufficient. Retain writes while it is disabled.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>

Also this is a pre-existing issue fix
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 144993243eb..bd680375b1b 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1797,7 +1797,10 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>          bank->cr[1] = data;
>          break;
>      case A_CR2:
> -        bank->cr[2] = data;
> +        if (!smmu_enabled(s, reg_sec_sid)) {
> +            /* SMMUEN is acknowledged synchronously in this model. */
> +            bank->cr[2] = data;
> +        }
>          break;
>      case A_IRQ_CTRL:
>          bank->irq_ctrl = data;
> -- 
> 2.34.1
> 

