Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F78D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=ZoWvGM8A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=LIC3DbXIhgz6ee7ozSn5AUDx2hlD1PRD6wN2VZIObHw=; b=ZoWvGM8AbvPiFgx/U92J7b
	hsMI4TnBAq8VU9IhtWFRLsL8ZT0mGrUYJtT/iJ/H6EQ7sc+1gKILG7w8Bxv6xofSICyTE0X3UOdSX
	73AxYT1X5l+nw5I1Xl/Zskc9c6Q4jjvVqzv6BuKmUyXTPYhc4huJejBiKdd4ct6XgyZFyPVTUhfCa
	i2ac3QqT2jARUagYWareDxSeJwSH0bXkV9sJQFXdfRiudvFGx2yJT+lHI/Am7WH7ocykBp+S9hBbO
	EIo+PKv98hokxLeCfm1vhRKkBJa5d2MmNQRehTFrOnrMvD78zfoBr2VGlDXGv5Ta4eCgk8vGfOXSW
	rPU8M9i7bVeQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMHr-0003bF-Ud; Wed, 09 Dec 2026 13:21:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHq-0003aM-Si
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:06 -0500
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHo-0003GU-Df
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:06 -0500
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo105717f8f.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840463; x=1797445263;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LIC3DbXIhgz6ee7ozSn5AUDx2hlD1PRD6wN2VZIObHw=;
 b=rTzXFnduM+5YUlqmNALBoLSxYnQVV5MpTX3iJ9fcwrHMJ1uHoR6kczougPQ5lWL3+F
 MKdlUAia0mpwg5AjusWt6SnDXIga/mQT1Z3x8LJ0kIxXyomqwEACyx6MyJekKxeQ+beu
 QWg4lyOyoW9hi5+27L4RN8NKN9YkwExWoXqbKxukNrUU8JV8tjuLabPrj2lHuv6VeRT5
 UCU73gju/fcftvn6LggbRfVEcOYejNYu6qHJVn/a+omL6butpxseaA7iYnJj9PBPj/FK
 bB3TRQkBS02Frckm+n7FDuFQdTnnX8o7X/vh6mQ5HuBjd3w/NCA1s284yLE/2ff5ruqP
 0k0g==
X-Forwarded-Encrypted: i=1;
 AL+hErEwWAS5xTIHBTBMI+hj7/HkKOweSsNFU1y3O7Vd3vWcLQR3Rkp2MKZRWLnEkVMrZpp/t7PAf8+yoej+@nongnu.org
X-Gm-Message-State: AB4q+uGZvuwsXfc+S8lnfxhT5Dena/1yJa3U1Et7JHuEmGGAnsNSBb0H
 kq/GRaCF6mwWdxO5wSj6Y2NHsPeq+H03O4nxw/rmUD5832VvLb1JslsN
X-Gm-Gg: AZFdTZevCljoVs/pLMUz5e2dhC290Vb6BVKe1/M9D5IkkQ1DkjuWLSH9Q3R9/37srS4
 abjhjFoql7mMhJS20nFNjd+VVaFBDxUx1isa2UHhC/VjlLRb/AF/dzTwFlu4XXDpe+7tYjUAb66
 uBZU2O9vQOBgWiR4lVCqz3ha5QiQ7debxtjEi96yGQcLA9KpZJYvEBAOVoHGBVwlBgpaZsjI03e
 dN3N30fjcv9rKAloAUmeAwjBSg6WY6QJx4LXptODXXFGQoXSiF5BLVD22zZd1FK8Tme2qYqPEan
 bQaXIX5yz8nv6V7OvpiQBprkjDIr0kWXzbtV7LoFOkAHjQQ2kBIYyG4zAi0eRTAB2YgzNdGWswB
 rDmXfzjm6r/ODY8qcYGOKbnR8srOz5BZWAP5HB6DUqe4FMZueGFhJqmAc0+YI34wz7rKJaS7YBi
 3bU+ZtfbdVN8yG7pCn5kSto0TpzJ2zz5YKkmp8R8OohrYoUP9BGKft8S0+YwMPmqxVvkm/WLYUz
 RJYERoJjN4mePDiLH8G1vFZLPe+yNtRgr2Ak+4zvG5lCNi4yvSmyZUx/EIaayrGqINyIdyAOLKN
 UqN6jeUi7ENbt6vWSOzaZxy/oaLxRDAMuwTjgim0YFXmSNthaLIyQy556cdmMAI=
X-Received: by 2002:a05:6000:2d86:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4e1b930b831mr418034f8f.7.1796840462509; 
 Wed, 09 Dec 2026 10:21:02 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885b26bsm7551958f8f.28.2026.12.09.10.21.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:02 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 03/27] hw/gpio/pca9552.c: rename QOM type from PCA955X to
 PCA95XX
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.533809000.40792.16@free.fr>
In-Reply-To: <20261208170322.2021845-4-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-4-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.52; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f52.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:00 +0000, Mark Cave-Ayland wrote:
> At the same time rename the register constants PCA955X_NR_REGS and
> PCA955X_PIN_COUNT_MAX to match.

There are other changes, such as the property array. Maybe the "change
pca955x_ prefix functions to use pca95xx_ prefix" commit might be a
better fit for this.

>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
> index 5299c13829..618b79b367 100644
> --- a/include/hw/gpio/pca9552.h
> +++ b/include/hw/gpio/pca9552.h
> @@ -10,7 +10,7 @@
>  #ifndef HW_GPIO_PCA9552_H
>  #define HW_GPIO_PCA9552_H
>  
> -#define TYPE_PCA955X "pca955x"
> +#define TYPE_PCA95XX "pca955x"

The macro changes, but the type name string is still "pca955x". Is it on
purpose?

Emmanuel.

