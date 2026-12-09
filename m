Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED37606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=PY0g+Hel
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=/zC/MVtP5GxN8FKHni7vKV+2iwhF/3N/G92xFy3lBvg=; b=PY0g+Hel826+TBVGHz/3vO
	ml+2IsEMMXRdwQWPtmPE93+oyq/JR8kJx8erlKRo7AMPLuS7aCxPteGxIqao29uhDqXSObFaF26NS
	H/PPr0bcrAKqZaBzmdq5MJ1MZzcC1ltoskxmCSCdTLjY1iMzLzyOWaNTEs8wp29czBPCPk1xZ9UGV
	aqVTiOSieVNDj9+/aFD8Ol3zzOUCRnESTwCle3/UtCB2UzGtkt3LRqxvje9iSm7Uik9TPNxGMZ1Y3
	6ytHTHM5ptz/qcs5+QgX0GGwbR7TM1ZRFTTQP3PQCkkwY2YoDACsUn1c6LeIKZ8ygAZFLwxe4GFyT
	HzmYejCCdFag==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMJD-0004tF-KC; Wed, 09 Dec 2026 13:22:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI5-0003nM-Q1
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:23 -0500
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI2-0004Ai-4J
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:19 -0500
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so791495e9.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840476; x=1797445276;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/zC/MVtP5GxN8FKHni7vKV+2iwhF/3N/G92xFy3lBvg=;
 b=diptY7PSA8nlULihM/UoK29A+SLygVSPFdCf2QUC+2Jnd9bH90d2aiaEPmbtXiRrD7
 xqywyfTKf/PuJ7P7Wf2EVLi2YWTfRqTml6zX//hJ4bQ7rniSN3ivjv0dpSMyTPEeyJsa
 id6TAUdOc53tlO76Zc2qeXWHxhHpZ4c1OuktOfsHgpZZVNoQWVNXOgWAKFVJvrpmIQke
 sq20YwSixciJjgkJKMBy5H69haPmD5hTf916U3Nj4o+U1N2GB13vBwfOzKJ6FM7mObyx
 oGA1+UqutBj2rDeeoWgADB89AgK9KVionWZ2/n7ch9UTIwYK9yyLz9vNvyNJcZN/oiSr
 Ssbg==
X-Forwarded-Encrypted: i=1;
 AL+hErHhrGNO/Kal5FF0U7+jnC49OXsdrbUHoWElawTLWGugUvObpOHgK9q2Efjs65pUhtqkukQXWt28merG@nongnu.org
X-Gm-Message-State: APuU4Z8NutuP7VUdoBLRPzdIvWrsskKY4SadVdoRdZRXtpJRW2Y66qeR
 /wRVha2Q/FnrqVi07xqfGMgs2Pl/SIm3upk+w2ZjnVPDVa4cxZs7gNLV
X-Gm-Gg: AZFdTZd/q92qMMN1rRKPrGuxuZXNcfAt7aUSBI1y0Gx1Zqycaw0L6+mdGdwVn0nufUD
 bPwQQLRmmgIYMAOwMQywGISwlUkTqoT+8F4E23fEEL+VxQxeOGRp9ApPsvN2mdTDGOxfKTIzhWl
 LMdxoRM5tfnpOrWXTzy5DKr7tKbx9hI2xsrZjMlrixQee+zU1qVXoe6FdjO2HJVjTdycUEgtpB2
 bApeEffxMaAK2CETNwECzH5UBV4N6L4XmDs4xfqhredqCr3N1Ug3NawYscfLoqmqn8U0ZDDqLLn
 aMNH/O5QJmc42pAzxkxxyWgR70TZ5Bpl2IJaSua7kM/fk8lu1Y9DgvZxlehRyPrT4cNOHu78z0E
 PqZ0tenifQN/s03GebFSJKtpU7BcVnSwp0dZYcGn3OMeHW4c9A3LEQIgQP/Oj4up2tfpEJH2PvN
 EoBAHQN+w26U5v/9+h4GG5h8f1kI0TVq8slRYzDahBhz5tSa7qUD+3FdwMKQG1oG2cA5Dy0hxz7
 H8prBxwrZPf675oUGuo1WTtd45Q3F0uWORi9j7ZrC2ogOG+6ihg1ZFukCSyYXJ1SUwiyqzRbgkK
 M++eJE3Udr8L9Q0F3erOMFo8vz+lEyaoYWIG5ms+NajtimAx+Z1Q30h85TDyWGY=
X-Received: by 2002:a05:600c:3110:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bc19d60adamr6350635e9.5.1796840476221; 
 Wed, 09 Dec 2026 10:21:16 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a04102dsm3797495e9.7.2026.12.09.10.21.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:15 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 24/27] hw/gpio/pca9552.c: merge hw_dir legacy
 functionality into pca95xx_set_pin()
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535721000.40792.27@free.fr>
In-Reply-To: <20261208170322.2021845-25-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-25-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.54; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f54.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On Tue, 8 Dec 2026 17:00:21 +0000, Mark Cave-Ayland wrote:
> The PCA9554/PCA9536 devices implement a previous buggy behaviour when attempting
> to set an output pin. Copy the logic from pca9554_set_pin() and integrate it
> into pca95xx_set_pin() protected by the presence of a hw-dir device property.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 0e2649bf7c..67d8a9ea8d 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -582,16 +583,37 @@ static void pca95xx_set_pin(Object *obj, Visitor *v, const char *name,
>          return;
>      }
>  
> -    /* Only input-configured pins can be driven by an external device. */
> -    config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
> -    if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
> -        qemu_log_mask(LOG_UNIMP,
> -                      "%s: pin %d is configured as output, ignoring set\n",
> -                      s->description, pin);
> -        return;
> -    }
> +    if (!object_class_property_find(OBJECT_CLASS(k), "hw-dir") || s->hw_dir) {

I do not think calling object_class_property_find() many times at
runtime is a good idea.

> +        /* Only input-configured pins can be driven by an external device. */
> +        config_reg = pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) + (pin / 8);
> +        if (!((s->regs[config_reg] >> (pin % 8)) & 0x1)) {
> +            qemu_log_mask(LOG_UNIMP,
> +                          "%s: pin %d is configured as output, ignoring set\n",
> +                          s->description, pin);
> +            return;
> +        }
> +
> +        pca95xx_set_ext_state(s, pin, state != PCA95XX_PIN_LOW);
> +    } else {
> +        /* Legacy buggy PCA9554/PCA9536 behavior: force output mode and drive */
> +        /* First, modify the output register bit */
> +        uint8_t output_reg = pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) +
> +                             (pin / 8);
> +        uint8_t val = s->regs[output_reg];
> +        uint8_t mask = 0x1 << pin;

This seems fragile. For pin >= 8 the uint8_t mask becomes 0. It should
be 1 << (pin % 8), like the hw-dir branch and the rest of the series
that prepares for any pin count.

> +        if (state == PCA95XX_PIN_LOW) {
> +            val &= ~(mask);
> +        } else {
> +            val |= mask;
> +        }
> +        s->regs[output_reg] = val;

The original pca9554_set_pin() went through pca9554_write(), which calls
pca9554_update_pin_input(). That refreshes the INPUT register and raises
gpio_out[pin] when the level changes.

Writing s->regs[] directly skips both.

The existing qtests don't catch this because pca9554-test.c never sets a
pin over QOM.

Emmanuel.

