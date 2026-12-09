Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63489606A325
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=OBloPVTP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=YFm06tTDjdibGlFYo8HHndtX1y+E9ORpir0Sl89cu8U=; b=OBloPVTPx/cUCW0S+i5bWo
	csSxWgxrHBQ4J7rXOUnGdaYpfo/xEcc2jkhlC0BQYt+z4inKJMjgkh104GZ2ijyZYGjospk8GBGWu
	m8W2spexq7F9ZeCeLPyIm5APMymNxKmVJ1Er+GubW9fCsFiAIIKUXNcM07j/TSsVHe21bkSBTcM8C
	bV8NGnv4z2+puxKlIOs/0F67qFYeNGclGC3S2TmjU9wTWxv55rKulAUB0OgOz8RZok8URI+0RtZkb
	mAF/PhjdLKqoZEhJbhQMYcGM3doIATirKVqCVssPs0ysKW2jCp9L6Di7iCMFhWnsJzBW0lawoLlzj
	0b9+ucdqccFw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMHv-0003fG-A9; Wed, 09 Dec 2026 13:21:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHt-0003d7-L9
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:09 -0500
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHr-0003Pp-5I
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:09 -0500
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so77201f8f.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840465; x=1797445265;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YFm06tTDjdibGlFYo8HHndtX1y+E9ORpir0Sl89cu8U=;
 b=oreI9H2BFW3xm2xNbZlh8E+nmMvVzpsyiePxBp9gJzHZzeFIHkKE8Pkb6ALMFrlHIf
 hmH0f3tpwSyyQen7TSq3BaZjQQ6vxJ3yiR+sb5QE6ym/F7KsvVxocL09aoxQxpa7APfc
 pyf/qhgHduERWUjDek8xQiytM6JlZAJDxSYLSxHMmC9TPfbJZOUdasJCK8KjHNa7773A
 ztZW+jf9tovLLlzqhsfp/XPydyzGmPgE3NHamVrPA3DI72lUS2svdDy+TaFY0N3HrBBD
 0YYn2TkHY0Ztx3BOPtE68xqkWY7vM2kRbwWNaGMMw6HdfAMO8YPJHMi08/2pVUlXt8z+
 qMLA==
X-Forwarded-Encrypted: i=1;
 AL+hErHzUnYeMUhuJByNpHaC1PHlpXJUmoTWybzC23MNo+dYtEIZWpAhOhYcFGDHTXnTxgDB7gu2L8rwz7Gt@nongnu.org
X-Gm-Message-State: APuU4Z+rafqBp0Bz9GjAP63DVppGKel6J8XWWKravFyHNtt/uZiwIbA7
 KxazUrIGZ6mazXmkEnnhVkeWkt44x+QypxydGuOeHok9mqIqCQA2aCZb
X-Gm-Gg: AZFdTZd/VLjHGqWTcf8aBEs5jdteMkn95sJB1IH2ntEFrSXc8aCBOkTK+axnEfvnh4m
 ciouHUKCCw2XmZ1bdTlcFaoXvBsqD4npg2MQmNQ4gkNYyFEmrGSnC69hYV9tiZ/A/XiIxJipkSR
 25Agv6QxRyftZpYkdKl5a9JlQjUkr37hGPLQTAITm6nKfoREamerQ8CEKu33+KF3Hkg2PDxzi3a
 4Jkq9hkWzbgJBXpNUDjWC6t7+hH0/kIPbrr4/Mwe1Ep/YG07dqBG7XWWKt7ylRLGnaD6gjElAxy
 4OttEfHeajpSEMC+8/j+MMVAjTszxfYCbuTPzJFKbEOHI9JIcbV78CbMUfT0ScK0p55BLr1Lezz
 9s7lzmRhVKnALADjH1gBHA3QK629PqP3rzaN7iwqpVo4s3s5wS1MhfH5i95At3I7Y1VchNIa+ud
 H7MtzYnGLk5y/vGLuXxzbLOcY5ADiTVejGjoNPiPrJ6N+MPDu9ZYMU72MXC5RH859fEtf7tL9Bl
 gNtGL/zHg2weZADN3J6cOcQL0QuWsvNopvQhDMIYtMi1ttg7lsTw2a6N71ztQLf4q6NOlpmTGWC
 y7ZDiT2+Ii+/wAQli8X5J7rKcA9z4krSth15fH0YP2e06ekpzDCGn8iGq194Fcw=
X-Received: by 2002:a05:600c:810b:b0:4a2:f58:9a82 with SMTP id
 5b1f17b1804b1-4bc19db02bdmr6380135e9.13.1796840465503; 
 Wed, 09 Dec 2026 10:21:05 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0286718easm7951691f8f.29.2026.12.09.10.21.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:05 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 07/27] hw/gpio/pca9552.c: add read_reg function pointer to
 PCA95xxClass
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534165000.40792.18@free.fr>
In-Reply-To: <20261208170322.2021845-8-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-8-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.48; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f48.google.com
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

On Tue, 8 Dec 2026 17:00:04 +0000, Mark Cave-Ayland wrote:
> Split the existing register read logic into a gpio variant pca95xx_gpio_read_reg()
> and a led variant pca95xx_led_read_reg() and use it from pca95xx_read() which
> has been renamed from pca955x_read().
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 12a2ca3248..b138627796 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -174,7 +175,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
>              /*
>               * The input register holds the raw pin logic level; the
>               * polarity inversion register is only applied when the input
> -             * port is read (see pca955x_read()).
> +             * port is read (see pca95xx_read()).

nit: the polarity inversion is no longer applied in
pca95xx_read(); it is applied in pca95xx_gpio_read_reg().

Emmanuel.

