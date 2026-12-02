Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E24E606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvLKUNFk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYkf2-0001SW-DX; Wed, 02 Dec 2026 08:46:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYkeG-0001JP-Cd
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:45:32 -0500
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <daoen.zeng@gmail.com>)
 id 1xYkeE-0005jU-Cg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 08:45:28 -0500
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso2384073c88.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 05:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796219125; x=1796823925; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=74JY+itCNT9AZXlf6vmiXg3TE4IIJBDcLVJx6jXk+zU=;
 b=qvLKUNFky3NoJHGE5vnjKq6NW5666BFMLyBofktM16ovRllFfHk0DIkyJVgYJ0Z1EF
 5c22Pf+LpOZsG/d7o5yXT+GbMyDIIhYRwxGtGqsEucZrS4NAEFIG48FlL12wqUWEaBWk
 SembRoq9YLiVBfBXfB8mSfka7SKYMI+kp4e7l+5bimDuwJ6GtBAYryEUv9BjbjaqRgTb
 lwj4ocV+eyYaBO5EPoMHPbwQRu36p9a/Y+Nv50mL45wOuhSnPdI6W3jrb566tvQxxEaO
 bUZwQhQyW80khPUPIpB7baEkxCmmHoO5a5XOu7r/pHW0FMK7TRXe1b2Lce45cch52J6c
 MFJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219125; x=1796823925;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=74JY+itCNT9AZXlf6vmiXg3TE4IIJBDcLVJx6jXk+zU=;
 b=dm63Gv/BwHK4SvxBJ8p4fn4WdqjVFCjs3oug1l/suu5/ShHIPasuQhdwzXJKgWJMtK
 Y5Thv4CtbVy8pgtEawSaDiw4+KAkihJ1FF+CRjW7CACTWYi8oXgJweUcL+kY1WoTejQX
 QK7CFvwBCZ+1RK8AxBcGJ27ttsqGI0UJYDQGC5LjaNIdirfMJCXY1755QsCBKS/b+EDY
 Tne2PldIdhEYZMAqD5a2xQi4tD68uNKOahhCGnMLZMTNjuMh/IRi27qrfhen2TiesnM6
 8e7bI0xeGWlQGZw9odFWgvnxTlosrHzALxwNoCy1kL/+z+6ftfTda0Ismf/nisCU2v3m
 Doew==
X-Gm-Message-State: APuU4Z9ohx3oxHI4yVmF5eFjiMJs3NmAELLq+blC3NfyAPefm6UoYm5E
 ZrgXsZvDhqf/WuK1yqsWyXZgvPDwCsyKkZj8n1jL+7T9EBtZmtA1Wh9Oo6LNz95rHpM9EA==
X-Gm-Gg: AZFdTZewtnBm5GNrN4TbFsH+bnfdNWiJL0Dcr1MFz0G+OMaW4uvS6bxvxjURvkyYvsa
 KMF63Svs+LQMO7OROY15KR3lL+uYB650gckhMGX5VhqFki7R2Qbz9i/xUOCUvQhWXQynlcWj8iO
 mHQtZ0W1twQjKG+2dtaQ9twIdYE9vENVV1QK1zydY/MzuLC49o+JvNUomcEW0UTUL3CfoWtGB35
 cYdbXSK+QTeKAKnvFkRKIxv7nkM91HZt4ULWwzQcamHnxBx7okZO2GHTCEzo5OO9S8lMiYxqEwy
 8P3VRvl79hRnKJ8L4FyidXF+jsc7ys+K05+UfUItxxz/RTQDjpN2oPXcwSI2vrCZNPZbLX9/vMn
 vx7EU2IA64mbKyDUGtxpxxiNMEVx2CChs91HTsGP8NOB8mruTyz7TAflk0zwLmkllcnMoGXCWHb
 TY+7wtm2Jvnxej/bQ069lzbsvlLkNg40RL2bA4v0iqKhL6ypxpatSu8K5T5oR9Siut2EWaGqiJw
 YCUUBiH6ApcXNZS6CcOi+nVM2J2S6k8so+EDrg3L4d6QCiSv7ex6LZTAiJyK9VR5pT2czz3pzCE
 124xJ9DkzNG0BTIRXL8PVBL4C/lVKMhGH3ia0pp+qm3UsgUwOcxPlt15w6umUVtdJfhYdjtUfoG
 vYw==
X-Received: by 2002:a05:7022:38b:b0:1b5:2dce:1b6d with SMTP id
 a92af1059eb24-1b55689ab30mr49901889c88.17.1796219124532; 
 Wed, 02 Dec 2026 05:45:24 -0800 (PST)
Received: from debian-zde-02.taild3f7fd.ts.net (45.62.118.35.16clouds.com.
 [45.62.118.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5566c3052sm92145389c88.1.2026.12.02.05.45.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:45:24 -0800 (PST)
From: Daoen Zeng <daoen.zeng@gmail.com>
To: qemu-devel@nongnu.org
Cc: kraxel@redhat.com, marcandre.lureau@redhat.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, daoen.zeng@gmail.com
Subject: [PATCH v3 0/2] audio: clean up audio backends on exit
Date: Wed,  2 Dec 2026 08:44:44 -0500
Message-ID: <20261202134446.2060496-1-daoen.zeng@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1231;
 envelope-from=daoen.zeng@gmail.com; helo=mail-dl1-x1231.google.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rename the flush to cleanup and add comments

Daoen Zeng (2):
  audio: clean up audio backends on exit
  tests/qtest: add test for audio cleanup on exit

 MAINTAINERS                      |  1 +
 audio/audio-be.c                 |  9 ++++++
 audio/audio.c                    | 17 ++++++++++-
 audio/wavaudio.c                 | 51 +++++++++++++++++++++++++++-----
 include/qemu/audio.h             |  3 ++
 tests/qtest/audio-cleanup-test.c | 50 +++++++++++++++++++++++++++++++
 tests/qtest/meson.build          |  1 +
 7 files changed, 124 insertions(+), 8 deletions(-)
 create mode 100644 tests/qtest/audio-cleanup-test.c

-- 
2.47.3


