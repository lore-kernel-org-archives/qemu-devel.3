Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEF5606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqHprj0q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZM53-0007hK-OS; Fri, 04 Dec 2026 00:43:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM51-0007eZ-3Y
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:35 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4v-0001WQ-SF
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:43:34 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so330661a12.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363008; x=1796967808; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7HcZYXAvJGGrX9O5ZFWRlASQHedUEwESqNz4ee1idh0=;
 b=jqHprj0qHFC4lj+ZGcNukjlrW+IudONJu5zOBptDAVlMcNOGc42deAmFFIdXSoBaif
 9cEzkUFkvUGzJjZaXXIolN4KmvqZmdCCs+teu6/ullzU3IdEJyeHd8TietW2afksbtvL
 YkW/whINnBzIBW11vnACZeBF9NzBZJPtte23Ayp5XL28qCHLd1aBDo9KR69017Otc6OL
 RlWStBw0xB9bvC5q42Egkb27btyFd/5dR7eG5ZPlX1pQLwDk9fyugcHr4T+luGhgEgLl
 /VYwq+J5WkMmxS2Y7QlnIlHTDH88mat3zSkACaKMgejTjMq61XOCTMxjueGAlGtKi5iA
 UtWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363008; x=1796967808;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7HcZYXAvJGGrX9O5ZFWRlASQHedUEwESqNz4ee1idh0=;
 b=A0ZF2urUcsGuOjmJUBQ3soR/buigAJpxx1j/2qAArWTwMl7UghXpy3f+VePHRpMpxy
 oS5zFj0aSU88W9uvIkhFdE5cLCinqg6qcCvNetcDASQCS8mN6Li4ay65k3eeGMj7QGhq
 Fb3NkmwPMy9k2Bh72TNPb7bYj5frNIAKaLxmktgBjzF3zupjQuArLeWR7VLG5fWzKUp2
 hzR4Km//25kA2mPeeYpkf+nqpRp/LVWmGOmNgeYsz5CsZp2D+zRCxi6jEBd/Hq7urdHN
 EkkZgsNiQbUKwbMG5ic+x06ZzAR3Ke4kC5PU6FqkCO/HbeqrdUh8BvcfFf16qjO2txta
 u6mg==
X-Gm-Message-State: APuU4Z8YJGkcKg/Z/GLcM7Vm0WW3tpl/EMLGPvkcv59l/QvqIQ+SJa9q
 zj5TISZ7ZfaOEXGOJdRMk1od3mm1dbsEoquZHxChWN8gIJwFD5/W3ae5
X-Gm-Gg: AZFdTZcyeVeATVu8nCKZjAucwPXrNZF/3JzdWs2GZcosxhN3aDxbFwwbQZEUrT47iky
 UOpV/CKOX/oY7Gco7O4oD4LVClk57xwUaOtnFg1b9eBd//ZLk8TH1s9Oxh2gwsDU79qghXa9jCa
 PQm4hQserQ2axIxs4WdBeZ8ausv3YtervhvGOHsSqsHjcpQPk0aBNiX1QkYlfhDmGU6JaL1Oe5h
 gXmxliaFq/2RDogOBb0qKsIyb9g9oUMimtbfukakhmEFG/k5KEbFk58ZxyAgdaDAvq7FtxFP9p+
 Y0g53v/Ih5EEL5hdcuW42Kdjgao1rcBmWVvw0qc//5s9awijaiE1iOrU2jxS0IoZAIxLWvuK4od
 gJhC2dzZ+KnZIZnX/tf2xdXyeN+B4DOvXDAzottNP8sFPkIBjedaYW9NLFRmXB25LuVLBalelwG
 4MMl23vm5tzCvJz8SSAWUkLL75qW12VXGtkwwt5e6sz3YmvZheYSveVP499svEZcJu8tEDeAIuG
 IzK+v7xEG9deVumtoSEx/wU1BNEcpZjudPUTJeUhZxU7yxYJYV8xNMK0leZ/36FnTOpQTxkXmqi
 OyFQP+yWM60AMxrLTekjFZidQdmVfQ/mZv4+vWYxhpjb6T1/eSxZ2OsWtkS6eRh8uUUsp83NSnd
 vpkJWPBQw2roXl0j/L/toMSEbuPj9nWw=
X-Received: by 2002:a05:6a20:d529:b0:3eb:aeb4:2c2e with SMTP id
 adf61e73a8af0-4156173f078mr1063875637.14.1796363008277; 
 Thu, 03 Dec 2026 21:43:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/6] hw/misc: Convert Xilinx and PCI/generic devices to
 Resettable interface
Date: Fri, 04 Dec 2026 05:43:23 +0000
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBAAwK/InruQhCjBr5QeTLrWFZtKNpaA+
 HdTe5zL7CCUmAT6ZodEXxb+xAp9ayBMQ3wR8rMajDKdNsrimyVgIqGcB78QFl44FlwDo2utHVu
 vnVEOarAmGrlc+f3xt2x+ppB/IxzHCUScwBB+AAAA
X-Change-ID: 20261204-misc-resettable-xilinx-pci-8544f5b18208
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert Xilinx Versal/Zynq, PCI test/shared-memory, and LED devices in
hw/misc/ from the deprecated device_class_set_legacy_reset() API to the
three-phase Resettable interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (6):
      hw/misc/xlnx-versal-cfu: Convert to Resettable interface
      hw/misc/xlnx-zynq-ddrc: Convert to Resettable interface
      hw/misc/iommu-testdev: Convert to Resettable interface
      hw/misc/ivshmem-pci: Convert to Resettable interface
      hw/misc/led: Convert to Resettable interface
      hw/misc/pci-testdev: Convert to Resettable interface

 hw/misc/iommu-testdev.c   | 7 ++++---
 hw/misc/ivshmem-pci.c     | 7 ++++---
 hw/misc/led.c             | 7 ++++---
 hw/misc/pci-testdev.c     | 7 ++++---
 hw/misc/xlnx-versal-cfu.c | 7 ++++---
 hw/misc/xlnx-zynq-ddrc.c  | 7 ++++---
 6 files changed, 24 insertions(+), 18 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-xilinx-pci-8544f5b18208

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


