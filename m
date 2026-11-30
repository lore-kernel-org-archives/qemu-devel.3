Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CF1606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCuovMoe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXt2I-0001yF-9L; Sun, 29 Nov 2026 23:30:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt26-0001vh-JM
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:33 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXt22-0005IX-La
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 23:30:29 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3ae6b4c669fso8324017a91.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 20:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796013024; x=1796617824; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dl1c2DNnGObpq0k72izg28heD7T5Gj+iEz1p0XRZqEc=;
 b=uCuovMoe98+m29FgdLT3imMDyxoDrexshF8TZvK5QJRM94rNrglenRzMIjsFjSkyWM
 81Ob2dde9L/bPzVSTbPDfQLjiAy6VtU6E3Rk9Px3gDBW1wHWbwEM/5cISZqINhFOVkvs
 Pmx0hpANyngfZHLqK5kBdBOoIAIlYId/SLZLd7XagBUOFbARi+Ngpa2fdBHNubw+MFtv
 Mb/4bjpYNXAjRgUHmeoivIk0/By+iR+syZ23xRsaotzN4+ZUN1+hR8DkZRZNp10iQh0W
 H2gPQkdDCxIFRns8su62IGZwwLnSmWoKgbdhJ5WRbDVM8AoPMLB3SEBZjBbntbtxwCwC
 3Mwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796013024; x=1796617824;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dl1c2DNnGObpq0k72izg28heD7T5Gj+iEz1p0XRZqEc=;
 b=QUScCDoji8IXRAgeJ7RZ4i8W6DSqtCnsY9p90rGBdTdBojUEGkh4XDaSQk4yzLd+Mu
 VCzeVup+haKfxlR+rWJOYo3DvtJ+PdxQUQN+hGeOybVNdUyQ4ne9R5sEBD5bh9ddFpaZ
 mBaH6G/nZ4HIuT16ARcLyDshVOvYjybVtelck1fqBvZHVkKyszQA7qGzYeJO7dUM4SFt
 dlFU2RnyGpDFC1GCT4WbLUpLAI5sXJ0MUAATe5epPRzuJl6lmP9tuxju0SZNvc5aRuit
 shpT9Z4PgnAFBocIcAu69NgBxyu4nVYkvvwx3BiDWguXxYZ4NsD6F9I3mBmodaItcVRh
 derQ==
X-Gm-Message-State: APuU4Z92MJWL41/4pdduKshCTWsgQ1cJJQhD6oxpdoFFpit9JHUeXkQM
 Mc4ezd7h4SRLQYbCn1uj8y74V1uS52bi5XKMrOapdF5XLF6iIbe26JO5LXoHL3tA
X-Gm-Gg: AZFdTZev2eKHH1n5aKfXIhjvVkeGV8wNXwf1bhh6JmjKMlP64EEK2YMtSOQsIXSDXp5
 WoDs34NWRDfv6g4SKBBltuzYypWAh+FKUSZoEqG/v9YOaNSYuB4AxmFyRsqJK6WrxX8F6UTnLN4
 KDWkFY0Mq/ohyO2g4Tr4Y40pMlH08I47Rbqy2AN245lmA3jLQZnX+Owase2fYdxbUru5EYUGaUq
 LDUBLrnLtXQca9Xw25ObM+7msJOGVFFLp9jX1k7nJhH/Cyf1eL+xVLgEJN9nm5pWBBCt+LC1Mld
 M1yF6OX8O2J3vLSMHJqVDV3dqbG03vNGnTe/nls/lGm/j0P1FTRHtibtrdBacRv3qwbVCzgHFzu
 YNag+XBM8+Sdax4TwN61nFx4+NO3e+nlWNSuUiY3132SoJef/Ss0DPSqiyD8R7HodBvV3z3XI15
 axMpRuS1x9WJysrZedzy0UuRWvnVRDYd3CkRv+FZi78PDg4M1RRWezXNr/Gj6oS0Is1/WzOBosF
 CUF52V4Xv4aXGtN8/dT/Vr9/a40826Mxj3AZJdakPswORcUSDO4RJTahmq2ym2U3hg7mvw+xb5I
 R2PpWGQIZC3dlr5Bb8vvh4pyUx54oAxFsp/8SmkO7ljEAcqfqe69MqS6G8LD/XI7oo5oTcbFYvM
 qWkrXf0C4s3k2T9Vy8XIjViozJ6vYcEwK
X-Received: by 2002:a17:90a:e7c2:b0:3b4:f983:e52b with SMTP id
 98e67ed59e1d1-3b4f983e5f7mr11796379a91.5.1796013024174; 
 Sun, 29 Nov 2026 20:30:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b40f4312dfsm52269511a91.3.2026.11.29.20.30.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 20:30:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/6] hw/block: Convert remaining block devices to
 Resettable interface
Date: Mon, 30 Nov 2026 04:30:21 +0000
Message-Id: <20261130-block-resettable-v1-0-4abdcf28df01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdukHRqJXsW4oOUHBgmYTjUmh
 LtbdPkt3ttIkQRK12qjhLeorEuBO1UUx3YZYKQrJrZ8dq62JsxrfJgERc5tmGFqe2mYvWPfeyr
 ZM6GXz295u/+trzAh5uND+/4FQKo1oHQAAAA=
X-Change-ID: 20261130-block-resettable-3097224124f4
To: qemu-devel@nongnu.org
Cc: John Snow <jsnow@redhat.com>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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

This series converts the remaining block device models in hw/block/
(fdc-isa, fdc-sysbus, m25p80, pflash_cfi01, pflash_cfi02, and swim)
from the deprecated device_class_set_legacy_reset() to the three-phase
ResettableClass interface.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (6):
      hw/block/fdc-isa: Convert to Resettable interface
      hw/block/fdc-sysbus: Convert to Resettable interface
      hw/block/m25p80: Convert to Resettable interface
      hw/block/pflash_cfi01: Convert to Resettable interface
      hw/block/pflash_cfi02: Convert to Resettable interface
      hw/block/swim: Convert to Resettable interface

 hw/block/fdc-isa.c      | 8 +++++---
 hw/block/fdc-sysbus.c   | 8 +++++---
 hw/block/m25p80.c       | 8 +++++---
 hw/block/pflash_cfi01.c | 8 +++++---
 hw/block/pflash_cfi02.c | 8 +++++---
 hw/block/swim.c         | 8 +++++---
 6 files changed, 30 insertions(+), 18 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-block-resettable-3097224124f4

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


