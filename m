Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E094606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qn9iR+gv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKGV-0003cF-NW; Thu, 17 Dec 2026 17:47:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBY-000290-Hb
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:39:03 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBT-0005vS-13
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:38:44 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so896817b3a.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 13:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543520; x=1798148320; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
 b=Qn9iR+gvGzqzF3aC98NwuFMJ/w9JPwCj3PzpSdYRdQbujXSgTRZSUHerR9J4v4+VkN
 qUnxgmDmpDQ+OsRmB627m/1q8xz48eepYWXO1VTWVblCxIQKNN903kTRzYaAAxsV4TWs
 6Dx78FEVLwf3Zb380kmyQOQS2yoZVu6658B9Pbta0dT+ERIWqG0UbXfZZ90/zRORyDkk
 Eu7f++UdMVUmaxd2eE7AtzOVcbiiPPOALCJEKSvHkeQUISbwQhigUubVei+EzckVjOJv
 re21EjmMv4Yie0cKY1AwGJZNG3cdc8VsqV4euu1Gq+0tW2ki4H1lOm1X1WIddTUkQvzI
 X63w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543520; x=1798148320;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8gAMKO+bBoKDKwjxX1fSr59h7XZItuue3T5wyjTtfu4=;
 b=odcKM49xXd3qN+uLo6eByf4Qwvt7iL2sUWIKek+DGpGH/Vx44EaX9oFaOFtOj9ulC0
 qMp9Hrg2comLQ6VQa/qIumzrp6C+WJza10EJ1VHV/7vzh5+02V7SAniE2xk0ysh8DcDS
 Y3OcrJ0KJDRzn57i1inlns4GeuGPohbq9nYHeWhRVeigydZ0lsdDFiuzvfHfxXVg4zpZ
 I9HnQiyRCPGYm8Tz6i2f4P6tC46ov/eZxGmMVUCMty0qtFsu4S7frR5r9r1S65tuMcR6
 RVPaVxRBEizbSVxKFWEByn39WbmZr6e/yrql1hyJKJWvxNpO00tGpumiWagXRwmb6E6Z
 boPA==
X-Gm-Message-State: AB4q+uGjacrw76mhspio3NvdcsyY4JqmdP80czORd2Wtu/ljLi9a6GpK
 ODpCiLnduOJAYDnC6sY6sEzZWzvi5+ndpb8O0dcqJyAifTuIuBDVl5HmQiGIrY0lIAQ=
X-Gm-Gg: AZFdTZe53tuwCvdQ3uWg+7zXInAKJ1TQNKiEd/MJXip+igbXGn2CYba8+LWrRkEvMM0
 aQljHh4oDBWVCRv7JlhQVH7A+a+VMsk1hLShg3rtzQXeLIooDVXO68nMOsj7IkTgYIXEgVURXrz
 gpNrYb/qOk5UUydvukqy2SghYw7kRZCSrBG68xkB/Amp4n/EA1LaR1lZ97P2PhQ0F9NxuF1eCx2
 uYOawz+HmOs2SWePQAd36GhUwsLySuM/u58BxWm6mVz4OoGHUMI/2OMzP3Qo2kCTZKE+4RcWq4B
 1fXfKrAj/Bm5B5p009av4hPAL6g5/7jGx1zFBk6Z3yftBjPo8eEupdjripKxvIsTP5Cu5FNWLKj
 8xBZj18z6+C2PJOQ5P9EY+V5pdVKsFxEcLjacmEcTqLyC668W1G4Kzuq5Z20kgyRiyUYD/c4LO1
 XeRW0sbtUsPvGFMYiSgjTbTbeUOZRqwla/uORCMCUIkbzSJ1679EWLtHTEbwMxMsRyX1gzElXhW
 MKHow/ZcN0aU/R3N4+sQwrFYc1FXKkcmbTVPkxxaXh1Wh5hQxguE0oDaWGtJ9quJ2qV3rDZMgfQ
 w3oMtgoLFW2Q36WGufw07rfUPbwIc1sOH3IfUW/l2mvDmb97gYNHduaAIGcYs395rCta5U7zJOD
 e
X-Received: by 2002:a17:90a:fc4c:b0:3b9:47bb:511e with SMTP id
 98e67ed59e1d1-3b97017a2f9mr2720975a91.32.1797543519918; 
 Thu, 17 Dec 2026 13:38:39 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:39 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 22/24] docs/interop/firmware.json: Add arm-rme firmware
 feature
Date: Thu, 17 Dec 2026 15:37:55 -0600
Message-ID: <20261217213757.2945959-23-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42f.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


