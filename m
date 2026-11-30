Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6598E606A682
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXYlbQy+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY53v-000125-T3; Mon, 30 Nov 2026 12:21:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53t-0000zm-3I
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:09 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY53r-0003fW-Co
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:21:08 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8c6c06b3321so8518348b3a.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796059266; x=1796664066; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oPlhhXjxOQnhZUk4qZ22Xietmz8ic2bledDPKgFx4ao=;
 b=YXYlbQy+yPm9fBVrgajbOv/OEvTydvajrbpzeHrjcGiYTNRK5wASNA2ACwejHB4T/r
 u+Zz5Ue0gk4Hku64IyBpxD+tOrIRVplvr2gTnWHG9qT0AO6GYLk/QYRHr7dv2q6kXNgB
 TcSvJyE7RuFUKXhaKmRX7dmWv2+7N7y24yLNUizMERl73JtQmU7yWVaJsxWYLvLWrIz8
 dGQ39JnnB6aU+5BKQlrgoQoEMor90W1yxyO4C1F9SlBLOx8UIErINubqOUoYRjEixgfX
 7LfZYG5WD+Wl/WG+94tJ+PXYaN6FwL7Q4tQE0AMiVZZh2wo4QsVZTqgN4quHE7rYbM8Q
 ArfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059266; x=1796664066;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oPlhhXjxOQnhZUk4qZ22Xietmz8ic2bledDPKgFx4ao=;
 b=AsEYFm9vBCFnhYsGoUTVITndl0JR9nGpYwny1jsCgiLv88OKftSHPDYk8PzdoEe7jy
 QlOnBTmMWDVukiRYKnvuyMUwUbb1u0yN2q2sQ6Doxmf4Qv9wNdOLNl6SVufSIeliei+5
 Kd1MPk2KsGbWCAFntRT5v3wb8Et9lB4/OHdkK98elMHtAWGsMZnS7UP9nzmtIfPxsGGT
 ScJbSnzr8DZ4HK9L0Q/RzHYT5aWbtWiXAM+vTQhASvHYj2sBH7PWKKCe4A2SXsch+N7Z
 i+/CWBf3QV9q+XG+gITbX20tB2/vROfxKWZJjUUNWAADCnjL1biiC4cYL7hZa5PlY65E
 mYcA==
X-Gm-Message-State: APuU4Z+AyBLCOiZyYXcpn3PiAY9u7StSsVTMalUKRdNGcgv8VTs2/IV7
 4rJ+v9+daVY3Xkqck0/7O/XwsE6UPPHSLuZ8F1ZQdNwSEyvepYlaMJ/H
X-Gm-Gg: AZFdTZdFh6aYtSv6QRt/6M4WqCVZl02q3/wyiVjaOJi9Hih9yIdMl37dMpgpNn3r+uM
 +ZcYRsRhzHXuGBvUMGewivJv4h7Ss1gVWfb4jpqbiZa16Qs1nzsBtWXqX34yojmdojrlwew8YwE
 UEH7B9habWmKjOicHpzQAB1k6vCXTKLMHSVWJ+iMSkDh+Gswclqk2yS8PIO9ujhKDJ8GLNLEIRy
 ZYsgpTbbbX03XZfXnK621axATAlRVnsEjxEHbf5phIP+EVF9N9K9rmEehr0k3+W5/1HmUGeUo4C
 HiWs7qdDnG9X9R+E+m0bSKNOqqYgwuRSXFZL35Pu6jpFDL+CXwKrNrJ57dkq3/1as23G2pZC36n
 uqIGy3cDyIRNbUCToLhXyzk92i+tLS3h66LSsjnjfX0EQuPEsXP3hHMm0myYldIKZa4HTuurQbb
 /59uwNeUeNm6D+eLOnhwf5sNrx9gvU9mK21jMsebpVmVmeT14poXGYLOFR8/uHYQ7nu0l8RlsRu
 WMhcQvcQIFFV5o9Csr/2RvRNYP1xamiX8QrJER4NZUNCd2KIKKUc1vaN3WBfq+Lx5C9F766gHfU
 OhnH+Z0Zvrr7G+fnQF2iHoH8CWRjscm4d8SntLousK4S3CPZZ4rEE13vfIuHYHrXwr3hkyxmzXd
 3FsiF70hnXhQJbrjjzF8hXxH/AOXCDXw=
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id
 adf61e73a8af0-4014d456c75mr38650789637.52.1796059265760; 
 Mon, 30 Nov 2026 09:21:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde7f91c6f5sm15559594a12.27.2026.11.30.09.21.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:21:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/isa: Convert ISA bridge and Super I/O devices to
 Resettable interface.
Date: Mon, 30 Nov 2026 17:20:54 +0000
Message-Id: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBuYGFD0KuIixl+dUlQyaSmId
 2+0y2/x3kGKKFBqi4MiPqKyrRn2UVBY/DrDyJhNJZeVtY6NqDcRipT88ILxzlUNM0LNNeVoj5j
 kew+7/m99D0+EdF3oPH9piePocgAAAA==
X-Change-ID: 20261130-isa-resettable-a336900ec707
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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

Convert the remaining ISA and southbridge devices in hw/isa/ from the
transitional device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/isa/lpc_ich9: Convert to Resettable interface
      hw/isa/pc87312: Convert to Resettable interface
      hw/isa/piix: Convert to Resettable interface
      hw/isa/vt82c686: Convert to Resettable interface

 hw/isa/lpc_ich9.c |  6 +++---
 hw/isa/pc87312.c  |  7 ++++---
 hw/isa/piix.c     |  6 +++---
 hw/isa/vt82c686.c | 34 +++++++++++++++++-----------------
 4 files changed, 27 insertions(+), 26 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-isa-resettable-a336900ec707

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


