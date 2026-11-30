Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CCA606A32C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyX72ak4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXz71-0003aS-VR; Mon, 30 Nov 2026 06:00:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz70-0003Zv-DY
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:59:58 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXz6y-0006jO-B9
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 05:59:57 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso5005794a12.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 02:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796036395; x=1796641195; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jxOYboarVLsnRW0OayIL2wdxquKXMHz20KvaYue0uLQ=;
 b=gyX72ak46cDV04zNB3qy3zAVWE+hV3II0Fy0QqSRpueY+ZL9OiZwQCgTxjKsNmJef6
 gL6Fy1GLQTRE9s3B0Sst0XSTL2aN/IY706fjE2pUl/b8WTIMr0JaYuLcv8odLcjin/xG
 vxuPjv5nulNvyWAITbTsMSYhYv6WDPCYzQE3YtJKtjdNpPvEFg9GkZ2wvq6JhMWvH+yf
 GHQX3Je02eAKRgAVqjum0II7C/gycB+AyxWciv58aLsiaTbQR1o1kBgWpqG9Lb6e1e2D
 PGg0SokDIOjm9zkc8EX/6ZnWzsfUuP+2ph5NUswXERv4ESiD8xZ0oNxC7SCxMmaxajBq
 kIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796036395; x=1796641195;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jxOYboarVLsnRW0OayIL2wdxquKXMHz20KvaYue0uLQ=;
 b=fCTRAmmtoXrZPoZvK2vbUG02LHDjI8C/ki2BxQTKmVRQvcOqau+E2Zyc7pdnOW/b2g
 BT7yDyYJZZdeIf4UCnvLtj9g/jqKItpXVq1SUc8R7aR+zn80/a2wODripnagOv8TVycy
 SHxboaFxL+a0roS7l50W06+dIkX0kceSMst8dbG2SZ4T9MBjswUAwR/N+RSK606CFgjk
 3mFFeAfmflGhANjcttQCprTJeb4G6dD/E7cV27VAIUodg47GTZEn4Uby0hz1dEFyrAHo
 Ni2Bby/9CO10qrw7PwLIpmNj8dw4JgP2B5cXqMPQlpsDayjsFJMN5cBC4Isj2knMvuXA
 WbPg==
X-Gm-Message-State: APuU4Z/5bdEokzJXnr9mrIfh/uouXzeZX5PDDiK5NmdHva7MNVIhgCjR
 us3Ab800w5OcoQuhpD6i3njMKmBnlBQ1SkBvAokQYlfYm+hEUgd3Unbq
X-Gm-Gg: AZFdTZe4xvrvAhrLC3V5QvguzRPqVeUsIEW/WpXIVcF5xKb3FXPOd94VmQr/GwCxGuS
 rRAArsS++wawwDEs0+j4Ru5gQeJIDxYNgst0qxKJtHAGoKAUVOou9dJFrGsY4oG8R3sjvHNaVKK
 fPZd75rUiTsqrU/nQ6IeBhDJq1HM8E6grkrkd9IdK0ITyhpe6cukixJwhlRHJRVjAh1A/NJYLvE
 6sSzc9ahDaxbenqPytBWU76uqsfA/9zhn2uXgwradDzhvwDSXC5EHTIqzjSv4wBpWhNr6iV34k4
 IxrxmGK5dWYS5Ft2407eNAmAZs0G4KuLWlK/VI1psVZHFY2J0oFMOSkQ6PdVQZvaxxWTij3ki4Q
 MyZdCK2ZNQZPyc8BSGy7Kxl1JaJTHrILY/Xo0B9sUix+4WP39YO6mX/TsBUM97Q+Q0z2m4jazw/
 j8uACmKNTp67hthtd6PRfNSaPzg07dUhi033z1zh219z8KfSZckqTL+2cmt0FFujE1UfMdHHMaS
 fOspKn9sfxYIjundwIjNbI50f+SjIiEddJVp3/YednJgKrL0T3gOKj/lQQfJW3NToYUqSd/QRxK
 y44+QUz9RqqwG0Cdbhnp4vWXK79+bP/7WKnhhdsAHDWFlcLnlRsiuUH4q51SKBaLlNQRuFcL04d
 yZhHhZOPA660G3fSBJoFGC99NIn7FLXM=
X-Received: by 2002:a17:90b:5287:b0:3b4:402:b3fa with SMTP id
 98e67ed59e1d1-3b41c8fe1edmr31766940a91.18.1796036394772; 
 Mon, 30 Nov 2026 02:59:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0b52dsm55899075a91.5.2026.11.30.02.59.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:59:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/tpm: Convert TPM TIS devices to Resettable
 interface
Date: Mon, 30 Nov 2026 10:59:52 +0000
Message-Id: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CMBBG4Vchs3YSWhANr2Jc0PYHxsglnWpMC
 O9u0eW3OGcjRRQotcVGEW9RWeYMcyrIj908gCVkky1tY0xVsqs5rRNHKFLq3BMcgr3aUBlfX86
 UuzWil8/vebv/rS/3gE/HiPb9C6DbG9V1AAAA
X-Change-ID: 20261130-b4-tpm-resettable-dd282d31c475
To: qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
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

This series converts the remaining TPM TIS devices in hw/tpm/ from the
deprecated device_class_set_legacy_reset() interface to the Resettable
interface (implementing the hold phase).

All three devices call tpm_tis_reset() during reset, which lowers the IRQ
line via qemu_irq_lower(), so the hold phase is used in accordance with
docs/devel/reset.rst.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/tpm/tpm_tis_i2c: Convert to Resettable interface
      hw/tpm/tpm_tis_isa: Convert to Resettable interface
      hw/tpm/tpm_tis_sysbus: Convert to Resettable interface

 hw/tpm/tpm_tis_i2c.c    | 9 +++++----
 hw/tpm/tpm_tis_isa.c    | 9 +++++----
 hw/tpm/tpm_tis_sysbus.c | 9 +++++----
 3 files changed, 15 insertions(+), 12 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-b4-tpm-resettable-dd282d31c475

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


