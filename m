Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B822F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCVH7S5O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYPOO-0000fg-6I; Tue, 01 Dec 2026 10:03:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOK-0000ds-G2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:36 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOI-0008KR-8J
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 10:03:35 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so1886169a91.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 07:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137413; x=1796742213; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VSwiHqtpaTNJ7Fdmz5M8n6c5EVkg7SimhJFfPo7o+zI=;
 b=LCVH7S5O8XN5slGEg2Z8QprzNYqQse7Ry9Lv9VmgQhUvvoGH5nAsVhEOcTTl89Dyb3
 q3pLMkXnAyReaaCBrbh9uJirBcEZiEqBJ2xzcxngCFlaofygPaRGz234YotPN4QEQXdg
 wWRlTQsA4aKE56/0QkHHnz5BNi1roIjRKnrX9tnnW2G0PgXHBOePZ+JJjPwro/3tQ2P/
 aH8PbhM9bXnL7fKgx86D+SBHYid6qmI6wL/pIGB3jwtoYseH3l9lhmGuJaaxAyDucBkm
 wzTf7qKDirh9Ihr2fklPv7h0C7KNYgk6B9FzYMPQeix3NwlEUaY+BSCMKnYLGLL7Ja9N
 x9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137413; x=1796742213;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VSwiHqtpaTNJ7Fdmz5M8n6c5EVkg7SimhJFfPo7o+zI=;
 b=TP2gOu5jqmXmSJYXE1IziB0RN4xMHUCiZBMO8IUR4W8XxP8Fl6ixxN9nukolx+aqKV
 sGoE1hdWMeeme9Dic1ll0ayBKhNW1htYkSqNzSzdc/ic4yKWBPb5KVWocnRlsoVQvDcF
 hB43x3V6DKbsqw5u7u/0vEY7lK2b44jIpTpNPqeSDJATrXkzxoql+1yyeIYX+3oqvk/5
 aKQZzu6orM4qLi2HNlGfTLQjLfjKHiFmNMG8LUxFlHQ8tIqoY0PuzJfdaUMXBweYS3QY
 wYnzIBIm46D62qWJwvm1gH5ilbhjHIbbLE/hUGzh1gZ+8WBAw4SG0ftIlHr9YBPcmZQA
 JLpg==
X-Gm-Message-State: APuU4Z/3e2YaipZdglM3WUQObfl88uwVi/lyrc68KdHs21C045bEuYIT
 8vLMcQJts4TBYGF7jYL83j5q2La9X8hqIjEeMJ8CMiC/fcdclUWyvbyu
X-Gm-Gg: AZFdTZeCxu/lphv5OzKWJsitRxU0Flbrd+mllfgPZp/AaSJfsKc2/1Zp4YtaahO85xZ
 JcYM6J5VP4sLgGsPIvG5wJLIAIBAY+Yb+2omZ69/PrJyb3ZGRfJ6T4Gz4dHWJfeHs/Bks2su76r
 ma8cT5uDsJKcoyV/znbnV4rbBmcb4KDnhTxI4R1wONhYv02HJErQF6wjqBW6LmmSybo5idujIZd
 6kwJiZDvh1LVuk2NZdHs98/5M58pYSB79+iCL3Jnk5IOBfAqWyk1k3M6JjDiBZ7UUIKxhKPfjiQ
 aAfnhofZDMKr1bLhclV/tRyN5PPegoodJAGDks3Pt/G1dbI4tCoHTC1OJ6NGs5riO8hHEgXpSI0
 2xG7SVpK+vvWbOZXaTYmHzxbrpWyZSm3E2Q4qX6xIOLavm1GLMXDBi2/x6GjquTOh3Jk2C+xN6B
 +MFm4GG54F0JkMCL4lxH6149//9S9vVYhR8K7AhYbdMos1EfVhltrAyrc6KB8Doa/tLWIItXP6q
 NrXxAZizCShGA806UUwLkvshRt0SGb/FEuGawfyEWlYzZJlIXyAgpdEpx/b8ELIL9I37HkqZe0N
 tEOMjBQ4hj6cs212Toq64jVjkDdAL3nsOfxgswgYvgeRUAeyuDlcJYKHEbeZ9EM/v0iIRUYygJw
 OUExAnGLstvt73H9ASLt93nHy/0IqgOZCJ7MDz7wULHXGWBXM0oiO
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b532db0508mr17078747a91.53.1796137412621; 
 Tue, 01 Dec 2026 07:03:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm29133768a91.1.2026.12.01.07.03.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:03:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/nvram: Convert NVRAM devices to Resettable
 interface
Date: Tue, 01 Dec 2026 15:03:30 +0000
Message-Id: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtIgkbwKsVF2vytI5qWmViE0
 rub2uW3eG8lhTCUbs1KgoWVp1zhTg31j5hHGE7V5K0Pzltn8iLxbQSKUmL3ghlCugabEs6XSDW
 bBQN//8v2flg/3RN92T+0bT+mrjjcdAAAAA==
X-Change-ID: 20261201-nvram-resettable-f6d760dde45a
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining NVRAM devices in hw/nvram/ away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), and drop the empty no-op reset
handler in mac_nvram.c.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/nvram/eeprom_at24c: Convert to Resettable interface
      hw/nvram/fw_cfg: Convert to Resettable interface
      hw/nvram/mac_nvram: Drop empty legacy reset handler
      hw/nvram/nrf51_nvm: Convert to Resettable interface

 hw/nvram/eeprom_at24c.c | 7 ++++---
 hw/nvram/fw_cfg.c       | 7 ++++---
 hw/nvram/mac_nvram.c    | 5 -----
 hw/nvram/nrf51_nvm.c    | 7 ++++---
 4 files changed, 12 insertions(+), 14 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-nvram-resettable-f6d760dde45a

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


