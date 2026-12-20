Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007CA606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 05:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ilbksdY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf9Q2-0002ru-RG; Sun, 20 Dec 2026 00:25:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Px-0002pK-6r
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:10 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <takano32@gmail.com>)
 id 1xf9Pu-0006Qg-Lu
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 00:25:08 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so1509569b3a.3
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 21:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797744305; x=1798349105; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MUvdP+zsPQJqsivuk9mZy9kQlkNEKH8r2Y9eWoy3DsY=;
 b=0ilbksdY1E1qKrMFd3Aoc7M+23G2PjEw6CW+kwhtv4PWxBb3BFyJz+SWvrIovHdjzT
 1CVz7KxNpb/cOkS2Lgc0esecf0ThBefqwZGnuVtfUma1JJ5152Ql6UG776z6LOUCLO2e
 bQZxfQnjxqBAz+B2HhlxI5WuPqndECDEqtTZnBmGxjHewb7poewHIIwJ1BGWxMkcYa5j
 RWvqFXIxvK78zd8k39FbfHOv/DfXSWCvi0OQG85EJ4ZIB5pf/sZwNfsQ5O14mbhj1w+t
 GDBfzHvgi7Fdxe1cZiYtszrFloQg47l/BTWn3fwHC4Zzv7y9WdxfTkSPmM6GhMdtWIRG
 Q3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797744305; x=1798349105;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MUvdP+zsPQJqsivuk9mZy9kQlkNEKH8r2Y9eWoy3DsY=;
 b=YqGd3uuv9DmsaDMtCFqGIbNI1bHuCXv1WPh3I6tE+gFvX5V8Ban2CeBhHWGIUKakdU
 gC6Kq7hwLz8zQ+RXLuDo5c73E2OUvg13FkIXTmeCQj3tLA6e1uQoPwLrovNenhCqtD6F
 wqdNH1L3pULwtLQUeDgRCh1EYFdhYIyyTouNLQuc+TA4Jg5ZTsCVuVTWuyB+zexA5wOo
 FQkmFPsDuO3qlWbPPLtrPNRnn5r+DQU0kbEtfoSE8USdAoDcw2mBBOWm7vIG2t2zYE6S
 uAL3oT19slpRchtlPmD2s+JYkGoGZ+coisBFLDgNb4yIUyCb7juOZcz+7qdW6dPyLU10
 +GRg==
X-Gm-Message-State: AB4q+uGbiFzk9FU6ELouWMgXSDcZpev0KeagcDIh1c178N3VdoRwFBJu
 4myJZ54Pgs3sPWLVZaVlU4YJ1qb6zAyOeI+0Lgt65COaPS0OeLhHkW8Gh3N4fQ==
X-Gm-Gg: AZFdTZc89kYsCM5wsQTN2fa/JjDyhtLsmeKla4ZqM5+Z5YL7XDhMn1k70kuChCZAAF+
 iqLQG8/75p2Nr9Gpx72jEhhpa3+CYCEnrSk+KpYnP0q0TC9ygOQcz/9iSg15+jLVwHuJsDyU/XY
 fSVFwRCZ0FMJ9LZBc9y8Gdag4tgtGMt4WS9LGLF/ZvpsCvInunCovBCm0tIn37SITmme7iJX0dA
 ZN6vFP5LTykOHvL88yCqTqpv3MlAhKoGwK70uLUr1jHCT5Gk5s+693x62BOePENwkOr2Fo0tABE
 70BCLbSTveFYgfHGKqRxB9OE+BH8YnQCiSiURS4qaKEKKwn49VbKFdS3pWUdeRasP2hai0RU0rP
 iuXR4dQmik4r0P+SbHtRBmz49DPlqqGCcWXQPWMFs/17fP5+fY1Gbw+bzizwkiy+qjwOYdad+6H
 LucWiXIpt4TD94Hwbo6dsAnjw0Gwsk652H1G5SHGOq0mvB1VUKy8XCjT9KbPSMjijPWajeBNCBb
 gyGUiyArBUixt+kwZltM+oPDs5654K3GAEEmXKHCV+1t40wxfM5ArMDMIwNZ4erHoZq2P7G7G5M
 lQNl9rbOlzfKkVK/2H9W2N1Q9m316OQ9DH5zNlaaqw==
X-Received: by 2002:a17:90b:3c45:b0:3b5:7edc:2f7b with SMTP id
 98e67ed59e1d1-3b9b3c1c9e0mr2672651a91.45.1797744304983; 
 Sat, 19 Dec 2026 21:25:04 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm3616504a91.10.2026.12.19.21.25.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 21:25:04 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: qemu-devel@nongnu.org
Cc: TAKANO Mitsuhiro <takano32@gmail.com>, Laurent Vivier <laurent@vivier.eu>,
 Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 0/3] linux-user: bound guest lengths that socket calls put on
 the stack
Date: Sun, 20 Dec 2026 14:24:58 +0900
Message-ID: <20261220052502.92501-1-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=takano32@gmail.com; helo=mail-pf1-x433.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

bind(), connect(), sendto(), sendmsg() and recvmsg() allocate buffers
on the stack with alloca() using lengths that come straight from the
guest, so a large length overruns QEMU's stack and kills it with a
SIGSEGV.  The kernel bounds the same lengths: addresses longer than a
sockaddr_storage are rejected or cut down, and only a small control
buffer is kept on the stack.

Patch 1 rejects oversized addresses in bind, connect and sendto with
EINVAL, as move_addr_to_kernel() does.  Patch 2 cuts msg_namelen down
to a sockaddr_storage, as __copy_msghdr() does.  Patch 3 moves the
control buffer of sendmsg/recvmsg to the heap.

The test sends nothing outside a socketpair.

TAKANO Mitsuhiro (3):
  linux-user: reject an oversized address in bind, connect and sendto
  linux-user: limit msg_namelen to a sockaddr_storage in sendmsg/recvmsg
  linux-user: allocate the control buffer of sendmsg/recvmsg on the heap

 linux-user/syscall.c                         | 24 +++++-
 tests/tcg/multiarch/linux/linux-socket-len.c | 83 ++++++++++++++++++++
 tests/tcg/multiarch/meson.build              |  1 +
 3 files changed, 104 insertions(+), 4 deletions(-)
 create mode 100644 tests/tcg/multiarch/linux/linux-socket-len.c


base-commit: e3245deb0de0f44ac2b779cda2ff21fb0f1b0e49
-- 
2.53.0


