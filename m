Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4979606A32F
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 00:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ql1NHn8V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf4oC-0004SE-PG; Sat, 19 Dec 2026 19:29:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf4oA-0004Ry-Ew
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 19:29:50 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xf4o8-0002D2-Fg
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 19:29:50 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38a4e434818so1636070eec.0
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 16:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797726586; x=1798331386; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yNQDB43uoxtzu96ABv+0AuvgDjD1DTSVIXUfOEfZvwA=;
 b=ql1NHn8VDzj3id4wyJwnLhGwUu52JO5AE6X3cxREfZuGUj6U/nYgUbCD0c3aXOLthg
 FuClrJewq2Yy2Y1MYLq67Hv4Nb/vFt8NQArnCZ2AfMw7FVUxuNsB0OG/rrlkvs2VzNka
 0Wxh7ja5Y0WkU0OcmuKVnhSH3OZAfnKUPFIajB3yfqID6QCJoV6G0r68hbcjonWCIW7P
 OXJtR2W8Nzkj1JLj8LAZlE2xXnbrgbaa+j2TOCDQJ/7+kq9+AhYL9aAzwzN2t44qNXur
 mMl6P7Dhmg0UbzB7hn45GoLY/jx+T5jt3W8Pj16s8PWp4qC441DBbiOaQCSmPa6CGuCP
 T5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797726586; x=1798331386;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yNQDB43uoxtzu96ABv+0AuvgDjD1DTSVIXUfOEfZvwA=;
 b=Z50QowAxmsnJZc1mutFQ01Pjv+tTM91PRq5VWwzNVMxgIrcDXxmj7GmZaRjkgEQWiN
 OivdPcmxnKJDpxD4flGYWxBuvj8ca7+eGBs1JEvoYIDDiJ4coQfiQ+a7pHH6D0c8esaQ
 ldZE+wdRK9oV1y6DnS1ZDbRxIKTzKAbz9xp8Kdb5xPWe6GyyGWNhl7f3OTnJfrpJRNWo
 OH1yo0P+t5J1OBN4AXUbRzMlVDQxU1gcnFvR/pdpIo9kJnS3JuQpCuYVPuiQ+PQE0Jy6
 doCxQrGDiJqIlqiGpCHYMaiKNU9CF3pygt5Sc2/1x0AOTzcEhQQxfWga6BJL4hDNZXvX
 r+OA==
X-Forwarded-Encrypted: i=1;
 AL+hErGhmorka8I3m4mXJn9J6elGDocDZJCN6Kxpb9p7SO/e38NNWh9Aoi0sk+wF+azjcU+P7fS7gq4Dy/db@nongnu.org
X-Gm-Message-State: AB4q+uGaAZyl7CNn6K8NM6s9e11cYZ587dVK3Nat9+fi8zSgAOLI6FKY
 1h+CoSSnfCtEsHCVkCqgER6W0xC2q6GeFleHhFSuEgMr80LjEbKvDFzfPUtRyUwHiyA=
X-Gm-Gg: AZFdTZe3k43Mx+EpW4RmhRFAX6CK6vl1ttk1pbalzUQ7ZFjZvojB/E7tgP8y6QmYXuu
 PhhbK8FXASNRe2cEVIW+1WFGkPtxeh6G+KeEYaiTgyinTaK57+cmlsGoJGoCzV2IfXsrxm7EgJ9
 TxrDuLHynt7zKwRb1Uuk4gSfpTXysSjKBiTocaVDE+zmnkEWbm5rRGzf2KFoKHZQk8JvdzBDjQo
 Vc4pXumsj12Ww4NtwIA2kmGiZ6dbzxptlj8giT1hLuV4IwJdjGKMm0QiuZE1r2tyzvUNCO2TYnn
 bvOf/K4vGCRW2RFybvy0Ynpe5RjiaJ543QgifAcZummW/hsnEztFaIePD4TXI8hIDFBtTqQyjjQ
 qBI967BGxVtVicJLZyDaZ/EHthV6QAP5a2oMmwDKRptJYMhnFmc2i89GEBepLgwvcv7x23+2vgo
 u11xYKxqU0XZP8mSgU9NDYBDkkT+F0jqdZsErc6Mkxe6DD3xx6bhp9JjwwWr69/4t4xjMFNn/fw
 oGiPFyNMiHL2hHCJ2tCjdy3IKE1Uvsjj8gDXPwr5uPxZbL3Ade+UF9Iffrn3I0LJd0K0PFPltG9
 QnSBFcgO/qVbqfo9sGCiwpg3FJMop/K5iu9xeW2VQ3HtvZ8s7Lsfn+A+CQ4wLxCwQyx4pg==
