Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A032C606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geoGR34y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYr5l-0001B0-Cs; Wed, 02 Dec 2026 15:38:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr55-0000mG-41
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0003hX-Hd
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:37:29 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b5e5e64494so7306396b3a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243842; x=1796848642; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nV21kI1kzVo84TBSoJxzOkusa4k4oMjE9PMaEyMDFj4=;
 b=geoGR34ynJoH33SbiGs/I0H8j+6MK+6CMNOBqzDUGjqoClLl0qngod7EoNhNPP5InS
 nfDGhJfkd5f6LNJbMeqLYCYincnfe28crB8hTlAo27LdiH5r7/fMp68X4Z9hD1UNqswl
 SAsyhYciOvP87rcQkq0VXVqdEdcA5d1tPYvJ3f4wFqmRcRX9rE62cKQ+k0rOaSYqYi8S
 XvngmdX7z9lImIKM1uMrSUTd9XXBwhqksTtVsa8VxQAZ9RWEs2ID5FMR6GvIS0gAl0z4
 UJPU2xYxqarBKE08GRTfirZkxScdXst6t7XlZb38Lu7qdV8arz/oIySw7RTdXFh6pa+4
 iSPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243842; x=1796848642;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nV21kI1kzVo84TBSoJxzOkusa4k4oMjE9PMaEyMDFj4=;
 b=rok6a2X7/BRuegvG1so8Z7rQCEoN2Plmdj+oTs7CVrg/gPzrfAM8Oqw08p+Kq8Zuw0
 bUJsuGfleknz4O/yKib5LmkD5VRbzSQyxASjdfG3jMRCOSDGgDPbw6Pao7DVXYKGjex2
 uKg01jbtln/v8r+GqapORqfmjBdUrndK+hD9cI655rBP9g+d662hXG/OgfeQm8meXCya
 RGkaA0bAdvINk3INPO67BMyKbq7CBlh4R56ZhQgxHaSqB2+As6HAnJzoxdkNJcK7qrFY
 dlybXeG3FiPBJxOJb7vfvka9puCyeDSORiP5zptzaeGSfVOX1wbrg8LxLywodYTHi+qQ
 vE/w==
X-Gm-Message-State: APuU4Z+Tw9AUkFFRj36KTTWnA/Nbeeb15EcaiZVHYG+cm/V8mEFQqMzw
 RolbewP4h+JkH7bLo2hTKys/0qp3Qs9tfRhyfKBaDgOGFb6jG9WwXHl/
X-Gm-Gg: AZFdTZe6994b483xNA7AkpMfC7ISwELPEK7jO7ubbMBbj0jzNgxkum6OWB8kr3NQtad
 6HXrhZ5ukFLfa8O+ulKjom4bJKsQT1Jr8iS6C8Pg4NUd8WYB8H1soIiXrLWhv5Tn+xhYAIzIbAL
 s2XoYxX78Wl4EncbvN53ekXR77YZj0OwGSGP+eFZAFdHyvIq3EAFGfIsoPw4bpP1khd59sUS5Hz
 Q1EguQN+tfTkDDxM9NHeznNVz4q+d4SHtECW5sdcv+Y/vd/py0CGpVWkdtqEVl+/6r/magP3aXg
 3AQvZL+XtopnqVj1K5ctkzBLI/1dHwAforDh5V/OwsFSKlrKf34oPaecaW1o6uP9owsqYVwvcPo
 Au3NZF8W84YfcTrWcilG1WRMLhoyWZPSBwFnBPPujOdmwrh14xJvqTfPi1rHkgsrT+8wjBSfzof
 Sug9h1quQOqgsqOs6mjSeYFs6e2tLPLicK76s2qGEpCxIrj3BYbZFtclaAWDrsL3tA1pdQPtTPF
 Zu5NyNq8NCJ5pBPW8uZrj9hcE+qCSH6ATqWPLNug652JofnB7akLcp5G6ePukF8oM5ZcPbCIIAZ
 7WxMEF3dyDYRXd8PNNwW8d+yS+is9rNqQ7m1E2tJteR/ZWNGYqR6xuPy6ISzV5oK3vkxy0SOXOR
 AXChmgLTw91U63P8vFHvAflWaMCekhRY=
X-Received: by 2002:a05:6a00:17a8:b0:8a0:76ea:36a2 with SMTP id
 d2e1a72fcca58-8c87d3223f6mr40307273b3a.54.1796243842138; 
 Wed, 02 Dec 2026 12:37:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:15 +0000
Subject: [PATCH 10/15] hw/display/tcx: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-10-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
tcx_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/tcx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/tcx.c b/hw/display/tcx.c
index 2c33a9c4a3..9f8683606a 100644
--- a/hw/display/tcx.c
+++ b/hw/display/tcx.c
@@ -355,9 +355,9 @@ static const VMStateDescription vmstate_tcx = {
     }
 };
 
-static void tcx_reset(DeviceState *d)
+static void tcx_reset_hold(Object *obj, ResetType type)
 {
-    TCXState *s = TCX(d);
+    TCXState *s = TCX(obj);
 
     /* Initialize palette */
     memset(s->r, 0, 260);
@@ -879,9 +879,10 @@ static const Property tcx_properties[] = {
 static void tcx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tcx_realize;
-    device_class_set_legacy_reset(dc, tcx_reset);
+    rc->phases.hold = tcx_reset_hold;
     dc->vmsd = &vmstate_tcx;
     device_class_set_props(dc, tcx_properties);
 }

-- 
2.53.0


