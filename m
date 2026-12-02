Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272D6606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sieberarens.com header.i=@sieberarens.com header.a=rsa-sha256 header.s=google header.b=Be7PPciG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYjgy-0000Eu-J9; Wed, 02 Dec 2026 07:44:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <andre@meyerpflug.com.br>)
 id 1xYbvL-0001NA-JB
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:26:31 -0500
Received: from mail-vs1-xe33.google.com ([2607:f8b0:4864:20::e33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <andre@meyerpflug.com.br>)
 id 1xYbvK-0002ur-2q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 23:26:31 -0500
Received: by mail-vs1-xe33.google.com with SMTP id
 ada2fe7eead31-7cc1cf48a39so4908027137.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 20:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sieberarens.com; s=google; t=1796185588; x=1796790388; darn=nongnu.org;
 h=content-transfer-encoding:content-type:from:content-language
 :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UDdfFfpX9IMKZREY1llL41f3d2GgFjxAGQ1uELO5jpc=;
 b=Be7PPciGk36+HB3nhEUB1CyHxPWOcSjBvy6LpOlAXY4f2QSQiup3VvR3a+YYlqOnaF
 s18Le2vpKWj220njBmQq2wZi0JEYUgk06pyErccysSsWZUGiSdB9sdRqDbtxaiDK1FVW
 Yb00CWxocfHcIZLx/OkqRqixFt5E9gfDgq4soDcDiZFEdyOYlJH2sYDhxt2BjUB5kb+S
 rO3Hs2zYPxbgPegizQ//f+ZDXtgFhc77g4GTkVBH0z7qrESRSIVgL0v7ARQ+sch8AVi6
 po3uA/17onm1W8vNkM1fzqeHvDA76Q7XURzXo/c50D/VAXjkIt94j58OlViSYrLRDn96
 QLSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796185588; x=1796790388;
 h=content-transfer-encoding:content-type:from:content-language
 :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UDdfFfpX9IMKZREY1llL41f3d2GgFjxAGQ1uELO5jpc=;
 b=bnPWJvZcYkHluu8FVueij1RH5L47Gnd/cHrh6TxmrgPTkhwyIOLgCEp6jwAy9c5k+x
 EFuiYiM0UfI9lpXxoLEueIpOGknw0dU8K8QcL1jz4gj7Zj94+fZogG43uOJpCVxkPEYj
 nD7jGXr2vOTDj6BkmWwRjXGzmwkhX31UlgSk/79yydWHg/vPX/8GGFFpVQEo/mtiJuyK
 9TKAuzJwiXrSrWieQsQGAy++wxPNpnU3NsdtTNa4hq6a4kLcgWi1RoIr2enP2Pz9SZXt
 SHu9ustleKA0g7Op0O3NfnMuOJIvN/beWcQKHJ+CTfQikcnw8U+9B1sHc3fAJHm0UZgm
 P3tQ==
X-Gm-Message-State: APuU4Z9i3K1TxpgH4wh+MCG4lHub8z4yKBPwKljGFmbusfUsZdA/5Ove
 SzH86legqQYQV0tVYWilJ+UCBmTt6ZRJmNiBcB7KG6qZpi5V/GFHPp1bYzD2AKCYjP/vJgXtqDJ
 egqrZuQ==
X-Gm-Gg: AZFdTZcOEZHw7Oz0vlE9Tlx2C/Xi3kfgnSUw6vvrZd88pG1hBSd/i25SWzVWqp8foyE
 jtbWzLJ3k83Y4UXy/OuupWqStbqMuxBr1/TrLItMyEU9RuB5P39xfNI67ChcExjN85wsBqjN1Mj
 ZIorgSE6iBpL/UApBYRE0ToSpLNh/9obJ20aovoeeSYf7+rR+XIfEZrOG/PV/dNGypKF6OAbJli
 mRovmUNCRkaWgD5MkaMP6atv4CShELRfiUtq8xpcWns4ygfqOijruFluLvpptOBT/ovWCue7wQr
 2q0maaaPPMQak9wpiwK/kvX2rOuBdG2+f2R7gJZM+/0I17xKYAN3mTmVL1CKmEGCQnCH6YmaOvM
 gxzfWdXeL4lXlFmo4Fz4ISRRQFhz7QCF7g8msLji8eVFZPXlK7PB6g56fW0hqFofk9bZvTNdyTt
 /gY/0V/m83DFBf1vAmkM7KLbYUVapXVYCCsQyKTKQ9WUi3cfPTyeLPLS6Ns8S6/1L43KPLSzs7Y
 yGxKlu4R8uUHlGHrEcqlzmQRF7Hvhn1dLhQYbMQvHv1RemXSJRWqapXU/DfMG5Xw+utnIdWZMgA
 OeqmiT7xU3izy1tIkEpp4GxBRLP8YTu8/3Wla5cP8Uj7qVJJRRpS8/0j15iMSfm1dN3JWCCOm9E
 /su74xIk1Ioo07APJcrt++l4lq8cc0IC+hfytq2Gvl4bZFm9qzg==
X-Received: by 2002:a05:6102:4411:b0:7c3:3890:6076 with SMTP id
 ada2fe7eead31-7d739696d1dmr27051792137.6.1796185587610; 
 Tue, 01 Dec 2026 20:26:27 -0800 (PST)
Received: from [192.168.0.100] (179097071152.provale.com.br. [179.97.71.152])
 by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7d8dc6cfc97sm20584445137.5.2026.12.01.20.26.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 20:26:27 -0800 (PST)
Message-ID: <a99c1996-0db2-4afa-8956-32d5c92bf001@sieberarens.com>
Date: Wed, 2 Dec 2026 01:26:22 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Ake Rehnman <ake.rehnman@gmail.com>
Subject: [PATCH 0/2] ui: display dma-bufs that EGL can only import as
 GL_TEXTURE_EXTERNAL_OES
Content-Language: pt-BR
From: Andre <andre@sieberarens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e33;
 envelope-from=andre@meyerpflug.com.br; helo=mail-vs1-xe33.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, HEADER_FROM_DIFFERENT_DOMAINS=0.249,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 02 Dec 2026 07:44:07 -0500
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the NVIDIA proprietary driver, EGL reports LINEAR dma-bufs as
"external only" in eglQueryDmaBufModifiersEXT(), so they can be bound to
GL_TEXTURE_EXTERNAL_OES but not to GL_TEXTURE_2D.  A virtio-gpu guest
scanout (for example Venus with blob resources) is exactly such a buffer.
QEMU binds it to GL_TEXTURE_2D, and the GL display backends show a black
screen.

Patch 1 adds a small shader program that samples a samplerExternalOES.
Patch 2 uses it: external-only dma-bufs are bound to an external texture
and copied into the GL_TEXTURE_2D texture the display code already uses.
The copy is refreshed whenever that texture is read.  Nothing changes for
EGL implementations that do not report the format as external only.

Tested on an NVIDIA L4 (580.178.04) with a Windows/Venus guest, with gtk
(GtkGLArea on Wayland) and egl-headless, on a QEMU 11.1 backport, and
build-tested on master at 615ece3c.  This posting is rebased onto
current master (3c06121) without conflicts.

Andre Sieber Arens (2):
  ui/shader: add a program to copy GL_TEXTURE_EXTERNAL_OES textures
  ui/egl-helpers: import external-only dma-bufs through
    GL_TEXTURE_EXTERNAL_OES

 include/ui/egl-helpers.h        |   1 +
 include/ui/shader.h             |   1 +
 ui/egl-helpers.c                | 321 +++++++++++++++++++++++++++++++-
 ui/gtk-gl-area.c                |   1 +
 ui/shader.c                     |  24 +++
 ui/shader/meson.build           |   2 +
 ui/shader/texture-blit-oes.frag |  11 ++
 ui/shader/texture-blit-oes.vert |  11 ++
 ui/trace-events                 |   1 +
 9 files changed, 370 insertions(+), 3 deletions(-)
 create mode 100644 ui/shader/texture-blit-oes.frag
 create mode 100644 ui/shader/texture-blit-oes.vert

-- 
2.56.0.windows.1


