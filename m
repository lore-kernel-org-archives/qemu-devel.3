Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55D9606A339
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Ec6Lz3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xedKJ-0005sg-Nz; Fri, 18 Dec 2026 14:09:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xedKH-0005s2-Sl
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:09:09 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <visitorckw@gmail.com>)
 id 1xedKG-0007db-9L
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:09:09 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b413997581so1206341a91.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797620947; x=1798225747; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vxzKbVLGMqQHViTTMfofLILucmdLBINnCydlZsL+PyQ=;
 b=c1Ec6Lz39kiTrXN3jYB1pYlJb8AGJTe9/tX/ZcqK6PAkWaP4ukOqz3cPeJB0L5CuHa
 w7hcpCU98tyUeOpz27/jhvddXDF1RLVDnL1uQcLSwO6igA0ffwK9MAlcCUsOHu09sV4P
 OSB1mdGa0Ac9kTW1KTYVd6F62xuHRew4/cCi0QMd+Ih/VoZV259Pgk89/4hUncGsuvXH
 mmcyOHwAadtm8HuZupPceXjtCek3dN6+5Jj588PjH8HeawgEOCtjGVVnEfE+H7+ublrY
 eGC+bvyuD+epuUUHvStYiVza6EXL42/mGzmDQescVNEvZQ5v7JiceC2OffrGAZtrti8D
 ZTrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620947; x=1798225747;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vxzKbVLGMqQHViTTMfofLILucmdLBINnCydlZsL+PyQ=;
 b=AItu3DfpthNjV3DwK+NXnn9wuTiRY6Anv88arxaAeSlNJ5oerFVW7/S1hCCUBU2Ekr
 in8IFXU0PTjT0nQB1nt8usUzdG8rBbbqkXSatlvZdVL00ChrnlWqmLBzo244M3fELKEv
 RHf59T3UzgSewkg6aLGaBnOiM4wFfcZqYHTTrAZF1ELbHOq4o2IcGabx/vjsyFDPPIm3
 jKE1cpxAzbFOIEcFVnvrdeuWhbVJ8pmpVDICCiYjH+SYgY3WcM7DwHLX2m8PSM92+Ptw
 nacUeuD03vmIixr2hY1PQP6oEi1FDFpkLVCsb3Byo6wpXD3jkxlyNgF4DWnmIy6OtcaT
 0jMA==
X-Gm-Message-State: AB4q+uF8sMEqo4KcZBcajKn01CepxT4AkTOQIcGJFzgDXlhO7RurYbUx
 Cc9SGbsoOeAjqujRcC3bsuKdQPGJTE3R9JDpkLiQ9Un8GuD2CWkyPZM0
X-Gm-Gg: AZFdTZdV40pAY5P4rQ1IU0NkZ+mWTGSNZ7K8aJudXeg48CHJUioHg7pvvZLeNXdxYua
 dRAc0Qabcl5WJ9nRfkkTI12N7F9/tdDOnyLNnI8v1NKNXY82D2o4B1Ia08T6+6Ck+fa6iuxv33k
 TbIzU5TdEXxsyIv64IYELxpBNWMQs0u6e6nJuIp20Bpg4MLH20k7XfrCfQU3mTumP5BUbsdyamh
 hyZMjVRbc1uuwj1wNFu/wZ0McOKkRazitRPfuUsj8O3XFEMw+IAzP3DOs8sgd0VAYjclgvmV42Z
 gCoXpdvfzcwGwr6TInbbPZpLkguBQaa7uzdhG7DpqJ26je5O29t1X/AP6rIr/8W+a2YIqGOxCyl
 aFStsWOUixR0vUQtUcU6jXalUrWLrFNsLfJLbF75Yj+MeqIt6Q4JaR08uUslhoy3GUcFNiPF5/6
 xuHnHZNt68f7obbi96vH1MX2KOTaBNxga3zhGn0uGXATxj77j3EpI3pwxOl/BqLgJFYDyBvWJ4x
 TA1oy8j+QbotUnr2CvgkSUhRIAszL39LvJLz0wvrr8hzmqu1iNIMW4cDAwgE7nsqKDUEWD+4PIg
 SnsnYu3/P6Aw2vlkSGbpzV43Ll136D4nvCB+S9/DkrBqaulMa8muNuqHCuajF0iNdaV+OExDQOI
 rC8K03pTpKQ==
X-Received: by 2002:a17:90b:4a8a:b0:3b9:7cd0:2eac with SMTP id
 98e67ed59e1d1-3b97cd035fbmr3979677a91.9.1797620946622; 
 Fri, 18 Dec 2026 11:09:06 -0800 (PST)
Received: from google.com (61-230-28-125.dynamic-ip.hinet.net. [61.230.28.125])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6ac38adsm689892a91.17.2026.12.18.11.09.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:09:06 -0800 (PST)
Date: Sat, 19 Dec 2026 03:09:03 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, bin.meng@processmission.com,
 tangtao1634@phytium.com.cn, Chao Liu <chao.liu@processmission.com>,
 =?iso-8859-1?Q?Marc-Andr=E9?= Lureau <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH v3 02/22] hw/char/dw8250: expose the baudbase property
Message-ID: <ayWEzyOOx9f13Abm@google.com>
References: <cover.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
 <4f149cb11f268594f846999c34f963260601b446.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4f149cb11f268594f846999c34f963260601b446.1796304943.git.w-yf22@mails.tsinghua.edu.cn>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=visitorckw@gmail.com; helo=mail-pj1-x1036.google.com
X-Spam_score_int: 12
X-Spam_score: 1.2
X-Spam_bar: +
X-Spam_report: (1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FSL_HELO_FAKE=3.296, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:02:36PM +0800, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
> 
> The RK3588 SoC clocks its UARTs at 24 MHz, so the embedded serial
> device needs a matching baud base to calculate the guest baud rate
> correctly. Alias the serial-mm baudbase property on the DW8250 device
> so that the SoC model can set it.
> 
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> Reviewed-by: Bin Meng <bin.meng@processmission.com>

Reviewed-by: Kuan-Wei Chiu <visitorckw@gmail.com>

Regards,
Kuan-Wei

> ---
>  hw/char/dw8250.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/hw/char/dw8250.c b/hw/char/dw8250.c
> index 80ace7f7a7..a888ab207a 100644
> --- a/hw/char/dw8250.c
> +++ b/hw/char/dw8250.c
> @@ -109,6 +109,8 @@ static void dw8250_instance_init(Object *obj)
>  
>      object_initialize_child(obj, "serial-mm", &s->serial_mm, TYPE_SERIAL_MM);
>      object_property_add_alias(obj, "chardev", OBJECT(&s->serial_mm), "chardev");
> +    object_property_add_alias(obj, "baudbase", OBJECT(&s->serial_mm),
> +                              "baudbase");
>  }
>  
>  static void dw8250_realize(DeviceState *dev, Error **errp)
> -- 
> 2.53.0
> 

