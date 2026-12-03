Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E4F606A33D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=QeX5MSm1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ6Fp-0007Sb-P2; Thu, 03 Dec 2026 07:49:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xZ6Fo-0007RC-03
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:49:40 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xZ6Fl-00044J-Ly
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 07:49:39 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso100818205e9.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 04:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1796302176; x=1796906976; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=23UkzR9eE0hUXt1XCE5OcJ+Ou8iRjYrMVv5g/yW+flo=;
 b=QeX5MSm1U9z8NzVbEaINtz2XKoj/LQtWzUDUz7QdN3ckQldpm8JIWD6/V+wF+j1wDF
 Ln+lTAhsxRbnSklXclxWUBU5s3J0d1B9tVWnFyHmpy4uWDtXSZX8FnI9brAESz4AbaS3
 NXF501wCAXjg5odTdqhs5kFkm8LJVW9a/uKzrS5DhjtDsz0uJDdSPRppEuhxGTelbBJ5
 Wt0gVxXttlSmvVo36UD1tdGEsW6wlk5yqjGgFWOTPl4P0utEkSFPXjHSNx1WuKxR7ABE
 34859VWzabqAToiyXh+P3o57m/cNME0IlA9wNCDiQVVR1mGTxC8XeY82bA57TgLkJvCE
 CoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796302176; x=1796906976;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=23UkzR9eE0hUXt1XCE5OcJ+Ou8iRjYrMVv5g/yW+flo=;
 b=ZQozbjEKHsbrvKp24PzYq4wLUfT7WokKDI9e5H6QVRMRcD+lraJaGbc0AvS8n+E4Ps
 HOUk3Jktkr3ehrhQBH4W86lN01xFH8S3S2lHpUMq4giGpKZAo8YjsYo44+AcQ9237zN1
 wDsGoXa6oe/j/5n4gfHSzPPMSekrlFuvKZVQvrVXib+68fxRPMysBYIUGTn5Lax/fCTI
 u0oxLKy0kv4ZRABvrZIOnktEiYZJBX88AdCurm9v1mjsOfBL2ZDvo3HD/NVUtYcsFI7W
 t0fwIp1Kl4loSO0vYQWtvveUXzmRrn/Ddp32CPAgbAudz8ZYs6JYcmmSH5YSXNzak22C
 xr/A==
X-Gm-Message-State: APuU4Z/MKBwf9avalm6wtapgRV8dzOUJKXkXAyYUAyXWFDX9PLYZqBUT
 Lpgv1Mt8gkVPNxtVxxMVHxLpAfM+Sz3rrAOxX9dPLrWSKy66d5EyFLeWyQNwhV4qM7jD756epRv
 X7hWw
X-Gm-Gg: AZFdTZdhdmSqDHseKlxuyZMtyr4m9lrnYFD66UaY9wvd+eLV+F4g4NPAHkaVT5gxIP1
 tVv6yOeYBc593t125Qdsi64HMAtSq6nX5NxWFvXVtq+PPaulzPmturlJ71Hkj1zDxi9MjIdUG/N
 8IasUifhn6LDg0hQFHzs9fHavVMkqzKQgXqRmg5UGdKxk+b8LTY6AgKWt4dxOstPUSqzUp8/vwe
 hG44boooGJRNJyIzoBNssB7b/vHL4eDQcpWnDMrM07sX1Pe2YbgSF9L7NQBXBEJIuFQ6LfizoV1
 e60jLdYAE+0/0sWdM94fB8BorW1kJ14xrIJfgQY9WBJx5bRZx1RuxMtoOjuSOWdx6iZbT1hwOML
 Q/TVO/Ffv6LmMop3CdN2EaY1+EkTL2BCmKBJJnmzIinqdYtQag+OB6ALiqsGo/XItDLRZFcHAg1
 aO1KMNwLOIZsR7z7u8WfJ6T5cg++Sz5qrpIZu1jchSwnY+z0yjXIAqne5U1mmClfkgvemDc4TXg
 Lu2ier6XFGwIRbHIBeUXUWhlw7iYWyZlZcGZ9W3IbYpydfNRSEMA+H7LZPgDUZU2hKc/SJdXd8h
 HgqspAsdQsbv8hQ3PuZPUrxffWc=
X-Received: by 2002:a05:600c:3ba4:b0:4ba:493b:3401 with SMTP id
 5b1f17b1804b1-4bb8880abafmr1029554135e9.9.1796302176109; 
 Thu, 03 Dec 2026 04:49:36 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:1546:7287:1411:1d02])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00a30absm74386935e9.10.2026.12.03.04.49.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 04:49:35 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, "Denis V. Lunev" <den@openvz.org>,
 Hui Peng <benquike@gmail.com>, John Snow <jsnow@redhat.com>,
 Peter Lieven <pl@kamp.de>, Thomas Huth <thuth@redhat.com>
Subject: [PATCH 2/2] hw/ide: fix crash on reset during an ATAPI PIO read
Date: Thu,  3 Dec 2026 13:49:31 +0100
Message-ID: <20261203124931.3371149-3-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203124931.3371149-1-den@openvz.org>
References: <20261203124931.3371149-1-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=den@openvz.org; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Denis V. Lunev <den@openvz.org>

A reset does not cancel an ATAPI PIO read in flight, so its completion
runs against the reset drive or the command after it. Since 12289dc700
that divides by the cleared cd_sector_size and QEMU dies with SIGFPE.
Orphan the pending buffered requests in ide_reset().

Fixes: 5f81724d80a1 ("ide/atapi: make PIO read requests async")
Fixes: 12289dc700d9 ("hw/ide/atapi: read the whole elementary transfer asynchronously")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4512
Reported-by: Hui Peng <benquike@gmail.com>
Signed-off-by: Denis V. Lunev <den@openvz.org>
Cc: John Snow <jsnow@redhat.com>
Cc: Peter Lieven <pl@kamp.de>
Cc: Thomas Huth <thuth@redhat.com>
Cc: Hui Peng <benquike@gmail.com>
---
 hw/ide/core.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/ide/core.c b/hw/ide/core.c
index 06e6bb6067..b84064ed8d 100644
--- a/hw/ide/core.c
+++ b/hw/ide/core.c
@@ -1363,6 +1363,8 @@ void ide_ioport_write(void *opaque, uint32_t addr, uint32_t val)
 
 static void ide_reset(IDEState *s, IDEResetKind kind)
 {
+    IDEBufferedRequest *req;
+
     trace_ide_reset(s);
 
     if (s->pio_aiocb) {
@@ -1370,6 +1372,11 @@ static void ide_reset(IDEState *s, IDEResetKind kind)
         s->pio_aiocb = NULL;
     }
 
+    /* A completion arriving after the reset must not touch the new state */
+    QLIST_FOREACH(req, &s->buffered_requests, list) {
+        req->orphaned = true;
+    }
+
     if (kind == IDE_RESET_HARDWARE || s->reset_reverts) {
         s->reset_reverts = false;
         s->heads         = s->drive_heads;
-- 
2.55.0


