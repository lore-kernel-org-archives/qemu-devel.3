Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2887606A32E
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F/Ftfq5z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1EH-0001ut-Ew; Mon, 30 Nov 2026 08:15:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EE-0001t5-5P
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:34 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY1EC-0005N8-0p
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:15:33 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so9536535f8f.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796044529; x=1796649329; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7GoqV0bLzDNSyOHXEV2DNSRYZoR7P0TLynTId2Oc13M=;
 b=F/Ftfq5zI7waBoqeQRibSxZ4QaXDcNxdXKDFt21eLc+RLaBagK5D9AAYTS1w7PvMGd
 j25eS7sjeBn4rHdh1jFJmKp+Mm8c45j4kuQb4/HO0p/C9xOcgb5xoSLhACFcws+3S2z9
 bywKwOAmLUkCJC6Poae0clxI3P8durBTZVgakl0LEegi+vfDEbnNlCUHgPNASOffN3f/
 7zMe8nIa5T/vgy3UUdP1mlm8p7iC043DU9+XrW7oES68N3nerYMPKPCD4JfB6JxcPyhh
 w1x66/HffnWNpoqynT3scKrxVA1D8GRHRSuxT8Vpt/cKmyLEBssi94sBySuETUndbJ7k
 0qoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796044529; x=1796649329;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7GoqV0bLzDNSyOHXEV2DNSRYZoR7P0TLynTId2Oc13M=;
 b=qA3QZHaoJ2RIPfDnQmU+gBsSymfNvD5hDfpvtBM5ZYhaFpSkGrmHYEdeFfSuZ8BtcG
 oZ3MchzbW9ESuTWruMDalwGQL+ppLlegSBm2sGpP9Yi+54qMetbmPNXxWFTN+6ePexqK
 Is9anpDyfQ/Z1ipLCfaXeuhV5TLQNXrJw4igN0Yv9bpaLXJJCbcWJzmpDdHh9QP7QK7N
 mafmPYHWQsCjHRpZtchbQBXeWcXYLzKS7GrBkFLvRUizcoqdgrNtMiMvcwEaZ+VGzZUD
 cwDGenkoo/wZbHXdMgdUAgMtjCdnqNp1HIuCOLWGj7gdN3Ky1CkLGGjyYGETLHMPDNIr
 bQxQ==
X-Gm-Message-State: APuU4Z+bDPbCIEwS8xFEBkazNUOAc7MPGs+DT7IWkOci6EDR8DHphY8P
 y4b/GzYzU4/FRiqYpKsSytOCWnwo89kGoHeha08sY0/eEkcg2gm7UBCkG74fUIgyAiqenJqZKT8
 6OvaG
X-Gm-Gg: AZFdTZfQ5o1ZlZGp8SXodWeECCggRyjs2hSz7XOWG+TB8YCeCdE3kdR5w3Px8EULD/i
 yW5aohzokNedfKtossur0amGyizzbh4GBAfSvYurEi2VXSm1v8S6kphJ6VwYf8H+NwaIAvPZwSe
 uCwaeo3oyCkB1/FEwR2l9UD/hJ34No2192UE7T8jfgKU+aVZV2Inwn5YOQtgQ2+wTXOLch4RukE
 juOhb0cbKzF5ZY4injmf6rtn/5Jh72hyKIiF4mTv8A9ea8ueGsyNbFYfQshYNrm08505AYckqnW
 f9AJT8WvgC4JAyHp9s33HUAjbeQUpN0PPWvXWUQ0NfpQB5cVYW2AB9yxl5e6abVFZg0NSWjmuA2
 L7F24i8F5IZP3OzEglYOKX7LTIgCPpYv326nj9EjZ9a8tMGgVx8lRHbGiOKE5QGFj42WEzYP4lv
 DlpZo2MVtGwhF1BIofCIIN83ykk7rKdI37SNPl9W14gfcNiIgGQj/TWyubXIPAYG6+H/37Mkukk
 1SrAmUUFMfnVDKfZtL8ohABlDHu+yl3ETbhyb7XP+ENtp4l4mX/USpf/pdhnKX3O8unMO6BfT+K
 6wN6Z0EixpTOk80B0aT50buMdTtP
X-Received: by 2002:a5d:5e87:0:b0:4a5:33ad:8724 with SMTP id
 ffacd0b85a97d-4aba57ea144mr61895467f8f.0.1796044526390; 
 Mon, 30 Nov 2026 05:15:26 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b2052c8sm65081439f8f.41.2026.11.30.05.15.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:15:25 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 5AE955F8CE;
 Mon, 30 Nov 2026 13:15:24 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PULL 1/8] MAINTAINERS: update Daniel's entries to be consistent
Date: Mon, 30 Nov 2026 13:15:16 +0000
Message-ID: <20261130131524.35590-2-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130131524.35590-1-alex.bennee@linaro.org>
References: <20261130131524.35590-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42c.google.com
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

