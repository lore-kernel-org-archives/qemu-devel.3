Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E163C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nzk8Be6C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7eu-0003qO-4X; Thu, 03 Dec 2026 09:19:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xYyD5-0003Ba-IQ
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:14:19 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xYyD1-00077F-VT
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:14:18 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8a9f9473029so10318731b3a.2
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796271252; x=1796876052; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yKZj0mt95IVUKrRGG27l0B0jIL2i9WBOgEKuDjSkGGQ=;
 b=Nzk8Be6Covk+Qeb1MxpMLrtwln3hmdsYBE1yOtCI0STgRo/WSxIveJZ9MxKBoxfqxk
 3JkJuNoaLdqqWyb91ZK7g33LlND1gODeawftbe8+tFDqnKpyzK+CJO0jmIjuwhHoZORu
 y7DUWiQcRXDzDvGSa20KMrT8Jk7S/NCmAAvAy9K9jfcqvLUU8LP0pz73L4RLEWW2O/a+
 g3YoD1K6xQ6TvnV89S0FP2dQ8j9gNyoQ33u4TAGbeRu65Vmu1uzxGDLIhcpjP+/45dum
 luaxDc/wtpt2gX0cFAClqQrUjAgqBJ7CWGjaK5vPtd5OfOybUTgzLQxxpKPAmOQC7zyj
 gP5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796271252; x=1796876052;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yKZj0mt95IVUKrRGG27l0B0jIL2i9WBOgEKuDjSkGGQ=;
 b=f0Clv0REYwB06+pJ399wSqKh78J9FUdJAldcKX6+scXzx9qIlTwjNLcxaAI2/c9V+q
 wh3E0DqChYvTI3TwkAaPUeYhHNpUOo1SRDvl++mh8GWHvsTWe7NQ8LG3eKq+YOyMc4Xk
 CjE9uXyhfP0r5ZobWHzq//JntpdOXXKHLpFKTP8HZEjV7asqCXnoexJHK8W8XnZFA9WP
 1taoO5qyuygI9e3Io6gJVb7U12X2XlMJtM2IoDxG/SeqIzRYPfoFGJslOWufTc1gpVcc
 3L8WhaLaPYQJ2BEGBymV89OOtHHo632NpPiLwGrSSGA6vTeygxJsU3SMkWaV6gNa2V5P
 Gteg==
X-Forwarded-Encrypted: i=1;
 AL+hErF8GhylpJbIBSzLOELNzO2xvlbf0l1lf6AE2xRW916wvmNFKVQW9siQqJF4vIwMmsx0WxcgjtT5qmfW@nongnu.org
X-Gm-Message-State: APuU4Z/MZ19hHfobp8Bpm8+Z3cFa9zKJSRFa+dAryPTdIIQ6Si2c3Hfm
 ZEbspt2YTeYnKf2tVUUaZO6/Mxb95Lu7OjWRD5iCtk2vT8gYm4DsGTtZ
X-Gm-Gg: AZFdTZedVdb1cW9AiKiheOkAtLXr1goQTLEIr1NE5WMrm615Xxay8W4q85ckLFP35Ad
 sjLocO7akfz43dpbXahch5h9pmMqgRWZQK9VGxxQhbsJZfcpeEmzKTxl4WJp/x4gIIL8VloONNt
 cpCxa28c40sSeyCD3Bui0SNjY1VgaTD1lS1CaLWT46GNWyk22emw0wQ/dWVZ63+qy+hjFOCYdrw
 EbWAN9UnmuWoqDdL4Vy3LeBSdHtyi4bMjyRESTXQhWN5Rg50d/55KJO6BDYNpTw6+GpEhxBiu4e
 Ky9UZ4/5JzbPGKexv4ey5PwiqdjSAZ2jjvvpKqrm3KFnbPZbODRFceFF1RGga9BcPrgvZnALM2Z
 Ei4cy2eW08FsoJ996I0BuvCi3xSgDDME9WCoe9t9tnCV15guMY69xzYXdywxAQhlpy3rsRefk4x
 34ZVNQwl59XoheqdFcRpksaj0+bKrICDIh63tRXSMl0XUTv3qrR+7tI8NtWZ/3IWE2/z6SwxuNW
 mk3bkE38YtVF9Mqns12aaEDv8hqoBi8h7DSE+8daJ1iNqLDCIvzDaaSON9iClfiNDJA1j5ZYnZN
 SCvB87clz1A/6JmzmUFzJj3FCSVXoYuN+8YVrhWbytHxOiOkliwGZn/wBxnsAWDCzyStvYRQiwL
 p5rHVLqw=
