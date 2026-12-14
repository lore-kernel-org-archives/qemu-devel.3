Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE61D606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GzHJBfcB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cJnjoxym
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdDMQ-00012B-Gf; Mon, 14 Dec 2026 16:13:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdDMO-00011c-Up
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:13:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdDMM-0007dk-M3
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 16:13:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797282805;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ezGlNQPhBEI+B+QjHABovfwJQ3uBGMpEtW8ufzHe7uQ=;
 b=GzHJBfcBTdRpJbu3cvtsbb5jabJSYButLrpaVjx5M5Nmejq2eFOxrOvOwSuWkWisw87yrk
 JajpJb1bDp0Zm660gkBOLH+hoNEiAo0OnuI4uXWDNjBG4oWh44uDYOEK6UJaLHN3InlWsr
 dSt6cAdWTD3BEjhzzSo7gc7LT8CrtEw=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-103-EGfYoCypOoeOZttnVGT2RQ-1; Mon, 14 Dec 2026 21:13:23 +0000
X-MC-Unique: EGfYoCypOoeOZttnVGT2RQ-1
X-Mimecast-MFC-AGG-ID: EGfYoCypOoeOZttnVGT2RQ_1797282802
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38a3b2cd6aaso912256eec.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 13:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797282802; x=1797887602; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ezGlNQPhBEI+B+QjHABovfwJQ3uBGMpEtW8ufzHe7uQ=;
 b=cJnjoxymW3++g4q6tCYQrTkIkc7JHqjBxKkIhYVnOE6SfBfl2ZDb8sAR+BBUOxJZJ/
 CdTYn70FYMugzhOKmn2jnscbkV0S/PXxSejZzXgSNBDoGblyaBooXRwmM/p2SaCAe8LN
 x9cSM4bPgzcTvz1hnOtLNile7p+rIZefZ5fkSDcY4n3Q/wB+fmDGfECbhO4A6vGDF9WF
 lro6tm8PPWoqhV3jxXm41hhPETXSSnVY1x5NqGPtmkUIg/2kKv6AdfRahMukI0HnVt2k
 MjP9VldybgIgd/+omtaksRUCqbMvmD9A3JBTLL+p77nfxCCSOK4Of9NpTv+xTgpoP9jr
 M5Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282802; x=1797887602;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ezGlNQPhBEI+B+QjHABovfwJQ3uBGMpEtW8ufzHe7uQ=;
 b=v0CRd+ipQC9fdZub6GGip4EhwladPOie/noleyxIqu087fT4QUuwDttWLbM01dolFg
 DflBvk/L1rYwYioDPhprlbHGyZKV2u/FxkM+g1qkN4YSwH2CxsO3tQCQPFHXQ0MaEjjJ
 mF84C4ZLnXFYaTDrdM0Blg0XY54jVEkvFbGccJP8OY0rKAhew+X4MbyLJFAw31FrcTlk
 cZZecw8bWnVmjkpBlW8BSYEJ462oyW3l3/2j0bhb+cITeFMiY3AvJHBaIj9TgUQJ98KO
 epZJ/sz+A8nrlX4CeeeozdxX/xrb/VpfXUXCjg5A5cABAtJmJg3ueF8Z1WrcobwCQvk9
 TeSQ==
X-Gm-Message-State: AB4q+uFDfWFVZS53TekpD/tnyfR9+ptJqoEUlq1T/qP0uSkAdIaMdt4z
 +ROREtWDk4ZEG3hhwVXh2m0+cd8TKkxgOxGBjZbZtu+RiqoMQgSfQWpfhGp5ODQM4k2jOA+YMkY
 fXVcNLdJuqfV6BuXSwIYbQ+ZwP1fC6eTMKoEGoaXX74TqpWbcFYzO+LU/
X-Gm-Gg: AZFdTZfaEhC+2l1HwEH5kbqW7mYlxOqKy0biX2RqEMsBSAFhffUEZejktxj4kxa+CBt
 r46EWrje1vG3yONGu5JlhoB3bFxA7msz0/tLZhYmi8tx+Pah+Ls97DGZCzqMZWSGrKYcsEUSA52
 mk/DfQZ+R5g2Jd1xG2RIZhv1zNEGFYwp4bg/17JEmISkvhl1Cg8b60S73FPjDHf3K/srANkWbDd
 7UCUlIalDccHXbxEnPPxuANjXyGggNSs0U43op7Ji+WG2TBhRVpTKAEd2/7EM+aiOkv69mnrLHn
 Cr2tQsrGuEobNGgVlRM3D9Ln/jn03FnM9igSUKv72vd3sJTLjpKS4uiDhe+jz1jDixyIbfC0W4T
 jnfVmKVke3O4NuT30femEZ5k9gNc+eQO5by181xmc4Udf
