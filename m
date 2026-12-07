Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98D1606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wC88QY6e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaYca-0002Sq-70; Mon, 07 Dec 2026 08:19:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xaWwK-0004M2-NL
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:31:28 -0500
Received: from mail-pi2-x09.google.com ([2607:f8b0:4864:3a::9])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <youyixbear@gmail.com>)
 id 1xaWwI-0000sn-Sg
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 06:31:28 -0500
Received: by mail-pi2-x09.google.com with SMTP id
 41be03b00d2f7-cdd769c49dbso1365035a12.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 03:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796643084; x=1797247884; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PqkiUMnt0WVbb6ObFop/z4+eT0NJGhziGW+w/A7YmDk=;
 b=wC88QY6efzO+UWZI6Fq+UGEfA63YI3sCvCMgK6+uNue55ArWZEpD/J/jihfHKMuFDY
 0t1OelOyA0IS7Wc1dKMJrTiEuayBdRu/axtVb6p5X+UEwHzXCSr4yJlBLkW4tDupvXyO
 vlkzMzlLvuOV56n3DEBNxCRgyNypH+KWqGcP9IG5RRUuaVHzFNZxXFqlWUIb/PbtpcPy
 sG5stxGL2plhVDlyEpCRxPntCkfZ7YAM7mRFSfJbT08SsFfbhpqCr/cwk9pdo03kuSWi
 77EWQPnQ9ewBskmxk62HD8eG6Opc8eYdVW7yUztSSvZHE9KflPg8NAwNIcpciadVYkQe
 +UMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643084; x=1797247884;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PqkiUMnt0WVbb6ObFop/z4+eT0NJGhziGW+w/A7YmDk=;
 b=bLtS9dUI2I+Kan4GFpVhpm828DjzAeba326Pj4jLzhN7nbhiUpe2AsAkCjy/j5Judq
 rw6E4OiJBP/ubnbMYAtgSQYBbjIY8f+1gtqpBTwxTVeQXhk0FNszya6/0GlWiFWjJUV7
 y4hb1sCcGMOe83/YOT/s8JPlbkSqHD9bug30bZ4FT+vLn+sQwNtcyUaNSG37o9277pLg
 TEc8DRBK1MSPCbzr8ER4wMgEZa4BS627V9kKYEckQAyPFFdrLK18RLkkrSb/p54VOkFc
 O/QQIMGP1/pXZKsOby+RCw1Hvb4DuaDTF0C8pGg8ggYbbiotsSQ7iYV/BtNtOh3pbWDY
 chMg==
X-Gm-Message-State: APuU4Z/RJeQ0bTHmFvys+lqVn9jgBXftugpu+cAdqDHdcC4Ot5oSjRSf
 ctzYgP21nMWB7ZmwNPdoh1dAULeT7SsB1OaOqYEsUm/99VjcUooQMFtVdIKtadbeB3PVtyrt
X-Gm-Gg: AZFdTZcyimDqY49Mft0ZZTVABX8ZKttkUQeixc5wj4Nm4zrTMtCy24xCFH1ukp0fr/c
 NRgOjZ5r8g3vIFhcofYD5vWhHGi8mDtxM8pJrilqEPiwtMykeGbzD6bRIS24DYLZcaYogdkd5CM
 5wo7kElGdKI+ro9fRisQHrJijc5y4S7YVC89/kaOAgXLid5/dg5Co5tOMI92Ivz/a0FKlof0Ghw
 GfGkgCse8G+2krH81Yx83Az0e8dn7dv6sQZ7iFoppvyhRC8JlSdyDysmJOmv6/vQtM2exM87/Y5
 iKZfsTLebmB6+5NTe/2WMvdHf/03aqBXCwzgI5F03c8kDP+rKwUlMiNXeaKyEbrzjxFSO8NPn9K
 SDaZkaMZlnhOqbx1WXMnymkRXUgzrdN3XWbte4cbN5+udBex227sIa1WZB3s3uTrIlPHyghN1Ku
 5hoczRWErVha3bHC57CyNqtjy/Qe9IXwYP/3EjpUcm9cZ1ViJaI+zD4y0Nq5C5sRxIQxCAd9LOi
 qbHaQzcOYQsV5qzrVuBYZIJ5KtbgwXhfpXXZ463INDsp9wOMZGh8l/4Ck+WVfieiH1vEeICrDy3
 f7c441Ot0lbn02mRJMxpGmEny5MVZcqq9RDGFr+GZzxRp82ufY9kWR4o
X-Received: by 2002:a05:6a00:2344:b0:8e1:bab1:bb7 with SMTP id
 d2e1a72fcca58-8e1bab110eemr2863184b3a.46.1796643083913; 
 Mon, 07 Dec 2026 03:31:23 -0800 (PST)
Received: from xitoulaoxi-desktop.localdomain ([210.41.102.189])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de13397305sm5857209b3a.44.2026.12.07.03.31.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 03:31:23 -0800 (PST)
From: Youyi Xiong <youyixbear@gmail.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Youyi Xiong <youyixbear@gmail.com>
Subject: [PATCH 0/2] ui/egl-helpers: fix framebuffer readback and support
 OpenGL ES
Date: Mon,  7 Dec 2026 19:31:04 +0800
Message-ID: <20261207113106.1929-1-youyixbear@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:3a::9;
 envelope-from=youyixbear@gmail.com; helo=mail-pi2-x09.google.com
X-Spam_score_int: -2
X-Spam_score: -0.3
X-Spam_bar: /
X-Spam_report: (-0.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HK_RANDOM_ENVFROM=0.813, HK_RANDOM_FROM=0.998, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 07 Dec 2026 08:19:09 -0500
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

While running "-display egl-headless,gl=es" on ARM64 with a Phytium
FTG340 GPU, framebuffer capture failed. Inspecting ui/egl-helpers.c
turned up both existing desktop GL readback bugs and missing OpenGL ES
compatibility, which this two-patch series addresses:

- Patch 1 fixes the pre-existing stride, destination offset, and
  endianness issues in desktop GL framebuffer readback.
- Patch 2 adds OpenGL ES framebuffer readback support and a unit test.

The unit test passes under Mesa GLES 2.0, GLES 3.2, and desktop GL 4.5
Core. In addition, using a temporary QMP hook on an AArch64
virtio-gpu-gl guest, gl=es and gl=core produced byte-identical
screendumps.

Youyi Xiong (2):
  ui/egl-helpers: fix desktop GL readback stride, offset, and endianness
  ui/egl-helpers: fix framebuffer readback on OpenGL ES

 MAINTAINERS                    |   1 +
 include/ui/egl-helpers.h       |   1 +
 tests/unit/meson.build         |  11 ++
 tests/unit/test-egl-readback.c | 193 +++++++++++++++++++++++++++++++++
 ui/egl-helpers.c               |  89 ++++++++++++---
 5 files changed, 280 insertions(+), 15 deletions(-)
 create mode 100644 tests/unit/test-egl-readback.c

-- 
2.43.0


