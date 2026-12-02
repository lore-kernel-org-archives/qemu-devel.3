Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1E2606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phVxNPXw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYi9w-0005Si-OD; Wed, 02 Dec 2026 06:06:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi9v-0005SY-NY
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:05:59 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi9u-0000My-0p
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:05:59 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so3718352a91.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 03:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796209556; x=1796814356; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JaBipe6mlFhiwg5+eGPjqiCPJPV3yvQgiO8c/C5qovs=;
 b=phVxNPXwysAQ2yk+vetsnRAdQh5I0zSubJX/MOG+BAmkLJAWzAZuROr9hWT78lelOX
 f23o8bQbfh9JH+C+gCQzsSv/HzRcPbPfZgjS9Sgy1T8KCTd+htOFlMdGbvMR/Ndx45HW
 fOHpzNhkJTCDpCnBFXfmFZKhcNNr5bo03kqm1+pXoObm8S1q9BU2+szL7nUhojmyqyl3
 K/XKABDIalw8kFtsvvNhCk6GGO8I6BROM1P5qkbc6szukVuFSNK+dK1ulKIqPFEcQINd
 0ggd1NRLo6Bki0nt4swqDrogGWJmNghUVSuyyVK5DnfBpZQPRSUXxoQtq9Xv3m4DkZ9U
 EpAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209556; x=1796814356;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JaBipe6mlFhiwg5+eGPjqiCPJPV3yvQgiO8c/C5qovs=;
 b=sSJkYL2DR5jujM6utIrP1cwrXoQNYRT+0IAN0WGkMWFMPp/QIx+5Eq9JIYi4ZjfTtg
 QAWWWI5NXAhIQmUKl00pIGAerNz7eCcoUqsNye0AobCIwwMUKOJtwr1rHdcjiB7cHLnU
 bAaDfzRHcsYvHqsobeDX90ZHp69JSC3EW9sme8K34UOrvpuzAHxkqaEdTGpZHsMgd4EE
 oKA8gX0oD4cDvmDoIPub+Ml+12pN9WCI1uvzt/VL/dA3LFgexhXq8dLUXAGtWYzCgf9S
 r4T5FL7eLq0q/KH6YT8PK3RyruWWL1i1wqJgWNW2ahhRc7TBlAW/loqYa96W9xH9O50u
 TBdg==
X-Gm-Message-State: APuU4Z+HRycnDp0ntD5XcxXHWeBZ5VfZ5S44aU/a+/rxbXgaAAJl4dYO
 /DBrPpdv4DJEjrCiskkW1Uop80dbwnFWkFADW5jUpnF9QNlgBK8nVgCz
X-Gm-Gg: AZFdTZf8Qry0JxQJjaokYgucQOKdAgBnHt5EvaX55Jn02wXShfy2iCsULVrwbbvZaht
 9KNHxom7sXgihXLujC8TZ6TrZHKX3hkYkrPEDMyX+iuD43fkBQJYsl81QD6yCGMjiNvWXp4VFso
 Nue8ZHattJf63ziWkckYZ4wLumjJkDB+3BQ1AL2UW+30S44SkXiL1zjNE3vu79+cOfmteTcwJnp
 mqpSA8effg2Is5Ps3PomL4mscTJa3KK1ZJ8W27ek9RXJXhwLx7vrs0kHbAEaSJoxwBCAVg+Cp+t
 PbheD2y+u56n2BEy2NVeTwiy44XvN/zkvBs6MlPMD/9gS3lDquWAABuu98WtuRkbQ8EZbZhDb+C
 /huk2G81AQgRToO4nYE83oUamRNoQesl0UWMVpWpjGDsqs8xpMlBaQjUeAmKfZAZP4rny+Bb2p9
 AN4OHgpj2ITLAEdbg6X+rqDGDDK0igi6nWjK9p+VnXqPbFrJjqNSw1iypxMhvdZWWsBP+jjjOTr
 mM1BFiRfS05IHP6PZ9Vcc3xtO+6yEjMgrM+R2gfea/d8y30Oq0vfKeCDyqYzlzQZ+XNdGBmKYNb
 JuwUZh7qtUvalPjezHm4aButzjBbTO6I85Ief6/srH3nhAk5Y9mbqacSbQgavCDIPhxXJkukaSj
 0y2FOMjMJiIxY867bzt2MDhFru60Xe+s=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id
 98e67ed59e1d1-3b41c9758d8mr42904333a91.49.1796209556466; 
 Wed, 02 Dec 2026 03:05:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm16479766a91.2.2026.12.02.03.05.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:05:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 11:05:55 +0000
Subject: [PATCH] hw/i2c/smbus_eeprom: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-i2c-smbus-eeprom-resettable-v1-1-f1851d7ac10e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBBF0a2EGltgN0HFrYiD/rzEEvOhqiNCy
 N5t4+TCmdyVDCowujYrKd5iMo0V7tBQeoSxB0uuJn/0J1fD4hPbEBdjYNZpYIWhlBBf4PaSOxd
 De3Y5Uz3Mik4++/12/9uW+EQqvyVt2xdV6rWTfwAAAA==
X-Change-ID: 20261202-i2c-smbus-eeprom-resettable-48df1ba471dd
To: qemu-devel@nongnu.org
Cc: Corey Minyard <cminyard@mvista.com>, 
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

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in smbus_eeprom_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/smbus_eeprom.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/i2c/smbus_eeprom.c b/hw/i2c/smbus_eeprom.c
index 693d476..d1ed109 100644
--- a/hw/i2c/smbus_eeprom.c
+++ b/hw/i2c/smbus_eeprom.c
@@ -117,9 +117,9 @@ static const VMStateDescription vmstate_smbus_eeprom = {
  * the contents and restore that on startup, and not do this on reset.
  * But until that time, act as if we had been stopped and restarted.
  */
-static void smbus_eeprom_reset(DeviceState *dev)
+static void smbus_eeprom_reset_hold(Object *obj, ResetType type)
 {
-    SMBusEEPROMDevice *eeprom = SMBUS_EEPROM(dev);
+    SMBusEEPROMDevice *eeprom = SMBUS_EEPROM(obj);
 
     memcpy(eeprom->data, eeprom->init_data, SMBUS_EEPROM_SIZE);
     eeprom->offset = 0;
@@ -129,7 +129,7 @@ static void smbus_eeprom_realize(DeviceState *dev, Error **errp)
 {
     SMBusEEPROMDevice *eeprom = SMBUS_EEPROM(dev);
 
-    smbus_eeprom_reset(dev);
+    device_cold_reset(dev);
     if (eeprom->init_data == NULL) {
         error_setg(errp, "init_data cannot be NULL");
     }
@@ -138,10 +138,11 @@ static void smbus_eeprom_realize(DeviceState *dev, Error **errp)
 static void smbus_eeprom_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     SMBusDeviceClass *sc = SMBUS_DEVICE_CLASS(klass);
 
     dc->realize = smbus_eeprom_realize;
-    device_class_set_legacy_reset(dc, smbus_eeprom_reset);
+    rc->phases.hold = smbus_eeprom_reset_hold;
     sc->receive_byte = eeprom_receive_byte;
     sc->write_data = eeprom_write_data;
     dc->vmsd = &vmstate_smbus_eeprom;

---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261202-i2c-smbus-eeprom-resettable-48df1ba471dd

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


