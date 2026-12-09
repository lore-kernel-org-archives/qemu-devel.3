Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5A0606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfviXLQq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbOYw-0004FL-UK; Wed, 09 Dec 2026 15:46:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOYe-0004DR-Ki
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:46:49 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xbOYZ-0006KP-IN
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:46:34 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b5981c4834so12223927b3.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796849190; x=1797453990; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1LvpRBo+p50ObSDFTCTQ9Hgb2aP/6u9zEUeDxVsF+O0=;
 b=jfviXLQqkR1By8vsmEgBznG7Bwhs7nywouk3W9Iwx0uZI6IZhNM6Wp9frKCrR4DnDa
 pls77zlioERMm/sfYX6K2yO+f1AukdVz7p15D400EzY2JMosw8w7iLeOCgadE8Ly/kX5
 ozXszYYLV6rtBmNeqHklX3Gs6byh89TYZvUf2gYr7j3MyptL2J66+dzAvwUp/mHUzg0k
 EqKsCVfTai6fDNiKA/YXC+DFTgWWbyhu7j9BZJcDPul5lGCkhHnzl5Rev+genQguBjvg
 xU9iXi1oG1LoWfch8/qq/gtF6o/o2yXeA3+ni1+XTNuBjOIMeVJiMb4EBLRAlB0VLyro
 8fIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796849190; x=1797453990;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1LvpRBo+p50ObSDFTCTQ9Hgb2aP/6u9zEUeDxVsF+O0=;
 b=GnnVykeRg8+uYvitdYiVpn4XKLLFqGWYh9710OXd7RhDhrFz0FVKXMYU7XSkJnYfu8
 u0cHX81qlbOus5mwIMCSiDe0EkKIU482v43bf8xCnKkb12J0SEG88cjwdiPxbmTHT+/p
 urstrwMndvb6N3Y6MxTRK2vUAu7VWPiXxIqfC1uGE2xEFhvb7yh9yuJSFnFPVg7pzm8L
 vETEIdYTbD22AWc0vxV2IrBDwtHaGcgJpXNnOPZABADxcKdE+OOR3Yleu/QQ/Tz+ZD9P
 nM6g9MgqR94R3FymgspWL/QK+vLGDT2Up2Bg6zYMtIXZ+G4i6s89akh2o60t3IXevdwb
 2tdw==
X-Gm-Message-State: APuU4Z/ROneKj/L0n9dvW4sQXocAIW5lwHmHax5PFo2DG4h0S8eWlzLE
 kP7nq+NPMhSynAo2WF/qelgjvNZEJixdDYQrRNgkrT3mnr/VvdmpRXxjXtkuoakz
X-Gm-Gg: AZFdTZe67L7S6rZDEognebkg+QxJAn7MU6Sj8jjkn5g6PO48BRGdNtB7n6PEv6M2/W1
 Zd+cHGHfczIHYc1o/QyXRDCcz6711a+p4Ipb4iN8pZDtBu0YG7MPQ8bNYqMbRnKvdE9zbmkGr43
 9r955jTNGlxdKUcC5ZTOcGzuBW5vWHAmKOMxy+KDfYLBFN+me6IzMYeKn/D9sPiMTVE12vFOQBz
 pbOl6qTjTDnEkx5SJA1erwmxs7wc3Is3ArUEikqRUkEh4gJbrrKfpoy6Px6ydWeDhAkRkQT5Ep9
 u0ulO8wy0ptVNhmqLDWFUeMwFwq2x0k4Y+b3rxbcnqge/DFHw8FTIZE9IuUkjsnXEyQDmcVxkDU
 hi148h3gZSLJk1OjkEjSsHqlxh4DwuMXq2t7bp64B8NQhqwucXWCxGlYW1SNIbNN8OE8BP5fYlB
 jEpd7RpHKhJHPT7koxwSQfGLY2LYG3fIlUqz0vyLyJibQx97uYR5wi0mHcuWfKWXMvSUPl984Wp
 BkGAsm/KUw5vsxbsClcXvsx7URDGyCEAnfvA+6hawAgfWjDlPcTvCWyfabFMZo02rhvRVtjMjyC
 CTIZKoNjSakNvJQBPTutE8Kq+D/RaVC21EbyaczaiVOiXZohn789/WcpuWrYgqt6+/7XD+gTpBQ
 sP4pmFbTn81ksUnGVSlgHpsCR7BB4DRZT2YSsdprOqg==
X-Received: by 2002:a05:690c:e689:b0:8b4:c191:195 with SMTP id
 00721157ae682-8b735b2f0dcmr14055557b3.61.1796849190296; 
 Wed, 09 Dec 2026 12:46:30 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b73666793esm15061787b3.14.2026.12.09.12.46.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:46:29 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/2] target/hppa: Fix base modification of PA 2.0
 prefetches
Date: Wed, 09 Dec 2026 15:46:28 -0500
Message-Id: <20261209-hppa-prefetch-base-v1-0-9e93e3e10926@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MMQqAMAwAv1IyG2gjOPgVcUg1tVlqaUUE8e9Wx
 +O4u6FKUakwmhuKnFp1Tw1cZ2CJnDZBXRsDWRqc6y3GnBlzkSDHEtFzFSTxNpAny+yhhZ/V659
 O8/O8+OiPVmQAAAA=
X-Change-ID: 20261130-hppa-prefetch-base-2eb0f2b20aab
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Matt Turner <mattst88@gmail.com>, 
 qemu-stable@nongnu.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=737; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=lTPNoUPwZ99BxF3gUxq91hVnCYUgGi2ZQFWkMKjiHII=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIl96msfMMg/3nNk4oLR6aqZbe+KGguLm3f1nooQU36d
 vWRg//MOj6yMIhxMcwUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDxygeIqfHoJFZXFyaWqSbVlDkkJdfkliSmZ9XrJdfkJpXkF6gl5aZVpKRkV9UnAo0Qi8vtcT
 U1dHNyNDAxNLRwszJwtHUxNnZydDJzdHR2dXJyNLcxMDZ0tHE1dKcgYtTAOaabQ4M/0Onrg3ZJn
 mv4v8fcW6ziKOMTGXe+u/vhRSuurMiNKEnZgXD/+BdCsx9Ds1rozZ6RTxMd9JSS6rR9NcV+CcQF
 Nuu87CaBQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x1132.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

I found this while making a cache-model plugin see hppa prefetches.

The new test passes on a C8000 (PA8900) and, with this fix, under
qemu-hppa -cpu pa-8700.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (2):
      target/hppa: Fix base modification of PA 2.0 prefetches
      tests/tcg/hppa: Test base modification of prefetches

 target/hppa/translate.c    |  9 ++++-----
 tests/tcg/hppa/meson.build |  1 +
 tests/tcg/hppa/prefetch.c  | 38 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 43 insertions(+), 5 deletions(-)
---
base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
change-id: 20261130-hppa-prefetch-base-2eb0f2b20aab

Best regards,
--  
Matt Turner <mattst88@gmail.com>


