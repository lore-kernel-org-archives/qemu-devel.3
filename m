Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89A4606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=OYaORmS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=0Pw2b7BMOSbTiTjbRsecVQXSjCJ/Hc4l8VDF1Wtr5uk=; b=OYaORmS2rjWaoeQaweRK9u
	nbUpSsnOrQV/rr6m0wUwdq9eSxnLZa4TKN/65mP5GmoPoqAI6ZlU0ZLNJySfiXy/UXCOjmmKXdf1T
	XfE2V2p6galx3IuniZhZzDPrYCBtGDiNsqXGL5lmSW/nFfzrRJc21UhoB69RBx5oGFi8ik7Fy38tZ
	iqt+vejFti6/y7NpG8S6Q4IGYuY+F35MxH8b8iR+PfD1CgMmadU5T8U+NNfl9teyurFM1VggahRWa
	tOtxQSGWNzBazqlwihitLIuZiSNS/RL+7tm68E4w7OVRKC8hZONVBItazCYUYWKEt6spdk/yffsA3
	XP5JNo7+QVrQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMIJ-0003oD-TB; Wed, 09 Dec 2026 13:21:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI2-0003mA-NA
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:18 -0500
Received: from mail-wr1-f50.google.com ([209.85.221.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI0-00045X-Ps
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:21:18 -0500
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-491971ac844so1054392f8f.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:21:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840475; x=1797445275;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0Pw2b7BMOSbTiTjbRsecVQXSjCJ/Hc4l8VDF1Wtr5uk=;
 b=S2+30OelPhXLVv4PZjhhTKigqcOidUISz4kXnFTih5qbmC2gvIEMC7tPWmShA9dqdP
 wBj1FlNKEym0tWeJZ9ostp74mG/1zTRvB5R7gwRQbfyAV/6SpgT+GKhrKsXGNWrxpICU
 zOJR6iIjF9Vat4jQBRjTA2y9/9zBYzGULKJJBU++F9cig0bf2ROKtPmVe1iQFHPlSMWx
 BURcms3gACoGa+ObqiUQXz+EHJdw3YZgln5JTFIflLFZx5i1nFMGzcbY4xPE0HVk5vw5
 K5/TFS/SU+wQJ1EG367f1QvPIrdbZGop2oAJFnKnvK1gfhgrvB7zxTrKjxXPuYobiGoQ
 32ow==
X-Forwarded-Encrypted: i=1;
 AL+hErFEiR3CZ69n9eHTFN+m8VYCOScFPq0nAJlzLBniKHy4Tjw6lOFcnqYsLL9GnP98b4On9F01KGJpD4xn@nongnu.org
X-Gm-Message-State: AB4q+uFtVJ/kC8F4TYzOt8wuQ6TDZG1eJAAI47U7DIJL5ZMDZaH5pL/m
 c/L2z4e4z1MwxhaaWB01qgRBq0BrHbw4V3yjHrFwt46Fd7YTfVfQTAUU
X-Gm-Gg: AZFdTZdjNrv99LL/UribuNwXQS5sFm5MuZxfilh1NDohtKFtpTpoYhh2D698HOwWRdw
 stuVF/UTkamZjv/GuXdK+Iq4PzlcmtmTaDfUtstD2/Ut+Z+bsBHRQG/0M+AVG650v5GarP/awr9
 mOhp4wORZjOMAvRO+19703pFc59o2jPAUO13s6TpMK5DWyQBQm5YjumSjqzqLD+s+b0Qp+HXElO
 E6jnkVwO09YEFeYwzxaZE9fY9hWbwObNGC+3/RfC6K+XKiL2Xov+nMvVhRiz/wJpBxnzH81hC1l
 +wkS3CUzFuu2YZK1zTEkrJ9GkEII6ZLJCwf3/qpAZqCJoLKEHWkuVzElV/7Q+yQp7g9SaicTenS
 2+NRLEL/nVRFpA6CzmOwl0XNFBYTAlqsrTlssnW0Hvqz7ZqriujuSD55GswLQwwXYfmrowHUwl6
 GomXhbT2OYlHq5zGLHVQbn/hYg/UpHcP9DIXUHgQEGIkVRUMP1Uary5dY3sJRgByNyrxZr73kuV
 3s6Lj5W0Ca3aml9Q5svzHhw7eEeHGv0lcdQRRJovRPOnB61PwHxj57hOc6swVTlhEzuaWvBYdaG
 4YtvjUdiH5brmjZCKeEomj82ngvMdnxWguLjJAvIiQP213wcGAs09hXtxBEtXHE=
X-Received: by 2002:adf:e006:0:20b0:490:6fbc:9457 with SMTP id
 ffacd0b85a97d-4e0495f63eamr4788978f8f.41.1796840475108; 
 Wed, 09 Dec 2026 10:21:15 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f151fsm7915818f8f.39.2026.12.09.10.21.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:14 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 22/27] hw/gpio/pca9552.c: rename PCA9552_LED_ prefix
 constants to PCA95XX_LED_
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535552000.40792.26@free.fr>
In-Reply-To: <20261208170322.2021845-23-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-23-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.50; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f50.google.com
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:19 +0000, Mark Cave-Ayland wrote:
> This more accurately reflects that they can be used by other members of the
> PCA95XX family.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 378eff1a72..7a0de62734 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -64,10 +64,10 @@ struct PCA95xxClass {
>   * Note:  The LED_ON and LED_OFF configuration values for the PCA955X
>   *        chips are the reverse of the PCA953X family of chips.
>   */
> -#define PCA9552_LED_ON   0x0
> -#define PCA9552_LED_OFF  0x1
> -#define PCA9552_LED_PWM0 0x2
> -#define PCA9552_LED_PWM1 0x3
> +#define PCA95XX_LED_ON   0x0
> +#define PCA95XX_LED_OFF  0x1
> +#define PCA95XX_LED_PWM0 0x2
> +#define PCA95XX_LED_PWM1 0x3

Aren't LED & PWM support PCA9552-specific features? Do we really want to
rename them as generic constants?

Emmanuel.