When testing my get_maintainers.py I was shocked to see:

  ➜  ./scripts/get_maintainer.py --list-absent-maintainers-since "2 years ago"
  Maintainer              Last Seen   Email(s)                        Subsystems
  ------------------------------------------------------------------------------
  ...
  Daniel P. Berrange      2024-06-10  berrange@redhat.com             QOM, QDev, Seccomp, Cryptography, Buffers, I/O Channels, User authorization, Sockets, File monitor, Functional testing framework, Build system architecture, Meson, GIT submodules

Which is of course incorrect but tripped up by the fact we have been
utf-8 clean for some time. There are some entries that are correct so
fix up the rest in solidarity with my fellow utf-8 using hackers ;-)

Reviewed-by: Daniel P. Berrangé <berrange@redhat.com>
Tested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261126143607.2374676-2-alex.bennee@linaro.org>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e001a85ee3..8c5a40a6929 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3750,7 +3750,7 @@ T: git https://github.com/kostyanf14/qemu.git qga-win32
 
 QOM
 M: Paolo Bonzini <pbonzini@redhat.com>
-R: Daniel P. Berrange <berrange@redhat.com>
+R: Daniel P. Berrangé <berrange@redhat.com>
 S: Supported
 F: docs/devel/qom.rst
 F: include/qom/
@@ -3765,7 +3765,7 @@ F: tests/qtest/qom-test.c
 
 QDev
 M: Paolo Bonzini <pbonzini@redhat.com>
-R: Daniel P. Berrange <berrange@redhat.com>
+R: Daniel P. Berrangé <berrange@redhat.com>
 S: Supported
 F: docs/qdev-device-use.txt
 F: hw/core/qdev*
@@ -3998,14 +3998,14 @@ F: tests/qtest/dbus*
 F: scripts/xml-preprocess*
 
 Seccomp
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Odd Fixes
 F: system/qemu-seccomp.c
 F: include/system/seccomp.h
 F: tests/unit/test-seccomp.c
 
 Cryptography
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Maintained
 F: crypto/
 F: include/crypto/
@@ -4026,20 +4026,20 @@ F: include/qemu/coroutine*
 F: tests/unit/test-coroutine.c
 
 Buffers
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Odd Fixes
 F: util/buffer.c
 F: include/qemu/buffer.h
 
 I/O Channels
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Maintained
 F: io/
 F: include/io/
 F: tests/unit/test-io-*
 
 User authorization
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Maintained
 F: authz/
 F: qapi/authz.json
@@ -4047,14 +4047,14 @@ F: include/authz/
 F: tests/unit/test-authz-*
 
 Sockets
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Maintained
 F: include/qemu/sockets.h
 F: util/qemu-sockets.c
 F: qapi/sockets.json
 
 File monitor
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Odd Fixes
 F: util/filemonitor*.c
 F: include/qemu/filemonitor.h
@@ -4192,7 +4192,7 @@ F: docs/specs/fsi.rst
 F: tests/qtest/aspeed_fsi-test.c
 
 Firmware schema specifications
-R: Daniel P. Berrange <berrange@redhat.com>
+R: Daniel P. Berrangé <berrange@redhat.com>
 R: Kashyap Chamarthy <kchamart@redhat.com>
 S: Orphan
 F: docs/interop/firmware.json
@@ -4693,7 +4693,7 @@ F: tests/vm/freebsd
 Functional testing framework
 M: Thomas Huth <th.huth+qemu@posteo.eu>
 R: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
-R: Daniel P. Berrange <berrange@redhat.com>
+R: Daniel P. Berrangé <berrange@redhat.com>
 S: Odd Fixes
 F: docs/devel/testing/functional.rst
 F: scripts/clean_functional_cache.py
@@ -4725,7 +4725,7 @@ F: .gitlab-ci.d/custom-runners/debian-13-ppc64le.yml
 Documentation
 -------------
 Build system architecture
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Odd Fixes
 F: docs/devel/build-system.rst
 
@@ -4749,7 +4749,7 @@ Build System
 Meson
 M: Paolo Bonzini <pbonzini@redhat.com>
 R: Marc-André Lureau <marcandre.lureau@redhat.com>
-R: Daniel P. Berrange <berrange@redhat.com>
+R: Daniel P. Berrangé <berrange@redhat.com>
 R: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
 S: Maintained
 F: meson.build
@@ -4781,7 +4781,7 @@ F: hw/*/Kconfig*
 F: target/*/Kconfig*
 
 GIT submodules
-M: Daniel P. Berrange <berrange@redhat.com>
+M: Daniel P. Berrangé <berrange@redhat.com>
 S: Odd Fixes
 F: scripts/git-submodule.sh
 
-- 
2.47.3


