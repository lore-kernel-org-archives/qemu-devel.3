Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EFA606A33D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ecfaZuob
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZTCa-0002DN-RI; Fri, 04 Dec 2026 08:19:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCZ-0002CU-Ch
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:51 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZTCX-0004tO-FX
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 08:19:51 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so759608f8f.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796390388; x=1796995188; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=yNx/ebD8y6d6My7fUlHh0oX04hU2S8EgCZJByev6SwE=;
 b=ecfaZuobhrgt9cR4lAvQ3OTxO1sJ8YviO5+LltvgaunsDKH2HBpPOsWK6pw66cx1lz
 sSt51M15jUJSt2/1wIVg61CBPwC6PxE2il08u+fuNqWYhRgkgWuPpLuL3dwa2oQ04ozP
 j+PacEuQM6Cie5TE+mARp3/sM3ASDXYSvnWmZQVEi8e4bWQ+BOji0kfbVtDy53Wg9vem
 j5CYA8HpnIxLUlqcFmALroPQQ/z15pgYNg5haqIUPg/Q6gk3ylKMN3fl5GKORKd3bXtx
 O0fLw9Hto9NDnxY9izvorInDT0Tu7Tj0cu+58J7evRvu2dx4lguRAUnBfJqlBPQqMXLg
 /bUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796390388; x=1796995188;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yNx/ebD8y6d6My7fUlHh0oX04hU2S8EgCZJByev6SwE=;
 b=c9UukL+dpW3Vs7Ni/fIVy1PTjvJh9q9X1oRWgrko17clDvHDnqQWPyh3izgceLGjOv
 /Ykzx4U6bPiLd5o4Whl5QQtphqxJxgpo7Bcdc6JRClu5GO/lWNbRdY0Chq+NLT5z1PFD
 sJvfVzgpCkvWua3wlIB/MpeHLgs0xBxembCPk5ZuGJKD7mqsmG3mqNsZGE039e5nP/ja
 ulUVm3T5FJgHAZuWzuc1VypRnXLwGhFTh+ZtEoTMJeTiPCr44NvzJZkStQ/K8d1DJVqf
 zUHBzswsDuh7ZcCoM0F2fIaYW6yh4en1ojDn560IA0Xh27rcJIyUWNan4+VTcJYyyPeu
 6WTQ==
X-Gm-Message-State: APuU4Z/9ihDXhQ9ClYHLxMj8N2Ld6gLP7MCwlLdQNKdAWm4Uv6XtPT3M
 Yc9V4FO0JDLfglMxYU6e4pB/GcFzOP8fiHbRY/mI+MKF7Wr0WHH0q8msKrENfgYUQvx4tabYkIA
 x/6Oo
X-Gm-Gg: AZFdTZeMPJDiruV+EPUKHeSKHBWGahDvNg0sP60qqAFKcUYZ28Oq3mtP9/kusr60eIo
 FKMGLrjdRHA2MwWOp/5+JkqP/g2eK5cxeDik1nzuvyOnds+pig47b0t5Z16NpK7pB75XrE87pKg
 Poa7M+94TfrK7YIuC4bGj0wNKc7HyCXNU8zhk7eJ95X1EZhT1CdViSzJ9kqqfKMdLMoWkKK7zyq
 2ysvOFzB+/wzichtOeyYa6DFiCO9/l0SVyY4zQKP4Xjuu8bak267qsVV9yyQz2eFIuG6hkrDQ1N
 WgfwwAcJQJk8N79ePa/XHyaqsBM/XazDxZP9NxAOArCwX9QeBeP/Af1aHHKJtb3/bgbO93f02rH
 5bGVNhZH0c0V8MUpxoho6aKmwFBhDHGrhEru3HST+bXCNXesWrq2iPfkkza3fN7vWX8uET5Hswa
 a5ifXBbwCsgtofN9SizjvnuLddfaOEkuAHL31iba54/S+UyTL2weobuR/kLmhzi80Gwd3jHLDWi
 ysi8cbvErmLYDsCJ358nZN2rp3wYbPCDLzW0evvF3rtbsuvg/DtyyG4x/cNy+r2x7ap24mtHSo2
 +4fBPX/qupKdWsKehF6ZCtm5olNp8F88tgBjTV3ts10yzvdaYm1XYwS/B/RN8FKsTY1jhGjrJh7
 o2NnvWkHHxil6hRVyEk1ZVTTViIY/WBpqXKHP80s/TUoCSOSbecQ+Q8E=
