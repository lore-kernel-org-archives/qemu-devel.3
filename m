Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EB8606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdmcxGfQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYukX-0001So-Qz; Wed, 02 Dec 2026 19:32:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukK-0001Pz-NM
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukJ-0004BZ-2T
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:32:24 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cd6028ff33fso7037193a12.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257941; x=1796862741; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OvSVWkxJpD3i3vTlK+TbuBY+whjkqo4JS8DvpC8NlGU=;
 b=qdmcxGfQvjE4HgitngdJEypnUuOC+bTsU67gTO5fzJnQ8mWB0+HDM+GOyvkZlj1M+/
 h3ZhzZxdo7FLnupOuWw1sECKtWmsPO9E/tfOku+I5CNEoQFvjxkaUWcnBWY7POwrU4I3
 w/MRvnCcmmQ6cyniQ8swY5AZQvsTgUcIvRxkqkC9pAJtd8PZ/16PQ66hif/nPw8Lkun3
 zAr3COAs218HJVneuw73g6zRl/rGdonyokHMdBugiVI4QxA5bvBkRANM3fxdM7SAmCKs
 NiaqPpZr+Pnv2ThG7hacYWfH9IETWLjAgFoy256HEcHGyyPq7W7L4tYUVBnjvnRO3D06
 J7jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257941; x=1796862741;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OvSVWkxJpD3i3vTlK+TbuBY+whjkqo4JS8DvpC8NlGU=;
 b=zuxbGF22FJ2NhfOb5VxCkxVv8oJVA1UlEZnjJktFq/ZKN4nnCv+fbbqNRqZVXjSjoS
 nHuJaAionJlmkOAw3AlH1+XiCSJJ6UeWTZXRybzXsRgUBwp5sid/AktxvpmaxjnkAMTH
 yi9W8GLkTNQrNsSejir0JoOg6UiPsPx0ZBkLwFQlQ6owMXT0vnCrIJOekP12TcEPM3LB
 vKhvs4+OPp68mdwrwLbElSwW9Wo/VOdNA6+HfMwzhG4Rmqr40pxDbAznap96jT2T9dVA
 9ksBO1xoHkBJPOG/HStZy6I/ZvgM3tARzrqIyRVbePPFoPat+HvGJjTg8He+ZCeOBR2T
 IZaA==
X-Gm-Message-State: APuU4Z92eKPQaAJVX9QqxRTeav1Lt2Py4r/KWZHtCNZA2i/dLqIKLyJ3
 NVr/bTrTWZ+bAq5bVv4UOXEvPhz+HpjtsyA210eaZupc/CXxHNhoknOclYCLadYW
X-Gm-Gg: AZFdTZdOklPRG8HCaBWBArhIi5Y1arE7PSTlmYjWK/5p1Op3obMW6bp9ALU2FAlbbSJ
 fpKqK1jbZv2omVNBPcg2O8MXsVyybTsJ0DQj56re6FjW+Io0owypT0Zt54bgSiMC5JDyVw6DkOu
 NIKtwnO+zGjSBBIYdIcr1X7Tx/cOrCtqcbGHBZFWXXv4bqYVSRLWJ9Yes+o6ff+hYPBGAdB1HS+
 9R8e9ApwgRCX67TAWdgKl50jxkdCIvO8M0kBuzPhHxjBU44JtK/nIPN0Mce5zwMmZo18VPZZTeE
 pAflaDbLwJOitBAe7aGHsnvA32nicg/md6hWsDuYdxAhSXcZlNrctnYxC7IEbsGNKM+KVVtNN2w
 OpIs0ic/hXAxG+isBqBGY5aiDnMg/SK/HduFzlByyPsA/T8EHk5H+RG9gDbW4Q5LaN8henqEo8X
 X3iUTK+xRO0LaMH4UncFeWOp6710jTZ20AlWW+OPbFCfq31TgnlTjDhbgIMv15iimlInM1ie6nY
 9B2xbkgkIAYuaWrDKeOhKlDs5uxVbi+HuuA0+fD4jZ2eTUNgnrB+3DsUlDO64kdKlWTffEWw7ae
 hNsu9mwXu7ms8V/LUsIV1TJ8AVYi8Co5Fpdq47+EHujkpEM10+iuUKPi29anUJepYs2K+To+Qmz
 CUHecV7YEY06kkHRMNC06kh0AYmbzCNA=
X-Received: by 2002:a17:90b:388c:b0:3b4:1877:8d35 with SMTP id
 98e67ed59e1d1-3b41c975320mr43566647a91.52.1796257940818; 
 Wed, 02 Dec 2026 16:32:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/net: Convert remaining network devices to
 Resettable interface
Date: Thu, 03 Dec 2026 00:32:04 +0000
Message-Id: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTtJmRoXXIW4KOVHh5BqOpWYE
 O5uweW3eG8jQ1YYdc1GGauavlJFe2koPkN6gHWsJnFya8V5TiicYSglDAtYWHz0Ybr6MThQzd4
 Zk37PZX//2z7DjFiOD+37D+Ror5l0AAAA
X-Change-ID: 20261203-net-resettable-2-23c3af43da0e
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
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

Convert the remaining network controllers in hw/net/ from the deprecated
device_class_set_legacy_reset() API to the Resettable interface, using
device_cold_reset() for software-triggered resets.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/net/allwinner-sun8i-emac: Convert to Resettable interface
      hw/net/allwinner_emac: Convert to Resettable interface
      hw/net/imx_fec: Convert to Resettable interface
      hw/net/lan9118: Convert to Resettable interface
      hw/net/mcf_fec: Convert to Resettable interface
      hw/net/rocker/rocker: Convert to Resettable interface
      hw/net/rtl8139: Convert to Resettable interface
      hw/net/smc91c111: Convert to Resettable interface

 hw/net/allwinner-sun8i-emac.c |  9 +++++----
 hw/net/allwinner_emac.c       |  9 +++++----
 hw/net/imx_fec.c              | 10 ++++++----
 hw/net/lan9118.c              |  9 +++++----
 hw/net/mcf_fec.c              |  9 +++++----
 hw/net/rocker/rocker.c        | 11 +++++------
 hw/net/rtl8139.c              | 11 ++++++-----
 hw/net/smc91c111.c            |  9 +++++----
 8 files changed, 42 insertions(+), 35 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-net-resettable-2-23c3af43da0e

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


