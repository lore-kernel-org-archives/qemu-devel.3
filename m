Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8281606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 05:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7QloeHG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZLmT-0002EP-Mc; Fri, 04 Dec 2026 00:24:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmR-0002E4-BD
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:23 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLmP-0004Nf-NK
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 00:24:22 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f04b676219so4373625ad.0
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 21:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361860; x=1796966660; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XiNGyvbcMF4doBzf0SW29mZMA0GBvQlDn5yodB/jsgI=;
 b=F7QloeHGxhYu+kCyPiiaz8D3QHXQ6HLjAQjy3lzJNmC2gBQ0i/RxeLhrlgNA8aG30b
 4yYjQlTbgU8dTQiZ4EHYY9eloJKPC4tPvTDZjMW/4yocCG2jffMtD3GJ6+P4QRmSDv5Z
 gqRyFDjYXRDGoIyGqdp/uSwvRm/V4CYV4MXGm+BzYRECVsKlS+WDhFwHQUa0BJ5d6xGn
 JU6WuFEO2TVg6FHSFQS368IVXDz4758V8GzeilUCP4TzjTmFAG2tSZvr9BjcpqB4etv8
 W5Xt0V+GXKZBitdnjvt3J3G+TGo4EJoQrPmpOTqFeh/rXSzOq/J+P3KKk/JX13Mouhhv
 4aVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361860; x=1796966660;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XiNGyvbcMF4doBzf0SW29mZMA0GBvQlDn5yodB/jsgI=;
 b=bmkD8TqN238wAMBzjKXJdRoEpy4effdmSlLDnGMQsgL8dzcFqBEycv6li8zRtVic1k
 ifmIkSb6HAKd372/drdGaBCAkrIEzcr7JP/+WwN9FQKf0DbHd/BGk2Flx/WHDV7iJ5kK
 OBovZ1OghorUwl39i2lh+bYrK1ifKV34wDp+NqVZPO+Wmwi84SrOY7NjR8DgYs8ssvFs
 7JhyX55LkA9pjFZOWgmqPkpVTJT67qzicsudwjigv+IHtyNzeCt5zqWbaROijFJoRiqJ
 vKpQYRSPvHw8FZVBmpjB+UcBI0J0fRn/XBzldEzChke5qDVLqnSqgkM8Y4dygw9NL0hG
 S42g==
X-Gm-Message-State: APuU4Z8BCBQndvjxmE80hUxI4k8JFFMTo4ZN4HQnO+Yu3SDXpYIXyNv2
 qGOuolXSo+AF1+AW4MkBRzDSKGOoBvhENWF4yNZuUfQ2z8ChpCQMPM0b
X-Gm-Gg: AZFdTZe3p9+l4QR5QgZXxIQorlADoA1hsJ9QnTlei2p0l+cLL8MTNEE1N/WJj6vrYtN
 8vS6DeHWlgUpDt0/+S61e806mo/IhG9orDiICItsGbXDjq6pIviP6I89aj/ODEPJKfb/tVU6ARi
 QY7mTHDbPlQO/SOrkmTwINTkAbG4vnd5DMaqQ3I6wvvYL4TsAZugZGOPOUCsj1MkUFSYMpGDu1B
 8r+3oCqVdJxhUfwyq9dhLMryYQdgGCT4Aheb/ih34nr7SQKt0NoraCEo2HKQI2bdrjXBNElKilD
 rc+HXCD5iHNUL4qszxlAeGV0+s30Ri1ME+OBmbqPamOUSLlvitXdiy+x9/pd9ZLJSUbD/LN2QB3
 LTkTYBchLU0qmoE+His1PVEsZc/YJ42H8ymAYAuquOUozOQ/yc/c+dF+2tos2pmMjbQeHhRHAMI
 02PNqXI9GQ8MrUPFUxjDVOb1PfqfAM09TyY0lJa13QK6WDg9ogAP2aq1QU35rIzly2U8K/2XJc/
 iv7t3/3BxAPeBlYR/iZZ1q8uehs8zLWkm8kRqkmtAgkZ3Hc71khAW+O+0LEwXPy65VQLRfYegUS
 Xewrde5XqtqAYnn9svDk9ozGbLl3nAzJ8c6LRsj8j2YbFCI4+7Et4o0lM/E+D3mHITvAzd2sCWU
 /RAWkii+aZs96p6g1wQVJgVO1BvHx7b8t5wc3sMOvBcrZEbM4aOV1
X-Received: by 2002:a17:903:11c3:b0:2ed:697:884b with SMTP id
 d9443c01a7336-2f1ba12d025mr8364395ad.12.1796361860312; 
 Thu, 03 Dec 2026 21:24:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm4817805ad.26.2026.12.03.21.24.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:24:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/6] hw/misc: Convert BCM2835 devices to Resettable interface
Date: Fri, 04 Dec 2026 05:24:11 +0000
Message-Id: <20261204-misc-resettable-bcm2835-v1-0-daa700c7ce0e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw7CMAxF0a1UHmOpMR9RtoIYNM4rGNGC4oCQq
 u6dAMMzuHcmRzY4HZqZMl7mdp8qwqohvfTTGWypmqSVXZB2w6O5coajlD7ewFFH2a+3jE4TuiF
 JUKVaPzIGe//Ox9Pf/oxXaPnuaFk+FFFnAXsAAAA=
X-Change-ID: 20261204-misc-resettable-bcm2835-e9cde9fd21cc
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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

Convert Broadcom BCM2835 peripheral devices in hw/misc/ from the
deprecated device_class_set_legacy_reset() API to the three-phase
Resettable interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (6):
      hw/misc/bcm2835_cprman: Convert to Resettable interface
      hw/misc/bcm2835_mbox: Convert to Resettable interface
      hw/misc/bcm2835_mphi: Convert to Resettable interface
      hw/misc/bcm2835_powermgt: Convert to Resettable interface
      hw/misc/bcm2835_rng: Convert to Resettable interface
      hw/misc/bcm2835_thermal: Convert to Resettable interface

 hw/misc/bcm2835_cprman.c   | 28 ++++++++++++++++------------
 hw/misc/bcm2835_mbox.c     |  9 +++++----
 hw/misc/bcm2835_mphi.c     |  7 ++++---
 hw/misc/bcm2835_powermgt.c |  7 ++++---
 hw/misc/bcm2835_rng.c      |  7 ++++---
 hw/misc/bcm2835_thermal.c  |  7 ++++---
 6 files changed, 37 insertions(+), 28 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-bcm2835-e9cde9fd21cc

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