X-Received: by 2002:a05:693c:8810:20b0:386:a75c:4a78 with SMTP id
 5a478bee46e88-38a9229c51amr4406243eec.15.1797726586199; 
 Sat, 19 Dec 2026 16:29:46 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a338004sm12667519eec.15.2026.12.19.16.29.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 16:29:45 -0800 (PST)
Message-ID: <10f90227-4839-49ca-ada8-df3208863698@linaro.org>
Date: Sun, 20 Dec 2026 11:29:39 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v2 0/7] Hppa 715 updates
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, Mr Lalley <mr_lalley@yahoo.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Helge Deller <deller@gmx.de>,
 BALATON Zoltan <balaton@eik.bme.hu>, Keith Monahan <keith@techtravels.org>
References: <20261218140815.17593-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261218140815.17593-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/19/26 01:08, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> The following changes since commit 88504569ca0b866453260fbc01f7990bbbf40b47:
> 
>    Update version for v11.2.0 release (2026-12-16 19:23:46 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/hppa-715-updates-pull-request
> 
> for you to fetch changes up to 61a6e9bc1f93f17ea73ff71be1506da00d0116aa:
> 
>    hw/misc: Harmony sound registers now handled by harmony driver (2026-12-18 14:57:17 +0100)
> 
> ----------------------------------------------------------------
> HP-PARISC machine updates
> 
> Improve the emulation of the 716/64 machine, by:
> - added Harmony sound emulation to LASI controller on 715 and B160L machines
> - let hard disc show up as SEAGATE ST12400N to ease HP-UX 9.05 installation
> - CPU will show up with 64 MHz instead of 250 MHz clock
> 
> Thanks to Keith Monahan who contributed the Harmony sound card emulation and
> idea for the Seagate hard disc, and to Craig Lalley who provided the patches
> and ideas around the CPU clock improvements.
> 
> v2:
> - fixed small build problem in trace function in patch #4 (harmony driver)
> - fixed AI tag as suggested by BALATON Zoltan
> - added harmony files to MAINTAINERS file

There's an s390x regression that was hidden while the ci machine was 
offline:

https://gitlab.com/qemu-project/qemu/-/jobs/19145943715#L2857

It is, amusingly, not an endian bug like you'd first guess:

> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for 0
> couldn't open play stream: No such file or directory
> qemu-system-hppa: sndio: failed to open device
> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for 0
> couldn't open play stream: No such file or directory
> qemu-system-hppa: sndio: failed to open device
> qemu-system-hppa: audio: Could not create a backend for voice 'harmony.out'
> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for 0
> couldn't open rec stream: No such file or directory
> qemu-system-hppa: sndio: failed to open device
> ALSA lib confmisc.c:165:(snd_config_get_card) Cannot get card index for 0
> couldn't open rec stream: No such file or directory
> qemu-system-hppa: sndio: failed to open device
> qemu-system-hppa: audio: Could not create a backend for voice 'harmony.in'
> qemu-system-hppa: harmony: initializing audio output failed

We need to be more graceful about falling back to not instantiating the 
sound device or connecting the device to a /dev/null sound backend.


r~

