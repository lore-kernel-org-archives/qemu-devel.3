Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDCB606A338
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhrQHbSz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbJUf-0004YK-R4; Wed, 09 Dec 2026 10:22:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xbJUP-0004Vn-Qt
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:21:56 -0500
Received: from mail-pj2-x08.google.com ([2607:f8b0:4864:39::8])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xbJUO-0002KQ-0d
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 10:21:53 -0500
Received: by mail-pj2-x08.google.com with SMTP id
 98e67ed59e1d1-3b83df6aef6so437585a91.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 07:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796829710; x=1797434510; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4Y/5hk9NES9xCcsbkHen3g9oKba85TVtg4F1C9gWMww=;
 b=ZhrQHbSzIznYdTBWVx6RF5T2EbGV1oCPFlWMifLdBb6HRKaqJVL5Mj3DPLPibHcPWQ
 IhzyfltNLCZQYlEgkEPZmMnJdKlNr5l8YIe53OpRhrHSWvpMn1SZtcmdjVF0BlzLaSKw
 h0JtUIyM79K2ob8LKCC0BXiroEaqSJcmzvNZ2yadpOtoVanJW+rKN02/HTG6TPbK+awu
 6oL3sOMopoeAxoiA6n5NlWkTr9pjifnWQ+D4qxMJjGNhqqngnE8Q4MQDh2SVHB7iuIa4
 2fN8vd3Qt2JXFFy4/YRbyxYBM/kkOY5r6rdXtoTXOjZcJeCaH9doP34lJraoCyrPbkQW
 GJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796829710; x=1797434510;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4Y/5hk9NES9xCcsbkHen3g9oKba85TVtg4F1C9gWMww=;
 b=KJCMV+4R+TV8qpsw5fb3Bo02Js8Stt5GS7KeYDaBGonAuU3NNM+Dqa5YgdvHENsZW7
 31LuVYMZ8CpZAtfkmOkVvELTE4d7VKsUxh7OR3P6lgPRscalBBxWeFa/QhGql/iaxiam
 YZIPSP4VLkpJP9Wg4ym6iKWg2mgno1zf4AEf2N+6hXE4pYPJdyj1iq+30T08W0m5bqm2
 /xidf5gxy1LurTL1R487Q+bYSmPwzS/uyq/ELO813YyGmNjzNshPwf7XbwneHI5e4qNH
 m5AzN2WwYVLzqVorqFS+Boq1K1c+vYeojohZj+1LtYeP6wnQipLDYToduClor78LA+Fe
 abpA==
X-Gm-Message-State: AB4q+uEExJP8EatY+rSX3EAAUs331Em3hEH2fn5571fhIrb0Ji5ceeZo
 cankdBlT9Q+uDvOLEeIa+14TfPXFA5091mSnLuz1wq3/XnP5MJd6svjUYft0ksc3ephzUQ==
X-Gm-Gg: AZFdTZeXrF1Iis5uZ1kHrN/v7+C5S9VKO/3qH7gqPPUWzUBI1i1+RfKrNkzWOA4ggDj
 US6Z/QvB7kEEkoKFROCBq0lEbMmyFY3V16tWr7DDHedel/vl+GejAVfnJE4GcfaSTcBBVTOCsJN
 3utbwaj+Wsd5/Xv3xdtt33njopTpdNrQ/ydlbSwNmBlTln9ZpbhvMTiDgOg/uhU1D5Q+6HXq+1z
 pM/iiWVGfI0tQtxPrGtCBeysJnELLx2pxGGmPBmoZCEwnfSRpT7JrG4AbuGd4IV445C3IiY3PTB
 lT8Ke6mPN6AIXhJi82dKHFbXO9vhsd+xKounuri/fylBNw2u4iP6oSeZUHAQqqB3UY0JBpUs94j
 RVIGatr2y3Inraz0xwOLZGCGTlGHRO00B7fs0lZb4OJHz2IlNxLGm543nE4jPAXdv1nxtGI22q+
 PILoefexJkaTb3YeXIwdurxK816M9hfD/eh7sUCfdomr2j/YDEttIeVaHQCkV3X4W816g2Y23Ft
 TEsmvoNjXa5AIyERcto89BpVwp/iBzR7cFQ49XjQ6ShqGESqeyQXlj7akQIrSqWbhaBg0gXl00Z
 31Ygrt72pqYqQMXbGNTUbAlQlg5+NFjyzbBnPDVacRypRwN9i5/5iOQ=
X-Received: by 2002:a17:90b:5626:b0:3ac:4e18:2390 with SMTP id
 98e67ed59e1d1-3b86f1022a2mr3612639a91.7.1796829710073; 
 Wed, 09 Dec 2026 07:21:50 -0800 (PST)
Received: from xitoulaoxi-desktop.localdomain ([210.41.103.66])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-3b884cbb83dsm2568793a91.13.2026.12.09.07.21.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:21:49 -0800 (PST)
From: Youyi Xiong <youyixbear@gmail.com>
To: qemu-devel@nongnu.org
Cc: marcandre.lureau@redhat.com,
	Youyi Xiong <youyixbear@gmail.com>
Subject: [PATCH v2 0/2] ui/egl-helpers: fix framebuffer readback and support
 OpenGL ES
Date: Wed,  9 Dec 2026 23:21:33 +0800
Message-ID: <20261209152135.1958-1-youyixbear@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:39::8;
 envelope-from=youyixbear@gmail.com; helo=mail-pj2-x08.google.com
X-Spam_score_int: -3
X-Spam_score: -0.4
X-Spam_bar: /
X-Spam_report: (-0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.749, HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, thank you for reviewing

The v2 series fixes desktop GL framebuffer readback bugs in
ui/egl-helpers.c and adds OpenGL ES readback support, hit while running
"-display egl-headless,gl=es" on ARM64 with a Phytium FTG340 GPU.

Patch 1 fixes stride handling, sub-rect y-offset, and endianness in the
desktop GL path. Patch 2 fixes FBO/texture setup and adds the GLES
readback path plus a unit test. Tested under Mesa GLES 2.0, GLES 3.2,
and GL 4.5 Core; gl=es and gl=core screendumps also match on an AArch64
virtio-gpu-gl guest.

Changes since v1:
- Patch 1: nothing but reviewed-by marked
- Patch 2: rename egl_fb_rgba_to_pixman() to egl_fb_rgba_to_argb()
  and note in the header that it is for testing / GLES 2.0 compat
- Patch 2: save and restore GL_FRAMEBUFFER_BINDING in the GLES 2.0 path
- Patch 2: add GLES 3 test coverage, check actual GL versions, and
  verify a pre-bound FBO stays bound across readbacks

Youyi Xiong (2):
  ui/egl-helpers: fix desktop GL readback stride, offset, and endianness
  ui/egl-helpers: fix framebuffer readback on OpenGL ES

 MAINTAINERS                    |   1 +
 include/ui/egl-helpers.h       |   2 +
 tests/unit/meson.build         |  11 ++
 tests/unit/test-egl-readback.c | 216 +++++++++++++++++++++++++++++++++
 ui/egl-helpers.c               |  94 +++++++++++---
 5 files changed, 309 insertions(+), 15 deletions(-)
 create mode 100644 tests/unit/test-egl-readback.c


base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
-- 
2.43.0


