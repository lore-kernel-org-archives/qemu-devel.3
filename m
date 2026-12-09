Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A74606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=MInWfmrw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=l5/YlqyVC2EppLtI5s0JcER4zpBCA/Q3rUTyBKvzVZA=; b=MInWfmrwMkzdAmGw0maE8v
	eA7R8d7VAYFRj2CYuw+LZKLDDZ87+hjmsj2GsNvQe6A1dnurSKoZWCbm1+u1aKc3A/ZltuoGj35Lg
	x0Qi7s5+5Dfy8ADTfjDUkrJld5aSHtPzQwswi0i4i8jGo4HAQS/LWQEW/bOPAkN3ghxednaWCDBST
	THDVoAPMHcXiyKVHzoztx6zPwuezzs1PVuCLeHLLSg9a95gnTsQnWkl6Ly8SFJrUwAsyLUx3XGkOx
	yGJgMqMdAv1JrCcnFcggK4sQcGkubUkl7NB9aotQnZFY7yA+NjWwwfLn+9+pVGHszTq/Ir9FNOz3W
	kAx6JjSeNKZA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMHu-0003dL-29; Wed, 09 Dec 2026 13:21:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHq-0003aK-Rf
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:06 -0500
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHn-0003B6-P5
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:06 -0500
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso11224745e9.3
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840462; x=1797445262;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l5/YlqyVC2EppLtI5s0JcER4zpBCA/Q3rUTyBKvzVZA=;
 b=Cj9FUjk2P2YU9q+C9dn1PFivPtJMQ7jMJ11jYlEdnc4OCBFunvdG7H4xZWJI76n2PO
 PEnNRvnlmOH8hZX1/KZUjgnKKSetJ8QvvBYXiwqVfqjz+PIdZQjqS6+M2ohuQh7vZUeQ
 7h5/l93YCGRlfe6xSmP9Z3KxUuQetyWrLjwAvDITTBTcwV7npYIwPhDQDUQOPf88mNXI
 WfX4cfwQ9DGIQlKvnU2USBuSiX5aJTTHrOkzx4JvpeNsFn8vTSraN7/k4+auChov3NaR
 z+MGfo5gj4brYBQxISranDYse3tHxDpxbIXf/XVbNmzv8MQgDT5yet34SP0f7CzoXOVx
 NCBg==
X-Forwarded-Encrypted: i=1;
 AL+hErFuqB3A86OVz4b5gNqeQRgIvV6Vxa1dMXlfXZFb8lAQeyK7Tp7FOePL0tU2o/XXQzFDoKWKsslt70d1@nongnu.org
X-Gm-Message-State: APuU4Z8NiG/4t79GLPenYyEORVATSI4mZomTJsdCrt0AtmZybsi+rh5m
 eZP+s3B+EqgmbvcSWPBSZ9YQ9PudSke7lgBklppmXQdabQnXPTwjwMUH
X-Gm-Gg: AZFdTZfpQO09xCkvqMJYPaI2fajx84H7cxLf0MRdANqKZC1zRI42ZuqNn83TZhVawx0
 Bj6SlluDv88dDZ+8Bay9kDjP/LaUhiKMqrUIARzemhwVnIdvDiwDyanaNOmRBEBRqEjadlKFgsT
 GVlMkKj1yYM2fCulo46N7NHdm8+pyhnnpBXFC0HcalnblFUcMmNR/L/x/qLuBniqfG4i0gT6Pdi
 Ixsz+mzHspdkEJ42EXOocUYSvK14Aowsk/QhJNkpxMIjhFYcDHxCvsIpnEhH2pYgpObiu3JHaGy
 +Fwr7OKzPf1p7haqtkfbHrCl61dSC5nCWJkDIltFqoGou14YHaORtW5/wcph2knF7TuBkyQOEzv
 cqCG/Ilk1T3PO5h/82IfzRghFytjcoINzuiqO0aDjoVS1h3Fl426yx8wPm6UtjDOF4nQGbPeMJF
 LcQl/YJkAn7pRKkBQdMMpq8gIBENCCu8yyX+GC+V27mX1R0x1x6cfFJXs+7kDWcQgx0DMHu8Myt
 szu2bWv9YCNxTYQ4t9b7MFAectgh9WgZTY9tCfIn9urNnEQrNuK8iNRUOZBpcHgC9fdM1cOzvCH
 cHq923kjixR6bAiYrqz6PcaTk5TgdGPcA6NCujoUEkvO0kwNEAvgGs4sbIMlgC0=
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc0ed3522fmr72874405e9.17.1796840461476; 
 Wed, 09 Dec 2026 10:21:01 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5b8bsm8001927f8f.9.2026.12.09.10.21.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:00 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.533636000.40792.15@free.fr>
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.48; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f48.google.com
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 16:59:57 +0000, Mark Cave-Ayland wrote:
> This series updates the implementation in hw/gpio/pca9552.c to allow support
> for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges

I think there is an issue with VmState naming, where the generic version
takes the name of PCA9552. Why not reusing the actual device name in
VmState?

> these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
> are updated to use a pca95xx prefix indicating wider device support within

The pca95xx prefix also covers the PCA954x I2C muxes, which live
elsewhere (hw/i2c/i2c_mux_pca954x.c). Worth a word in the cover letter
or the file header saying the name only means the GPIO/LED expanders.

>     pca955x_autoinc()
>   hw/gpio/pca9552.c: add autoinc function pointer to PCA95xxClass
>   hw/gpio/pca9552.c: rename pca955x_pin_get_config() to
>     pca95xx_led_pin_get_config()
>   hw/gpio/pca9552.c: add read_reg function pointer to PCA95xxClass
>   hw/gpio/pca9552.c: add write_reg function pointer to PCA95xxClass
>   hw/gpio/pca9552.c: add update_pin_input function pointer to
>     PCA95xxClass
>   hw/gpio/pca9552.c: remove dependence of pca955x_cmd_reg() on
>     has_led_support
>   hw/gpio/pca9552.c: split pca954x_initfn() into gpio and led

pca954x is the prefix used by the I2C mux model in
hw/i2c/i2c_mux_pca954x.c

Emmanuel.

