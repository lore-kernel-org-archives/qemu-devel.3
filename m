Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00D5606A32D
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbxUcTIA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLcz-00020r-Ch; Fri, 04 Dec 2026 00:14:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcx-000209-Tp
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:36 -0500
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcw-0007IM-AQ
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:14:35 -0500
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-cded3aee68bso296244a12.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361273; x=1796966073; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ht1Qb+gu8P4nAWuXnYVn5Q+T30G4k7RHaZQySEP/NJ4=;
 b=MbxUcTIAlj4AXc9KluiHx6aB3I5lKPQu0Zdc9Lyt+A1iAd32QU9JCNOOSD7E3bqJLt
 8Yk5ZihA44FvWEJG/SluwrHRkBBL/+KWYiBbxzBek6tNS5u8LQrjTUEVZD7ZAHX/6VSh
 Y02yXfXGrBNcHZlRjOf1d8RXYkp14M6PZT6GmxeUxCtRfYHzecGZe6rwnKFI3F5yAlIS
 Y6dZWV5siokTWu9SaDxkWgprKeT9XcnR4R1yRp3qknaByvYpEnDILuEDj2kVcH/MRU78
 as6PHMBJhtli+DRcqrUiv74r7LIhVOWA0+lUHaCQsj2ZjUSPGnXj77AVp4Il3op/QfYi
 ZbKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361273; x=1796966073;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ht1Qb+gu8P4nAWuXnYVn5Q+T30G4k7RHaZQySEP/NJ4=;
 b=AgI5Md8HR8mpqVAxF1kWubFABZaQPLIgLB/tsLB2rA8SAi/N+LPQuUL9FQwdLyTMbW
 NK1t8R6iqMw9Cpw5NBuqWYqy5HeDiWtHRJXgjuF4u+y2P5Xvun0MQkPlWv4TN1l2PLJ+
 aHc5LG0jyTE0khX5jM8Yowwc4u6NJ38C+Qda8QPYBhPM7ySz0Ck4QP7b38hTUBAACZPZ
 qw/Q8HaAdJsW1kHC+HfcPqKyMU5ClMlV+VQSbLcJl5+K3hD6oGMWn6nSy5uBXopDV9Gn
 wxQeKosHNqAER+ArN4kYrKxr93vT4Al83IMp/BifKmxhxHcHvCrHZJwadU90EBkeu6mX
 4xFA==
X-Gm-Message-State: APuU4Z/AMYzyV8KNoTCms/j5QOr//ZPOv5lOIpQpw83ruYORadKsVZAf
 QBEiCruxHyvxpYCLA/5+axEZBkDaic/L2Pf38k9RQnmcGVWmEdvSuhVXJpfY9bOlhPg=
X-Gm-Gg: AZFdTZcgR/KRJGWocOWaWrawf7L/zIiSPxlagp2DAHzYUyHe4QT1sZqGJt04YWWh2w8
 Km4Z28xYHP/DD4g4mlSJSjMFRRbu+24GjHXA2uWx27N7wM79tDAb25j1t0rAL/DulpSswQ50Xz2
 SD/gb9HRiyjHb6/bjuXJDVetoHYgP8joyYflldifkM+MBlQkdZOy05cfxYZQOdyfyavKKMD/kqv
 Ie+3baWEs5aUjKZcbM/9sTEckgRnvYNx7Pkyyp2GoXuxbrdP4czGjmcLE+IK+1VQQnHUiB0MLPx
 khv4B+LAFVYJLqmTmsZS4jURFFbGy4rg+voIJLAx1pbs8q4UJPZAMUBEcRPZpJQn9K3lns+PIIl
 8ZzK2NE2Y1kB4bIpoWGgYHD+6ZmMid7za1XbCX0lIStQ9cCppvQxe7Nmfgcf8IehTkWzRIe363K
 SM40i4n8sviuDlhIE+VeCFVCZ9538ESagXgAHut5T8PrREwH264m3sqBq6JpRs2+dGlWygPFXph
 tf+5bFGgilWTBR03+WoyTqJOWeQCutkFlCCdQHJutYCWhhxMAJ5tQx6y78rxikeRt9uxhXF/cnU
 2FcIFlNR71tt/6NrAa3MA/3M08YGIbmqrjOqmUtbm3K3ftprFBd24tHR16nUwDb0+u1Jd4DPpKD
 jxEJoFObpM65voWcDOS2+PSYCmbHuWXI=
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b5e069b3a6mr536777a91.41.1796361272518; 
 Thu, 03 Dec 2026 21:14:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/11] hw/misc: Convert i.MX devices to Resettable
 interface
Date: Fri, 04 Dec 2026 05:14:24 +0000
Message-Id: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMBBE0atIrw1oiEK8irjQWGqLOkM6iiDe3
 cy4fBT1LxJ4hlCVXORxsPBni8jThNzUbiMU99GkM13mOjNqZXHKQxBC2y1xXk9l4HpTWG0LYyk
 +vx4Dn/9q3byWvZvhwi9F9/0A0ulX+ncAAAA=
X-Change-ID: 20261204-misc-resettable-imx-4ecd45929549
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert NXP i.MX clock control, system reset controller, analog, SNVS,
and RNGC devices in hw/misc/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (11):
      hw/misc/imx25_ccm: Convert to Resettable interface
      hw/misc/imx31_ccm: Convert to Resettable interface
      hw/misc/imx6_ccm: Convert to Resettable interface
      hw/misc/imx6_src: Convert to Resettable interface
      hw/misc/imx6ul_ccm: Convert to Resettable interface
      hw/misc/imx7_ccm: Convert to Resettable interface
      hw/misc/imx7_snvs: Convert to Resettable interface
      hw/misc/imx7_src: Convert to Resettable interface
      hw/misc/imx8mp_analog: Convert to Resettable interface
      hw/misc/imx8mp_ccm: Convert to Resettable interface
      hw/misc/imx_rngc: Convert to Resettable interface

 hw/misc/imx25_ccm.c     |  7 ++++---
 hw/misc/imx31_ccm.c     |  7 ++++---
 hw/misc/imx6_ccm.c      |  7 ++++---
 hw/misc/imx6_src.c      |  7 ++++---
 hw/misc/imx6ul_ccm.c    |  7 ++++---
 hw/misc/imx7_ccm.c      | 14 ++++++++------
 hw/misc/imx7_snvs.c     |  7 ++++---
 hw/misc/imx7_src.c      |  7 ++++---
 hw/misc/imx8mp_analog.c |  7 ++++---
 hw/misc/imx8mp_ccm.c    |  7 ++++---
 hw/misc/imx_rngc.c      |  7 ++++---
 11 files changed, 48 insertions(+), 36 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-imx-4ecd45929549

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