X-Received: by 2002:a05:693c:2d92:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-389f634398bmr10080703eec.16.1797282801736; 
 Mon, 14 Dec 2026 13:13:21 -0800 (PST)
X-Received: by 2002:a05:693c:2d92:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-389f634398bmr10080682eec.16.1797282801094; 
 Mon, 14 Dec 2026 13:13:21 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76ad6d9sm41492072eec.15.2026.12.14.13.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 13:13:20 -0800 (PST)
Date: Mon, 14 Dec 2026 16:13:18 -0500
From: Peter Xu <peterx@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,
 =?utf-8?Q?Marc-Andr=C3=A9?= Lureau <marcandre.lureau@redhat.com>,
 qemu-ppc@nongnu.org, qemu-arm@nongnu.org, Fabiano Rosas <farosas@suse.de>
Subject: Re: [PATCH] migration: Ensure VMStateField compound literals are const
Message-ID: <ayBb7ltaoIBAQWJf@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261120172902.63398-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261120172902.63398-1-philmd@oss.qualcomm.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 06:29:02PM +0100, Philippe Mathieu-Daudé wrote:
> Since commit 03fee66fde3f ("vmstate: constify VMStateField")
> VMStateDescription::fields takes a const VMStateField *, and
> the API has expected const-qualified compound literals ever
> since. Still various files declare non-const (VMStateField[])
> literals, forcing the linker to place these tables in .data
> instead of .rodata.
> 
> Convert the remaining (VMStateField[]) compound literals to
> (const VMStateField[]) so the arrays can live in read-only
> sections.
> 
> Teach checkpatch.pl to reject new non-const VMStateField[]
> compound literals, so this stays fixed.
> 
> Inspired-by: John Snow <jsnow@redhat.com>
> Fixes: b75d9bef4a13 ("hw/misc: Add LTPI controller")
> Fixes: d447e4b70295 ("MAX78000: UART Implementation")
> Fixes: 23c82c1daf30 ("hw/gpio: Add BCM2838 GPIO stub")
> Fixes: 3d107d36f99c ("hw/net: Add NPCM8XX PCS Module")
> Fixes: 90ca4e03c27d ("hw/uefi: add var-service-core.c")
> Fixes: 08f787a34cbe ("hw/net: Add NPCMXXX GMAC device")
> Fixes: d9fa4223b30a ("vfio: register container for cpr")
> Fixes: 034cb968ca8f ("hw/uefi: add var-service-policy.c")
> Fixes: 1cdcfb6e936c ("hw/gpio: Implement STM32L4x5 GPIO")
> Fixes: b935def0f8a0 ("hw/misc: Add basic Aspeed PWM model")
> Fixes: 20936684b6dd ("hw/misc: Implement STM32L4x5 SYSCFG")
> Fixes: 5bb89df2e373 ("hw/uefi: add uefi-vars-sysbus device")
> Fixes: 04f398b2a25d ("hw/intc: Add l2vic interrupt controller")
> Fixes: 6328d8ffa6cb ("misc/pca955*: Move models under hw/gpio")
> Fixes: 54857b08168a ("vfio/container: register container for cpr")
> Fixes: 9f38a8e6570c ("hw/misc/bcm2838_rng200: add BCM2838 RNG200")
> Fixes: 4fb37aea7e01 ("hw/char: Implement STM32L4x5 USART skeleton")
> Fixes: fcf5ef2ab52c ("Move target-* CPU file into a target/ folder")
> Fixes: 0cf4a87966da ("hw/misc: Add RISC-V CPC device implementation")
> Fixes: ebb62075021a ("hw/acpi: Add ACPI Generic Event Device Support")
> Fixes: 9b3eb0e2db02 ("hw/i3c: Split DesignWare I3C out of Aspeed I3C")
> Fixes: 376b851909d4 ("hppa: Add support for LASI chip with i82596 NIC")
> Fixes: 290a1f174ee0 ("hw/misc: Add RISC-V CMGCR device implementation")
> Fixes: 9ce93b74cdc0 ("ncr710: Add driver for the NCR 53c710 SCSI chip")
> Fixes: 7d0f982bfbb9 ("qapi: generate a literal qobject for introspection")
> Fixes: 325d1c934448 ("hw/sensor: adc128d818: add 12-bit 8-channel ADC device")

Sorry it took me close to a month to read this. Maybe drop the Fixes?

> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

