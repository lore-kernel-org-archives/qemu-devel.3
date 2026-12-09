Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E75606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HAJY69qR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbO7i-00077j-Ku; Wed, 09 Dec 2026 15:18:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO69-0005RE-VO
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:11 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO65-0001n0-Rq
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 15:17:08 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f03920c477so9427865ad.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 12:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847422; x=1797452222; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
 b=HAJY69qRT5KREJWG7d4GEYrIXoL9M3qIk1AKrJ2tp5M4NRraY2PJe57BWIE+CEkA6a
 cgTVZI3CkB6XoOiT98G42GybwELWiX3xVInto00xCL1dzeF4nqpHUSqoBM4lquzkTtwr
 BysdLuP26pcKWEC2FTMvXSg5wq0dWa0+SYskrmLUJ8Ut2o/2TCJIRXeKQ++vQNKr3xlC
 xGQMtcEaA8nW1qtpVEgYdtQtAcySSsECiZu5Pz8BZ7GG9rW7z7JeydcPTj5KTn+VfO6a
 8t+oC9Pn8zggiGfjqOfgr24IGDz9kdx3Q5SRr2FM07okgTgf5PZc05nYvT+5oZkvzTXX
 5E7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847422; x=1797452222;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
 b=AZAfuzwL3eKUPysj5My4Fl352qOEaimKbrUrEqiHb+R6Jjsp9CR5mQOwI2mGmXcRMf
 GVVsl/uKna7Tthuxg4+hh3Yxxv6/wyp2CXQCZaPCKF4BEUMs/bdJRNzesD4q+QKPWZKi
 R2DLTlWbbgaWKhQxixGkWOQ/3vA+k/3JlokgbvpK6ysRpCKagODwrpy26frvBn0BGiFB
 1i6NCRSOL8Q/b49BtfAzgHIQK/p3//dip+A8g9f9mJJ3xYLREcmOCuw+kl2s8/Ol6CyV
 ZJEpWYRt+HcvUIG+qT+gt6O9DUFiNI+ymdhfrRh4JYHvorCY9ubwk5wYXeIrHn6CaINc
 CVUw==
X-Gm-Message-State: AB4q+uEGPIxgZXx8N2WTIubpCIp0Aro0J8AedhhVR4Y8gF5FTf3IInCQ
 jabvjEU1kWDKmhJMjDWjbytZkb/NNYSUKjZb2Qyn+2Zb9zE0xgYHcNNORVj0JKPoZHQ=
X-Gm-Gg: AZFdTZdjnL450VfGRl4KpKwW9045rLTwmDUuq+mcMG+iC7C15LNCXQjDy3uQ2UKeH9Q
 8FnjlNV+p7CZc86UH4sAde02PJEdnrptLi1j66APuGuVYQrKUgFgZJn796XzoN3lDx60ZXzZFKn
 Lx7HsldXrs4myqAb1b9RDUd2apSNVMdJ7zGzgl2YPyRV7EAPm07fjtHIjm5fiqqBRr4PgMMp1qd
 g4z9Wj80YpCN9erABowsXVrQvW6m5YqWIw+uPK8NYBPi2zqFvQS3dxDyPBHUcRJD4eImAjjEHkg
 0kxE1xr/kjgoslaPIQo8+rNTl8Q+ZzmCTjZqFWJIm6mbirB9qZG9WeMViYKpPn500gPYtVJ71I6
 SCUs2/ddrBU+UwB/QFkCyN0b0iFX6TMzaB1QASpPOukbYfjRuz4KV6gzB5mqwn21eEhI2SILBq2
 1AfDEQOwHvPAY8IuBfY2kFNzyG4sF8m1M4Zmf9HlO1jPurSFBnnVIIfMLk6Rx6Jf1nUZZ6Z2Lsh
 5FuTmHfW3YWHiMKu5ep6FaZUbiMDGoH8wGcg11aIIIuFnzC8FOQihbb53Kt58AMti0ztaKpTl8A
 8DVaxUlIlbuZZyyZJZoeoLeRxJys5mcgM4PNkOyJKbaOa0Il9cGVpqY=
X-Received: by 2002:a17:902:d481:b0:2ee:1fab:158f with SMTP id
 d9443c01a7336-2f42c42ac08mr40197345ad.43.1796847421765; 
 Wed, 09 Dec 2026 12:17:01 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.17.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:17:01 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 22/24] docs/interop/firmware.json: Add arm-rme firmware
 feature
Date: Wed,  9 Dec 2026 14:16:25 -0600
Message-ID: <20261209201627.358877-23-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Some distributions provide packages continaing firmware to be run under
QEMU, such as "qemu-efi-aarch64" or "edk2-aarch64". Those packages also
contain descriptors in /usr/share/qemu/firmware/*.json listing the
firmware features, so that environments like libvirt can figure out
which firmware they can load.

Define an optional feature for arm64 firmware to indicate that a
firmware supports running in a Realm. Firmware implementations need
extra support for running in a Realm, in particular to distinguish
shared from private guest memory.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Acked-by: Markus Armbruster <armbru@redhat.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 docs/interop/firmware.json | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/docs/interop/firmware.json b/docs/interop/firmware.json
index c8bf0ef1a1bf..a5e36de8db6c 100644
--- a/docs/interop/firmware.json
+++ b/docs/interop/firmware.json
@@ -156,6 +156,9 @@
 #     options related to this feature are documented in
 #     "docs/system/i386/amd-memory-encryption.rst".
 #
+# @arm-rme: The firmware supports running in a Realm, under the Arm Realm
+#     Management Extension (RME).
+#
 # @intel-tdx: The firmware supports running under Intel Trust Domain
 #     Extensions (TDX).
 #
@@ -224,7 +227,7 @@
 { 'enum' : 'FirmwareFeature',
   'data' : [ 'acpi-s3', 'acpi-s4',
              'amd-sev', 'amd-sev-es', 'amd-sev-snp',
-             'intel-tdx',
+             'arm-rme', 'intel-tdx',
              'enrolled-keys', 'requires-smm',
              'secure-boot', 'host-uefi-vars',
              'verbose-dynamic', 'verbose-static' ] }
-- 
2.53.0


