Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15733606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q77HhTSf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYfOh-00060C-9m; Wed, 02 Dec 2026 03:09:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOf-0005zR-8u
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:01 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYfOd-0007f0-R7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 03:09:01 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b532f8a51eso2476290a91.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:08:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796198938; x=1796803738; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xaDtJWqFzwq4ttX6HlsR32BtSbTztanNgIPG7HcKWos=;
 b=q77HhTSf+aFdSs2rVJv25flD5NSCK1fxgVwKciujxd9LnLvioStjZ7LaE+Hg0FavgD
 q1+y3oOhh7BVtsU3Pw0ufvsy3sWanuio4swgiy3PO8k2jPeocpFVDnmLnw5m2LBW8is/
 q2XPHEV82RKlF8LvnpGqhRdqhgXLH8ekMWr7JwpeEl1boMtVweHXB/4SiWU7KmPi/OKv
 eFyDDCDDMiRUrjiyS7qMxsyEUMr7/j6eujtA92AJRmxlYnuQvAhH8iI0RMbeMyGm/ZBp
 zXkeVK0Jk3heept5T+zes3R7gVRwUmaYwXB3z/tP9zlSAhDcGFJ2yb0KiVYh5g4bK9QF
 5tSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796198938; x=1796803738;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xaDtJWqFzwq4ttX6HlsR32BtSbTztanNgIPG7HcKWos=;
 b=ce/CLIAVafFeHEv9tFbypvZrDshs3aVz9HCt76/iqzedgmLn9HOZqaUfvbKH3EF7+m
 6gqmYOMxQPQtiTvgsrrrdvq82J+C82B1Zbl8zD+X+eF0vfZGWRz4bifU4N+wAL32cZ7Y
 dQGIS9kSBzF/tbXNglt7sGAKSP3vQXoK8FxSNWMUhere2+f2Me2JzP8tYc/YxZf/FZj6
 VHoTEmIpH9EHNJYFnJYBaUxAUtSN29Vdn1ABP62EMDB33whYZNvXURXjgdrPti+HGVGZ
 QzcK0tTH7ndCbesu52MMENsvjUiLQCRJWNmYgJPoNbGmOXZGtn7KCkAGbT5mrg3GguHH
 vhvQ==
X-Gm-Message-State: APuU4Z+pP+KglAn2XeglW5mbwCbLLMb7MlOls5iXXHi7J5Vn0/7QfQeE
 t4rqkiEO15iaqH0Q0DgLpkZFPeXFYznr2rXhcp+vR39NvzH6lJ33e2TUupDpYKBJ
X-Gm-Gg: AZFdTZeQMhU208A9wr8kraskSwduDzzskanSQ1gff2VZDxQ6aKtH9WTnNQ9Fz/G3oFR
 GHeL2sTCYvqs0im/CIMWEu3j9Lo1mIed8r5r7hc3xyEcltk/L5FjIM0Wr9b2j04dBZq7un7H9JY
 pauYkco2i6ZMKk/KrAOD0Mwu99RFenGH2cJrBajagl7zkIYHALTjAUDFvmR7machVKJr94cfX7Q
 9fyJjv0dyKuGPaCCq7vcWjiRP+yi/tRPk1FgiWFKIYPxGgAAqHhFaOQnjabqluVkyU62+NFwN2M
 mzx/Z1oUuRw5B5Oi+leezv8Re89Yb8tTFSXcL+Gx+2DRTey1cWq2mOO5O+VHlZTL3hOJt4GzK6R
 QXskSMzFMH0QQJ+XseCdNAHYCoreu6eHf5TlppOFiacPnhEvldiLxvpPC4n89zqwQjXPuO4h5a3
 qZiigToHSRzIQdFKmblrYDcyaGaPWRNDsoiGWQ1UO48xB08aagqGX10nCGwU9Ued5GCX+sGGcRr
 eBFSg0hhBmG6FslFuDdbu+YtAyrxtFwNnduvd7vrUHBbdvpOTrJMz9/ATx4Jz3jVWT4xPebJxyD
 JvAAKruHpenOcdIY3s4W6LZivtZb3EErkqE+ljpWFB6SQlffjqg7+LJxRGCKt7SazbSG3a2kUsD
 fecrZunrsCEJkvPMMDz4NPSGhsoqRyGkp
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b41c95e7cbmr41233418a91.48.1796198938139; 
 Wed, 02 Dec 2026 00:08:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b53479b149sm27891374a91.6.2026.12.02.00.08.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:08:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/misc/macio: Convert PowerMac devices to Resettable
 interface
Date: Wed, 02 Dec 2026 08:08:55 +0000
Message-Id: <20261202-macio-resettable-v1-0-29edd4e17400@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKGbm5icma9blFqcWlKSmJSTqmthnpZonmZpmWZiYaAE1FZQlJqWWQE
 2MjoWwi8uTcpKTS4BmaNUWwsAtMGI9nQAAAA=
X-Change-ID: 20261202-macio-resettable-87fa7f99f480
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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

Convert all remaining devices in hw/misc/macio away from the deprecated
device_class_set_legacy_reset() wrapper to the ResettableClass interface
(hold phase), moving towards removing the legacy_reset callback from
DeviceClass once all callers are migrated (as noted in
include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/misc/macio/cuda: Convert to Resettable interface
      hw/misc/macio/gpio: Convert to Resettable interface
      hw/misc/macio/mac_dbdma: Convert to Resettable interface
      hw/misc/macio/pmu: Convert to Resettable interface

 hw/misc/macio/cuda.c      | 7 ++++---
 hw/misc/macio/gpio.c      | 7 ++++---
 hw/misc/macio/mac_dbdma.c | 7 ++++---
 hw/misc/macio/pmu.c       | 7 ++++---
 4 files changed, 16 insertions(+), 12 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-macio-resettable-87fa7f99f480

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


