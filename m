Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D267606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 03:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=iE5CgMaJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xelYv-0006Ul-Dc; Fri, 18 Dec 2026 22:56:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xelYu-0006UN-3c
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:56:48 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xelYs-0003z9-A3
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 22:56:47 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b7c5cd6c67so26203207b3.2
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797652605; x=1798257405; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MgQjfkN4LVGc9rAutTEj3XBjuL/5YHVpKdtUfAbvuqM=;
 b=iE5CgMaJUR8tiD6c3a/tjHdwrrQHL9xw2LQLG3AbR8ZJcWXj7AKkW8tqsDWD1m4mlV
 GCgQKsnJHjUww8+ZZnHsX3FBZPQQgHT41Jm3WCIwwHWHif48GS6TaShLjmCMAJTGA4te
 ch88JnQWTBfUOqf63B4XtClXCysCNfR+6EgotQqGql5qEmePCeBD2rtPzHcJHwDkD00d
 9fDg8kgzz5TjuyqDqzGGgXztmxXV7V2FkrinqkuxCzSXPvFWnVtUstCIlb3FWwIKaucj
 vdp7K5THXPZBGzZXm/EtZU+jIJgkZHjcqhBL8iC+h8FVqMh0PZ1VdgqFyJ5lVn14B5wx
 XVrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797652605; x=1798257405;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MgQjfkN4LVGc9rAutTEj3XBjuL/5YHVpKdtUfAbvuqM=;
 b=SEhgrkpsOdTBj3xAXi4Ol5/eFTli3FNe6QLqJ2/dRJTnmXYv3gQ4wMJqE8wz650W3g
 xQapJCP49t0X/+qCxCSOwKTT2suD4MZ1Y/pCtmhYu8Td9ev3sSQ5OWDJ4hGejBMXf8uO
 1e/dkIeLg+76CycwOYr2Eq6c/sIOiU65ge5sL5MnlRsdhBOlJUW9+D9/a8MmT88HDn8r
 wILUnZQI4Ka0o8uUai8BzDr8y8HmubHubQpqlYhW9/IEPeEiqSk2jc6H2vxK0qle6MpV
 S1znCfiVvwnyWHUVston4D7bsSHngX32gR5b8xMu63TYTl4SpOnpmBCa/tGPkmi5KfV2
 aE7Q==
X-Gm-Message-State: AB4q+uEjJO6kPgwzdscHy/zA7kD8B1/NnXK9QePeHbbyZZhicpCdSwJ2
 Q2hHZPyc/uY7AYgHNz45IMsJcKafkigPAENTRkAfEgdKhQ7jynP4qhByWP78y16i9fg=
X-Gm-Gg: AZFdTZfBK9cKQLh2w7zWbMIBqQSc5+HL+lbpy2+8s9mN2nS4PvJcKXxyq0b8JtiiSHM
 29FldGpmzpstTsde7Aki5C0zamLlqApXGgjGK+Rrai1k3cQKmJz/haItWVbGHYPYz4RjWS7AcRT
 hn+LeHMorzm9Jsek8g/5dUE79iE420fQJFd6qxDLUbtbEUM5ig9cn2zcr827gtQjgF6jeuS3yB2
 dRt629t84iD6Dn3pXLnZ48lMNRq4JfydvhKRoUhwAc8nXd29aGhpIK3LN5B8hL6hpfRHc2rgCqk
 3seUbGNA7REPyiHhRCc7RXC/5yGEx7i+A4MOzktJCysUlsqQnY0aYqIvxnfrXvkVZfNuZbIt8+u
 DvnnHJs56kNttcVPitzLKhdiOeNWBa8ufi6kQg5S2tklt0HNUewPQ+zaz06AuOD7fafDpmH50oo
 Ra3Psld9XLnc2HaX+8cogyxwg+bDxSqV1Nli4Ojd/8y4yEhDsSp5exGQHXy6VJel3BcVvOxiEcG
 vFngDFguB8OYf/lcCfeQmwGmIxpBDbJPXgoFenYHySPB2pxsndsVqZajJnUUd9ZzXD1of46zfi2
 +aemCM5hls2avdICWNOcwtY/wgdfmY1Q8uVHF0Gm9S7D5hVoCE1EQTaF3ol5vqGZ1gphSvlt8RA
 XvglXI1DpeV7UrHV0rCdr3Vpdx10F+A==
X-Received: by 2002:a05:690e:47a1:20b0:67d:ba83:cd1f with SMTP id
 956f58d0204a3-681d972fc3fmr81273d50.1.1797652604796; 
 Fri, 18 Dec 2026 19:56:44 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:cffc:5136:1023:343c])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2d3fdcesm4091777b3.4.2026.12.18.19.56.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:56:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] hw/sd: sdhci: allow ADMA without SDMA capability
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Zixin Wang <w1355457260@gmail.com>
Cc: qemu-devel@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Chao Liu <chao.liu@processmission.com>
In-Reply-To: <20261218124949.382031-1-w1355457260@gmail.com>
References: <20261218124949.382031-1-w1355457260@gmail.com>
Date: Fri, 18 Dec 2026 21:56:24 -0600
Message-Id: <179765258413.2102512.15861663595813537041.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112f.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 04:49:49 -0800, Zixin Wang <w1355457260@gmail.com> wrote:
> The SDHCI capabilities register can advertise ADMA1/ADMA2 without
> advertising SDMA.  sdhci_write() currently clears SDHC_TRNS_DMA whenever
> the SDMA capability bit is missing, so an ADMA-only controller can never
> enable DMA even though the selected DMA engine is supported.  The
> transfer dispatcher also enters the SDMA path without checking the SDMA
> capability, unlike the ADMA1/ADMA2 paths.
> 
> Accept a SDHC_TRNS_DMA write when any DMA engine is advertised, and
> reject an SDMA transfer when the SDMA capability bit is clear.
> 
> This is needed by controllers that advertise ADMA2 without SDMA, such
> as the SpacemiT K3 SDHCI (capareg 0x112834b4: ADMA2 set, SDMA clear),
> whose U-Boot port uses ADMA2 to load the next boot stage.

I am not seeing this capareg value when I try reading the value on my
real k3-pico-itx board. Reading 0xd4280040 (SDHCI base of 0xd4280000
+ offset 0x40), I get a value of 0x35fc0080. This value indicates
ADMA2 and SDMA supported.

Right now, the capareg value in that QEMU adverties for the SD controller
is 0x057834b4, which advertises both ADMA2 and SDMA.

I tried running the vendor U-Boot in QEMU to test the SD controller. It
doesn't enable it by default for the deb_1 board (which uses the same
DT as pico-itx in the vendor U-Boot), so I had to force enabled. SD reads
(mmc read 0x140000000 0x800 1) seem to work fine in all 3 cases. It uses
ADMA in both the ADMA2+SDMA enabled cases, and PIO in the ADMA2+no SDMA
case.

Could you tell me how you are testing and what issue/error you got?

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

