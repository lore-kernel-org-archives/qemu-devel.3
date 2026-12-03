Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C408C606A32C
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4W3Lhke
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ9Ca-0004eX-27; Thu, 03 Dec 2026 10:58:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9CY-0004do-Ea
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:58:30 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xZ9CW-0002bZ-Q2
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 10:58:30 -0500
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4a018493d57so76225e9.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 07:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796313507; x=1796918307; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=N08xrfNSB9xxLeflACTyeZHAtGAGLhiBqCam+aMKKnk=;
 b=h4W3Lhkeby49cwpopXeAwwSqunpAzM6IRSyjhcKU3TZDJHyjMyezB9gmckFxmCJPxb
 TRNhi0hVS3T/EIc+7EE2CcGqAor8Ie81Bhbf3atuFW+4aaoqYJcqrwK0gtGGqtILNQiv
 pxL/H61DH1g5SVcAv8FjtATIqs6dj7G4BuAlDdmdUuVQhm85Ow++9LxRdqG95YGajYCj
 DktStKpSTXTTCk5VirDG4Fi/51knm+BC6VqgsL9raykL4NxjTYcpdmVpw2JruJo40gAK
 T1c8EOnRVI8rOxOP3HRaCrgYbDBzgPmON5gLtb7bpuvtstKUuNMqePFSnBIMHcb/8IKF
 bXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796313507; x=1796918307;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N08xrfNSB9xxLeflACTyeZHAtGAGLhiBqCam+aMKKnk=;
 b=21QN0ulbzi/FT3vmAwPTdn0Gb7ZiDWA6S6KzAU2EQf8f2/+wCg7vKjI8z/sC401GsJ
 GDHvkMTEat29C+/4jGrApl4uovDOH1EGyTIhYH1qNWeM5RFiSRaUurNsXKgVpw643GOf
 gDhgGvLmUc5p8MMSvq8Ar9Orqh6io7AXajvSOzrIlVJDFccO/eoqQJaUPnn9f0ji3eF0
 kJJv0Qz5b7R/qMXHOit96lq1xm+4ViICvYkQS3mpUBREj/+7tPDr7oKZFkXEFw4xkiDR
 FRhkGBfE6zO2fywlbcRb3YOp1/8DbHSwFbabcmvIdcOdy3C1yxAs6G17N734Irt9/foB
 5MVg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4AuueLBJZ5r7e7b6AeG3bLFdzLxC3pEzhH9nI2gnYeqaurbJaeqfebdCkkWy94zo9VqD9Y9ZthTW8@nongnu.org
X-Gm-Message-State: APuU4Z9y4Hy3q3DFXcSIKf86l6q/Q/7ib+wzauSx4xdbp7hHDzM22RJz
 0Df/bEwB38eG1WBkmjlp6e/87klhxkgVkNTHhNGI44O+LRdLFQKWMtixOBSO+Ug8qQ==
X-Gm-Gg: AZFdTZcmdsT2Oz9KmKZPylAnEi0OFJMF5qHn/2G7qzzJumggOfVXoTWzZQk1s4/Sm/N
 0+wf1/Hr8CHqagtlenyO5j/Yc6xLJRL79SZA9ggofiREsg9L6fWYoe540m95UvHPm9YmP5VEe9m
 8wh59Yvhb/F6T7LKBagU/qAkUioDbErI3ln8crE7n/T+MyxnI3V9b5M+Q4xH40TZhGJof8wzfWV
 In82megrbCuY2D7bTCH6JxUNhlomurYOA8mqVEUjXrN8o+4FCbGatyrWEGlF/WCkudJMvDeB+WP
 6ppGB3PUzlaThfzyH03JKC5c17WXB/02Yj2hgyTa8wfO1e9tB44ETLM7UU7o4pV8HMWAf9WhgIJ
 pYePjO0wKMbQ1WolR4QnIinBZa8G4Awdi0sJrdQ4iEf+WXvbeQIdT1vx3RikMkDAMYTpKvVXJJa
 ZXr4zRK3s6fJ3X+4ro2ETR86+ndXNgY9+wddTmXkkWk4cOFDAVUjxIgysPMzKWbfN6EQOh8q44p
 DFp0ZOkfV5uZecs5aaaJoIOMvqEK50Yq02HfWAtHIGWuXZpiXsmbdi/vije1thy8dq+K6a2SSyp
 5NqtCWYPGlZUk+MhtKBhhPWxh/wjrjNw/0DgcktQlM1JtSCkdCFZwMUlQdgUjYHzh6Q+DugWD28
 m/jsctDGI89tsyJE=