X-Received: by 2002:a05:6a00:94c5:b0:89e:b291:89c1 with SMTP id
 d2e1a72fcca58-8c87d519a93mr41842729b3a.53.1796271252063; 
 Wed, 02 Dec 2026 20:14:12 -0800 (PST)
Received: from chais-ryzen-thinkpad..
 ([2402:e280:3e29:628:70c7:ab63:5fe6:92a3])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87420be40sm22655110b3a.57.2026.12.02.20.14.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:14:11 -0800 (PST)
From: Chaitanya Dhere <dherechaitanya@gmail.com>
To: dherechaitanya@gmail.com,
	qemu-devel@nongnu.org
Subject: [PATCH] hw/misc/i2c-echo: Fix quick smbus transfer
Date: Thu,  3 Dec 2026 09:44:08 +0530
Message-Id: <20261202-fix-i2c-echo-bug-v1-1-4be3a00610a1@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261202-fix-i2c-echo-bug-497b05a82bce
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=dherechaitanya@gmail.com; helo=mail-pf1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avoid initiating a echo transfer when I2C_FINISH
is received with zero payload bytes. This is
observed during an quick transfer leading to a
interrupt mismatch.

Fix the i2c-echo code to handle both the cases
when payload is zero and otherwise. Add a check
in functional test to validate the change.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4457

Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
---
 hw/misc/i2c-echo.c                                    | 10 +++++++---
 tests/functional/arm/test_aspeed_ast2600_buildroot.py |  6 ++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/misc/i2c-echo.c b/hw/misc/i2c-echo.c
index 54d07db6fa..936a4cc05b 100644
--- a/hw/misc/i2c-echo.c
+++ b/hw/misc/i2c-echo.c
@@ -90,9 +90,13 @@ static int i2c_echo_event(I2CSlave *s, enum i2c_event event)
         break;
 
     case I2C_FINISH:
-        state->pos = 0;
-        state->state = I2C_ECHO_STATE_START_SEND;
-        i2c_bus_master(state->bus, state->bh);
+        if (state->pos == 0) {
+            state->state = I2C_ECHO_STATE_IDLE;
+        } else {
+            state->pos = 0;
+            state->state = I2C_ECHO_STATE_START_SEND;
+            i2c_bus_master(state->bus, state->bh);
+        }
 
         trace_i2c_echo_event(DEVICE(s)->canonical_path, "I2C_FINISH");
         break;
diff --git a/tests/functional/arm/test_aspeed_ast2600_buildroot.py b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
index cc5ab9796a..5d7ff56738 100755
--- a/tests/functional/arm/test_aspeed_ast2600_buildroot.py
+++ b/tests/functional/arm/test_aspeed_ast2600_buildroot.py
@@ -51,6 +51,12 @@ def test_arm_ast2600_evb_buildroot(self):
         year = time.strftime("%Y")
         exec_command_and_wait_for_pattern(self, 'hwclock -f /dev/rtc1', year)
 
+        exec_command_and_wait_for_pattern(self,
+            "i2cdetect -y 3 0x42 0x42 | grep -q '42' && "
+            "printf 'I2C_ECHO_QUICK_%s\\n' OK",
+            "I2C_ECHO_QUICK_OK",
+            "irq handled != irq")
+
         exec_command_and_wait_for_pattern(self,
              'echo slave-24c02 0x1064 > /sys/bus/i2c/devices/i2c-3/new_device',
              'i2c i2c-3: new_device: Instantiated device slave-24c02 at 0x64')

---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261202-fix-i2c-echo-bug-497b05a82bce

Best regards,
--  
Chaitanya Dhere <dherechaitanya@gmail.com>


