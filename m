Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF314606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 04:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M5gdX4kg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYyeZ-0008M3-RZ; Wed, 02 Dec 2026 23:42:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeY-0008L6-5u
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:42 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyeW-0003cs-Hv
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 23:42:41 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f045b921caso80274555ad.3
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272958; x=1796877758; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QwyZoUxIuXdbLLu5AMkwz9pKLSVmujvbMEIOBbnjUBM=;
 b=M5gdX4kgbgwjf9Jv3R9hnzYifn6PKbE8jX94Q9jg8Hq9HTIyNAf7XcURzf1lze6Grn
 gdARERICS7L9RZeUIBaQvZYy8s2pWnHIaqkJWXi3ln2j4TTHULPX/LZs5pBP0MY88CDK
 kycpLHNOJ9By3JLYq62Ok+ektFmhjqHViQS1Qi0W93nm+4NUOdrCnOW1Ap7qGw0KwGog
 jLksKTfmYU1ZT5OdZZQaB07sSc+KuT4xhm3aCji6z/pSZMfkBSwy8eKBOZAo1vgyl+Px
 wQavHFP8AyqVDeolqwrInL32bOtL+eF8bT+81K7kFKfrQVszhZFEoLDpV6kZTmj/3J5J
 KsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272958; x=1796877758;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QwyZoUxIuXdbLLu5AMkwz9pKLSVmujvbMEIOBbnjUBM=;
 b=E2KrtexcJpkIfH27QkYU/bFtNz//vtO/qnXlC/L7LZsawAKUSnNteOSmW0dGryYRaB
 79N9IDNCT9CCxd/MpQGjJIST9ObGAnRQkpyeNtx31o+5HCw2Cve4EGK9plk17exPOLmc
 Kcn0k27vmDQaJ/peqDKM/sffMRHHnFZD4MHhTMfK05BafF4PePpeIRx7R9JdbpCGSp24
 aWkVf3i5Ql4s6pKY9qUvmzZUpNnN3KA79/xpG1WCA4iVzJ9FpMGSWqr8bDIjlU0hooa9
 7fwPgOHYr9hWQXABZwrs/tP3WSQSnwmADrLlNXscE2ZxaH6tAUC4N/omP8jkNP4y1sRu
 Xwkw==
X-Gm-Message-State: APuU4Z9T+R1wEPhgiIGvYoKMUo/+fP26vqETqxX31V1E5oIeF0gPYQC+
 L0QeF4kdsvUIQGk5kAHdu9rjVvu1+ITX7rZZZ8ltK53EUf21FhGuK9r1
X-Gm-Gg: AZFdTZdoVzSP0ha9jSvTKPj7GUvy1IOqQY7w7e5KAL45COH9HcUnbkYHqVne3JZsLbK
 fyIBGTcQyrCtL5Fo22RR+Hj74yNdpeM/0OJ5UB/P8/Ui/cddhAPIFU9Xy5Z9Vo/BIySxolDJAWJ
 B+scbXxK1NoA3Wx0s4GDkUZP7Nm/AbQl9bp7ENx1d8ZS6WtbColy28NjMg8SdolfPMxwVNgmJnw
 bRW4XXasrktiJfUH19qfAhqnzs4YLi4GsT8EHLnvhl7JyvdYFxGMw7SPBy9IN1wFLZx4v+Xt6T5
 fESkyI5spLrNGxw8pQS82K51Gh7sfuJIgSlCGxz26N4MBJj58EgdIxURAcUTNX0KJmVxK4kxtVJ
 F67PZqeEYAHhT79AGQcyBSG57AgHZJlKRgMZTL5/lUAZj0MWd8uEzfsVKpnyk3UspdJOXBXhdwx
 Osdv6a/gRwS8ax5HkLwDfkdFm/UWuNUCFvFJ19acXgsghDCk1VumMK0zGVyjdog7UP35WhQoubA
 2FmOlAZtTET8SMnPmwVvLAMne0mWdYRnOUG40A3nU1JCaPw5aDO8BwVWZLYSJPxFj/QI0aTEjfK
 ZasyE4jsIpvQbTeqafpLHQSZSKCo3d4Jlk9T5OBqOn9FQGKDKFuLWBC/EG4XoV5x7VM2j87nHBF
 jWvx/18SunxzxzXewiZDi5vJfjaUcg2c9gKxreiKRYfJ+HkDMuFMO
X-Received: by 2002:a17:902:e88d:b0:2ef:e864:e0fd with SMTP id
 d9443c01a7336-2f03ef870f4mr450188275ad.5.1796272958464; 
 Wed, 02 Dec 2026 20:42:38 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84285sm209716735ad.3.2026.12.02.20.42.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:42:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/timer: Migrate avr_timer16, digic-timer, and i8254
 to Resettable
Date: Thu, 03 Dec 2026 04:42:35 +0000
Message-Id: <20261203-reset-timer-special-v1-0-61187aacc811@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ7CMAxG4atUnrHUBOSBqyCGJPyAEZTKThFS1
 bs3hfEb3pvJYQqnYzeT4aOu76Eh7Doq9zTcwHpppthHCbHfs8FRueoLxj6iaHpylAzJIkEOiVo
 5Gq76/V1P5799yg+Uuq1oWVZFLnFkdwAAAA==
X-Change-ID: 20261203-reset-timer-special-26be6b66164a
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 Antony Pavlov <antonynpavlov@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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

This series migrates avr_timer16, digic-timer, and i8254 from the
deprecated device_class_set_legacy_reset() interface to the three-phase
Resettable interface, implementing the hold phase.

In avr_timer16 and digic-timer, internal calls to the device reset
handler from the power-reduction GPIO and control register write paths
are updated to use device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/timer/avr_timer16: Migrate from legacy_reset to Resettable
      hw/timer/digic-timer: Migrate from legacy_reset to Resettable
      hw/timer/i8254: Migrate from legacy_reset to Resettable

 hw/timer/avr_timer16.c | 9 +++++----
 hw/timer/digic-timer.c | 9 +++++----
 hw/timer/i8254.c       | 7 ++++---
 3 files changed, 14 insertions(+), 11 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-timer-special-26be6b66164a

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


