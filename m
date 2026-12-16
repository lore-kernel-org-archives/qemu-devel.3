Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02A2606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=R1WXZUUI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xduPX-0008M8-8w; Wed, 16 Dec 2026 14:11:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPT-0008HL-8E
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:31 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xduPQ-0004pb-Ah
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 14:11:30 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b315dd057bso18167027b3.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 11:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797448287; x=1798053087; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e0Kz9mDo6n7wyJo+sV9+vW1qxhO6SLQFsBfDvTdsC4A=;
 b=R1WXZUUI1tSkR8OVC/+Ts+NHCYWR+/dF7gREjlHjMiA/wnAUebw3DFQtY+oTx3+ymk
 AK08oS4NM0buCoBMSkXj83fbHqVg/QATxqyW0KmR/TpBwW1TyhDOubhZ3+rs8s2GSxaX
 uoKr0xtBxnjXQF0FP8a5keBYOI1Aq/jDnh7o4oGP/WR2l9lYDFQj/TzaA3bfQixt30Cl
 /JOE9VZT15x94CJiIPHEvuP+v2utdbQ89Ma9thzwE4MEd+k/GTRHAP81CqR0DD4SjW+N
 6TvnWq3lo79KX2CDv1B/A5G/Wh8HOk3HS/2hDzzHmkZWx6C8F6nHeP1AisM/m4YM5qoT
 HRGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448287; x=1798053087;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e0Kz9mDo6n7wyJo+sV9+vW1qxhO6SLQFsBfDvTdsC4A=;
 b=HDT1S+6LtCaARDww0JJjkw+DdezdgnZrAJ7eMsrquvatbB5zYk0YaF1YtpZtq/kuYP
 clvi0ue545SocFEZGkCYFqptRxhSBXmEjyDvj8GWsCo0cppcKX8RXx4gJIIIrQLvnHZK
 zUj8LkJxYVu13qKVfPQXywJRle9E9WjiuV6KLvzQ9PBN1NZgncSFNCv/xGCNXLedkAoQ
 arutaKjJmBxkXuF73K6Q55z38b2Y6adwxyfnBDpjCeiysg6VSIO6+kPsWVEOxuZblOvn
 zvDvSqSQXWAPdg7imt2C/xjIAAKxG0+ZkYHzycHtOnP9b9WowJ1W6FspPIZQ7Z9MGZn6
 w64A==
X-Gm-Message-State: AB4q+uEGwAlaFhcFJYcX3xVyp7YwPlT+4SKO5VhqdScLkG6942MaqSYE
 qhyiqiDfAzNCMwWxNVkgiODDzwL3gkux0s1cUrEtnDM5MFL+39iI4D6OaxXvDog/vSA=
X-Gm-Gg: AZFdTZeskPtcDt4b58Qkaz7STbO9stwaqRgKbMiex5o7O7o31c9QU54vyY2u7jOv76v
 AfU25NLL9+llBmc2tpErJv+spiN6lw8yyVBUVraaC95A8IcTtPfKqXd8Bep1JWMtlaVYagTVMPd
 W8HK3RuDIydR+F/hG9nvkWUMKge7HRPwjIq9VhoSamEhFj6zKYidyIBEfl9aMtViPf3JXPRM7QW
 SVzc/tLdkROyYy6k3RJ1lld5AmDjlcmi269elL1gcBswAJUv1Yf/TvIChj29ZrWslDSTk+7ehTq
 LoW4F/RiVRGEznAui97sxEC6sjyzOSj68rpK/pWA5jo6VIKkVBj8iWRrnTnNk1w5b6x/DztExde
 VQiNLtkTs+1Y3Ls6Sr03N7lyvLNPeLqMc0Oza9UVixQg9fWTUTShprUaV/4W+HSYJlHOQXR4cLi
 bYGJyWW65KwbusqOLRLnASDs/8rjDQ/eNMwDEKWth9L+TNHB91UOg7Ou9vO3KM3ECOb2VS47K4n
 78Ex38vnDLQKAv74T+IrwIzvYTJUkaEDZklnYOGM+2p7u1pz03bhhKNEv0uRUJnBY6nOD/gBohz
 Ysyeb5yRrULLqje3rrv0ips75UNrwn2B6GccPP0EfysL9bNsMgfSWScznlyVmU0QjnTX1kiiaQW
 Uaain0Exruba4xNLxVR2xV9MoQm5/Nyz5cKWrHgy0soZFBw==
X-Received: by 2002:a05:690c:39d:b0:8b1:8738:bd32 with SMTP id
 00721157ae682-8b7bedb27cdmr14142297b3.4.1797448287247; 
 Wed, 16 Dec 2026 11:11:27 -0800 (PST)
Received: from [10.200.24.109] ([12.55.13.134])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a8430aaasm28291767b3.9.2026.12.16.11.11.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 11:11:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] hw/riscv/k230: Adjust minimum and maximum RAM size
 limits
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
In-Reply-To: <20261213-k230-sysctl-boot-v1-4-403581f08b1f@gmail.com>
References: <20261213-k230-sysctl-boot-v1-0-403581f08b1f@gmail.com>
 <20261213-k230-sysctl-boot-v1-4-403581f08b1f@gmail.com>
Date: Wed, 16 Dec 2026 13:11:17 -0600
Message-Id: <179744827751.1512119.3068494066021862703.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1132.google.com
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

On Sun, 13 Dec 2026 02:11:35 +0800, Junze Cao <caojunze424@gmail.com> wrote:
> Align the K230 RAM size limits with the K230 TRM 128 MiB minimum,
> 2 GiB maximum and distinguish the minimum requirement between the two
> boot modes:
> 
> - Firmware boot: 128 MiB to 2 GiB.
> - Direct boot: 256 MiB to 2 GiB, because OpenSBI, the kernel, and the
>   DTB are loaded at fixed addresses 0x08000000..0x0a000000. Keeping
>   the minimum at 128 MiB would exceed the available RAM.

Do you really want to support 128MB boot? Are there systems that ship with
that much memory? Is anyone gonna use this machine with such a small number.

Seems simpler to me to just set the minimum to 256MB and remove a bunch of
code from here.

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

