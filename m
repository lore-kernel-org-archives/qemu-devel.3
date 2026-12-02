Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5411606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ln6+W75y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr56-0000m5-Er; Wed, 02 Dec 2026 15:37:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4r-0000eQ-PC
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:23 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4l-0003eM-9a
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:20 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8b58d6f67a5so6844161b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243831; x=1796848631; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RsbbTUqs/QlvVLliHRagWsktbI17zZs9Np23dk9gXiE=;
 b=ln6+W75ynT1ENYTTm3DNRHQBZnFTdlrAUaocRcMqV+0DqdVWwX7uPbaZc5P3suE+j6
 oLHNP9dZbZXbTSTYvw7NEVJd8LUpL3MVyy3b5SN+hNEaAl+eg0OwR8TDxJxGzchXNAdY
 XUF3qMtpGbMGja9m5pQn2GjNNfUeIVkK35s0MbkuIskPigQ9rSsbPK93/K8QhiyW+KG7
 bCbGZ3PRuiw4BRTG9Xqqr7Tp5crIt5nN3/wv9nGJ+bG0mlfN29jIMwtL4Ue1OmvqaWlY
 3Fx9pHWoZ0rvsYjDMZWNTHWegcFWVd/l/gBtPp84JTzKPBQHYIaFzgUWaGdbBi9Vw3Wk
 r+/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243831; x=1796848631;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=RsbbTUqs/QlvVLliHRagWsktbI17zZs9Np23dk9gXiE=;
 b=NXae9w462xIMHipCItAPYXbc5Nu4f8y8bxSXSwV7PYnFg/g8Zb+qbvXDaetKZ1a8fK
 8p4Xw0ZwLZ3TtwDKm4GJDAPTFkSFarBWOh9UUeIdgGRV8UtMe8itBtj8buYaLKbDiZpY
 LKHh4wVjBKN/W24XfPoZuh+YWq9iBRvSHzGK10xDYg54NNCUhZhX8GWodKlRrjfP3JHd
 5sZreOiuQEtRCA2aWVeRnDszAWLNojPKNpUdtTeT6jKz5zq676U522IGDIXR77d6/QQV
 ZV717L6KOktjrPknohobR/Z2oOOUbS+x+Qi6hZPv7wyJHtRghjbUBfRsnQXzfhZm5b4a
 toxQ==
X-Gm-Message-State: APuU4Z/HDmYTSmXCXWv0EMsSISRN3k0ibDggvwg5XCN4eScoUyWJ9UFL
 tjpZVnYCF0ZoX/zYU926SpAJrBGo+EFSwDeNPusBt2fON7J2Wp0IlJmi
X-Gm-Gg: AZFdTZd6IfIh1rtSkYy8uWVf6AqhTBXo7aqXgNfLVkTIY2zUwv3z+YxlGVWlwVGahPZ
 llg0WzP6vhhUGAyLGIoKEMaL/mT6dic35w+UJrPFoC3eW6kdD4Ec66v3mxiE3W6tjDTyeYypoXz
 CHi8u9OwjxtCZhSEUA+zenLWiWQpu8eWIekQlXq92dYabCK86KKBE3wWfrBZCbwpy9RaWHiij9/
 PSyXKFFLiFUSFbe4i0EyIxsnVuD4VPXOWSK6tHFVxSXm4FcFhEh0kPpPe3usp1iXILCjVLqxvEn
 QAfF1zuBSymIqtW5/shEAdlPdjjNGur3AjZH53cSwKOpcethIQWZMJZ/i8tKmfEu1cM6yQKE6W8
 be+zNtPiOPTJ2Hv9W684qyYhodb1RYa6Ic4/LhsCeQkrFOoOdeABxxYqQRd/EazZss6WjkkIOpj
 WG0rupDb/8R2IYtLejxr5EEQGH8Amh/86qxYIyq8Dmcc9cS4U+3IIacKJGZqyTLyUwmxNxBu4rw
 Aeb1lPzJ5ZwBJ3kbzVyDy/a3hiUJK2ZXq4lzzv4U+aKamz0YXkF87iMYZgWYJNvKW9lNqeyrra/
 ke+lD8Wa2ntjOXmvn7DRA3aR86PA/1qiA91JW4bJRNcEvA1JCy/SlCWnhbnwy+3V9OR5R1mUCak
 TR5awg/DdXD/2boBaPi/J7qKNAjLVREnkBYWXoRX5SGnENiE7zknQpQ==
X-Received: by 2002:a05:6a20:4305:b0:3f2:acf8:6ffe with SMTP id
 adf61e73a8af0-4014db57d9cmr48682002637.35.1796243831243; 
 Wed, 02 Dec 2026 12:37:11 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:10 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/15] hw/display: Convert display devices to Resettable
 interface
Date: Wed, 02 Dec 2026 20:37:05 +0000
Message-Id: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3YTtlGCvorx0NIBlhAk3Wo0h
 He36mWS7zD/RoakMLpUGyU81fS+FMihom70ywDWWEyudo2U4ai2zv7NCYacfZjBwk3tJMoptOd
 jT+W6JvT6+mWvt7/tESZ0+duiff8Ajnl4IXgAAAA=
X-Change-ID: 20261202-display-resettable-1-6021d15b894f
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert standalone display devices in hw/display/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (15):
      hw/display/ati: Convert to Resettable interface
      hw/display/cg3: Convert to Resettable interface
      hw/display/exynos4210_fimd: Convert to Resettable interface
      hw/display/g364fb: Convert to Resettable interface
      hw/display/i2c-ddc: Convert to Resettable interface
      hw/display/imx6ul_lcdif: Convert to Resettable interface
      hw/display/jazz_led: Convert to Resettable interface
      hw/display/qxl: Convert to Resettable interface
      hw/display/sii9022: Convert to Resettable interface
      hw/display/tcx: Convert to Resettable interface
      hw/display/vga-isa: Convert to Resettable interface
      hw/display/vga-mmio: Convert to Resettable interface
      hw/display/vga-pci: Convert to Resettable interface
      hw/display/vmware_vga: Convert to Resettable interface
      hw/display/xlnx_dp: Convert to Resettable interface

 hw/display/ati.c             | 7 ++++---
 hw/display/cg3.c             | 7 ++++---
 hw/display/exynos4210_fimd.c | 7 ++++---
 hw/display/g364fb.c          | 7 ++++---
 hw/display/i2c-ddc.c         | 7 ++++---
 hw/display/imx6ul_lcdif.c    | 7 ++++---
 hw/display/jazz_led.c        | 7 ++++---
 hw/display/qxl.c             | 7 ++++---
 hw/display/sii9022.c         | 7 ++++---
 hw/display/tcx.c             | 7 ++++---
 hw/display/vga-isa.c         | 7 ++++---
 hw/display/vga-mmio.c        | 7 ++++---
 hw/display/vga-pci.c         | 7 ++++---
 hw/display/vmware_vga.c      | 7 ++++---
 hw/display/xlnx_dp.c         | 7 ++++---
 15 files changed, 60 insertions(+), 45 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-display-resettable-1-6021d15b894f

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


