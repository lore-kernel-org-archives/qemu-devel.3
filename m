Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102D6606A325
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dxPcM7rs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYSZc-0007My-AA; Tue, 01 Dec 2026 13:27:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZY-0007In-Rp
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:25 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSZV-0002TZ-Dm
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:27:24 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-cde7e8abf9cso4882040a12.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796149638; x=1796754438; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fg29+4Wk+Uwvq2ZKkIDitfgfajdBRC1rgLOteiR8YwQ=;
 b=dxPcM7rsaXJyftvZQy9FSgatiXPIPkkkCXY+G0WP2iIVrEOyj+NXUy5lcqXpRuRl8t
 bOf3RotRxnBdZIY96EkfEBceCdZZ7Vx+qrPvQa8fnd0JUWTAo5TxdkJxdvv419Z2/B7z
 uF438HKQrTmVzZZs7ZN6W4IOvgfiYfqLRy3BvO9MZDhtAvlsZDcIOJqzitFB1ujjiri1
 CMr5+aRaFgrrzCMhP0Y/9xld2zc8OlioDk1QbTkxybGD+b24u9KMmWgrJ1IaH/6NVpZr
 54AZ7GlmeSRfDxG14Odd57n0FkhVMyERI0lFm3uwpRs6JAZ4oq7AUfwcVFNUHFNVwocK
 J5tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796149638; x=1796754438;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fg29+4Wk+Uwvq2ZKkIDitfgfajdBRC1rgLOteiR8YwQ=;
 b=C6xNwknDGZyg+rFzjNCYTQT+h4rVK0COSpsDeN8JF5wzOOt+WNTxNdVOJkMOib6KYv
 i4gZhp0XooxGWDnlBMHquy1supw/f+dfZNAWPOlKGtUuoyu5+oO2cBs7XKO6ZYfpKymy
 5VBg/GfcOHsaRwDInEfbSkHlN1u4vhQdNUuz88GyyyvXDnQKj5Q2ynI85yF8yaEHBfOW
 nFX7/eUNT/hnBK6VnUTA9KEpzc+2NjgBTpUsucmoKzmQ/ewmj69dDBy9scrOjmOE8tyD
 0QOTGAdVVKIDxEMcJHg6cM3/gWqzP1GAQcawPKwf3X6WjhBMqsqccV93goZtyt6x3kR+
 ufeg==
X-Gm-Message-State: APuU4Z8hijhoTQ16u0jKKPU20xohLKc+3fTIkVynet4vFNLr22Ta7zLy
 4ABVAZGs+Qo0p6vuWu5GYM+mUgktWRXoUzjJc3TXIy2PhVH0gfwjKtBn
X-Gm-Gg: AZFdTZduQfyEjzqUjahKOrF2hosKG1RZZ7UAlzWMJglJ3OWJvs8sDLlla50wfKcP9gW
 8AHqDbeHYpSGu7QNFeLgt8P0HpXEBIW1iy0LtTIXfTE043RKdokatKqAe+O9kAbB/ABNgPFoodq
 knj+juae2pNVfJEptJiUAscpUJXcyzlri1Bj+eZarxbPgZgqGfv9EqM3ZJq6xuGbA2pwinuqYXj
 J84Nx1VCMcB/e/p0lnAo1C/j4eEiM07j2td+Gif2pSSWCGJB7FvHxWYZ6q8SK8j+UgrPyIXXhRa
 J51AtRHmct5hpv/mfXJibZo7C/H6V/z5XNYUopd6p8z/aku6F6++c7Hx/xRakPUViIm40wf2jbD
 JWA4kjx2AeGeMVSjT4i+mbaN88Cnn0vBTC1YLb2pcfw1TO+LS5rb/yfCV3a2+U/ZDId66zkC6rN
 dGJZF/dvbQ1ryk9LWxhes1Whu5AZ0D28l9nM/jLqVEVdB9OF9GMxbi2cAyxHXwuOXyZj/pbDBdQ
 3w64s7GPcSXAmqARBE1hiFa7SxhMI5fkZYzuFiCylQSsWfADVTiiDwfRbZi5/DJJtoTB9o4PlyL
 /xNRzB3+/hY/+BLzXiixFq9PDUeNm767s2lle/sEWzcyluUskp3Q+cPWjL6vJOAld/OUCW9dMf5
 MIZtDgvv5s+B8doAXJdV+3xA+7xuS1R0W
X-Received: by 2002:a17:90b:3a4d:b0:3b4:52b:4dd with SMTP id
 98e67ed59e1d1-3b41c9c0507mr39210903a91.65.1796149637932; 
 Tue, 01 Dec 2026 10:27:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b217a5bsm28981101a91.0.2026.12.01.10.27.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:27:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/i386: Convert x86 devices to Resettable interface
Date: Tue, 01 Dec 2026 18:27:15 +0000
Message-Id: <20261201-i386-resettable-v1-0-b814eea0bed1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBBG4VeRWRtwEhNaX0VcePnbjoiVTFoK4
 rs3tstvcc5OiihQaoqdIt6i8lwzuCxofPTrHUambLKVDWwrNuIuwUQoUuqHBcb5ENhP/sq2plx
 tETf5/I5t97e+hhljOjd0HF8evtDGcwAAAA==
X-Change-ID: 20261201-i386-resettable-356615d59124
To: qemu-devel@nongnu.org
Cc: Alejandro Jimenez <alejandro.j.jimenez@oracle.com>, 
 Sairaj Kodilkar <sarunkod@amd.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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

Convert the x86 devices in hw/i386/ (AMD IOMMU, Port 0x92, KVM VAPIC,
and VMMouse) away from the deprecated device_class_set_legacy_reset()
wrapper to the ResettableClass interface (hold phase), moving towards
removing the legacy_reset callback from DeviceClass once all callers are
migrated (as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/i386/amd_iommu: Convert to Resettable interface
      hw/i386/port92: Convert to Resettable interface
      hw/i386/vapic: Convert to Resettable interface
      hw/i386/vmmouse: Convert to Resettable interface

 hw/i386/amd_iommu.c | 7 ++++---
 hw/i386/port92.c    | 7 ++++---
 hw/i386/vapic.c     | 7 ++++---
 hw/i386/vmmouse.c   | 7 ++++---
 4 files changed, 16 insertions(+), 12 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261201-i386-resettable-356615d59124

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


