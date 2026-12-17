Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3C9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=XAiQZRsq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeJ49-000811-Ji; Thu, 17 Dec 2026 16:31:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEF5-0005Ol-94
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:22:22 -0500
Received: from mail-lf1-x12e.google.com ([2a00:1450:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alexander.hansen@9elements.com>)
 id 1xeEEv-000749-CG
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:22:02 -0500
Received: by mail-lf1-x12e.google.com with SMTP id
 2adb3069b0e04-5c3a79f3793so759199e87.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 08:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google; t=1797524500; x=1798129300; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FrppBHgd6Ld/G9DjE448z/2pCDR/hD910QMEo+rjrHA=;
 b=XAiQZRsq6d0hgo5c+qRh+MJhEs1qIKWt7QmPOVhg+vF2V4nVVuxRT1i7e7zlh2evCv
 vRHLrozeAkjX6/CSvl/ev2jMjkUMrgV1lJuXABUJJFaAMZerbNhhwia2LuVYR7lso+KM
 f68oNT+v26bwaGhDMtbXDSQnewAYx8rvrMxE/d+l/o4y7xLEhgdEupnY1KptfauhV6iu
 aJhFW4YBGm7QOw8hPgexjmP9yKB4PYyweSB0oT4qKwaZc7JdLgwhIsf6VndpzaSt1lLd
 vajVCg+GoB/OdNPO43+LnWvPXsfMduy8kyv6HiF607gRKrvcauRb09JtF20xzTjOziRn
 GpCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797524500; x=1798129300;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FrppBHgd6Ld/G9DjE448z/2pCDR/hD910QMEo+rjrHA=;
 b=BwqzgsYmMAjMRg601zLOmnMccEB8wzx1qqZg5q9sMiq8h/qNH97btZgqiZ49gIHztn
 kcYbJa4kU+yn54RwIFxyrW4xdrO3/Xk24/nAMQBPgWDC23fOM7IVuxZfdrDN5aPA8fTw
 eOEM/s+I5Awr7w5nMTE0IwwT4vnoAFVZPSgNnrZCMiHqKnuQeOZYn9tNjrtSsIQrsX6S
 xSc7l0r+t70ZE5VxsxFARRGdZgX91b2nwWrz11xCj+/7qqh++PzY1CrMY6a6xrJ0gKkH
 aT6qNbPdTFnfFJJdOSmDU1G9UDo/Rd7T3/gVkYSywR6uB0vImYQtn2FKLRgpt64zKbtZ
 yVTA==
X-Gm-Message-State: AB4q+uFdDYoOwN1/IaF6TXIYhV+ACYtIsJmqo4GH5Iz707PBqqELhdD1
 YUaZyDQkT6L0FyIIy2IwhDA1NaTLB0c7/Uu4IncmfIn6JyuQhuLT98VrYOd31UFE7SqrQkXT10M
 GT2nB
X-Gm-Gg: AZFdTZfV8ttS9rCu0TVO1+X5PIzc6RGy3vE3ou4EMaJP+vTivI0yX7bs8fWHNRbIMCK
 NzGQWKcAFH4Dmqd5lBMspVMtl94Fko4RC8/blB3bW94bpvx9Pd3DTzoljAOXVSgSpt7e2IkKRP9
 SssB/erewcX8IlNVT27vTRx5BZtHSZo+prbKbGAbPKdCaSuW2wldIQbjZv/E4UzO49WxO2wBElT
 gKMIYqhVUDV4x7f//96sThG1LC08Z5bALxeQxQJNtSC7lDWjFUIyG/TyZIE1KwlkGz7STD6WO1x
 PKHapEMrrP7Z16c8ljFrdVWcuxz9waIbdQgB83vfEwydSG8Q6zBeAxNMMVhx5lOCHCgDEvIUxU4
 aygfCiNHIfvoemjZaPgqDv2Ha6ofVaNvW27iqpouZhXOIBVPYtsK63gEinUrDP1JkQCcPFm7QZn
 VsFjZn8LkL2Yc+HTi6VAC9vVDj3xRhLnpVB6+ZTv2Qad2xYZZVuQToG0zyJrr1CFhmAF0Z94hDR
 U/GRcR75qoP1PcWPcbB2UpTRUu3BwA0BonNCDXPI2VIyypdmH5G17kzbGLVslzbv0qcoZ9YfwBI
 d1dlDJOCqcw6E78ekLhqHpAxHIwJs1GYhNXFeA+A8R0lVcecmncQFs5EJP87lo4IAKA0FCwhdqE
 =
X-Received: by 2002:a05:600c:a46:b0:4bc:39e5:cdd1 with SMTP id
 5b1f17b1804b1-4bd9e0ad8bbmr42134985e9.5.1797522357204; 
 Thu, 17 Dec 2026 07:45:57 -0800 (PST)
Received: from localhost.localdomain ([188.111.3.154])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd030cesm218347625e9.0.2026.12.17.07.45.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:45:56 -0800 (PST)
From: <alexander.hansen@9elements.com>
To: qemu-devel@nongnu.org
Cc: eblot@meta.com, titusr@google.com, clg@kaod.org,
 Alexander Hansen <alexander.hansen@9elements.com>
Subject: [PATCH v9 0/2] PCA9544 Support
Date: Thu, 17 Dec 2026 16:45:32 +0100
Message-ID: <20261217154534.641025-1-alexander.hansen@9elements.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::12e;
 envelope-from=alexander.hansen@9elements.com; helo=mail-lf1-x12e.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Hansen <alexander.hansen@9elements.com>

Based on review feedback, fix last-byte-wins and channel activation on
STOP condition for pca954x.

Second patch implements PCA9544 support.

Send only this device support for now, the rest of the initial yv4
support depends on it.

Alexander Hansen (2):
  hw/i2c: pca954x: last-byte-wins, activate on STOP
  hw/i2c: support PCA9544

 MAINTAINERS                      |   1 +
 hw/i2c/i2c_mux_pca954x.c         |  93 +++++++++++++++++-----
 include/hw/i2c/i2c_mux_pca954x.h |   1 +
 tests/qtest/meson.build          |   1 +
 tests/qtest/pca9544-test.c       | 131 +++++++++++++++++++++++++++++++
 tests/qtest/pca9545-test.c       |  11 +++
 6 files changed, 218 insertions(+), 20 deletions(-)
 create mode 100644 tests/qtest/pca9544-test.c

-- 
2.56.1