X-Received: by 2002:a05:6000:18a5:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4d1ec16d4b7mr4068079f8f.48.1796390387686; 
 Fri, 04 Dec 2026 05:19:47 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5342097f8f.36.2026.12.04.05.19.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:19:47 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Cc: Jason Wang <jasowangio@gmail.com>, Stefan Hajnoczi <stefanha@redhat.com>,
 Fam Zheng <fam@euphon.net>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Samuel Thibault <samuel.thibault@ens-lyon.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>,
 qemu-rust@nongnu.org
Subject: [PATCH 0/6] util/qemu-timer: Support reentrancy guard and use in
 pcnet, hcd-xhci
Date: Fri,  4 Dec 2026 13:19:40 +0000
Message-ID: <20261204131946.2175006-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It's common for devices that use QEMU timers to do things in their
timer callbacks that may either directly be a DMA operation, or to
call out to other device models (e.g.  by setting an interrupt) that
might indirectly trigger a DMA operation.  If the guest can arrange
for that DMA operation to be to an address which is in the device's
own memory-mapped registers, the device code will be re-entered in a
way it doesn't expect.

Our mechanism for avoiding that is the MemReentrancyGuard.  We
automatically set that when calling into a device's memory operation
read and write functions, and if the device directly uses the QEMUBH
API they can ask for the BH callbacks to be guarded (via e.g.
aio_bh_new_guarded() or qemu_bh_new_guarded()), but for a timer
callback the device has to manually enable its guard.  We did that
for the USB XHCI device in commit f91b0544fe1f ("hw/usb/hcd-xhci: Set
reentrancy guard in timer functions").

To make it less awkward for devices to enable a reentrancy guard for
their timer callbacks, add support for the guard to the QEMU timer
API, in the same way that we did for the BH API in commit 9c86c97f12
("async: Add an optional reentrancy guard to the BH API").

This patchset updates the timer API, reworks the hcd-xhci fix to use
it instead of manually enabling the guard, and uses the new API to fix
a bug in the pcnet device. (This isn't a security issue as that device
is outside the security umbrella.)

There are a lot of timer_new* and timer_init* variants; I have only
added versions that let you set the guard for the specific case that I
needed for this device, rather than adding a lot of new wrapper
functions with no callers. We can add others as we need them.

NB: the change to the Rust code is a one-liner to pass an extra
NULL argument, but it is essentially untested by me.

Side question that I thought of while doing this: should the code that
enables a reentrancy guard take a QOM reference on the device while it
holds the guard? This timer code, like the AIO code, imposes an
implicit requirement that the AIO BH or timer callback doesn't
actually free the device (since it holds a pointer to the
MemReentrancyGuard across the callback call).  That seems reasonable,
but maybe holding a ref would be more bulletproof?

thanks
-- PMM

Peter Maydell (6):
  util/qemu-timer: Make timerlist_run_timers() file local
  util/qemu-timer: Add optional reentrancy guard to the timer API
  util/qemu-timer: Add MemRentrancyGuard to timer_{init,new}_full()
  util/qemu_timer: Add timer_new_ns_guarded()
  hw/usb/hcd-xhci: Use timer reentrancy-guard API
  hw/net/pcnet: Use timer_new_ns_guarded()

 include/qemu/aio.h             |  8 ++---
 include/qemu/timer.h           | 56 +++++++++++++++++++++++++---------
 hw/net/pcnet.c                 |  4 ++-
 hw/usb/hcd-xhci.c              | 20 ++++--------
 net/slirp.c                    |  4 +--
 tests/unit/ptimer-test-stubs.c |  4 ++-
 ui/input.c                     |  3 +-
 util/qemu-timer.c              | 44 +++++++++++++++++++++++---
 rust/util/src/timer.rs         |  1 +
 util/trace-events              |  3 ++
 10 files changed, 105 insertions(+), 42 deletions(-)

-- 
2.43.0


