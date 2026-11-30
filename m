Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE450606A32A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 03:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fj8pIbYd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXsN7-00029S-HG; Sun, 29 Nov 2026 22:48:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN3-00028s-3u
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:05 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXsN1-000846-IH
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 22:48:04 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so6400437a91.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 19:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796010482; x=1796615282; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mWFgiJNh7mDjuv6POq06ur58gQ0u/NycBEQ/Vww7L44=;
 b=Fj8pIbYdvl9TmH7+enKebpBbmo+YaPX9/4Xl41vuuIUEtX2CeKurZC1knn+xcHMqNL
 5tviYKDt782+ytCHvW/UwMZxofyhv0VwcM7aLPFUtcAvjA0Am3DFiTnvDI2J7NKLKRKk
 aE1s0zLaOlj31moZpIRsgSA8ZDMZnWpkvZasUq8BVf4X3jl6zKjC9bybldWlJleVVCZ9
 ifgjbGaXauXE3p0Ys8DkI8su8HSoTl80tq634xb9iUAGZ4z65GrqLtN0yEmXH0Eqk6J+
 xzo946eIhALOOmjl5MsI7oLvZ39s9lPapRjytQE8nH8szyus4EtAhASM0YfCnKBNVtvF
 hiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796010482; x=1796615282;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=mWFgiJNh7mDjuv6POq06ur58gQ0u/NycBEQ/Vww7L44=;
 b=wIg59l3F9lv8XXrOIxi+NyAp7J8ChsR9wPBoHVR9zYZUtz7LJrLRlOzOnSrXlKmREj
 3B2aeXAIohEMblvTlWAsQRhy8RojT4Hidi73VHrvL1hYvvmlX1mLZ5UduytcEMSEcgHr
 VbrFTC4yBC3dkcYwOP9rZLIOsFaiQNNAErd6+7CKXFKVMSAwIZ9O+4/4Z6jBbJom3NHv
 zZwx/32aZ/uh88mEc7EntZqvgR37IJqZqKhoyXobz2ggH5NDEgCUs44hsz/3MqtCxnOA
 wpoLBzKY1qwGDV8XIZRHceqVNIrJVA/h3OinKB7Q2vgmImhr5nJNwd0Ap57g2KNlKFDU
 6IDg==
X-Gm-Message-State: APuU4Z8Nqjn/p7b/tMNZxQIu+9vuTV2ogDoAhN+i/SykcbMJ+aQdzsEG
 61S26bST/Dr+Byv3q359P13DP995ai1FPheDBvjku3FdQhroWBAMFRHV
X-Gm-Gg: AZFdTZcvFvceTOsv34ahkfBXZo1UNFN5OXgyzfr8EmuFr1mf7PqFGQ3iJnH5OU/XYjT
 6gt2YLp59YppRRLKrlwITE1/WzM4BE5XYe7XvP0I0+Ms3Sjbu6FTPMIjGIhuTb/tECJkcz9KDgd
 g9Yf3AJvgyWQxmd9ccA51Lrmo+quynGf1kn0Z8Qr2iWtZPsA8DfONwglpP7Nk05EUuws71Y5x6s
 1vVnvEU1S2pEumfUxkqRNBUwc9ZyJz4z/6/JoCNNVFPBdn0KX1qhlkaCsOvQirzQXiEnLkCsf12
 GgQwha7S3oVzwOvlJ4WPywlEk6NLlKui7M24uVOyUxadMhkq9BSZ3QRWoIoUPxOcqxlrlDeeUH4
 WA485HRaAaXjagDTKBmYAn5EolNkWkjxHQBj9gkVJEPMTisc+BqkczG5QAuBvhEuilKoPGASSNP
 zfEoJUM4jANIvxS/dFuVJJJ7qDj3mgAPD/PAt1BgixwrhZwGSO5W5nMjveXvtIietwnR0sn0UyH
 EmK/KQ0UcRYBLy+S6EAQT0/4jE22XEOUiBmCZCE9NuERknbfbg/BgbgRV9qozU27lxzNvOgry7x
 2Sis72IIxMDvBtHWyOaDFKSBqY1lnW1lrYfNTQY2j/v3a2WO6+kUEJlYZWjxm03+MJKs+xaYAK9
 +A9V6Njrr42mPyyyAR+Jg7BPmygk0Wp4=
X-Received: by 2002:a17:90a:da87:b0:3b0:9a2e:b494 with SMTP id
 98e67ed59e1d1-3b41c95b089mr29699824a91.54.1796010481804; 
 Sun, 29 Nov 2026 19:48:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b495035339sm37315894a91.0.2026.11.29.19.48.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 19:48:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/audio: Convert remaining audio devices to
 Resettable interface
Date: Mon, 30 Nov 2026 03:47:56 +0000
Message-Id: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBRG4a3IHRtIfGG7FekgiX/1StGSG4sg7
 t1oh9/gnJ0EgSH0zHYK+LHwMieYPCM/2nmA4j6ZCl00xpRa2bXnRQUIYrTuA1Xr9tHU0N5XjlL
 2DXjzdi+719+yugk+Xh86jhOOin4edAAAAA==
X-Change-ID: 20261130-audio-resettable-508965e0cc4b
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series converts the remaining audio device models in hw/audio/
from the deprecated device_class_set_legacy_reset() to the three-phase
ResettableClass interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/audio/via-ac97: Convert to Resettable interface
      hw/audio/pl041: Convert to Resettable interface
      hw/audio/intel-hda: Convert to Resettable interface
      hw/audio/hda-codec: Convert to Resettable interface
      hw/audio/es1370: Convert to Resettable interface
      hw/audio/cs4231: Convert to Resettable interface
      hw/audio/cs4231a: Convert to Resettable interface
      hw/audio/ac97: Convert to Resettable interface

 hw/audio/ac97.c      | 10 ++++++----
 hw/audio/cs4231.c    | 10 ++++++----
 hw/audio/cs4231a.c   |  8 +++++---
 hw/audio/es1370.c    |  8 +++++---
 hw/audio/hda-codec.c |  8 +++++---
 hw/audio/intel-hda.c |  8 +++++---
 hw/audio/pl041.c     |  8 +++++---
 hw/audio/via-ac97.c  |  8 +++++---
 8 files changed, 42 insertions(+), 26 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-audio-resettable-508965e0cc4b

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


