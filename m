Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93A6606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMphIgqr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtGV-0001p1-QT; Wed, 16 Dec 2026 12:58:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdtGR-0001nP-Eq
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 12:58:07 -0500
Received: from tor.source.kernel.org ([172.105.4.254])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xdtGO-0007GB-4Z
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 12:58:06 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7CD60637A4;
 Wed, 16 Dec 2026 17:57:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10281F01562;
 Wed, 16 Dec 2026 17:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797443877;
 bh=0yiUY2Z9qQHK+/rTlkffNQL8k1/sn9HIstSC9OkeCc0=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=KMphIgqrT8RXR6gi5LrVi/HfLPcQX9kNElS5olyrPlCF6K6fhSh+eTX/oLfb+FY0q
 K+BBcJ432SkyAkP5MegzUKIAikN7Y1QtakZ94lS84bb3+qRumzNV6vR0XRN5AhEU2+
 EZQAyig5KORizhHYlLNY1JW/iwGBvyBtJP5kgay+013Ste93ZfCvwu8g96QOQFlpCV
 dqXB/gNQwQZf9L4TBLRGBDWypYBqiuX/TutkXWcU85tGKJ9LuF3xhID3dc/jS5SOhP
 AJxkWYZIe6dGprFPsIpdMWc95mkQS53w6KuXsEoYjFWRhpS9nOVX/jKpWRg5TkLyMU
 lrxIm2TOLqkug==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Mr Lalley <mr_lalley@yahoo.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Helge Deller <deller@gmx.de>, Keith Monahan <keith@techtravels.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH 5/7] hw/audio: Wire up the harmony driver in meson and Kconfig
Date: Wed, 16 Dec 2026 18:57:41 +0100
Message-ID: <20261216175743.19228-6-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216175743.19228-1-deller@kernel.org>
References: <20261216175743.19228-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=172.105.4.254; envelope-from=deller@kernel.org;
 helo=tor.source.kernel.org
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Keith Monahan <keith@techtravels.org>

Signed-off-by: Keith Monahan <keith@techtravels.org
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/audio/Kconfig     | 3 +++
 hw/audio/meson.build | 1 +
 2 files changed, 4 insertions(+)

diff --git a/hw/audio/Kconfig b/hw/audio/Kconfig
index ed93fa2698..ba6f66342e 100644
--- a/hw/audio/Kconfig
+++ b/hw/audio/Kconfig
@@ -51,3 +51,6 @@ config VIRTIO_SND
     bool
     default y
     depends on VIRTIO
+
+config HARMONY
+    bool
diff --git a/hw/audio/meson.build b/hw/audio/meson.build
index 3312bcec10..f440324cdf 100644
--- a/hw/audio/meson.build
+++ b/hw/audio/meson.build
@@ -6,6 +6,7 @@ system_ss.add(when: 'CONFIG_CS4231', if_true: files('cs4231.c'))
 system_ss.add(when: 'CONFIG_CS4231A', if_true: files('cs4231a.c'))
 system_ss.add(when: 'CONFIG_ES1370', if_true: files('es1370.c'))
 system_ss.add(when: 'CONFIG_GUS', if_true: files('gus.c', 'gusemu_hal.c', 'gusemu_mixer.c'))
+system_ss.add(when: 'CONFIG_HARMONY', if_true: files('harmony.c'))
 system_ss.add(when: 'CONFIG_HDA', if_true: files('intel-hda.c', 'hda-codec.c'))
 system_ss.add(when: 'CONFIG_PCSPK', if_true: files('pcspk.c'))
 system_ss.add(when: 'CONFIG_PL041', if_true: files('pl041.c', 'lm4549.c'))
-- 
2.54.0


