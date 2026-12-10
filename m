Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB523606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 12:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B7EXuQjw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdXz-0000c0-6o; Thu, 10 Dec 2026 07:47:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX3-0000Tt-SJ
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:46:02 -0500
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdWz-0008Ch-On
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 07:45:56 -0500
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6b88d143160so2204349a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 04:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906749; x=1797511549; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gSgZJtzNE/lruqhK1dFvUWaAa/1XOr7ap647dLmFgFs=;
 b=B7EXuQjw6Q6tMPa+GkR71iINrd5zzUFEgDEUA+B/6aFAhuJUZI2dBUt1Y+5VT6JJpP
 uP7uoSM1ZwWNaM6LbXpv6qw4ob679n0Mu5hw3ISnkP3LfdE0khluIkJQBE2Rskr2TobN
 UPtIoAjPfVympLWo6tEfmmg31aHwev908euztbYTADeFDgaHOmioUVGwy6j6pp7wsi2z
 6pD1eSm4em9vhcNS6FteWH2/oaLqBNOrmIoNwYBPUycpqH/8lw1USsBhInMF+G6R48If
 aM4OvWHYuEfPRtezuEWzKvTHQXLObnF3fYF+dG3N7olUBAbZuX4/y+u/D4xMEDZFUZYs
 4/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906749; x=1797511549;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gSgZJtzNE/lruqhK1dFvUWaAa/1XOr7ap647dLmFgFs=;
 b=d2HTsJE1ey5UnlZzjvjTqWCgjnGiCc45kVVuhJglGgr+XYrUzJeU4WeM0glYyBHd9q
 lmDVIR9/5orQ+70vGUTvwI/cSN4iuY0brSj418I4HGa9JD/umUjdALDukoBV5L5axzSr
 Hz3pu2wRIuwPOopHtwZ5ECvE8TkI9QSrhRHTeAcazYxWBNjzU+4AX/eH6IOR+27k8ByV
 U/8lplxlZEY/oqfJ8Y9XATqMV2IR6kOs5MzR8577J5H0yKJG26Dy5cVT+g9jqAoBFfTX
 BC64zVum0sW2eAJiTzgEyOrAbUM7XAZwh4Ys4HpPV1A+pI5ElZjFf2Vgiill7HNBG/Ex
 E8fQ==
X-Gm-Message-State: AB4q+uHtgPAZ8ZXSdi1lVjeYK1ORaQmLEMO8I7QIltlRheLDn6BzcG5Q
 SM7ZQfzVL7DNpVscFt52bQIFd85NZm6wik6bXEowoaQOg9Lvxc+y9Nebx3OM8T1FFcRLhtOUWDJ
 ZJdHxEI0=
X-Gm-Gg: AZFdTZeEBtea3S3vT9DErgNjgqB2ptrEi0olZINuHcqgJ6VGrlNXV2PlIpRUq9OPUUl
 1zLROCUlWDklmpvbLpfgTCG4dCG3/t64e0o/EthFdh9F2OStRrE3SRYQrEU4SzaOi2AREv3JtDB
 8q1VKsS4pJLhJO7Yi2E2VsO/PpTLgcydBp3BeFSC9URWoxVvmQOvZ6IERJ5sfsqlavAvUwf72aH
 T4UdLJBTe4IDLG9xIg/fvvXk0WTmn6m5qPq+WmAj/JGKMUJY4fiNt3GSHKguFyzwqaTlwh8xHcT
 0EVTQzh9SGrol9EwES4sjPBfTSbrWHPvr1IrIC6n3zoqOtV42bVpq/ZipaoqhFBp/daVYt+Wpep
 msv06oYp3XsNG1rszaDTMjCxslw6GpHHOxQORh3t0EY5AkLrDlAwr+xwXcQq/PlA9SnGEPCyxY2
 X16kFDHMJQr+69ILlqoOGyD+TpCHrsYYU3hgviZr1h61QkcIuDCKQqLZMfLlwZgUO5HcNCY4e8V
 XjNiHjOPdemZMpUL1pgi2+N5hFv2TsHqzZA/mvTOScbKaogPF4SnbElwhwMiSmqZf2gfjDO8KDZ
 rY/o/DTnyDICi0++e4qL82zqNVf44IEUn8cZbS6Rz+KRR/AWQW/pOVt+xJE+pC5NshUPTD8NeWa
 lnW8KJsKmKFH2d4X54cV63mrgdAFJ8CM9BxNd8fR+tHfU
X-Received: by 2002:a05:6402:440d:b0:6b8:6d0e:42d1 with SMTP id
 4fb4d7f45d1cf-6be6602891dmr3542380a12.42.1796906748700; 
 Thu, 10 Dec 2026 04:45:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:48 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 00/10] Armv8.1-M PACBTI support
Date: Thu, 10 Dec 2026 13:45:35 +0100
Message-ID: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x530.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261030194318.319310-1-richard.henderson@linaro.org>

Add Armv8.1-M PAC and BTI support.

PAC uses the QARMA3 cipher and pauth_helper is also
now used on Cortex-M.

BTI is also supported, although I'm not quite sure if I have full
coverage/am handling B properly across transitions...

This was tested with NuttX on its AN547 target, with that
last do-not-merge patch combined with a NuttX Cortex-M85 configuration.

And on the gdbstub integration: Should the gdbstub get the priv view
instead of the visible one of CONTROL?

Mohamed Mediouni (8):
  target-arm: tcg: add PAC key MSR handling
  target/arm: aarch32: add BTI tracking for tbflags
  target/arm: aarch32: make arm_v7m_mrs_control aware of priv level
  target/arm: aarch32: add tbflags_invalid
  target/arm: m_helper: CONTROL and EPSR for BTI
  target/arm: translate: BTI implementation
  target/arm: cpu-v7m: expose PACBTI on Cortex-M85
  [do not merge]: hack for testing

Torbjörn SVENSSON (2):
  target/arm/tcg: add PAC related instructions
  target/arm: implement v8.1-m PAC support

 hw/arm/armsse.c               |   2 +-
 hw/arm/mps2-tz.c              |   4 +-
 target/arm/cpu-features.h     |   6 +
 target/arm/cpu.h              |  19 ++-
 target/arm/gdbstub.c          |   3 +-
 target/arm/internals.h        |   6 +-
 target/arm/tcg/cpu-v7m.c      |   9 +-
 target/arm/tcg/helper-defs.h  |   2 +
 target/arm/tcg/hflags.c       |   4 +
 target/arm/tcg/m_helper.c     | 144 +++++++++++++++++++-
 target/arm/tcg/meson.build    |   2 +-
 target/arm/tcg/pauth_helper.c |  27 +++-
 target/arm/tcg/t32.decode     |  21 ++-
 target/arm/tcg/translate.c    | 245 +++++++++++++++++++++++++++++++++-
 14 files changed, 469 insertions(+), 25 deletions(-)

-- 
2.54.0 (Apple Git-157)


