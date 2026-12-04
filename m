Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6426606A32C
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh+ABs/5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLi6-0006mv-NZ; Fri, 04 Dec 2026 00:19:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi5-0006mh-82
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:53 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhr-0006bX-1a
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:19:41 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso5744695ad.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361577; x=1796966377; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=i5SdMM7O29/g9LzfKX3S/nIlxV5p1nvBHplhkoVHWSE=;
 b=yh+ABs/5gGGbfsjkCAjwU1f2yztCuPZbcACTdAooDFXT6MAYFhNtBulPD/TXObMl0m
 BTUXTfesSp3paKmS1qjD039GaCjyO0dsKY3HwxL9wabAW17pV+BLhQuM3vFRpJMIs7iA
 0FIdss39pVRgeeWb+aNAtK4Nuljg3FfO+fYS1UkYHjmHSlHjh9X3Q+OiYX4zKjpufx1H
 IfXGrC8esx5PSaMI/sZboU7ksjWg12GV3lBufbf0b+FnYC++Rrxcw0+3V1mdLQzWN9ti
 TYHiGSY8uyDEF548avLP8iZ9SHXDgw2M6i/AEgJHjdIlN06GX7s7ahcZJ9qSlBPI6GBe
 BgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361577; x=1796966377;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=i5SdMM7O29/g9LzfKX3S/nIlxV5p1nvBHplhkoVHWSE=;
 b=aYu7eCQ/cLUCPLK3zgm6ZmF+HVd1fziNKTyyD8J7P/kvKKnfecdGoG1wUZ2dxc1Ck+
 I/H4Kxm4o195kTEW1sC1CzbA+dWRwdOBhMFYSqIDHD9rjmRxGGfo9YXv2/15izWw0vZo
 PP+Jsrjl8Dd1YArjvi2hKuvTiV53YzCXcH8jbj/c/jZ5HXiQrei2G1q7zpKLDCciGS0S
 pxpDB+m9gDZfwlYcVlWJJb3Yz8iMqrlrYwVJnw/uYZKZ2AU0q25D7BuIAhDvSaKUGBvt
 CqeumI2v8uoPetqLB5Vx4mlnHSruO5q06c+YkD7sBmV7VVjj+PnhsfwNvGNb6VNFCcZs
 Wobg==
X-Gm-Message-State: APuU4Z9BtEMm8adnDwCXSCz1UT1wE0SvwTDZbAg9yI1OXl6wdx8P6Q4G
 8K09mu7znGwNDFvXdBGNLQd0ednXZLsN7BI1JySfbDdIzGf6JQWmls70
X-Gm-Gg: AZFdTZe5Il0dhaXdJkgImMNDsTBigcGUfBBKq/8EjlwaXDXerXfsEk6yvCXduRF1mA0
 yIgBCV6O/zsoa0QePhKHguHXC5I02Tdswycfup5JYnCJZL98dZVUqBa1o1y5JuaDaUo6rTIoHIn
 n5/c27XkFD454BoHAQiJB+JBsGmyT5SMNkjvoKe2dtBnZW91Ii6WxBhTBRR2kMwZWnpjR0AEeiE
 aA1jmTPE42aiLWHuKvsfbI3kMuLcyqUaG8zLZyEASzijqNvkOxXHOD1JdMZeeDil7htx+LqZSQV
 HQ84Y8GVKb/ztBKgnVN8AtnOjnkGyaWaHYSGIDX/hYvLNKA1YfHuqgljeHO98ojD59ol6RTBGIH
 9W28SHn4kjcE8tWX1HklCRjbZxmgrvpGJP/hOnDgkv5jbqI3UgRLTcikDsZrXMGLkcpQpdsiulQ
 tJoTM38LYytC7IZ6u4qfGONKJlOTtlo8UVFbtl/tXNH62PeMri4yKNpginG4ES7Y70i5mTO/Ii1
 P+8AkML64wkNT+WaqJWQn5qt19Z2xJSrY66M0D3IPm8LIW3RgqhaDqyuo+up9MBVnCka0j9s3Bp
 seEqDhkEMheeNuMOowzHMomZDpI1dXzvR8ckQGMmLOvttA7YlNWACCoroxRhFLNl/kCw+Eoksrj
 /4luG+jkO8XrnoBmya4LNkNyu/StH6bI=
X-Received: by 2002:a17:902:fc87:b0:2ed:ebc:460f with SMTP id
 d9443c01a7336-2f1ba1903edmr7907755ad.33.1796361577303; 
 Thu, 03 Dec 2026 21:19:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/misc: Convert Allwinner devices to Resettable interface
Date: Fri, 04 Dec 2026 05:19:33 +0000
Message-Id: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTuQBqngVcRFEv/oSIwyk6pQe
 nejLr/FewsZVGC0HxZSPMXkXjvGzUDpEuoZLKdu8s5Po3dbvoklVhhaC7GAQykvqRXKLseMtAs
 TvKPePxRZ3r/34fi3zfGK1L5DWtcPmAYvkn0AAAA=
X-Change-ID: 20261204-misc-resettable-allwinner-0fbfec7a6e20
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62d.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert Allwinner SoC peripheral devices in hw/misc/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/misc/allwinner-cpucfg: Convert to Resettable interface
      hw/misc/allwinner-h3-ccu: Convert to Resettable interface
      hw/misc/allwinner-h3-dramc: Convert to Resettable interface
      hw/misc/allwinner-h3-sysctrl: Convert to Resettable interface
      hw/misc/allwinner-r40-ccu: Convert to Resettable interface
      hw/misc/allwinner-r40-dramc: Convert to Resettable interface
      hw/misc/allwinner-sid: Convert to Resettable interface
      hw/misc/allwinner-sramc: Convert to Resettable interface

 hw/misc/allwinner-cpucfg.c     | 7 ++++---
 hw/misc/allwinner-h3-ccu.c     | 7 ++++---
 hw/misc/allwinner-h3-dramc.c   | 7 ++++---
 hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
 hw/misc/allwinner-r40-ccu.c    | 7 ++++---
 hw/misc/allwinner-r40-dramc.c  | 7 ++++---
 hw/misc/allwinner-sid.c        | 7 ++++---
 hw/misc/allwinner-sramc.c      | 7 ++++---
 8 files changed, 32 insertions(+), 24 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-allwinner-0fbfec7a6e20

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