X-Received: by 2002:a05:600c:6c0b:b0:4bb:7ae0:3158 with SMTP id
 5b1f17b1804b1-4bbe254d3f9mr641605e9.8.1796313506896; 
 Thu, 03 Dec 2026 07:58:26 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf6804sm85085976f8f.10.2026.12.03.07.58.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:58:26 -0800 (PST)
Date: Thu, 3 Dec 2026 15:58:22 +0000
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
Subject: Re: [PATCH v6 21/35] hw/arm/smmuv3: Make GERROR_IRQ_CFG registers
 RES0 without MSI
Message-ID: <axGRnudAmEcgJ4Th@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161922.3647707-1-tangtao1634@phytium.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261114161922.3647707-1-tangtao1634@phytium.com.cn>
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=smostafa@google.com; helo=mail-wm1-x331.google.com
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
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 15, 2026 at 12:19:22AM +0800, Tao Tang wrote:
> The SMMUv3 model does not advertise MSI support, but writes to
> GERROR_IRQ_CFG0/1/2 were stored and could be read back. These registers
> must be RES0 when SMMU_IDR0.MSI is zero.
> 
> Make the Non-secure and Secure GERROR_IRQ_CFG0/1/2 registers read as
> zero and ignore writes. This includes both 64-bit accesses to
> GERROR_IRQ_CFG0 and accesses to its individual 32-bit halves.
> 
> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>

Also this is a pre-existing issue fix
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  hw/arm/smmuv3.c | 24 +++++-------------------
>  1 file changed, 5 insertions(+), 19 deletions(-)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 716520d5eb8..144993243eb 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1744,7 +1744,6 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>  
>      switch (offset) {
>      case A_GERROR_IRQ_CFG0:
> -        bank->gerror_irq_cfg0 = data;
>          return MEMTX_OK;
>      case A_STRTAB_BASE:
>          bank->strtab_base = data;
> @@ -1811,18 +1810,11 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>           */
>          smmuv3_cmdq_consume(s, &local_err, reg_sec_sid);
>          break;
> -    case A_GERROR_IRQ_CFG0: /* 64b */
> -        bank->gerror_irq_cfg0 = deposit64(bank->gerror_irq_cfg0, 0, 32, data);
> -        break;
> +    case A_GERROR_IRQ_CFG0:
>      case A_GERROR_IRQ_CFG0 + 4:
> -        bank->gerror_irq_cfg0 = deposit64(bank->gerror_irq_cfg0, 32, 32, data);
> -        break;
>      case A_GERROR_IRQ_CFG1:
> -        bank->gerror_irq_cfg1 = data;
> -        break;
>      case A_GERROR_IRQ_CFG2:
> -        bank->gerror_irq_cfg2 = data;
> -        break;
> +        return MEMTX_OK;
>      case A_GBPA:
>          /*
>           * If UPDATE is not set, the write is ignored. This is the only
> @@ -1947,7 +1939,7 @@ static MemTxResult smmu_readll(SMMUv3State *s, hwaddr offset,
>  
>      switch (offset) {
>      case A_GERROR_IRQ_CFG0:
> -        *data = bank->gerror_irq_cfg0;
> +        *data = 0;
>          return MEMTX_OK;
>      case A_STRTAB_BASE:
>          *data = bank->strtab_base;
> @@ -2014,17 +2006,11 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>      case A_GERRORN:
>          *data = bank->gerrorn;
>          return MEMTX_OK;
> -    case A_GERROR_IRQ_CFG0: /* 64b */
> -        *data = extract64(bank->gerror_irq_cfg0, 0, 32);
> -        return MEMTX_OK;
> +    case A_GERROR_IRQ_CFG0:
>      case A_GERROR_IRQ_CFG0 + 4:
> -        *data = extract64(bank->gerror_irq_cfg0, 32, 32);
> -        return MEMTX_OK;
>      case A_GERROR_IRQ_CFG1:
> -        *data = bank->gerror_irq_cfg1;
> -        return MEMTX_OK;
>      case A_GERROR_IRQ_CFG2:
> -        *data = bank->gerror_irq_cfg2;
> +        *data = 0;
>          return MEMTX_OK;
>      case A_STRTAB_BASE: /* 64b */
>          *data = extract64(bank->strtab_base, 0, 32);
> -- 
> 2.34.1
> 

