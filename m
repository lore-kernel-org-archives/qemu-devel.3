Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E12606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vlnikS9q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY6CW-0006rV-P9; Mon, 30 Nov 2026 13:34:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY6CM-0006kz-2D
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:34:00 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY6CK-0008K2-Gm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:33:57 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so5195112b3a.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796063635; x=1796668435; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WpNdlYy1JYskF7oMV0nKAv33SWMsFAY2zqB4Z+NkbWo=;
 b=vlnikS9qvIgzbVWyg4/0HD6Ky2sn2ra/CgPW4iBYhatD2QGY3aSQZuX57m1EKI69YL
 ZkBFXSfb9NS0Fpp7DlL3KX46Jx4L7HgAp+BuAjlsn3AbiqTzvFHSUgdYVR9U5GZnbTqN
 8CwSn4VO873HxPM0X+JMUCZNOjp16q0Tutfsm1jDibXzexOPVkpuvq+pEo1HKhdlg6/e
 A6fXr1iyDjp/S1Yte6Cdc1VP8MapKqRrBeOr7bMuNAiLdjUCEbItT0b1J9ZfA5DdH8YZ
 JYRUOql73fBqyiHBVj+srcREEZifts7ym4pnFki1XjZhByiYNjj03bDlPc7rWW+bwpcd
 V20A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063635; x=1796668435;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WpNdlYy1JYskF7oMV0nKAv33SWMsFAY2zqB4Z+NkbWo=;
 b=QNcMCLRpNQ0Vbi1x/GCGQdC35nfcq3JDgnPPi+gOZnC+4RS53/BMxAOtFHptg1xnWf
 eVgHmMMsit/O5IAUcCTvvXmQ0ZnwrjAF/mllG1sESyvD/RUXYheZCE1BAaNnrZ6abfkd
 5CTuiLRlDSIOxEtS3nKiAGyWB556ykfFrAPXwe5iLsUhXygvpZbG/FcXmCYH46vQ69By
 hPpmy63vjBCwSlm1XskIQPaoFV3/rylBQwJ3BsHUxQN0J6x3DIqHYtQDCVf/VSpbmds/
 2jFll3uN60QOULfEMiWfiPtxSCN80ek+UCtnjYhKI1oPSiBan6Ovvm0pXHpWmVxWabEb
 +96w==
X-Gm-Message-State: APuU4Z+uy6LhFrAAZ4ERAlhIkrvFqXYCJyFhErM3gw3X+Q7hq1h+SaoF
 pM4q4b2SwIoyvVtuwqL2YD2C8tEuaTUm24SHEqwGtFPiyhDpiDsZRceJ
X-Gm-Gg: AZFdTZeW8egrU7+QJ181DkMJ0DvQTiy5eytF6WqWDjWy/xTHCNV7L+bFKRY4xrq/esB
 4biC6UwvqzQ4+3MeBFzmFk28EdoWcHCZ64sZV50/bTzmPXdUrONag9lvGjoJfQMYNwja+RuU1rL
 GO6to9m6T+j3XbMpqU+neKb8CZpgWj3+kqtYeh0hgwT41yR1fVFyQBueKG57kPf0wWxZoD7hZxG
 ZuLSxuL7aSceA7xX3H91Aj7dzUkJ4Sbnd+r/2yaZfm1Ot7iuLhpzj7AXA/X9nytHQSQLkssZotu
 ZBbiOAIXXCzVxJMSL2n0HZVkzr/VuhKu1ns/mZFt2puvS5Z1/Zf4i/GK58Q8tzKrMFx3CVjD6J9
 rHsJMm0I2yVhm4KvUZxk9TpHc4AXmwJc6M25zEWG4KWL9XMyAAAaDSYRRJD1YsxmTu0pmwmDzew
 dgPcBvnE+Ds7FnIFHKfqOnDWuI5mX/kmrabd3MghR3q3FOwBuesmp2Rcj3+tE8/PtiNzubYr4BS
 6U9DdygnOEv5qIRdTc7cqCG6JOWKM3HX87gC7uE0uLWI7XkrG2z18IGGzesTzvE9oq9jRMoVlD0
 S3yEzcsu8stq38Tnh8925CVJ/zCsBGCFTn3M7GQ7aCBZ7OpbuX6kIdWcFpvgdKDWHNP4raEw8ON
 smz19B07nrwqsJrkftZ7NkoZ80ZS8T48=
X-Received: by 2002:a05:6300:2787:20b0:408:db20:8d58 with SMTP id
 adf61e73a8af0-408db20923emr13613874637.36.1796063634989; 
 Mon, 30 Nov 2026 10:33:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce0ea3d3402sm2667832a12.14.2026.11.30.10.33.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:33:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 18:33:47 +0000
Subject: [PATCH 2/2] hw/hyperv/vmbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-hyperv-resettable-v1-2-bc96d292edaa@gmail.com>
References: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
In-Reply-To: <20261130-hyperv-resettable-v1-0-bc96d292edaa@gmail.com>
To: qemu-devel@nongnu.org
Cc: "Maciej S. Szmigiero" <maciej.szmigiero@oracle.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
vmbus_dev_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/hyperv/vmbus.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/hw/hyperv/vmbus.c b/hw/hyperv/vmbus.c
index ab99f08..ac6820d 100644
--- a/hw/hyperv/vmbus.c
+++ b/hw/hyperv/vmbus.c
@@ -2318,10 +2318,10 @@ error_out:
     error_propagate(errp, err);
 }
 
-static void vmbus_dev_reset(DeviceState *dev)
+static void vmbus_dev_reset_hold(Object *obj, ResetType type)
 {
     uint16_t i;
-    VMBusDevice *vdev = VMBUS_DEVICE(dev);
+    VMBusDevice *vdev = VMBUS_DEVICE(obj);
     VMBusDeviceClass *vdc = VMBUS_DEVICE_GET_CLASS(vdev);
 
     if (vdev->channels) {
@@ -2387,7 +2387,7 @@ static void vmbus_dev_class_init(ObjectClass *klass, const void *data)
     kdev->bus_type = TYPE_VMBUS;
     kdev->realize = vmbus_dev_realize;
     kdev->unrealize = vmbus_dev_unrealize;
-    device_class_set_legacy_reset(kdev, vmbus_dev_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = vmbus_dev_reset_hold;
 }
 
 static void vmbus_dev_instance_init(Object *obj)

-- 
2.53.0


