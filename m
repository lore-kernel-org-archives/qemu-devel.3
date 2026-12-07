Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538EE606A33E
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iW7b/yO0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaXTl-0003EN-M7; Mon, 07 Dec 2026 07:06:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sergeev0xef@gmail.com>)
 id 1xaXTg-00037B-RX
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:05:57 -0500
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <sergeev0xef@gmail.com>)
 id 1xaXTa-00033B-OK
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:05:54 -0500
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-3b035644debso272881fa.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796645149; x=1797249949; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SOQR0R2yzy6UUADKY3c1gOTMiPh7gIOgk17QFBRw664=;
 b=iW7b/yO0JXR4UFIo2TJsM0pWBVmlw7LVxz6iM9ijhBBrLkGN3Cp7U9iCq4drD+Q2Z2
 JAXhl0K0wTtzKq6NUsXCkL6NwgBU7H6lPl9c2hwKJRQtZVwQPgGkMB7A9ZAtdvBO7Zj4
 EgEZgCOP6n14z9zvnMI0BQYogZmcq54cumSrtEOyFfT4xpWanaP6M1ArtcmqacUidAET
 NjtArycdHEz232NVCit86TaY/kFuv5nxSezq3zbVeTHNV+eghQB11X3nF1OMvUPM87X1
 7slFYQvdYLuenn4juZIlHVHAts7AMxFSsW7IjfCp/yHQKj7g+iTUuWPlhZLcSInqW36b
 STpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796645149; x=1797249949;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SOQR0R2yzy6UUADKY3c1gOTMiPh7gIOgk17QFBRw664=;
 b=w/q0tRzAqBYgDqvsP2wtsfO7jq1KUfZvREtS6KQjNUvs0q/2hn8ggnsyqJMqUh9UHX
 N9g2zZaNbPyyvxedhyXk2SbQp/5d5nGOG1hhNFrlO41tPsBwfDUoixhckw/Q1uAOD96F
 VpY0qkNQVBOxX4QfG7IiTMtU5WoXRE2W9N2/1vHhfeVufbNqFHwz4E3Z8/xz/ozcW0q9
 L9X7Vw3M9Cch3ZADHCwjh4h0KLpEMmbSehzJuzLVpv07Nk0g/MbnxTaoKS8c6GXChavT
 0x5iN20rH901SnLjMytSm23kGlzLKjMjdv8exgJct+IOgkQrDxCfnBx/ZkJSOH9lx39g
 /Hmg==
X-Forwarded-Encrypted: i=1;
 AL+hErFFiaD6odYg67vt3fOcJ6Sbk2pc8Vv8+W+H2HbRpJxbSe4gtKVhrOAKpTfTo1m+AZkfUFugBM0VfCoO@nongnu.org
X-Gm-Message-State: AB4q+uGjf3PhCT+l9hIEZflNqu+86seak+gXUdKzdtf5MTRoZ13P1x/I
 WoRz3MBhrEJWeKbEOvFiPdUOaq2WpYMwAg02Qo+ck3DnAIR+W+WeWhNq
X-Gm-Gg: AZFdTZeGgIZMxi0g1yxn1k1bTtkH6ZueLzhMV0mfhoHfu25aPZyuM7h9bSsMEtFV4Pk
 SFwRjbqIUSMWlF0D/P5RivnO+iE9llzU5V+vHU2EHTnJa/JaAbd25eR/GNAQDA6zN6+ZZBGMTzj
 yDMdg53gDqIfkiGzBJGwVK/ty+2UEMhYAGIPaQsZ98O7zpHtRaNj264On2+XxfXqZSGzvMZK2Ux
 KTdihNh+i6isycPGZ0n1460+Ougx7hyFkO23Z4QpkPLr7EvACPa8nPlgNYRExKwK7YdrQ7hUGRu
 goVU9AahenA/fe+pNQF/JqxhqJJp0pPbkLbVd1PSbOKVbyTxJiTiIKh+pJm/jkk9F/PHYEXlpin
 felAo9jUjjIcBCQkmO1dYRE6TYi9F0OMKmnsyqwSf8ZImOiqVJPagGJaJmfZFfB9tXbQDP1+Z1W
 V1QWVtU/U/oqx8za+7LuYmNfC28D4FoClwEpHkYEKeE17S3T1KcocRYaM3spTyk0OIw7LiPdXHr
 lZuwDj3Vab63rMj8zTlgQX7AJYJTKBF96AagKerXQNSnvHs/Y4EAjLXPE/qmhxQtst4QwsPB/D7
 mwLnak2/FQ//IoH6uq4R4mZpULiAgEpjuyEPoXlS7SDUTA==
X-Received: by 2002:a05:6512:224b:b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c3861871f0mr2348331e87.32.1796645148403; 
 Mon, 07 Dec 2026 04:05:48 -0800 (PST)
Received: from NB-8855 ([188.243.71.210]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c3a1e7cb76sm479605e87.27.2026.12.07.04.05.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 04:05:47 -0800 (PST)
From: Aleksandr Sergeev <sergeev0xef@gmail.com>
To: peter.maydell@linaro.org
Cc: pbonzini@redhat.com, qemu-devel@nongnu.org, richard.henderson@linaro.org,
 sergeev0xef@gmail.com
Subject: Re: [PATCH] accel/tcg/cpu-exec.c: Wake up gdb client after WFI
Date: Mon,  7 Dec 2026 15:05:46 +0300
Message-ID: <20261207120546.157534-1-sergeev0xef@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAFEAcA81tARxa-dJ7SAvb7uUsoDtFHtEM2vep2XFYt+yQST2Sw@mail.gmail.com>
References: <CAFEAcA81tARxa-dJ7SAvb7uUsoDtFHtEM2vep2XFYt+yQST2Sw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=sergeev0xef@gmail.com; helo=mail-lj1-x231.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 at 10:25, Peter Maydell <peter.maydell@linaro.org> wrote:
> Why is riscv "wfi" halting when we're doing a gdb singlestep, rather
> than saying "make this a no-op if singlestepping", like arm does ?

I believe there is confusion between ARMv8 Software Step (DisasContext::ss_active)
and gdbstub single-step (CPUState::singlestep_flags).

First one is a specified hardware feature, which in QEMU ARM makes WFI/WFIT behave like a nop
(target/arm/tcg/translate-a64.c:2180).

Second one is a part of gdbstub in QEMU and is agnostic to architecture.

The patch affects the second one.

