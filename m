Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDF1606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=DhiIlrJG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduPT-0008HQ-Ct; Wed, 16 Dec 2026 14:11:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPQ-0008Fb-Km
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:28 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPO-0004pI-Rv
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:28 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b7ccbd5fb2so5975517b3.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448285; x=1798053085; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XRfT3BMqTg3O4dqp2K9sllC5W4YFPF9x6I0r/6cOu7I=;
 b=DhiIlrJG0MzligFv2voN5M3JtwSuP/w4TKD1I53p+3kL8m4EP8u0m7din5IoFhyUHN
 2fYsj2p43VZt/jE6b0gQL9e2oDkiacYfNxmwOXHqDkjmQsjVDYVrJ5sV692z8hkiCMeN
 t7jaKainp+tKZUIYh93997U+huoVL0GMznu1ZX/UCioH+6fw114DzdSPWalEqXX4fle2
 GcdbAYyDm3Nno30vqwvfr7ZpA6+1ccvZ1dd5/nhyWReT7KmaGxuOIlFMDkgiDED81t0P
 5KAm2jez0HGwl2LNyxEIU87UuKOGvAx+b4FRBUS0vxoW37lNDJA4jM+ndahHDxKChkDh
 rt2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448285; x=1798053085;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XRfT3BMqTg3O4dqp2K9sllC5W4YFPF9x6I0r/6cOu7I=;
 b=etssPZ6HWw26lnWZEclAkm9SYZWpFTQrCR0/Y8aRHEJZ7PNYCdgw5jecjo3m+VfLRd
 SqG6pZNJynXriwY8rAlN446Ra73im+dI2zuc5xyLq47lUZeoMPU35kG+HTs+3ALe1CYG
 2adH27IahusVdOmFow1g4hSPbmcKJYQLFHJSFne8LcW7gGZB8SYdZp3xDtzTAzD9ZrLf
 TpId2+BykBOErKKVL5Espiaszj7Oq80MxnKz10X6jEGsBpLECImjyGSzZeSzkcYCriSA
 RO2cYl6gNW+Ximrfw/DatJ4pBIijqycvWEtcyoBrt1DwXXgZYBDr8/fD9VLmdJBMX5Wo
 4Kkg==
X-Gm-Message-State: AB4q+uHfaBQVYQR5V6qAaRaqhUYAbnFU8Q+6Z34n3zL8gz/pHXhBKtDa
 opPW+oxeeivjpfv6MIuLLVhJKy8jJ7hqD++d2oBt0SYF+m7+L8CNBJeoUs3hYtVFG40=
X-Gm-Gg: AZFdTZcIZ2pZQkRPe9wWQF9YFv0pxDzbx8pkTVqT/DD5btm6amL9H/e126bTEDX4Z7r
 JUGGZ2xCdIjS9tlZ/Ez1ZsVTURYe9g6TgwjJsPBXf7bdwjFpVndYjdvUoaugDmu3FH65UqEw62G
 /aLrdlpwU8lWqeJnZS2wpifiHbS2LEKG5Dwby+PZ89AzvieDDNDpADcoZoCPuWZCwGwkhUtjHAs
 JUIF6yZzUVn/McVQIPRNnb/rYu2FKBqRvnSsWt2BmdNugOCY/W80TRGguWM2VPPBGoWo+3PqKuq
 vurDvog/w/Jx2LxfHFcXtgRZQD2Eb3213Pv2y85tO2hWkIF7yrt0RJBhi+5Gl5JnxMSWHBsUWni
 lo7fetRltzvjWB49j5WGrFC/m5SvOSfNW7Bd2vCGZ/oz4dyh6R6Q1rQUctN/2f5RxMLzBHHzVHZ
 eXUxp/WKpZDJR5uP2ih1qBZ2zO3h0l3emRwYWr14O0lB1oJbphTIbYcGJZMrhcHpRd1B1JWun2Z
 PhMOLXykYHkVziexq7undED0OfDNaWm9ktr5xYKy/Hlkhx7ihzIFAKgnsClYYy/hg20sXastI2M
 gnIK39P8O8Swmd4ucsWSzAYhUHzdW1eq834/P0IgL9Qu3pNEyugC0p3Uucf+WxXmba0SiAi8Zk5
 PRyex7uyhWp8lxYUct1w3lJrZ
X-Received: by 2002:a05:690c:e141:b0:8b5:6e9:2183 with SMTP id
 00721157ae682-8b7bedc68f0mr10887137b3.7.1797448285600; 
 Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] hw/riscv: Add K230 sysctl-boot to k230 board with
 four boot modes
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Junze Cao <caojunze424@gmail.com>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
In-Reply-To: <20261213-k230-sysctl-boot-v1-2-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-2-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827749.1512119.17530273141193679221.b4-review@b4>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 02:11:33 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
> index 1e4ca38579..1fd7d3e951 100644
> --- a/hw/riscv/k230.c
> +++ b/hw/riscv/k230.c
> @@ -313,8 +325,8 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
>      create_unimplemented_device("rmu", memmap[K230_DEV_RMU].base,
>                                  memmap[K230_DEV_RMU].size);
>  
> -    create_unimplemented_device("boot", memmap[K230_DEV_BOOT].base,
> -                                memmap[K230_DEV_BOOT].size);
> +    create_unimplemented_device("pll", memmap[K230_DEV_BOOT].base,
> +                                K230_SYSCTL_BOOT_REG_OFFSET);

Would having 2 separate memory regions make more sense here? Having something named
pll at a memory region named BOOT looks weird.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

