Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2A5606A336
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/Rcv2zl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYi7F-00041L-U3; Wed, 02 Dec 2026 06:03:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi77-0003zp-4H
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:03:06 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYi75-00038w-Ba
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 06:03:04 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so6061108b3a.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 03:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796209382; x=1796814182; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H67YGLcwad+CNcH8V/WtX3suVETRhc/CF7M8Q8jYEm8=;
 b=G/Rcv2zlPaY9iKk8jemE4m9chKIteetUpGdYwvmQ1cIqQmB4BKasDxMb9+hKR96Qtp
 1hiwi7ii6xD342IcQr5I4Ue72v28Pimbr6+NOeGeTOyRDwmwvxhZIFHy6INd3Ff1v8W0
 sHqeZOW/EVLpUZP6rwhbAkBLLuQeMTfxeyNUotydaHUh+8t5os5zRoFm8tlCHJdXToMc
 GjaITXNnJJBt/tltIyUt0mU1l1UCXJdD8jsQgkveSPk1cncSGwLuyxJed9MtaU6bZQUq
 sLJAiWKA5lZXXTL3L2EvC1oe/aDTLHz5qdcoDpDGQQfEW4I0mmSi4cLYrL6c0BTOQk43
 jnbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796209382; x=1796814182;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=H67YGLcwad+CNcH8V/WtX3suVETRhc/CF7M8Q8jYEm8=;
 b=ugY59Z/7p884ynd3ZT7jhdLrajgBRbp62QVnuj95M30HVLSGziJshQ8ZbK1S45BhXo
 /BnGZxE4aW6kFFREhOMccSvrDsvItmDXn0SoIqxkeapY7mZFh1azrJrxIRgPaSQ+AEFr
 BKX+zYb0ZmblMonQNQB2kTmGdlMsahJ6O4ywKrBWDihXfZwY26Wr7+VDeeFQMGhF3gtg
 qltJi8tUm54wuJ5nv82FykWMLjI5BJ+ODs2GNxhYCJL1M/BOQnrTCVqa0TWvChEtgpog
 ae4YUeiifR+nU8cz4EascYfTHpx7XfuW6kKbDHZe2Mg7ZG8NBX1BOkykEYOJRf/dEgIc
 Np3w==
X-Gm-Message-State: APuU4Z8v05+FAq1HshSTpf0cexfFRWhfWvlfnI43d1J4/MYFb69TfcgE
 RvnBi0OzJ+roJ7Gu1Os7SgRDjl0OZ0Aw6CzfQ7FwMOd8aVr7OvSl0dKG79H46Dz5
X-Gm-Gg: AZFdTZdh9TNftE4ixFU7tg32xZRqb7bAFY3+0L19rxPB29oat8r00v4fzU5wiDhf1Li
 vQkQx+jTJLn/2XulRW3H8+9av3w8YPh5LTvTmqK3cdE9IRAC7CspxHqjBCAZBnKz6HkXx0oL6fg
 C3KWrufEjYnHOUpjEB2YnuoLjwNKM+gu97VQ7KlS2Im/OH3LQCtSvm4NsdRyGxiUogDeiVmdBlE
 oXWy54ErDZAMXTaCjzehs+0030hwYOFVtyGTEPJ6IMuK76SsG/9VzMBTXVyDXRIu5+jPNoIg8S8
 0UzESDlChrBsALkWeNfESP56Bad0zn0Jq++6dl8DByPWmlUnb/T23xLv44nrZ7sdpf9D9l3OBxi
 M5cubhtMETZFz42hWDA7tEwwZdpAmYvgOUD7kcEWjJt3t7X5Nc5VJgxzQJrrAz1hcbkbE5H8mV+
 UcfUaqDNnpPfdKbTb2UlnwCj4YdatVHUfTuZophqMq2xMsILSjvzCLdneaNk8+bVabNtE1TuWeR
 7ll5ptvNycQ64wAmTMP1Z1TYyxJKRFnhGhpT0GdO5oud6N8gv2TbQyEmSFkTJHZjGIOBks2KyZf
 L/XaGbFpBH2VGidE/Mmaczzx/hIMCchq4t/QY7tkcF77PKJ3IsTgiskjowIjYKYyD33NEd2ZAYA
 BdAcMLp2tubQtbrEf7OVsvpMZVXf5ziI=
X-Received: by 2002:a05:6a00:3c92:b0:89e:db6c:f199 with SMTP id
 d2e1a72fcca58-8c87c57b613mr24082481b3a.14.1796209381527; 
 Wed, 02 Dec 2026 03:03:01 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c8707792e8sm22120205b3a.7.2026.12.02.03.03.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:03:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 11:02:52 +0000
Subject: [PATCH 1/2] hw/watchdog/wdt_diag288: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-watchdog-resettable-part2-v1-1-aae51558ef35@gmail.com>
References: <20261202-watchdog-resettable-part2-v1-0-aae51558ef35@gmail.com>
In-Reply-To: <20261202-watchdog-resettable-part2-v1-0-aae51558ef35@gmail.com>
To: qemu-devel@nongnu.org
Cc: Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 "Collin L. Walling" <walling@linux.ibm.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, qemu-s390x@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in wdt_diag288_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/watchdog/wdt_diag288.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/watchdog/wdt_diag288.c b/hw/watchdog/wdt_diag288.c
index 85e4f56..f2c4cb5 100644
--- a/hw/watchdog/wdt_diag288.c
+++ b/hw/watchdog/wdt_diag288.c
@@ -30,9 +30,9 @@ static const VMStateDescription vmstate_diag288 = {
     }
 };
 
-static void wdt_diag288_reset(DeviceState *dev)
+static void wdt_diag288_reset_hold(Object *obj, ResetType type)
 {
-    DIAG288State *diag288 = DIAG288(dev);
+    DIAG288State *diag288 = DIAG288(obj);
 
     diag288->enabled = false;
     timer_del(diag288->timer);
@@ -42,7 +42,7 @@ static void diag288_reset(void *opaque)
 {
     DeviceState *diag288 = opaque;
 
-    wdt_diag288_reset(diag288);
+    device_cold_reset(diag288);
 }
 
 static void diag288_timer_expired(void *dev)
@@ -58,7 +58,7 @@ static void diag288_timer_expired(void *dev)
     case WATCHDOG_ACTION_PAUSE:
         break;
     default:
-        wdt_diag288_reset(dev);
+        device_cold_reset(dev);
     }
     watchdog_perform_action();
 }
@@ -111,11 +111,12 @@ static void wdt_diag288_unrealize(DeviceState *dev)
 static void wdt_diag288_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     DIAG288Class *diag288 = DIAG288_CLASS(klass);
 
     dc->realize = wdt_diag288_realize;
     dc->unrealize = wdt_diag288_unrealize;
-    device_class_set_legacy_reset(dc, wdt_diag288_reset);
+    rc->phases.hold = wdt_diag288_reset_hold;
     dc->hotpluggable = false;
     set_bit(DEVICE_CATEGORY_WATCHDOG, dc->categories);
     dc->vmsd = &vmstate_diag288;

-- 
2.53.0


